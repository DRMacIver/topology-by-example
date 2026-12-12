---
name: The KC square property in disjoint sums
kind: transfer
operator: sum
rule: iff-all
property: kc-square
status: lean
lean: TopologyByExample.kcSquare_sum_iff
---
## Statement

[The KC square property](../properties/kc-square.md) holds for $X \sqcup Y$ if and only if it holds
for both $X$ and $Y$.

## Proof

*If both summands have KC squares.* Every compact subset of the sum splits into two compact pieces, one in each summand,
each clopen in the subset. If both summands have [KC squares](../properties/kc-square.md),
each piece is closed in its summand and Hausdorff. Their sum is closed and
Hausdorff, so the sum has a KC square by the same characterisation.

*From the sum to its summands.* A compact subset of a summand is compact in the sum and so is closed and
Hausdorff whenever the sum has a KC square. $\blacksquare$
