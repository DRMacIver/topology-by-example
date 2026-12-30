---
name: 'An uncountable nowhere dense subset in a separable Hausdorff space'
kind: general
concerns:
  properties: [separable, t2]
axioms: [~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.thin
---
## Statement

If $\mathfrak b>\aleph_1$, every uncountable subset $A$ of a
separable Hausdorff space $X$ contains an uncountable subset
nowhere dense in $X$.

## Proof

Any countable dense set contains all isolated points of $X$.
Choose $\aleph_1$ nonisolated points of $X$ in $A$. Together they
form a [meagre set](small-bounding-separable-hausdorff-meagre.md)
since their cardinality is below $\mathfrak b$. Some term of a
countable nowhere dense cover contains uncountably many of them. $\blacksquare$
