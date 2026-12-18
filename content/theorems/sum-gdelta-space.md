---
name: A disjoint sum is a Gδ-space iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: gdelta-space
status: lean
lean: TopologyByExample.SumExtendedTransfers.gDeltaSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is a [$G_\delta$-space](../properties/gdelta-space.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are $G_\delta$-spaces.* Let $F \subseteq X \sqcup Y$ be closed. Then $F \cap X$ is closed in $X$, hence a countable intersection $\bigcap_n U_n$ of open sets in $X$, and $F \cap Y = \bigcap_n V_n$ for open sets $V_n \subseteq Y$. Then $F = \bigcap_n (U_n \cup V_n)$ is a countable intersection of open sets in $X \sqcup Y$.

*If $X \sqcup Y$ is a $G_\delta$-space.* Every subspace of a $G_\delta$-space is a $G_\delta$-space, so both $X$ and $Y$ are $G_\delta$-spaces. $\blacksquare$
