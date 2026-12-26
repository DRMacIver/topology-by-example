---
name: 'Extent bounds $\pi$-weight in $T_{1/2}$ spaces with a σ-locally finite $\pi$-base'
kind: general
concerns:
  properties: [t-half, sigma-locally-finite-pi-base, countable-extent, countable-pi-weight]
status: lean
lean: TopologyByExample.Cardinals.piWeight_le_extent_of_sigmaLocallyFinitePiBase
---
## Statement

If $X$ is a [$T_{1/2}$ space](../properties/t-half.md) with a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md),
then its $\pi$-weight is at most its extent, the least infinite cardinal
bounding the sizes of closed discrete subspaces.

## Proof

Every singleton closure contains a closed point. Indeed, if the
singleton is not closed, any other point of its closure cannot be
isolated and so is closed by the $T_{1/2}$ axiom.

In one locally finite family choose a closed point in the closure
of each member. The family of chosen singletons is locally finite
since any open set meeting the closure of a set meets the set.
The union of the singletons is closed and discrete, as the union
of any subfamily of a locally finite family of closed sets is
closed. Each point appears only finitely often by local finiteness.
Thus the extent bounds the size of each family and hence also
the size of their countable union. $\blacksquare$
