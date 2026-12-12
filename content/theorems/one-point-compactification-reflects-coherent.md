---
name: A coherent one-point compactification has a coherent base space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.coherent, arg1.coherent]
status: lean
lean: TopologyByExample.coherentSpace_of_onePoint
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [coherent](../properties/coherent.md), then $X$ is coherent.

## Proof

The subspace $X$ is open in $X^*$. Thus a saturated subset of $X$,
being an intersection of open subsets of $X$, is also saturated in
$X^*$. For the empty intersection one can include $X$ itself among
the open sets. Compactness of subsets of $X$ is the same in either
space. Hence two compact saturated subsets of $X$ have compact
intersection by coherence of $X^*$. $\blacksquare$
