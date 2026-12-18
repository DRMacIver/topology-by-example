---
name: A disjoint sum is R₁ iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: r1
status: lean
lean: TopologyByExample.SumExtendedTransfers.r1Space_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [$R_1$](../properties/r1.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are $R_1$.* Let $a, b \in X \sqcup Y$. If $a$ and $b$ lie in different summands, the disjoint open sets $X$ and $Y$ separate their neighbourhoods. If both lie in $X$, then either $a$ and $b$ have the same closure in $X$ (hence also in $X \sqcup Y$) or they have disjoint open neighbourhoods in $X$, which remain disjoint open neighbourhoods in $X \sqcup Y$. Exchanging the roles of $X$ and $Y$ handles the case where both lie in $Y$.

*If $X \sqcup Y$ is $R_1$.* Each summand is a subspace of $X \sqcup Y$, and any subspace of an $R_1$ space is $R_1$. $\blacksquare$
