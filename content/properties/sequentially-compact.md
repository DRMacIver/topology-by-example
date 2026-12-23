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

Sequential compactness is the Bolzano–Weierstrass form of compactness, central to metric space analysis where it coincides with [compactness](compact.md) and [countable compactness](countably-compact.md). In general topological spaces, however, sequential compactness and compactness are independent: the first uncountable ordinal $[0, \omega_1)$ is sequentially compact without being compact, whereas uncountable products such as $[0, 1]^{\mathbb{R}}$ are compact without being sequentially compact. Every sequentially compact space is countably compact, and the converse holds in [first countable](first-countable.md) spaces.
