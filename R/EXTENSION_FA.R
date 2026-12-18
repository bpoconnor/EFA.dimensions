
# TO DO:
# permit data to be a cor matrix
# SMT, EMPKC
# MAP not the default
# Nfactors=NULL
# permit extraction=='image'


EXTENSION_FA <- function(data, 
                         core_names = NULL,
                         ext_names = NULL,
                         Ncore = NULL, Next = 0, 
                         Ncases = NULL,
                         corkind = 'pearson',  
                         higherorder = TRUE, 
                         roottest = 'EMPKC',  
                         Nfactors = NULL, NfactorsHO = NULL, 
                         extraction = 'paf', 
                         rotation = 'promax', 
                         Ndatasets = 100, percentile = 95, 
                         salvalue = .4, numsals = 3, 
                         iterpaf = 200, 
                         ppower = 4, 
                         verbose = TRUE,
                         factormodel, rotate) {
  
  #  Factor & Extension Analysis 
  
  #  primary sources: 
  #  Gorsuch, R. L. (1997a). Exploratory factor analysis: Its role 
  #  in item analysis. Journal of Personality Assessment, 68, 532-560
  
  #  Gorsuch, R. L. (1997b). New procedure for extension analysis in 
  #  exploratory factor analysis. Educational and Psychological 
  #  Measurement, 57, 725-740.
  
  #data(any(isnan(data)'),:) = [];
  
  # deprecated  
  if (!missing(factormodel))  extraction <- factormodel
  if (!missing(rotate))       rotation   <- rotate
  
  
  if (is.null(core_names) & is.null(Ncore)) {
    message('\nERROR: core_names & Ncore are both NULL.')
    message('        One of the two must be specified for the analyses to proceed.')
  }
  
  if (!is.null(core_names) & !is.null(Ncore)) {
    message('\nNOTE: core_names & Ncore were both specified.')
    message('      Only one of the two is required. Ncore will be ignored.')
    Ncore <- NULL
  }
  
  # check if all core_names appear in data
  if (!all(core_names %in% names(data))) message('\nNot all core_names sappear in data.')
  
  # check if all ext_names appear in data
  if (!all(ext_names %in% names(data))) message('\nNot all ext_names sappear in data.')
  
  # is the extraction method valid?
  if (!extraction %in% c('paf', 'ml', 'image', 'minres', 'uls', 'ols', 'wls', 
                         'gls', 'alpha', 'fullinfo')) {
    cat('\nNOTE: The entry for extraction, ', extraction, 
        ', is not one of the options for this function.', sep='')
    cat('\n      "paf" will be used instead.')
    extraction <- 'paf'
  }
  
  # is the rotation method valid?
  if (!rotation %in% c('bentlerQ', 'bentlerT', 
                       'entropy', 'equamax', 'geominQ', 'geominT', 
                       'oblimax', 'oblimin', 'promax', 'quartimax', 'quartimin', 
                       'simplimax', 'varimax', 'none')) {
    cat('\nNOTE: The entry for rotation, ', rotation, 
        ', is not one of the options for this function.', sep='')
    cat('\n      "promax" will be used instead.')
    rotation <- 'promax'
  }
  
  obliqueTF <- FALSE
  if (rotation %in% c('bentlerQ', 'geominQ', 'oblimin', 'oblimax', 'quartimin', 
                      'simplimax', 'bigeominQ', 'bifactorQ', 'promax')) 
    obliqueTF <- TRUE
  
  # check if roottest is valid
  if (!roottest %in% c('CD', 'EMPKC', 'HULL', 'MAP', 'NEVALSGT1', 
                       'RAWPAR', 'SALIENT', 'SESCREE', 'SMT', 'user')) {
    cat('\nNOTE: The entry for roottest, "', roottest, '", is not an option.', 
        '\n      roottest has been changed to the default, EMPKC.', sep='')
    roottest  <- 'EMPKC'
  }
  
  # warning if roottest = 'user' & Nfactors = NULL
  if (roottest == 'user' & is.null(Nfactors)) {
    message('\nNOTE: roottest = "user" but Nfactors = NULL')
    message('      roottest will therefore be switched to the default, EMPKC')
    roottest <- 'EMPKC'
  }
  
  # warning if roottest = 'user' & higherorder = TRUE & NfactorsHO = NULL
  if (roottest == 'user' & higherorder & is.null(NfactorsHO)) {
    message('\nNOTE: roottest = "user" & higherorder = TRUE, but NfactorsHO = NULL')
    message('      roottest will therefore be switched to the default, EMPKC')
    roottest  <- 'EMPKC'
  }
  
  # warning if roottest is NOT = 'user' & Nfactors is provided (not NULL)
  if (roottest != 'user' & !is.null(Nfactors)) {
    message('\nNOTE: roottest = ', roottest, ' but Nfactors was set at ', Nfactors)
    message('      roottest will therefore be switched to "user"')
    roottest <- 'user'
  }
  
  
  
  #############################  set up data & cormat   #############################
  
  if (!is.null(core_names))  {
    donnes <- data[,c(core_names, ext_names)]
    Ncore  <- length(core_names)
    Next   <- length(ext_names)
  } else {
    # if (!is.null(Ncore))  {
    donnes <- data[,1:(Ncore+Next)]
    core_names <- colnames(donnes)[1:Ncore]
    ext_names  <- colnames(donnes)[(Ncore+1):ncol(donnes)]
  }
  
  donnes <- MISSING_DROP(donnes)
  
  varnames <- colnames(donnes)
  
  # is the corkind method valid?
  corkind <- corkind_check(corkind)
  
  cordat <- setupcormat(donnes, corkind=corkind, Ncases=Ncases)
  cormat <- cordat$cormat
  
  Ncases <- cordat$Ncases
  Nvars <- dim(cormat)[1]
  
  
  # initializing output objects because some may not be computed
  fits1 <- rff <- core_loadings <- ext_correls <- fits2 <- rff_loadingsHO <- loadings_rHO <- ext_correl_rHO <- NA
  rcore <- cormat[1:Ncore,1:Ncore];  
  
  # eigenvalues for the core variables
  evals1 <- cbind(eigen(rcore) $values)
  
  # fit coefficients for the core variables    FIXXX not all donnes
  fits1 <- ROOTFIT(rcore, corkind='pearson', Ncases=Ncases, extraction=extraction, 
                   verbose = 'FALSE')
  
  # number of factors for the core variables
  if (roottest == 'user') { Nfactors1 <- Nfactors
  } else { Nfactors1 <- DIMTESTS(rcore, tests=roottest, corkind=corkind, Ncases=Ncases, 
                                 display=0)$NfactorsDIMTESTS }
  
  warnnf1 <- 0;  if (Nfactors1 == 0) { Nfactors1 <- 1; warnnf1 <- 1 }
  
  
  # EFA
  if (!extraction %in% c('pca', 'PCA')) 
    dims_outp <- EFA(data = rcore, Nfactors = Nfactors1, 
                     extraction = extraction, rotation = rotation, 
                     corkind = corkind, Ncases = Ncases, 
                     iterpaf = iterpaf, ppower = ppower, 
                     GPA_options = list(delta = .01, 
                                        epsilon = .00001, 
                                        normalize = FALSE, 
                                        maxit = 1000, 
                                        randomStarts = 50), 
                     verbose=FALSE)
  
  # PCA
  if ( extraction %in% c('pca', 'PCA')) 
    dims_outp <- PCA(data = rcore, Nfactors = Nfactors1, 
                     rotation = rotation, 
                     corkind = corkind, Ncases = Ncases, 
                     ppower = ppower, 
                     GPA_options = list(delta = .01, 
                                        epsilon = .00001, 
                                        normalize = FALSE, 
                                        maxit = 1000, 
                                        randomStarts = 50), 
                     verbose=FALSE)
  
  lding1 <- dims_outp$loadingsNOROT
  if ( !is.null(dims_outp$structure))    lding1 <- dims_outp$structure
  if ( !is.null(dims_outp$loadingsROT))  lding1 <- dims_outp$loadingsROT
  
  rff <- 1;  if (!is.null(dims_outp$phi)) rff <- dims_outp$phi
  
  
  # for regular extension analysis
  # supermatrix: core variables, extension variables, & the factor loadings
  sup <- matrix(0, (Nvars+Nfactors1) , (Nvars+Nfactors1))
  sup[1:Nvars,1:Nvars] <- cormat
  sup[ (nrow(sup)-(Nfactors1-1)):nrow(sup), 1:nrow(lding1) ] <- t(lding1[1:Ncore,])
  # correlations between extension variables & the factors
  ppp <- matrix(0, nrow(sup) , ncol(sup))
  resid <- sup
  for (lupe  in 1:Ncore) {
    for (luper in lupe:nrow(sup)) { ppp[luper,lupe] <- resid[luper,lupe] / sqrt(resid[lupe,lupe]) }
    resid <-  resid - ppp[,lupe] %*% t(ppp[,lupe]) 
  }
  pvo <- ppp[1:Ncore,1:Ncore]
  peo <- ppp[(Ncore+1):(Ncore+Next),1:Ncore]
  pfo <- ppp[ (Ncore+Next+1):(nrow(ppp)) , 1:Ncore]
  if (Nfactors1 > 1)  sef1 <- peo %*% t(pfo)
  if (Nfactors1 == 1) sef1 <- peo %*% pfo
  
  
  # higher order factor/extension analysis
  if (higherorder & Nfactors1 > 1 & obliqueTF) {
    
    # eigenvalues for the higher order variables (factors)
    evals2 <- cbind(eigen(rff)$values)     
    
    # fit coefficients for the higher order factors
    fits2 <- ROOTFIT(rff, corkind='pearson', Ncases=Ncases, extraction=extraction, 
                     verbose = 'FALSE')
    
    # number of factors for the higher order factors
    if (roottest == 'user') { Nfactors2 <- NfactorsHO
    } else { Nfactors2 <- DIMTESTS(rff, tests=roottest, corkind=corkind, Ncases=Ncases, 
                                   display=0)$NfactorsDIMTESTS }
    
    warnnf2 <- 0;  if (Nfactors2 == 0) { Nfactors2 <- 1; warnnf2 <- 1 }
    
    # EFA
    if (!extraction %in% c('pca', 'PCA')) 
      dims_outp_HO <- EFA(data = rff, Nfactors = Nfactors2, 
                          extraction = extraction, rotation = rotation, 
                          corkind = corkind, Ncases = Ncases, 
                          iterpaf = iterpaf, ppower = ppower, 
                          GPA_options = list(delta = .01, 
                                             epsilon = .00001, 
                                             normalize = FALSE, 
                                             maxit = 1000, 
                                             randomStarts = 50), 
                          verbose=FALSE)
    
    # PCA
    if ( extraction %in% c('pca', 'PCA')) 
      dims_outp_HO <- PCA(data = rff, Nfactors = Nfactors2, 
                          rotation = rotation, 
                          corkind = corkind, Ncases = Ncases, 
                          ppower = ppower, 
                          GPA_options = list(delta = .01, 
                                             epsilon = .00001, 
                                             normalize = FALSE, 
                                             maxit = 1000, 
                                             randomStarts = 50), 
                          verbose=FALSE)
    
    lding2 <- dims_outp_HO$loadingsNOROT
    if ( !is.null(dims_outp_HO$structure))    lding2 <- dims_outp_HO$structure
    if ( !is.null(dims_outp_HO$loadingsROT))  lding2 <- dims_outp_HO$loadingsROT
    
    # rff <- 1;  if (!is.null(dims_outp_HO$phi)) rff <- dims_outp_HO$phi
    
    # supermatrix: core variables, extension variables, & the factor loadings
    sup <- matrix(0, (Nfactors1+Ncore+Next+Nfactors2) , (Nfactors1+Ncore+Next+Nfactors2))
    # rff    <- cbind(rff)
    # lding2 <- cbind(lding2)
    
    # the core variables for the higher order analysis = the factor intercorrelations
    sup[1:nrow(rff),1:ncol(rff)] <- rff
    
    # the first set of extension variables
    sup[ (Nfactors1+1):(Nfactors1+Ncore), 1:(ncol(lding1)) ] <- lding1
    
    # the possible additional extension variables
    if (Next > 0) {
      sup[ (Nfactors1+Ncore+1):(Nfactors1+Ncore+Next) , 1:Nfactors2 ] <-  
        cormat[ (Ncore+1):(Ncore+Next), 1:Nfactors2 ] }
    
    # the loadings (correlations) from the higher order factor analysis
    sup[ (nrow(sup)-(Nfactors2-1)):nrow(sup), 1:nrow(lding2) ] <- t(lding2)
    Next2 <- Ncore + Next
    Ncore2 <- Nfactors1
    
    # correlations between extension variables & the higher order factors
    ppp <- matrix(0, nrow(sup) , ncol(sup))
    resid <- sup
    for (lupe  in 1:Ncore2) {
      for (luper in  lupe:nrow(sup)){ ppp[luper,lupe] <- resid[luper,lupe] / sqrt(resid[lupe,lupe]) }
      resid <-  resid - ppp[,lupe] %*% t(ppp[,lupe]) 
    }
    pvo <- ppp[1:Ncore2,1:Ncore2]
    peo <- ppp[(Ncore2+1):(Ncore2+Next2),1:Ncore2]
    nnn <- (nrow(ppp)) -  (Ncore2+Next2+1) + 1
    ccc <- Ncore2
    pfo <- as.matrix(ppp[ (Ncore2+Next2+1):(nrow(ppp)) , 1:Ncore2],  nrow=ccc ,  ncol=nnn)
    sef <- peo %*% pfo
    # if (nrow(pfo) == 2)  {
    # sef <- peo %*% pfo[1,]
    # sef <- peo * pfo[1,]
  }
  
  
  if (!higherorder | (higherorder & Nfactors1 == 1) | (higherorder & !obliqueTF)) {
    
    # core variable loadings on the factors
    core_loadings <- cbind((1:nrow(lding1)), lding1)
    colnames(core_loadings) <- c('Var', paste('Factor_', 1:Nfactors1, sep=''))
    rownames(core_loadings) <- core_names
    
    # extension variable correlations with the factors
    if (Next > 0) {
      ext_correls <- cbind((nrow(lding1)+1):Nvars, sef1)
      rownames(ext_correls) <- ext_names
      colnames(ext_correls) <- colnames(core_loadings)
    }
  }
  
  # Warning message
  if (higherorder & Nfactors1 == 1) {
    message('\n\nNOTE: Higher Order Factor/Extension Analysis was requested, but there was
      only one factor in the lower-order data.
      The higher order analyses were not performed.') 
  }
  
  # Warning message
  if (higherorder & !obliqueTF) {
    message('\n\nNOTE: Higher Order Factor/Extension Analysis was requested, as was
      a ROTATE option that does not produce correlations between between factors.
      The higher order analyses were not performed.') 
  }
  
  if (higherorder & Nfactors1 > 1 & obliqueTF) {
    
    # Factor Intercorrelations from the First Factor Analysis and, in the
    # far-right collumn(s), the Loadings on the Higher Order Factor(s):
    rff_loadingsHO <- cbind(rff, lding2)
    colnames(rff_loadingsHO) <- c(paste('Factor_', 1:Nfactors1, sep=''), 'Loadings_HO')
    rownames(rff_loadingsHO) <-   paste('Factor_', 1:Nfactors1, sep='')
    
    # Core Variable Loadings on the Lower Order Factors and, in the
    # far-right column(s), their Correlations with the Higher Order Factor(s):
    loadings_rHO <- cbind(lding1, sef[1:Ncore,])
    colnames(loadings_rHO) <- c(paste('Factor_', 1:Nfactors1, sep=''), rep('r_HO', ncol(sef)))
    rownames(loadings_rHO) <- core_names
    
    if (Next > 0) {
      # Extension Variable Correlations with the Lower Order Factor(s) and, in the
      # far-right column(s), their Correlations with the Higher Order Factor(s):
      ext_correl_rHO <- cbind(sef1, sef[ (Ncore+1):nrow(sef),])
      # colnames(ext_correl_rHO) <- cbind(matrix(('r(LO)'),1,ncol(sef1)), matrix(('r(HO)'),1,ncol(sef)))
      colnames(ext_correl_rHO) <- c(paste('r_Factor_', 1:Nfactors1, sep=''), rep('r_HO', ncol(sef)))
      rownames(ext_correl_rHO) <- ext_names
    }
  }
  
  if (verbose) { 
    
    cat('\n\nEXTENSION FACTOR ANALYSIS')
    cat('\n\nNumber of Cases = ', Ncases)
    cat('\n\nTotal Number of Variables = ', Nvars)
    cat('\n\nNumber of Core Variables = ', Ncore)
    cat('\n\nNumber of Extension Variables = ', Next)
    cat('\n\nCorrelations to be Analyzed: ', corkind)
    if (cordat$smooth_flag) 
      cat('\n\nThe correlation matrix was not positive definite and so smoothing was performed.')
    cat('\n\nTest for Number of Factors: ', roottest)
    cat('\n\nFactor Extraction Procedure: ', extraction)
    cat('\n\nRotation Procedure: ', rotation, '\n\n')
    
    if (!higherorder | (higherorder & Nfactors1 == 1) | (higherorder & !obliqueTF)) {
      cat('\nEigenvalues & Fit Coefficients for the Core Variables:\n\n')
      print(round(fits1,2))
      
      if (warnnf1 == 1) {
        cat('\n\nNOTE: Zero factors were found in the data.')
        cat('\n      The number of factors was therefore set at 1.\n') 
      }
      
      cat('\nNumber of factors in the core variables = ', Nfactors1, '\n')
      
      if (Nfactors1 == 1)  
        cat('\n\nNOTE: There was only one factor, rotation not performed\n') 
      
      if (obliqueTF & Nfactors1 > 1) {
        cat('\nFactor Intercorrelations:\n\n')
        print(round(rff,2))
      }
      
      cat('\nCore Variable Loadings on the Factors:\n\n')
      print(round(core_loadings,2), print.gap = 4)
      
      if (Next > 0) {
        cat('\nExtension Variable Correlations with the Factors\n\n') 
        print(round(ext_correls,2), print.gap = 4) 
      }
    }
    
    if (higherorder & Nfactors1 > 1 & obliqueTF) {
      
      cat('\nEigenvalues & Fit Coefficients for the First Set of Core Variables:\n\n')
      print(round(fits1,2))
      
      cat('\nNumber of Factors in the First Set of Core Variables = ', Nfactors1)
      cat('\n\nEigenvalues & Fit Coefficients for the Higher Order Factor Analysis:\n\n')
      print(round(fits2,2))
      
      if (warnnf2 == 1) {
        cat('\n\nNOTE: Zero factors were found in the higher order data.')
        cat('\nThe number of factors was therefore set at 1.\n')
      }
      
      cat('\nNumber of Factors for the Higher Order Factor Analysis = ', Nfactors2) 
      if (Nfactors2 == 1) 
        cat('\n\nNOTE: There was only one higher order factor, rotation not performed\n') 
      
      cat('\nFactor Intercorrelations from the First Factor Analysis and, in the')
      cat('\nfar-right collumn(s), the Loadings on the Higher Order Factor(s):\n\n')
      print(round(rff_loadingsHO,2), print.gap = 4)
      
      cat('\nCore Variable Loadings on the Lower Order Factors and, in the')
      cat('\nfar-right collumn(s), their Correlations with the Higher Order Factor(s):\n\n')
      print(round(loadings_rHO,2), print.gap = 4)
      
      if (Next > 0) {
        cat('\nExtension Variable Correlations with the Lower Order Factor(s) and, in the')
        cat('\nfar-right collumn(s), their Correlations with the Higher Order Factor(s):\n\n')
        print(round(ext_correl_rHO,2), print.gap = 4) 
      }
    }
    
  }
  
  extensionOutput <- list(
    fits1=fits1,
    rff=rff,
    core_loadings=core_loadings,
    ext_correls=ext_correls,
    fits2=fits2,
    rff_loadingsHO=rff_loadingsHO,
    loadings_rHO=loadings_rHO,
    ext_correl_rHO=ext_correl_rHO)
  
  return(invisible(extensionOutput))
}