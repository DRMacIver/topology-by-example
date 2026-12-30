---
name: 'Borel sets are exactly the Lebesgue measurable sets'
order: 3
status: lean
lean: TopologyByExample.MeasureInterval.measurable_subspaces
---
## Statement

The following conditions on $A\subseteq X$ are equivalent.

1. $A$ is Borel in $X$.
2. $A$ has the [property of Baire](../../../glossary/meagre-and-nowhere-dense.md) in $X$.
3. $A$ is Lebesgue measurable in the Euclidean line.
4. The subspace $A$ is [strongly Choquet](../../../properties/strongly-choquet.md).

## Proof

The interval is Lebesgue measurable with finite measure, so apply
the [measurable subspace theorem](../../../theorems/measure-traces-measurable-subspaces.md). $\blacksquare$

Each Borel set $A$ of $X$ is the union of an open set and a closed
discrete set. Take an open $U$ differing from $A$ by a
[meagre set](meagre-sets.md). Then $A\setminus U$ and $U\setminus A$
are closed and discrete, and
$A=(U\setminus(U\setminus A))\cup(A\setminus U)$.
