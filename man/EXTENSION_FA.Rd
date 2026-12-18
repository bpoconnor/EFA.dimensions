\name{EXTENSION_FA}
\alias{EXTENSION_FA}
\title{Extension factor analysis}
\description{Extension factor analysis, which provides correlations between  
	         nonfactored items and the factors that exist in a set of core items. 
	         The extension item correlations are then used to decide which factor, 
	         if any, a prospective item belongs to.}
\usage{
EXTENSION_FA(data, 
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
             factormodel, rotate)
}
\arguments{
  \item{data}{
  \code{}An all-numeric dataframe where the rows are cases & the columns are 
  the variables, or a correlation matrix with ones on the diagonal. The function 
  internally determines whether the data are a correlation matrix.}

  \item{core_names}{
  \code{}(optional) The names of the core variables in data. If not provided, then
         Ncore must be provided.}

  \item{ext_names}{
  \code{}(optional) The names of the extension variables in data. If not provided, 
         and if Next = 0 or Next = NULL, then the analyses will proceed without 
         extension variables.}

  \item{Ncore}{
  \code{}(optional) If core_names = NULL, then Ncore is an integer indicating 
         the number of core variables. The analyses will be run using the 
         data that appear in the first Ncore columns as the core variables, 
         i.e., in column #1 to column #Ncore of the data matrix.}

  \item{Next}{
  \code{}(optional) When Ncore is provided, then Next is an integer indicting 
         the number of extension variables, if any, that appear in data after
         the core variables. In other words, the extension variables are the Next
         columns in data after the Ncore variables (#Ncore+1 to the last column 
         in data). Enter zero or NULL if there are no extension variables.}

  \item{Ncases}{
  \code{}The number of cases. Required only if data is a correlation matrix.}

  \item{corkind}{
  \code{}The kind of correlation matrix to be used. The options are 'pearson', 
         'kendall', 'spearman', 'gamma', and 'polychoric'.}

  \item{higherorder}{
  \code{}Should a higher-order factor analysis be conducted? The options are TRUE or FALSE.}

  \item{roottest}{
  \code{}The method for determining the number of factors. The options are:
         'Nsalient' for number of salient loadings (see salvalue & numsals below);
         'parallel' for parallel analysis (see Ndatasets & percentile below);
         'MAP' for Velicer's minimum average partial test;
         'SEscree' for the standard error scree test;
         'nevals>1' for the number of eigenvalues > 1; and
         'user' for a user-specified number of factors (see Nfactors & NfactorsHO below).}

  \item{Nfactors}{
  \code{}An integer indicating the user-determined number of factors
         (required only if roottest = 'user').}

  \item{NfactorsHO}{
  \code{}An integer indicating the user-determined number of higher order factors
         (required only if roottest = 'user' and higherorder = TRUE).}

  \item{extraction}{
  \code{}The factor extraction method for the analysis. 
  The options are 'paf' (the default), 'alpha', 'fullinfo', 'gls', 'image', 'minres',  
    'ml', 'ols', 'uls', and 'wls'. }

  \item{rotation}{
  \code{}The factor rotation method for the analysis.
  \cr\cr The orthogonal rotation options are: 
  'varimax' (the default), 'bentlerT', 'entropy', 
  'equamax', 'geominT', 'quartimax', and 'none'.
  \cr\cr The oblique rotation options are: 'promax' (the default), 'bentlerQ', 
  'geominQ', 'oblimin', 'oblimax', 'quartimin', 
  'simplimax', and 'none'.}

  \item{Ndatasets}{
  \code{}An integer indicating the # of random data sets for parallel analyses 
         (required only if roottest = 'parallel').}

  \item{percentile}{
  \code{}An integer indicating the percentile from the distribution of parallel 
         analysis random eigenvalues to be used in determining the # of 
         factors (required only if roottest = 'parallel'). Suggested value: 95}

  \item{salvalue}{
  \code{}The minimum value for a loading to be considered salient (required only if
  	     roottest = 'Nsalient'). Suggested value: .40}

  \item{numsals}{
  \code{}The number of salient loadings required for the existence of a factor
         i.e., the number of loadings > or = to salvalue (see above) for the function
         to identify a factor. Required only if roottest = 'Nsalient'. Gorsuch
         (1995a, p. 545) suggests: 3}

  \item{iterpaf}{
  \code{}The maximum # of iterations for a principal axis / common factor analysis
         (when extraction = 'paf'). Suggested value: 100}

  \item{ppower}{ 
  \code{}The power value to be used in a promax rotation (required only if
         rotation = 'promax'). Suggested value: 3}
                  
  \item{verbose}{
  \code{}Should detailed results be displayed in console? TRUE (default) or FALSE}
  
  \item{factormodel}{ 
  \code{}(Deprecated.) Use 'extraction' instead.}
  
  \item{rotate}{ 
  \code{}(Deprecated.) Use 'rotation' instead.}
}
\details{
"It may not be desirable to (include) all the variables of interest in a
factor analysis. All of the variables included in an analysis
influence the final rotation. It may be more desirable to allow
the rotated position of the factors to be established by a subset of
the variables. Then the solution can be extended to the variables not
initially included." (Gorsuch, 2015, p. 250-251).

"Several situations can arise where
extension analysis is particularly appropriate. First, the original
variable set may contain linear dependences that cannot be included in
the analysis itself. For
example, the relationship of individual items to the factors that are
partially defined by the total score from those items may be of some
interest. Because the linearly dependent variables are often of great
theoretical interest, it may be important to know how they correlate
with the factors" (Gorsuch, 2015, p. 250-251).

"Second, extension analysis may be needed to test a
hypothesis regarding the nature of a particular factor. A
well-replicated factor may be hypothesized to be that which is
measured by variable Z. To include variable Z in an exploratory
factor analysis would usually allow it to help define the factor.
Because this includes the possibility of capitalizing on chance, it
would be better to determine variable Z's relationship to the factor
when the factor is based solely on the other variables. Then 
variable Z is correlated independently with the factor" (Gorsuch, 2015, p. 250-251).

Traditional scale development statistics can produce results that are baffling or 
misunderstood by many users, which can lead to inappropriate substantive 
interpretations and item selection decisions. High internal consistencies do 
not indicate unidimensionality; item-total correlations are inflated 
because each item is correlated with its own error as well as the common 
variance among items; and the default number-of-eigenvalues-greater-than-one rule, 
followed by principal components analysis and varimax rotation, produces 
inflated loadings and the possible appearance of numerous uncorrelated 
factors for items that measure the same construct (Gorsuch, 1997a, 1997b). 
Concerned investigators may then neglect the higher order general factor in 
their data as they use misleading statistical output to trim items and 
fashion unidimensional scales.

These problems can be circumvented in exploratory factor analysis by 
using more appropriate factor analytic procedures and by using extension 
analysis as the basis for adding items to scales. Extension analysis provides 
correlations between nonfactored items and the factors that exist in 
a set of core items. The extension item correlations are then used to decide 
which factor, if any, a prospective item belongs to. The decisions are 
unbiased because factors are defined without being influenced by the 
extension items. One can also examine correlations between extension items 
and any higher order factor(s) in the core items. The end result is a 
comprehensive, undisturbed, and informative picture of the correlational 
structure that exists in a set of core items and of the 
potential contribution and location of additional items to the structure.
}
\value{A list with the following elements:
\item{fits1}{eigenvalues & fit coefficients for the first set of core variables}
\item{rff}{factor intercorrelations}
\item{corelding}{core variable loadings on the factors}
\item{extcorrel}{extension variable correlations with the factors}
\item{fits2}{eigenvalues & fit coefficients for the higher order factor analysis}
\item{rfflding}{factor intercorrelations from the first factor analysis and
	  the loadings on the higher order factor(s)}
\item{ldingsef}{variable loadings on the lower order factors and
	  their correlations with the higher order factor(s)}
\item{extsef}{extension variable correlations with the lower order factor(s) and 
	  their correlations with the higher order factor(s)}
}
\references{
       {Dwyer, P. S. (1937) The determination of the factor loadings of a given test 
	from the known factor loadings of other tests. \emph{Psychometrika, 3,} 173-178.}
\cr\cr {Gorsuch, R. L. (1997a). Exploratory factor analysis: Its role in item analysis. 
       	\emph{Journal of Personality Assessment, 68,} 532-560.}
\cr\cr {Gorsuch, R. L. (1997b). New procedure for extension analysis in exploratory factor 
	analysis. \emph{Educational and Psychological Measurement, 57,} 725-740.}
\cr\cr{Gorsuch, R. L. (2015). \emph{Factor analysis}. Routledge/Taylor & Francis Group.}
\cr\cr {Horn, J. L. (1973) On extension analysis and its relation to correlations between 
	variables and factor scores. \emph{Multivariate Behavioral Research, 8(4),} 477-489.}
\cr\cr {O'Connor, B. P. (2001). EXTENSION: SAS, SPSS, and MATLAB programs for extension 
	analysis. \emph{Applied Psychological Measurement, 25,} p. 88.}
}
\author{Brian P. O'Connor }
\examples{
\donttest{
EXTENSION_FA(data_RSE, Ncore=7, Next=3, higherorder=TRUE, 
             roottest='MAP',  
             corkind='pearson', 
             extraction='paf', rotation='promax', 
             Nfactors=2, NfactorsHO=1, 
             Ndatasets=100, percentile=95, 
             salvalue=.40, numsals=3, 
             iterpaf=200, 
             ppower=4, 
             verbose=TRUE)

EXTENSION_FA(data_Field, 
             core_names = c('Q01', 'Q02', 'Q03', 'Q04', 'Q05', 'Q06', 'Q07', 'Q08', 
                            'Q09', 'Q10', 'Q12', 'Q14', 'Q15', 'Q16', 
                            'Q17', 'Q18', 'Q19', 'Q20', 'Q22'),
             ext_names = c('Q11', 'Q13', 'Q21', 'Q23'),
             Ncore=NULL, Next=NULL, higherorder=TRUE, 
             roottest='user',  
             corkind='pearson', 
             extraction='paf', rotation='promax', 
             Nfactors=4, NfactorsHO=1, 
             Ndatasets=100, percentile=95, 
             salvalue=.40, numsals=3, 
             iterpaf=200, 
             ppower=4, 
             verbose=TRUE)       
             
# data from Gorsuch, 1997, p 731   
data_Gorsuch_1997 <- '
 1.00  .67  .43  .11 -.07 -.17 1.00 -.17  .84 -.15
  .67 1.00  .49  .12 -.05 -.14  .67 -.14  .87 -.13
  .43  .49 1.00  .03 -.14 -.10  .43 -.10  .77 -.12
  .11  .12  .03 1.00 -.41 -.48  .11 -.48  .10 -.80
 -.07 -.05 -.14 -.41 1.00  .40 -.07  .40 -.10  .77
 -.17 -.14 -.10 -.48 .40  1.00 -.17 1.00 -.16  .80
 1.00  .67  .43  .11 -.07 -.17 1.00 -.17  .84 -.15
 -.17 -.14 -.10 -.48 .40  1.00 -.17 1.00 -.17  .80
  .84  .87  .77  .10 -.10 -.16  .84 -.17 1.00 -.16
 -.15 -.13 -.12 -.80 .77   .80 -.15  .80 -.16 1.00'

noms=c("Information","Verbal_Ability",
        "Verbal_Analogies","Ego_strength",
        "Guilt_proneness","Tension",
        "Information_2","Tension2",
        'vars123', 'vars456')

data_Gorsuch_1997 <- data.matrix(read.table(text=data_Gorsuch_1997, 
                                 col.names=noms, row.names=noms))

EXTENSION_FA(data_Gorsuch_1997, 
             core_names = NULL,
             ext_names = NULL,
             Ncore=6, Next=4, 
             Ncases = 200,
             higherorder=FALSE, 
             roottest='user',  
             corkind='pearson', 
             extraction='paf', rotation='varimax', 
             Nfactors=2, NfactorsHO=1, 
             Ndatasets=100, percentile=95, 
             salvalue=.40, numsals=3, 
             iterpaf=200, 
             ppower=4, 
             verbose=TRUE)             
             
             
}
}
