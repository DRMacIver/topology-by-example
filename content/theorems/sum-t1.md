---
name: A disjoint sum is T₁ iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: t1
status: lean
lean: TopologyByExample.t1Space_sum_iff
---
## Statement

$X \sqcup Y$ is [T₁](../properties/t1.md) if and only if $X$ and $Y$ are both T₁.

## Proof

*If $X$ and $Y$ are T₁.* Let $p \in X \sqcup Y$. Exchanging the roles of $X$ and $Y$ if necessary, we may assume that $p \in X$. Then $\{p\}$ is closed in $X$, and $X$ is closed in $X \sqcup Y$, so $\{p\}$ is closed in $X \sqcup Y$.

*If $X \sqcup Y$ is T₁.* Each of $X$ and $Y$ is a subspace of $X \sqcup Y$, so it is T₁ by the theorem that [subspaces of T₁ spaces are T₁](subspace-t1.md). $\blacksquare$
