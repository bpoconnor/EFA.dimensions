

# The salient loadings criterion for determing the number of factors


SALIENT <- function (data, salvalue=.4, numsals=3, max_cross=NULL, min_eigval=.7, 
                     corkind='pearson', extraction = 'paf', rotation='promax', 
                     loading_mat = 'structure', ppower = 3, iterpaf=100, Ncases=NULL,
                     verbose=TRUE, factormodel, rotate) {
  
  # deprecated  
  if (!missing(factormodel))  extraction <- factormodel
  if (!missing(rotate))       rotation <- rotate
  
  data <- MISSING_DROP(data)
  
  if (is.null(max_cross))  max_cross = 10
  
  # is the corkind method valid?
  corkind <- corkind_check(corkind)
  
  # set up cormat
  cordat <- setupcormat(data, corkind=corkind, Ncases=Ncases)
  cormat <- cordat$cormat
  ctype  <- cordat$ctype
  Ncases <- cordat$Ncases
  
  # are the salvalue values in increasing order
  if (is.unsorted(salvalue)) {
    cat('\nThe values in salvalue have been placed in increasing order.')
    salvalue <- sort(salvalue, decreasing = FALSE)
  }

  # are the numsals values in decreasing order
  if (is.unsorted(rev(numsals))) {
    cat('\nThe values in numsals values have been placed in decreasing order.')
    numsals <- sort(numsals, decreasing = TRUE)
  }
  
  # check on the combins of salvalue & numsals
  if ((length(numsals) > length(salvalue))) {
    cat('\nThere are more values in numsals than there are in salvalue.')
    cat('\nThe values in numsals will be truncated accordingly.')
    numsals <- numsals[1:length(salvalue)]
  } 
  
  if (length(salvalue) > 1 & length(numsals) == 1)
    numsals <- rep(numsals, length(salvalue))
  if ((length(salvalue) != length(numsals)) & length(numsals) > 1) {
    cat('\nThe number of values in numsals and salvalue do not match.')
    cat('\nOnly the first value in numsals will be used.')
    numsals <- rep(numsals[1], length(salvalue))
  }

  if (verbose) {
    cat('\n\n\nNUMBER OF SALIENT LOADINGS:')
    cat('\n\nThe specified kind of correlations for this analysis: ', ctype)
    cat('\n\nThe salient loading value(s) = ', salvalue)
    cat('\n\nThe required number(s) of salient loadings = ', numsals)
    if (!is.null(max_cross)) cat('\n\nThe specified maximum value for cross-loadings = ', max_cross)
    cat('\n\nThe minimum eigenvalue for including a factor in the analyses = ', min_eigval)	
    cat('\n\nThe factor extraction method = ', extraction)
    cat('\n\nThe factor rotation method = ', rotation)	
    cat('\n\nThe maximum value for cross-loadings = ', max_cross)
    cat('\n\nStep-wise results for the number of loadings, per factor, that meet the criteria:\n\n')	
  }
  
  
  # determine how many eigenvalues are >= the specified minimum 
  # Nfactors <- sum(totvarexplNOROT[,1] >= min_eigval)
  eigvals <- eigen(cormat)$values
  Nfactors <- sum(eigvals >= min_eigval)
  
  
  NfactorsSALIENT <- 0
  
  for (lupeNF in Nfactors:1) {
    
    if (extraction %in% c('PCA', 'pca'))
      outpEFA <- PCA(data, corkind==corkind, Nfactors=lupeNF, Ncases=Ncases, rotation=rotation, 
                     ppower=ppower, verbose=FALSE)
    
    if (!extraction %in% c('PCA', 'pca')) 		
      outpEFA <- EFA(data, corkind=corkind, extraction=extraction, rotation=rotation, 
                     Nfactors=lupeNF, Ncases=Ncases, iterpaf=iterpaf, ppower=ppower, verbose=FALSE)
    
    if (rotation == 'none') loadings <- outpEFA$loadingsNOROT
    
    if (rotation == 'varimax' | rotation == 'quartimax' | rotation == 'bentlerT' | rotation == 'equamax' |
        rotation == 'geominT' | rotation == 'entropy')  
      loadings <- outpEFA$loadingsROT
    
    if (rotation == 'promax'    | rotation == 'quartimin'| rotation == 'oblimin' | rotation == 'oblimax' |
        rotation == 'simplimax' | rotation == 'bentlerQ' | rotation == 'geominQ' | rotation == 'bifactorQ')  {
      
      if (loading_mat == 'structure') loadings <- outpEFA$structure
      if (loading_mat == 'pattern')   loadings <- outpEFA$pattern
    }
    
    if (lupeNF == 1) loadings <- outpEFA$loadingsNOROT
    
    if (is.null(max_cross))  max_cross = 10
    
    Nsals_cols <- matrix(0, 3, ncol(loadings))
    
    for (lupec in 1:ncol(loadings)) {
      
      getrownums <- which(abs(loadings[,lupec]) >= salvalue[1])
      
      if (lupeNF == 1)  Nsals_cols[1,lupec] <- length(getrownums)
      
      if (length(getrownums) == 1) Nsals_cols[1,lupec] <- 1
      
      if (length(getrownums) > 1 & lupeNF > 1) {
        
        dumred <- loadings[getrownums,-lupec, drop=FALSE]				
        
        Nsals_cols[1,lupec] <- length(which( apply(abs(dumred), 1, FUN = max) <= abs(max_cross)))
      }
      
      if (length(salvalue) > 1) {
        
        getrownums <- which(abs(loadings[,lupec]) >= salvalue[2])
        
        if (lupeNF == 1)  Nsals_cols[2,lupec] <- length(getrownums)
        
        if (length(getrownums) == 1) Nsals_cols[2,lupec] <- 1
        
        if (length(getrownums) > 1 & lupeNF > 1) {
          
          dumred <- loadings[getrownums,-lupec, drop=FALSE]				
          
          Nsals_cols[2,lupec] <- length(which( apply(abs(dumred), 1, FUN = max) <= abs(max_cross)))
        }
      }
      
      if (length(salvalue) > 2) {
        
        getrownums <- which(abs(loadings[,lupec]) >= salvalue[3])
        
        if (lupeNF == 1)  Nsals_cols[3,lupec] <- length(getrownums)
        
        if (length(getrownums) == 1) Nsals_cols[3,lupec] <- 1
        
        if (length(getrownums) > 1 & lupeNF > 1) {
          
          dumred <- loadings[getrownums,-lupec, drop=FALSE]				
          
          Nsals_cols[3,lupec] <- length(which( apply(abs(dumred), 1, FUN = max) <= abs(max_cross)))
        }
        
      }
    }
    
    rownames(Nsals_cols) <- c(paste('N >= abs(', salvalue[1], ')', sep=''),
                              paste('N >= abs(', salvalue[2], ')', sep=''),
                              paste('N >= abs(', salvalue[3], ')', sep=''))
    colnames(Nsals_cols) <- colnames(loadings)
    
    meet1 <- sapply(Nsals_cols[1,], function(x) x >= numsals[1])     # FIXXXXXX >=?
    meet2 <- sapply(Nsals_cols[2,], function(x) x >= numsals[2])
    meet3 <- sapply(Nsals_cols[3,], function(x) x >= numsals[3])
     
    meets <- rbind(meet1, meet2, meet3)  # print(meets)
    
    # does each factor meet the criteria at least once?
    meetsF <- apply(meets, 2, function(x) any(x) ==TRUE) 	# print(meetsF)
    
    if (verbose & lupeNF <= 10) { 
      Nsals_cols <- Nsals_cols[1:length(salvalue), ,drop=FALSE]
      print(Nsals_cols); cat('\n')
    }
    
    if (NfactorsSALIENT == 0 & all(meetsF))  {
      NfactorsSALIENT <- ncol(loadings)
      loadings_final <- loadings
      #break
    }		
  }
  
  if (verbose) {
    cat('\nThe number of factors according to the salient loadings criterion = ', NfactorsSALIENT, '\n')
    
    cat('\n     Specifically, for the ', NfactorsSALIENT, '-factor model,', sep='')
    
    if (nrow(Nsals_cols) == 1)
      cat('\n     all of the factors have at least ', numsals[1], ' loadings that are abs(', salvalue[1], ') or higher.', sep='')
    if (nrow(Nsals_cols) > 1)
      cat('\n     all of the factors have at least ', numsals[1], ' loadings that are abs(', salvalue[1], ') or higher; plus', sep='')
    
    if (nrow(Nsals_cols) == 2)
      cat('\n     all of the factors have at least ', numsals[2], ' loadings that are abs(', salvalue[2], ') or higher.', sep='')
    if (nrow(Nsals_cols) > 2)
      cat('\n     all of the factors have at least ', numsals[2], ' loadings that are abs(', salvalue[2], ') or higher; plus', sep='')

    if (nrow(Nsals_cols) == 3)
      cat('\n     all of the factors have at least ', numsals[3], ' loadings that are abs(', salvalue[3], ') or higher.', sep='')

    cat('\n\nThe loading matrix:\n\n')
    print(round(loadings_final,2), print.gap=3)
  }
  
  salientOutput <- list(NfactorsSALIENT=NfactorsSALIENT, loadings_final=loadings_final)
  
  return(invisible(salientOutput))
}
