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

Nontrivial convergent sequences test whether the topology of a space can be detected by ordinary sequences. Every infinite [first-countable](first-countable.md), [sequentially compact](sequentially-compact.md) space contains one, whereas some infinite [compact](compact.md) [$T_2$](t2.md) spaces, such as the Stone–Čech compactification of $\mathbb{N}$, have no nontrivial convergent sequence at all. The property is therefore useful for distinguishing [sequential](sequential.md) or [first-countable](first-countable.md) spaces from more general compact or [countably compact](countably-compact.md) spaces.
