---
name: A disjoint sum is CGWH iff both summands are
kind: transfer
lean_universe: shared
operator: sum
rule: iff-all
property: cgwh
status: lean
lean: TopologyByExample.SumExtendedTransfers.cgwh_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [CGWH](../properties/cgwh.md) if and only if both $X$ and $Y$ are.

## Proof

A space is CGWH if and only if it is both a [$k_2$-space](../properties/k2-space.md) and [weak Hausdorff](../properties/weak-hausdorff.md). By the transfer theorems for [$k_2$-spaces](sum-k2-space.md) and [weak Hausdorff spaces](sum-weak-hausdorff.md), both properties hold for $X \sqcup Y$ if and only if they hold for both $X$ and $Y$. $\blacksquare$
