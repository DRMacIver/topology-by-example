---
name: Uncountable sum of bridged real lines
aliases: []
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.BridgedRealLines.UncountableSumBridgedRealLines.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.BridgedRealLines.UncountableSumBridgedRealLines.nontrivial
lean:
  type: TopologyByExample.BridgedRealLines.UncountableSumBridgedRealLines.Space
  module: TopologyByExample.Spaces.BridgedRealLines
forms:
  subject: the uncountable sum of bridged real lines
---
## Definition

Take $\omega_1$ disjoint copies of the real line and, on each copy $i < \omega_1$, adjoin a bridge point with left endpoint $(i, q_1)$ and right endpoint $(i, q_2)$ for each ordered pair of distinct rationals $(q_1, q_2)$. Open sets are open on each real line and contain an open interval $(q_1 - \varepsilon, q_1)$ to the left of $(i, q_1)$ and an open interval $(q_2, q_2 + \varepsilon)$ to the right of $(i, q_2)$ (for some $\varepsilon > 0$) at every included bridge point.

## Description

This is a [locally 1-Euclidean](locally-one-euclidean.md), [$T_1$](t1.md), [non-Hausdorff](t2.md), [strongly zero-dimensional](strongly-zero-dimensional.md), [meta-Lindelöf](meta-lindelof.md) space that is not [separable](separable.md).
