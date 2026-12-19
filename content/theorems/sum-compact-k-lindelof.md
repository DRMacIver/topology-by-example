---
name: Adding a compact summand to a k-Lindelöf space
kind: transfer
operator: sum
clauses:
  - [~arg1.k-lindelof, ~arg2.compact, result.k-lindelof]
status: lean
lean: TopologyByExample.CoverGames.SumCovers.countable_sum
---
## Statement

If $X$ is [$k$-Lindelöf](../properties/k-lindelof.md) and $Y$ is
[compact](../properties/compact.md), their [disjoint sum](../operators/sum.md)
is $k$-Lindelöf.

## Proof

Given a $k$-cover of the sum, keep the members containing $Y$ and intersect
them with $X$. Each trace is proper. For every compact $K\subseteq X$,
some member contains $K\sqcup Y$, so the traces form a $k$-cover of $X$.
Take a countable $k$-subcover of the traces and adjoin $Y$ to each of its
members. This recovers members of the original cover. They form a $k$-cover
because the intersection of a compact subset of the sum with the closed
summand $X$ is compact. $\blacksquare$
