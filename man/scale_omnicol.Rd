\name{scale_fill_omnicol}
\alias{scale_fill_omnicol}
\alias{scale_colour_omnicol}
\alias{scale_color_omnicol}
\title{omnicol scales for ggplot2}
\description{Colour up to ten groups with the original omnicol colours.}
\usage{
scale_fill_omnicol(...)

scale_colour_omnicol(...)

scale_color_omnicol(...)
}
\arguments{\item{...}{Passed to \code{\link[ggplot2]{scale_fill_manual}} or
\code{\link[ggplot2]{scale_colour_manual}}, such as \code{name} or
\code{labels}.}}
\value{A ggplot2 scale.}
\details{The colours are used in a different order from \code{\link{omnicol}},
chosen to keep small numbers of groups distinct, including for colour-blind
readers. With eight or more groups some pairs become hard to tell apart, so add
labels or shapes. For continuous values use \code{\link{omnicol_ramp}}.}
\examples{
if (requireNamespace("ggplot2", quietly = TRUE)) {
  ggplot2::ggplot(iris, ggplot2::aes(Sepal.Length, Sepal.Width, colour = Species)) +
    ggplot2::geom_point() +
    scale_colour_omnicol()
}
}
