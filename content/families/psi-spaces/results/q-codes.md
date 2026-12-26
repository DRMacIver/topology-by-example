---
name: 'Characteristic functions forming a $Q$-set'
order: 11
status: lean
lean: TopologyByExample.PsiPartitions.Data.qSet
references:
  - source: rodrigues-ronchim-szeptycki-2021-special-sets
    locator: '§1, p. 2 and §4, p. 9 of the preprint'
---
## Statement

If $\Psi(\mathcal A)$ is normal, then
$T=\{\chi_{A_i}:i\in I\}$ is a *$Q$-set*, meaning that every
subset of $T$ is a $G_\delta$ in $T$.

## Proof

Choose any subset of $T$. The [normality criterion](normality.md)
gives a partitioner $Z$ for its labels. As in the
[$\lambda$-set argument](codes.md), the functions in this subset
are exactly those taking the value $1$ at infinitely many
indices in $Z$. This is a relative $G_\delta$ condition. $\blacksquare$
