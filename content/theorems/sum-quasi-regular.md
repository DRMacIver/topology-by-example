---
name: A disjoint sum is quasi-regular iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: quasi-regular
status: lean
lean: TopologyByExample.QuasiRegularSpace.sum_iff
---
## Statement

The disjoint sum $X\sqcup Y$ is [quasi-regular](../properties/quasi-regular.md) if and only if both $X$ and $Y$ are quasi-regular.

## Proof

*From the summands to the sum.* Let $U$ be a nonempty open set in the sum.
In a summand it meets, choose a nonempty open set whose closure there lies in $U$.
The summand is open and closed, so this set is open in the sum and has the same closure there.

*From the sum to the summands.* Both summands are [open subspaces](quasi-regular-open-subspaces.md). $\blacksquare$
