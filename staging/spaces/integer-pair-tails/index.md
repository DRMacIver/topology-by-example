---
name: Integer pair sequences with a tail condition
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PairTails"
  module: TopologyByExample.Spaces.PairTails
forms:
  subject: the space of integer pair sequences with a tail condition
---
## Definition

Let $S=(\mathbb Z\times\mathbb Z)^{\mathbb N}$ be the space of sequences of pairs of integers with the product topology
of discrete factors. It is a separable completely metrizable space. Write $x_n=(x_n',x_n'')$ for the terms of $x\in S$. Let
$$
P=\{x\in S:x_n'\ne0\text{ for infinitely many }n\},\qquad
Q=\{x\in S:x_n''=0\text{ for all but finitely many }n\},
$$
and let $X=P\cup Q$ with the subspace topology. The sets of all $y\in X$ that agree with $x$ in the first
$k$ places, $k\in\mathbb N$, form a base of neighbourhoods of $x$ in $X$.

If two sequences differ in only finitely many places, then $X$ contains both or neither.

## Description

The space is [metrizable](metrizable.md) and [zero-dimensional](zero-dimensional.md). It is
[strongly 2-homogeneous](strongly-2-homogeneous.md), yet
[no group structure is compatible with its topology](admits-topological-group-structure.md).

Two subsets of very different kinds are responsible for this: $P$ is a dense completely metrizable subspace, while the
sequences in $X$ with vanishing first coordinates form a countable closed subspace without isolated points. The same two
sets show that the space is [not countable dense homogeneous](countable-dense-homogeneous.md).
