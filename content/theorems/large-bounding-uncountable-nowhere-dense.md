---
name: 'If $\mathfrak b>\aleph_1$, uncountable subsets of separable Hausdorff spaces contain uncountable nowhere dense sets'
kind: general
concerns:
  properties: [separable, t2]
axioms: [~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.thin
---
## Statement

Assume [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md).
Every uncountable subset $A$ of a
[separable](../properties/separable.md)
[Hausdorff](../properties/t2.md) space $X$ contains an uncountable
set [nowhere dense](../glossary/meagre-and-nowhere-dense.md) in $X$.

## Proof

Any countable dense set contains all isolated points of $X$.
Choose $\aleph_1$ nonisolated points of $X$ in $A$. Together they
form a [meagre set](small-bounding-separable-hausdorff-meagre.md)
since their cardinality is below $\mathfrak b$. Some term of a
countable nowhere dense cover contains uncountably many of them. $\blacksquare$
