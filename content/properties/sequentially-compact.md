---
name: Sequentially compact
aliases: []
cross_ids:
  steen-seebach: sequentially-compact
  pi-base: P000020
  mathlib: SeqCompactSpace
lean: SeqCompactSpace X
lean_invariant: TopologyByExample.Homeomorph.seqCompactSpace_iff
forms:
  adjective: sequentially compact
  predicate: is sequentially compact
  negation: is not sequentially compact
  plural: are sequentially compact
  plural_negation: are not sequentially compact
---
## Definition

A space $X$ is **sequentially compact** if every sequence in $X$ has a
convergent subsequence: for every sequence $(x_n)$ there are indices
$n_0 < n_1 < n_2 < \cdots$ and a point $y \in X$ such that $x_{n_k} \to y$ as
$k \to \infty$. In particular the empty space is sequentially compact.

## Motivation

In a sequentially compact space every sequence has a convergent subsequence. For [metrizable](../theorems/metrizable-sequentially-compact-implies-compact.md) spaces this gives compactness, but in general the two properties are unrelated: the [ordinal space $\omega_1$](../spaces/omega-one/index.md) is sequentially compact but not compact, and the [Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md) is compact but not sequentially compact. Both properties imply [countable compactness](../theorems/sequentially-compact-implies-countably-compact.md). Every [compact](compact.md) first countable space is sequentially compact.
