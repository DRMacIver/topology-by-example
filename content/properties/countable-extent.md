---
name: Countable extent
aliases: [ℵ₁-compact]
role: secondary
cross_ids:
  steen-seebach: aleph-1-compact
  pi-base: P000198
lean: "∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)"
lean_invariant: TopologyByExample.Homeomorph.countableExtent_iff
forms:
  noun: countable extent
  predicate: has countable extent
  negation: does not have countable extent
  plural: have countable extent
  plural_negation: do not have countable extent
---
## Definition

A space $X$ has **countable extent** if every uncountable subset of $X$ has an
accumulation point: a point $x$ every neighbourhood of which contains a point
of the subset other than $x$.

Equivalently, every closed discrete subset of $X$ is countable, because a
subset $D \subseteq X$ has no accumulation point exactly when it is closed and
discrete.

- If $D$ has no accumulation point, then each $x \notin D$ has a neighbourhood
  missing $D$, so $D$ is closed, and each $x \in D$ has a neighbourhood meeting
  $D$ only in $x$, so $D$ is discrete.
- If $D$ is closed and discrete, then a point outside $D$ has the neighbourhood
  $X \setminus D$ and a point $x \in D$ has a neighbourhood meeting $D$ only in
  $x$, so $D$ has no accumulation point.

Hence the uncountable subsets without accumulation points are exactly the
uncountable closed discrete subsets.

## Motivation

Countable extent says that a space has no uncountable closed discrete subset. It is a common weakening of the [Lindelöf](../theorems/lindelof-implies-countable-extent.md) property and of [limit point compactness](../theorems/limit-point-compact-implies-countable-extent.md), and hence of countable compactness. It is unrelated to separability: the [Niemytzki plane](../spaces/niemytzki-plane/index.md) is separable but does not have countable extent, while the [ordinal space $\omega_1$](../spaces/omega-one/index.md) has countable extent and is not separable. For [metrizable](metrizable.md) spaces countable extent is equivalent to being Lindelöf.
