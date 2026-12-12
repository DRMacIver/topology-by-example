---
name: Sequential discreteness in disjoint sums
kind: transfer
operator: sum
rule: iff-all
property: sequentially-discrete
status: lean
lean: TopologyByExample.sequentiallyDiscreteSpace_sum_iff
---
## Statement

[Sequential discreteness](../properties/sequentially-discrete.md) holds for $X \sqcup Y$ if and only if it holds
for both $X$ and $Y$.

## Proof

*If both summands are sequentially discrete.* A convergent sequence eventually lies in the open summand containing its
limit. All its limits therefore lie in the same summand, where the tail
converges to each of them. If the property holds in both summands, sequences must eventually equal their limits.

*From the sum to its summands.* Convergence in a summand implies convergence in the sum. $\blacksquare$
