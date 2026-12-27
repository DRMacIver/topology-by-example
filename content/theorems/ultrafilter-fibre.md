---
name: Replacing an ultrafilter limit by a space
kind: general
concerns:
  properties: [extremally-disconnected, discrete]
status: lean
lean: TopologyByExample.UltrafilterFibre.instExtremallyDisconnected
---
## Statement

Let $p$ be an ultrafilter on $\mathbb N$ and $X$ any space.
Write $E_p(X)$ for the set $X\sqcup\mathbb N$ with the following
topology. The trace of an open set on $X$ must be open, and if
this trace is nonempty its trace on $\mathbb N$ must belong to $p$.
Then $E_p(X)$ is [extremally disconnected](../properties/extremally-disconnected.md).

## Proof

Call members of $p$ large and all other sets small. Finite
intersections of large sets are large and any superset of a large
set is large. This gives the topology axioms. All natural numbers
are isolated, and $X$ is a closed subspace with its original topology,
since adjoining $\mathbb N$ to any open set of $X$ gives an open set.

Let $U$ be open. If its trace $A$ on $\mathbb N$ is small, then
$U=A$ and the complement is open because $\mathbb N\setminus A$
is large. Otherwise every neighbourhood of any point in $X$ meets
$A$, since two large sets intersect. The closure of $U$ is then
$X\cup A$, which is open. $\blacksquare$

## Examples

For a free ultrafilter and a Hausdorff fibre the space is
[sober](ultrafilter-fibre-sober.md). Its
[positive homotopy groups at fibre points](ultrafilter-fibre-homotopy.md)
and [positive singular homology](ultrafilter-fibre-homology.md)
are those of $X$, although for nontrivial Hausdorff $X$ the fibre
[is not a retract](ultrafilter-fibre-retraction.md).
