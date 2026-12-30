---
name: 'Borel sets are exactly the Lebesgue measurable sets'
order: 3
status: lean
lean: TopologyByExample.MeasureInterval.measurable_subspaces
---
## Statement

The following conditions on $A\subseteq X$ are equivalent.

1. $A$ is Borel in $X$.
2. $A$ has the property of Baire in $X$.
3. $A$ is Lebesgue measurable in the Euclidean line.
4. The subspace $A$ is [strongly Choquet](../../../properties/strongly-choquet.md).

## Proof

The interval is Lebesgue measurable with finite measure, so apply
the [measurable subspace theorem](../../../theorems/measure-traces-measurable-subspaces.md).
More explicitly, each Borel set of $X$ is the union of an open set
and a closed discrete set. This follows by taking an open set
agreeing with it modulo a [meagre set](meagre-sets.md) and
subtracting the exceptional points from the open set. $\blacksquare$
