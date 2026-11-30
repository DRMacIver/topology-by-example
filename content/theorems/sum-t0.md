---
name: A disjoint sum is T₀ iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: t0
status: lean
lean: TopologyByExample.t0Space_sum_iff
---
## Statement

$X \sqcup Y$ is [T₀](../properties/t0.md) if and only if $X$ and $Y$ are both T₀.

## Proof

*If $X$ and $Y$ are T₀.* Let $p \ne q$ in $X \sqcup Y$. If both lie in $X$, an open set of $X$ containing exactly one of them is open in $X \sqcup Y$; likewise if both lie in $Y$. If $p \in X$ and $q \in Y$, the open set $X$ contains $p$ but not $q$.

*If $X \sqcup Y$ is T₀.* Each of $X$ and $Y$ is a subspace of $X \sqcup Y$, so it is T₀ by the theorem that [subspaces of T₀ spaces are T₀](subspace-t0.md). $\blacksquare$
