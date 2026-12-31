---
name: 'Sequentiality of compactly generated $\sigma$-discrete spaces'
kind: implication
hypotheses: [k2-space, sigma-discrete]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_sigmaDiscrete
---
## Statement

Every [compactly generated](../properties/k2-space.md)
[$\sigma$-discrete space](../properties/sigma-discrete.md) is
[sequential](../properties/sequential.md).

## Proof

Suppose $A$ is sequentially closed but not closed.
It has [compact traces](compact-clusters-intersection.md)
and [countably compact inverse images](compact-clusters-preimage.md)
under compact Hausdorff tests. Thus $A$ contains a nonempty compact
subspace $H$ in which every countable family of nonempty relatively
open sets has
[uncountable intersection](compact-obstruction-uncountable-intersections.md).

Write $X=\bigcup_n E_n$ with each $E_n$ discrete. If $E_n$ meets $H$,
choose an open set $U_n$ isolating a point of $H\cap E_n$ in $E_n$.
Otherwise put $U_n=X$. The intersection of the $U_n$ meets $H$ in
at most one point of each $E_n$, a contradiction. $\blacksquare$
