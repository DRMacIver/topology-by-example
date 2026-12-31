---
name: 'A partition principle at the continuum'
lean: TopologyByExample.ContinuumPartition
consistency: 'Consistent relative to the existence of a weakly compact cardinal.'
references:
- source: dow-juhasz-2025
  locator: 'Proposition 3.3, Definition 4.2 and Theorem 4.5'
  note: 'consistency relative to a weakly compact cardinal, by the pseudo-product of Cohen forcings'
---
## Statement

The **partition principle at the continuum** says that there is a
well-ordered set $I$ of cardinality $\mathfrak c$ such that each proper
initial segment has at most $\mathfrak c$ subsets, and every colouring
of the pairs from $I$ in two colours has one of the following properties.

* There is an uncountable subset of $I$ all of whose pairs have colour zero.
* There is a set $S\subseteq I$ with a member strictly above each element
  of $I$, such that every countable $A\subseteq S$ has a strict upper bound
  $j\in I$ for which every pair $\{i,j\}$ with $i\in A$ has colour one.

In the [model obtained from a weakly compact cardinal](../theorems/continuum-partition-model.md),
the ground-model ordinal of that cardinal serves as $I$. The principle
gives a [bound on the number of regular open sets](../theorems/continuum-partition-regular-opens.md)
in spaces of countable spread.
