---
name: Extremal disconnectedness and the principal heights
order: 11
status: lean
lean: TopologyByExample.LevelRefinement.Beta.extremal_iff
---
## Statement

The refinement $X_h$ is extremally disconnected if and only if the
heights of the principal ultrafilters are bounded.

## Proof

*Bounded principal heights imply extremal disconnectedness.*
The [principal points are dense](dense-principals.md). Hence every open
set has the same closure as its principal points. The
[closure of those points is unchanged](bounded-closure.md) from the
ordinary topology, where it is open by
[extremal disconnectedness of $\beta\mathbb N$](../../../spaces/stone-cech-naturals/extremally-disconnected.md).

*Unbounded principal heights preclude extremal disconnectedness.*
In this case $X_h$ contains an [open copy](distinct-copy.md) of a
refinement with distinct principal heights. Extremal disconnectedness
passes to open subspaces, since in an open subspace the closure of an
open set is the trace of the ambient closure. It would pass first to
that copy and then to its [open remainder](open-remainder.md).

There, ordinary open sets have
[unchanged closures](closure-remainder.md), by taking the deleted
set empty. In the ordinary remainder there are disjoint open sets
with intersecting closures, since the remainder is
[not extremally disconnected](../../../spaces/stone-cech-remainder/extremally-disconnected.md).
Indeed one can take an open set with nonopen closure and the complement
of its closure. Their closures still meet in the refined remainder.
This is impossible in an extremally disconnected space, where the
closure of the first open set is clopen and misses the second.
$\blacksquare$
