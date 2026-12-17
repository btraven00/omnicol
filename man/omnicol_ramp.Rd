\name{omnicol_ramp}
\alias{omnicol_ramp}
\title{All shades of one colour}
\description{Returns the nine shades of one omnicol colour, light to dark.}
\usage{omnicol_ramp(colour)}
\arguments{\item{colour}{Colour name, such as \code{"red"}.}}
\value{A character vector of nine hex colours.}
\examples{
image(volcano, col = omnicol_ramp("blue"))
}
