---
name: 'Nonempty locally relatively compact $T_0$ spaces have a closed point'
kind: implication
hypotheses: [locally-relatively-compact, t0, ~empty-space-property]
conclusion: has-closed-point
status: lean
lean: TopologyByExample.hasClosedPoint_of_locallyRelativelyCompact
cross_ids:
  pi-base: [T000641]
---
## Statement

Every nonempty [locally relatively compact](../properties/locally-relatively-compact.md) [$T_0$](../properties/t0.md) space has a [closed point](../properties/has-closed-point.md).

## Proof

Choose a point $x$ and a neighbourhood of $x$ with compact closure.
The closure of $\{x\}$ is a closed subset of that compact set and hence
compact. Inside it, every chain of nonempty closed subsets has nonempty
intersection by compactness, so there is a minimal nonempty closed subset
by Zorn's lemma. Two distinct points in that subset could be distinguished
by an open set, whose complement would cut out a smaller nonempty closed
subset. Thus the minimal set is a singleton, closed in the whole space. $\blacksquare$
