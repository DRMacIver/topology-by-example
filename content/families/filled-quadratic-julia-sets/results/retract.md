---
name: 'Retractions of the plane'
status: lean
lean: TopologyByExample.exists_monotoneRetraction_filledJuliaSet_iff
order: 9
---
## Statement

There is a continuous retraction of the plane onto $K_c$ with connected
fibres if and only if $J_c$ is locally connected.

## Proof

A retraction takes a connected neighbourhood of $p\in K_c$ to a
connected neighbourhood in $K_c$, since the image contains the intersection
with $K_c$. Continuity gives arbitrarily small such neighbourhoods. Thus
$K_c$ and [its boundary](local-connectedness.md) are locally connected.

Conversely, local connectedness of $J_c$ excludes the
[Cantor case](../../quadratic-julia-sets/results/cantor.md). Then $K_c$
is a locally connected continuum with connected exterior. The exterior
Riemann map from $\{|w|>1\}$, normalised at infinity, extends continuously
to $|w|=1$ by the Carathéodory extension theorem. Fix $K_c$ and collapse
the image of each radial half-line to its landing point. The
[radial retraction argument](../../../spaces/mandelbrot-set/results/retraction.md)
applies unchanged. Bounded inverse coordinates at finite boundary points
give continuity, and each fibre is a union of landed rays and their common
endpoint, or a singleton. $\blacksquare$
