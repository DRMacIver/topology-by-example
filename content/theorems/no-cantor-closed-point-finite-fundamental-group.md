---
name: 'Finite fundamental groups from closed specialisations in the absence of Cantor copies'
kind: implication
hypotheses: [countable-closed-point-separation, compact-point-closures, '~contains-cantor-set']
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.finite
---
## Statement

Let $X$ have [compact point closures](../properties/compact-point-closures.md)
and [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).
Suppose $X$ contains no [copy of the Cantor set](../properties/contains-cantor-set.md).
Then $X$ has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

[Each path component has a focal point](no-cantor-closed-point-components.md), so its identity
map is [homotopic to a constant](pointwise-specialisation-homotopy.md).
Each loop lies in such a contractible component, where its class is
trivial. Its class in $X$ is therefore trivial as well. $\blacksquare$
