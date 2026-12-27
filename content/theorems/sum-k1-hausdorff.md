---
name: "The $k_1$-Hausdorff property in disjoint sums"
kind: transfer
operator: sum
rule: iff-all
property: k1-hausdorff
status: lean
lean: TopologyByExample.CompactTests.KOneHausdorff.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) if and only if both
summands are $k_1$-Hausdorff.

## Proof

Each summand is a [subspace](subspace-k1-hausdorff.md), giving necessity.
For sufficiency take a compact set in the sum. Its two traces on the summands
are closed in it, hence compact and therefore Hausdorff. The traces are
also open in it, so points in the same trace can be separated there and
points in different traces are separated by the traces themselves. $\blacksquare$
