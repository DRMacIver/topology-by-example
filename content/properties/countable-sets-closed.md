---
name: Countable sets are closed
aliases: [countable sets are discrete, weak P-space]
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

When every countable set is closed, every countable subspace is discrete. A sequence can then converge only if it is eventually constant, so the space is [sequentially discrete](../theorems/countable-sets-closed-implies-sequentially-discrete.md), and it is also [anticompact](../theorems/countable-sets-closed-implies-anticompact.md). This holds in every [T₁ $P$-space](../theorems/t1-p-space-implies-countable-sets-closed.md) and for the [cocountable topology on the reals](../spaces/cocountable-reals/index.md). A [separable space with this property is countable](../theorems/separable-countable-sets-closed-implies-countable.md), and hence discrete.
