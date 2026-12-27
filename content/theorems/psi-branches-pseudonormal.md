---
name: 'Pseudonormal branch spaces and $\lambda$-sets'
kind: general
status: lean
lean: TopologyByExample.PsiPartitions.branches.pseudonormalSpace_iff
references:
  - source: rodrigues-ronchim-szeptycki-2021-special-sets
    locator: 'Proposition 3.3, p. 7 of the preprint'
    note: 'Definition 1.1 requires a λ-set to be uncountable. Here the criterion also includes countable sets.'
---
## Statement

For $T\subseteq 2^{\mathbb N}$, the
[Ψ-space of its branches](../families/psi-spaces/index.md)
is [pseudonormal](../properties/pseudonormal.md) if and only if
$T$ is a *$\lambda$-set*, that is, every countable subset of
$T$ is a $G_\delta$ in $T$.

## Proof

*Sufficiency.* Take a countable $S\subseteq T$. It is a relative
$G_\delta$ by hypothesis, and so is its complement since the
points of $S$ are closed. The [branch partitioner criterion](psi-branch-partitioners.md)
gives a partitioner for $S$. This suffices for
[pseudonormality](../families/psi-spaces/results/pseudonormality.md).

*Necessity.* Pseudonormality gives a partitioner for every
countable $S\subseteq T$. By the same criterion each such $S$
is a relative $G_\delta$. $\blacksquare$
