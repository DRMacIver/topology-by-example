---
name: A disjoint sum is locally contractible iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: locally-contractible
status: lean
lean: TopologyByExample.LocalHomotopy.sum_localContractible_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is
[locally contractible](../properties/locally-contractible.md) if and only
if both summands are locally contractible.

## Proof

*Suppose both summands are locally contractible.* Take a basis of
[contractible](../properties/contractible.md) open sets in each summand.
Their union is a basis for the sum, and each basis element retains its
topology.

*Suppose the sum is locally contractible.* Every open set in either
summand is open in the sum. It is therefore a union of contractible
open sets, each contained in that summand and open there. $\blacksquare$
