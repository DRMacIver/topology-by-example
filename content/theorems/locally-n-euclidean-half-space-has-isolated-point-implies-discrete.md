---
name: 'An isolated point determines the common dimension'
kind: implication
hypotheses: [locally-n-euclidean-half-space, has-isolated-point]
conclusion: discrete
status: lean
lean: TopologyByExample.LocalModels.Fixed.discrete_of_isolated
cross_ids:
  pi-base: [T000438]
---
## Statement

If a space is locally an $n$-dimensional Euclidean half-space and has an isolated point, then it is discrete.

## Proof

A chart at the isolated point gives an open singleton in the model. In positive
dimension projection onto the last factor would then give an open singleton
in the connected, nontrivial Hausdorff space $[0,\infty)$. Thus $n=0$,
and every point has an open singleton neighbourhood.
$\blacksquare$
