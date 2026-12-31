---
name: 'Finite control and the basis vectors'
status: lean
lean: TopologyByExample.Alpha.CompactRamsey.Good.controlled
order: 1
---
## Statement

Fix a free [ultrafilter](../../../glossary/filter-and-ultrafilter.md)
$\mathcal U$ on $\mathbb N$. Say that $P\subseteq K$ is *free* if
some $R\in\mathcal U$ admits [masks](../index.md) $\lambda_t$,
$t\in R\times\mathbb N$, vanishing on $P$ and satisfying
$$
 \lambda_t(e_s)=\delta_{ts}\quad(s,t\in R\times\mathbb N).
$$

Call a family $\mathcal A$ of subsets of $K$ *good* if every finite
union of its members is free. Say $\mathcal A$ *controls* $T$ if
there is a finite union $H$ of members of $\mathcal A$ and a finite
$E\subseteq K$ such that every mask vanishing on $H\cup E$ vanishes
on $T$.

Every set controlled by a good family is free.

## Proof

First, adjoining a single point $x$ to a free set preserves freeness.
Take witnesses $R,\lambda$. If all masks vanish at $x$, keep them.
Otherwise pick $u\in R\times\mathbb N$ with $\lambda_u(x)=1$ and
delete its row from $R$. The remaining rows still form a member of
$\mathcal U$. For each surviving $t$ with $\lambda_t(x)=1$, replace
$\lambda_t$ by $\lambda_t-\lambda_u$. This preserves every required
reading on the surviving basis vectors and makes the masks vanish at
$x$.

In the definition of control, $H$ is free by goodness and $H\cup E$
is now free by induction. Its witnessing masks vanish on $T$, so
$T$ is free. $\blacksquare$

In particular a set $T$ controlled by a good family misses an entire
row. Every row indexed by the witnessing $R$ works, since $\lambda_t$
vanishes on $T$ and $\lambda_t(e_t)=1$.

Finite unions of controlled sets are controlled by taking unions of
their witnesses. The family of all rows is good, since for any
finite union we can delete its row indices and use coordinate masks.
