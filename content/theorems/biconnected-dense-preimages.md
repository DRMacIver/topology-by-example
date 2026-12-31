---
name: 'Nonconstant continuous self-maps of hyperconnected biconnected T₁ spaces pull dense sets back to dense sets'
kind: general
concerns:
  properties: [hyperconnected, biconnected, t1]
status: lean
lean: TopologyByExample.CantorUltrafilter.pulls_dense
---
## Statement

Let $X$ be a [T₁](../properties/t1.md)
[hyperconnected](../properties/hyperconnected.md)
[biconnected](../properties/biconnected.md) space with at least two points. For each nonconstant
continuous $f:X\to X$, the inverse image of every dense set is dense.

## Proof

The connected image $f(X)$ has at least two points, so it has
[nonempty interior](biconnected-hyperconnected-interior.md).
It is therefore dense. Every dense set $D$ contains a
[nonempty open set](biconnected-dense-ultrafilter.md) $U$.
The inverse image $f^{-1}(U)$ is open and nonempty since $f(X)$
meets $U$. Hence $f^{-1}(D)$ is dense. $\blacksquare$
