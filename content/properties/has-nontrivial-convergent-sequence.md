---
name: Has a nontrivial convergent sequence
aliases: [Contains a nontrivial convergent sequence]
role: secondary
lean: TopologyByExample.HasNontrivialConvergentSequence X
lean_invariant: TopologyByExample.Homeomorph.hasNontrivialConvergentSequence_iff
forms:
  noun: a nontrivial convergent sequence
  predicate: has a nontrivial convergent sequence
  negation: has no nontrivial convergent sequence
  plural: have a nontrivial convergent sequence
  plural_negation: have no nontrivial convergent sequence
---
## Definition

A space $X$ **has a nontrivial convergent sequence** if there is an injective
sequence $(x_n)_{n \in \mathbb{N}}$ of points of $X$ converging to some point
$x \in X$.

## Motivation

This property tests whether sequences can see any limit behaviour in a space. It fails in every [finite](../theorems/finite-implies-not-has-nontrivial-convergent-sequence.md) space and in every [sequentially discrete](../theorems/sequentially-discrete-implies-not-has-nontrivial-convergent-sequence.md) one. Infinite compact Hausdorff spaces need not have it: the [Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md) does not, although every infinite [dyadic](../theorems/dyadic-infinite-implies-has-nontrivial-convergent-sequence.md) space does.
