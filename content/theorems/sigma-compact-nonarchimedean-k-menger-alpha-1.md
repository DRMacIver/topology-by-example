---
name: 'The $k$-Menger property upgrades $\alpha_4$ in $\sigma$-compact nonarchimedean groups'
kind: general
concerns:
  properties: [admits-topological-group-structure, t2, sigma-compact, k-menger, alpha-4, alpha-1]
status: lean
lean: TopologyByExample.Alpha.CompactTails.sigma
---
## Statement

Let $G$ be a [Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
with a neighbourhood base of open subgroups at the identity. If
$G$ is [$\sigma$-compact](../properties/sigma-compact.md),
[$k$-Menger](../properties/k-menger.md) and has
[$\alpha_4$](../properties/alpha-4.md), then it has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Write $G=\bigcup_i C_i$ with each $C_i$ compact. We show that each
sequence $s_n$ converging to the identity is eventually in some
$C_i C_i^{-1}$.

By the [compact tail theorem](nonarchimedean-k-menger-compact-tail.md)
some tail of the sequence lies in a compact subgroup $H$. The closed
sets $H\cap C_i$ cover $H$, so the Baire category theorem gives an $i$
for which $H\cap C_i$ has nonempty interior in $H$. Take a point $a$
of that interior. Then $s_n a\to a$, with $s_n a\in H$ for all late
$n$. Hence $s_n a\in C_i$ eventually, so $s_n=(s_n a)a^{-1}$ is
eventually in $C_i C_i^{-1}$.

Each $C_i C_i^{-1}$ is compact by continuity of $(x,y)\mapsto xy^{-1}$.
Thus the [countable family of compact sets testing convergence](alpha-4-compact-sequence-tests-group.md)
gives $\alpha_1$. $\blacksquare$
