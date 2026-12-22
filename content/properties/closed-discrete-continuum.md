---
name: Has a closed discrete subset of cardinality $\mathfrak{c}$
aliases: []
role: secondary
cross_ids:
  pi-base: P000227
lean: "∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s"
lean_invariant: TopologyByExample.Homeomorph.exists_closed_discrete_continuum_le_iff
forms:
  noun: 'closed discrete subset of cardinality $\mathfrak{c}$'
  predicate: 'has a closed discrete subset of cardinality $\mathfrak{c}$'
  negation: 'has no closed discrete subset of cardinality $\mathfrak{c}$'
  plural: 'have a closed discrete subset of cardinality $\mathfrak{c}$'
  plural_negation: 'have no closed discrete subset of cardinality $\mathfrak{c}$'
---
## Definition

A subset $D$ of a space $X$ is *discrete* if it is discrete as a subspace: every point
$d \in D$ has a neighbourhood meeting $D$ only in $d$. A space $X$ **has a closed discrete
subset of cardinality $\mathfrak{c}$** if some closed discrete subset $D$ of $X$ has
cardinality at least $\mathfrak{c}$, the cardinality of the continuum.

Equivalently, some closed discrete subset has cardinality exactly $\mathfrak{c}$, since every
subset $E$ of a closed discrete set $D$ is again closed and discrete. It is discrete as a subset
of a discrete set. It is closed: a point $x \notin E$ either lies outside $D$, and then has the
neighbourhood $X \setminus D$, which misses $E$, or lies in $D$, and then has a neighbourhood
meeting $D$ only in $x$, which misses $E$.

## Motivation

Having a closed discrete subset of cardinality $\mathfrak{c}$ is a standard obstruction to normality in [separable](separable.md) spaces: by Jones's lemma, no separable [normal](normal.md) space can contain such a subset. Both the [Niemytzki plane](../spaces/niemytzki-plane/index.md) and the [Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md) have a closed discrete subset of cardinality $\mathfrak{c}$, which immediately proves that neither is normal.
