---
name: Free fundamental groups of Artinian spaces of dimension at most one
kind: general
concerns:
  properties: [artinian, dim-at-most-one, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.ArtinianSpace.free_fundamentalGroup
---
## Statement

Let $X$ be [Artinian](../properties/artinian.md) and of
[covering dimension at most one](../properties/dim-at-most-one.md).
Then $\pi_1(X,x)$ is free for every $x\in X$.

## Proof

Take a [finite cover](artinian-dimension-one-ultraconnected-cover.md)
by nonempty ultraconnected open sets $U_i$ of multiplicity at most two.

The space is [Alexandrov](artinian-implies-alexandrov.md), as are
its subspaces. Thus each $U_i$ is
[weakly contractible](alexandrov-ultraconnected-nonempty-implies-weakly-contractible.md)
and hence [simply connected](weakly-contractible-implies-simply-connected.md).
The [cover theorem](order-two-simply-connected-cover-free-fundamental-groups.md)
now gives the result. $\blacksquare$
