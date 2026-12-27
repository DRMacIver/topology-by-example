---
name: 'Clopen Cantor neighbourhoods at exterior points'
status: lean
lean: TopologyByExample.exists_isClopen_cantor_of_subset_quadraticSectionLocus
order: 5
---
## Statement

In $M_z$ and in $\partial M_z$, every point outside $M$ has a basis
of clopen neighbourhoods homeomorphic to the Cantor set.

## Proof

[Comparison with the critical mark](comparison.md) gives an exterior
point of $\partial M_z$ whenever $z\ne0$. The [local motion argument](exterior.md)
gives a totally disconnected open patch at every exterior point.
Inside it take arbitrarily small compact open neighbourhoods.
They are clopen in the ambient subspace and have no isolated points,
by [perfectness of the boundary](../../marked-mandelbrot-boundaries/values/has-isolated-point.md)
and of the [whole set](../values/has-isolated-point.md). They are
zero-dimensional by compactness and total disconnectedness, so apply
[Brouwer's theorem](../../../theorems/brouwer-cantor-characterisation.md). $\blacksquare$
