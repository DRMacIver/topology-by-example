---
name: 'The countable chain condition'
order: 8
status: lean
lean: TopologyByExample.MooreGraphs.Data.ccc_iff
---
## Statement

The space $X(A)$ satisfies the
[countable chain condition](../../../properties/countable-chain-condition.md)
if and only if $V$ is countable.

## Proof

*Sufficiency.* The space is countable, so each disjoint
family of nonempty open sets is countable.

*Necessity.* The [scattered](../values/scattered.md) space
is then [separable](../../../theorems/scattered-ccc-implies-separable.md).
Apply the [separability criterion](separable.md). $\blacksquare$
