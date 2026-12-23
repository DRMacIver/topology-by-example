---
name: Cardinality below every measurable cardinal
role: secondary
counted: false
cross_ids:
  pi-base: P000164
lean: TopologyByExample.BelowMeasurable X
lean_invariant: TopologyByExample.BelowMeasurable.congr
forms:
  noun: cardinality below every measurable cardinal
  predicate: has cardinality below every measurable cardinal
  negation: has cardinality at least some measurable cardinal
  plural: have cardinality below every measurable cardinal
  plural_negation: have cardinality at least some measurable cardinal
---
## Definition

A space $X$ has **cardinality below every measurable cardinal** if every
countably complete ultrafilter on its underlying set is principal.
Countable completeness means closure under countable intersections.

An uncountable cardinal $\kappa$ is measurable if a set of size $\kappa$
carries a free ultrafilter closed under intersections of fewer than
$\kappa$ members. Such an ultrafilter on a subset of $X$ induces a free
countably complete ultrafilter on $X$.

Conversely, suppose some subset of $X$ carries a free countably complete
ultrafilter. Choose such a subset of least cardinality $\kappa$ and
an ultrafilter on it witnessing this. Then $\kappa$ is uncountable,
since the complements of all singletons belong to the ultrafilter.
Every map to a smaller set is constant on a member of the ultrafilter,
by applying minimality to the image ultrafilter. If the intersection
of fewer than $\kappa$ members failed to belong to the ultrafilter,
assign to each point outside the intersection an index of a member
missing it. Extend the assignment arbitrarily over the intersection.
Some index would be constant on a member disjoint from the set it
indexes, a contradiction.

## Motivation

An uncountable cardinal $\kappa$ is measurable if there is a nonprincipal $\kappa$-complete ultrafilter on a set of size $\kappa$. It cannot be proved in ZFC that such a cardinal exists. The condition matters for [realcompactness](realcompact.md), which forbids certain countably complete ultrafilters: a [realcompact discrete space has cardinality below every measurable cardinal](../theorems/discrete-realcompact-implies-below-measurable.md), and so does every [realcompact metrizable space](../theorems/metrizable-realcompact-implies-below-measurable.md). Every space of [cardinality at most $2^{\mathfrak c}$](../theorems/cardinality-at-most-2-to-c-implies-below-measurable.md) satisfies it.
