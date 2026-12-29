---
name: Combining separate failures by disjoint sums
kind: general
concerns: {operators: [sum]}
status: lean
lean: TopologyByExample.Slices.exists_of_single_failures_iff
---
## Statement

Suppose each property under consideration holds of a
[disjoint sum](../operators/sum.md) of two spaces exactly when it
holds of both summands. Prescribe a set $S$ of properties to hold
and a finite set $T$ of properties to fail.

These requirements can be met simultaneously if and only if some
space has all the properties in $S$ and, for each $P\in T$, some
space has all the properties in $S$ but fails $P$.

## Proof

A space meeting all the requirements gives each of the required
examples. Conversely, start with a space having every property in
$S$. For each $P\in T$ take the disjoint sum of the space obtained
so far and a space satisfying $S$ but failing $P$. Each sum retains
all the properties in $S$ and all the failures obtained so far, and
fails $P$ as well. Since $T$ is finite this gives a space meeting
all the requirements. $\blacksquare$
