---
name: 'Characteristic functions forming a $\lambda$-set'
order: 10
when: [separated]
status: lean
lean: TopologyByExample.PsiPartitions.Data.lambdaSet
references:
  - source: rodrigues-ronchim-szeptycki-2021-special-sets
    locator: '§4, p. 9 of the preprint'
---
## Statement

Suppose every countable subset of $I$ has a partitioner. Then the
set $T=\{\chi_{A_i}:i\in I\}$ in the Cantor space $2^{\mathbb N}$
is a *$\lambda$-set*, meaning that each countable subset of $T$
is a $G_\delta$ in $T$.

## Proof

The characteristic functions are distinct, so any countable part
of $T$ comes from a countable set $S$ of labels. For a partitioner
$Z$ of $S$, the trace $A_i$ meets $Z$ infinitely often exactly
when $i\in S$. The desired subset of $T$ is therefore
$$
\bigcap_{m\in\mathbb N}\ \bigcup_{\substack{k\ge m\\ k\in Z}}
\{x\in T:x(k)=1\},
$$
a countable intersection of relatively open sets. $\blacksquare$
