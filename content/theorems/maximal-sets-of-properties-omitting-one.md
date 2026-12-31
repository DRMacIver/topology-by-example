---
name: Maximal sets of properties omitting a given property
kind: general
concerns: {operators: [sum]}
status: lean
lean: TopologyByExample.Slices.exists_forall_iff_maximal_failures
---
## Statement

Let $I$ be a finite set of properties, each of which holds on a
[disjoint sum](../operators/sum.md) of two spaces if and only if it
holds on both summands. Let $\mathcal A$ be a family of subsets of
$I$ containing $I$ itself.

Every $S\in\mathcal A$ occurs as the set of properties in $I$ held
by some space if and only if both of the following conditions hold.

* Some space has every property in $I$.
* For each $P\in I$ and each inclusion-maximal member $M$ of
  $\{T\in\mathcal A:P\notin T\}$, some space has every property in
  $M$ and fails $P$.

## Proof

Necessity follows by realising $I$ and each such $M$. Conversely,
fix $S\in\mathcal A$. For each $P\in I\setminus S$, enlarge $S$ to
a maximal member of $\mathcal A$ omitting $P$. This is possible
because $I$ is finite. The second condition gives a space having all
the properties in $S$ and failing $P$. By
[combining these failures](combining-separate-failures-by-sums.md)
with the example in the first condition, obtain a space with exactly
the prescribed properties among those in $I$. $\blacksquare$
