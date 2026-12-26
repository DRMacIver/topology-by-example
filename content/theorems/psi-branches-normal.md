---
name: 'Normal branch spaces and $Q$-sets'
kind: general
status: lean
lean: TopologyByExample.PsiPartitions.branches.normalSpace_iff
references:
  - source: rodrigues-ronchim-szeptycki-2021-special-sets
    locator: 'Corollary 2.3, p. 4 of the preprint'
    note: 'Definition 1.1 requires a Q-set to be uncountable. Here the criterion also includes countable sets.'
---
## Statement

For $T\subseteq 2^{\mathbb N}$, the
[Ψ-space of its branches](../families/psi-spaces/index.md)
is [normal](../properties/normal.md) if and only if $T$ is a
*$Q$-set*, that is, every subset of $T$ is a $G_\delta$ in $T$.

## Proof

*Sufficiency.* For any $S\subseteq T$, both $S$ and its complement
are relative $G_\delta$ sets. By the [branch partitioner criterion](psi-branch-partitioners.md)
there is a partitioner for $S$. Apply the
[normality criterion](../families/psi-spaces/results/normality.md).

*Necessity.* Normality gives a partitioner for each $S\subseteq T$.
The branch partitioner criterion then shows that $S$ is a $G_\delta$
in $T$. $\blacksquare$
