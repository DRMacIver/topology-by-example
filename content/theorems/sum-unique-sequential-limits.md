---
name: Uniqueness of sequential limits in disjoint sums
kind: transfer
operator: sum
rule: iff-all
property: unique-sequential-limits
status: lean
lean: TopologyByExample.uniqueSequentialLimitsSpace_sum_iff
---
## Statement

[Uniqueness of sequential limits](../properties/unique-sequential-limits.md) holds for $X \sqcup Y$ if and only if it holds
for both $X$ and $Y$.

## Proof

*If both summands have unique sequential limits.* A convergent sequence eventually lies in the open summand containing its
limit. All its limits therefore lie in the same summand, where the tail
converges to each of them. If the property holds in both summands, two limits must coincide.

*From the sum to its summands.* Convergence in a summand implies convergence in the sum. $\blacksquare$
