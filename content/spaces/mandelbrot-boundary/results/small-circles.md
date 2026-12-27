---
name: 'Embedded circles in every neighbourhood'
status: lean
lean: TopologyByExample.MandelbrotBoundary.small_circles
order: 26
---
## Statement

Each relative neighbourhood of each point of $B$ contains an embedded
circle.

## Proof

Take a plane neighbourhood whose intersection with $B$ is contained
in the given neighbourhood. It contains the closure of an
[interior component](small-domains.md). The boundary of that component
is a [Jordan curve](../../mandelbrot-interior/results/jordan.md).
It lies in $B$ since each component of the interior of $M$ is relatively
clopen in the interior. $\blacksquare$
