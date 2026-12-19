---
name: Small based loops and torsion in locally path connected spaces of dimension at most one
kind: general
concerns:
  properties: [dim-at-most-one, locally-path-connected, semilocally-simply-connected, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_dimOne
---
## Statement

Let $X$ be [locally path connected](../properties/locally-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md).
If it has [dimension at most one](../properties/dim-at-most-one.md)
and every singular simplex in $X$ has image with compact closure,
then $X$ has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

At $x$ take an open path connected neighbourhood in which loops
based at $x$ contract in $X$. Any loop in it can be conjugated by
a path from $x$ to its basepoint, so it too contracts in $X$.
Consequently any two paths in the neighbourhood with the same
endpoints are homotopic in $X$ relative to their endpoints.
Apply the [path criterion](dimension-one-refined-path-torsion.md). $\blacksquare$
