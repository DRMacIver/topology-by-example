---
name: 'Countability tests for subspaces'
order: 5
status: lean
lean: TopologyByExample.OrdinalPatches.System.subspaces
---
## Statement

For a subspace of $X(K)$ each of the following is equivalent
to countability.

* Separability.
* The Lindelöf property.
* The countable chain condition.
* [Countable spread](../../../properties/countable-spread.md).

## Proof

*From countability.* A countable space is separable and Lindelöf
and has countable spread. Countable spread
[implies the countable chain condition](../../../theorems/countable-spread-implies-countable-chain-condition.md).

*To countability.* Every countable set is
[bounded](../../../spaces/omega-one/results/countable-sets-bounded.md),
and the initial segments $[0,\alpha]$ are closed. A countable dense
subset of a subspace therefore puts the whole subspace in a
countable initial segment. A Lindelöf subspace is covered by countably
many [countable patches](compact-subsets.md). Finally each subspace
is [scattered](../values/scattered.md), so the countable chain condition
[implies separability](../../../theorems/scattered-ccc-implies-separable.md).
This also treats countable spread. $\blacksquare$
