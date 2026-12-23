---
name: Countable sets are closed
aliases: [countable sets are discrete]
role: secondary
cross_ids:
  pi-base: P000168
lean: TopologyByExample.CountableSetsClosed X
lean_invariant: TopologyByExample.Homeomorph.countableSetsClosed_iff
forms:
  noun: closed countable sets
  predicate: has all countable subsets closed
  negation: has a nonclosed countable subset
  plural: have all countable subsets closed
  plural_negation: have a nonclosed countable subset
---
## Definition

A space $X$ has **all countable sets closed** if each
[countable](countable.md) subset is closed in $X$.

Equivalently, every countable subspace is [discrete](discrete.md).
Indeed, if countable sets are closed, then every subset of a countable
subspace is closed in it. Conversely, if every countable subspace is
discrete, then for any countable $A$ and any $x \notin A$ there is an
open set isolating $x$ in $A \cup \{x\}$. It misses $A$, so $A$ is closed.

## Motivation

Requiring every countable subset to be closed rules out non-trivial convergent sequences and forces every countable subspace to be [discrete](discrete.md). It holds automatically in [discrete](discrete.md) spaces and in T₁ [$P$-spaces](p-space.md), as well as in the cocountable topology on an uncountable set. The property is a clean way to separate sequential or countable-approximation behaviour from general topological convergence.
