\name{omni}
\alias{omni}
\docType{data}
\title{All omnicol shades by name}
\description{A named list of 90 hex colours: nine shades of each of the ten
omnicol colours. Type \code{omni$} to pick one with autocomplete.}
\usage{omni}
\details{Names are a colour (red, orange, yellow, olive, green, pink, blue,
teal, purple, lavender) followed by a step from 10 (lightest) to 90 (darkest).
Step 50 is the original omnicol colour. Steps are relative to each colour, so
the same step is not equally light across colours.}
\examples{
omni$red80
barplot(c(3, 5), col = c(omni$blue30, omni$blue70))
}
\seealso{\code{\link{omnicol_show}}, \code{\link{omnicol_ramp}}}
\keyword{datasets}
