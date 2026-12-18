\name{z_R_packages_by_this_author}
\alias{z_R_packages_by_this_author}
\title{z_R_packages_by_this_author}
\description{This section simply provides descriptions of R packages created by
  the author. The packages were all designed to be easy to use,
  to generate relatively comprehensive output, and to have
  helpful documentation for non-experts.}
\details{
 \strong{Crosstabs.Loglinear}

 This package provides 'SPSS'- and 'SAS'-like output for cross tabulations of two
 categorical variables (CROSSTABS) and for hierarchical loglinear analyses of two or more
 categorical variables (LOGLINEAR).
 
 \href{https://CRAN.R-project.org/package=Crosstabs.Loglinear}{Click here for the Crosstabs.Loglinear manual} \cr


\strong{DFA.CANCOR}

 Provides SPSS- and SAS-like output for linear discriminant 
 function analysis (via the DFA function) and for canonical correlation analysis
 (via the CANCOR function), and for providing effect sizes and significance tests 
 for pairwise group comparisons (via the GROUP.DIFFS function). There are also 
 functions for assessing the assumptions of normality, linearity, and 
 homogeneity of variances and covariances.
	
 \href{https://CRAN.R-project.org/package=DFA.CANCOR}{Click here for the DFA.CANCOR manual} \cr
 
 
 \strong{LagSequential}

 This package provides functions for conducting lag sequential
 analyses of categorical data.The functions are R versions of the programs 
 provided by O'Connor (1999). The functions read a stream of codes, or a frequency
 transition matrix, and produce a variety of lag sequential statistics,
 including transitional frequencies, expected transitional frequencies,
 transitional probabilities, z values, adjusted residuals, Yule's Q
 values, likelihood ratio tests of stationarity across time and
 homogeneity across groups or segments, transformed kappas for
 unidirectional dependence, bidirectional dependence, parallel and
 nonparallel dominance, and significance levels based on both
 parametric and randomization tests.

 When data is a frequency transition matrix, the code value that
 preceded the first code in the sequence, and the code value that
 followed the final code value, are usually unknown/unavailable.
 This missing information may cause slight inaccuracies in some
 of the provided statistics, most likely only at the second decimal
 place. The inaccuracies will be negligible in longer data sequences.
	
 \href{https://CRAN.R-project.org/package=LagSequential}{Click here for the LagSequential manual} \cr


 \strong{NO.PING.PONG}

 This package contains two functions, NO.PING.PONG and PLOT_NO.PING.PONG, 
 for revealing what happens when effect size estimates from previous studies 
 are taken into account when evaluating each new dataset in a study sequence. 
 The analyses can be conducted for cumulative meta-analyses and for 
 Bayesian data analyses. The findings from these methods can be contrasted with
 those from null hypothesis statistical sigificance testing, which does
 not take previous findings into account.
	
 The package contains sample data for a wide selection 
 of research topics that can be used to illustrate why previous findings 
 should be taken into account when attempting to reach a conclusion about an 
 effect when evaluating a new dataset. Jointly considering previous findings 
 along with new data is more likely to result in correct conclusions than does 
 the traditional practice of not incorporating previous findings and which often
 results in a back and forth ping-pong of conclusions when evaluating
 a sequence of studies.
	
 \href{https://CRAN.R-project.org/package=NO.PING.PONG}{Click here for the NO.PING.PONG manual} \cr


 \strong{SIMPLE.REGRESSION}

 This package provides SPSS- and SAS-like output for least squares multiple regression,
 logistic regression, and count variable regressions. Detailed output is also provided for
 OLS moderated regression, interaction plots, and Johnson-Neyman
 regions of significance. The output includes standardized
 coefficients, partial and semi-partial correlations, collinearity diagnostics,
 plots of residuals, and detailed information about simple slopes for interactions. 
 The output for some functions includes Bayes Factors and, if requested,  
 regression coefficients from Bayesian Markov Chain Monte Carlo (MCMC) analyses.
 There are numerous options for model plots. \cr\cr
 The REGIONS_OF_SIGNIFICANCE function provides
 Johnson-Neyman regions of significance and plots of interactions for both lm
 and lme models (lme models are from the nlme package). \cr\cr
 There is also a function for partial and semipartial correlations and a  
 function for conducting Cohen's set correlation analyses.
	
 \href{https://CRAN.R-project.org/package=SIMPLE.REGRESSION}{Click here for the SIMPLE.REGRESSION manual} \cr
  
  
 \strong{WABA}

 Levels-of-analysis issues arise whenever individual-level data are collected from more than one
 person from the same dyad, family, classroom, work group, or other interaction unit. Interdepen-
 dence among cases from the same units also violates the independence-of-observations assumption
 that underlies many statistical tests. This package contains functions for addressing these issues
 via: (1) the within-and-between-analyses (WABA) framework described by Dansereau, Alutto, and
 Yammarino (1984), and (2) the dyad-level analyses described by Gonzalez and Griffin (1999) and
 Griffin and Gonzalez (1995). Descriptions of the procedures were provided by Yammarino and
 Markham (1992), Yammarino (1998), and by OConnor (2004).
	
 \href{https://github.com/bpoconnor/WABA}{Click here for the WABA manual} \cr
}
\references{
       {O'Connor, B. P. (2022). Crosstabs.Loglinear: Cross Tabulation and Loglinear Analyses of Categorical Data.
        R package, https://CRAN.R-project.org/package=Crosstabs.Loglinear}
\cr\cr {O'Connor, B. P. (2026). DFA.CANCOR: Linear Discriminant Function and Canonical Correlation Analysis.
        R package, https://CRAN.R-project.org/package=DFA.CANCOR}
\cr\cr {O'Connor, B. P. (2026). EFA.dimensions: Exploratory Factor Analysis Functions for Assessing Dimensionality.
        R package, https://CRAN.R-project.org/package=EFA.dimensions}
\cr\cr {O'Connor, B. P. (2019). LagSequential: Lag-Sequential Categorical Data Analysis.
        R package, https://CRAN.R-project.org/package=LagSequential}
\cr\cr {O'Connor, B. P. (2026). NO.PING.PONG: Incorporating Previous Findings When Evaluating New Data.
        R package, https://CRAN.R-project.org/package=NO.PING.PONG}
\cr\cr {O'Connor, B. P. (2026). SIMPLE.REGRESSION: OLS, Moderated, Logistic, and Count Regressions Made Simple.
        R package, https://CRAN.R-project.org/package=SIMPLE.REGRESSION}
\cr\cr {O'Connor, B. P. (2019). WABA: Within-and-Between-Analysis for Groups and Dyads.
        R package, https://github.com/bpoconnor/WABA}
}
