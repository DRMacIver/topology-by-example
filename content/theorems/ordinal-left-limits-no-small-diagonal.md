---
name: Stationarily many left limits preclude a small diagonal
kind: general
concerns: {properties: [small-diagonal, gdelta-diagonal]}
status: lean
lean: TopologyByExample.ChartOrdinal.no_small_of_limits
---
## Statement

Let $a:\omega_1\to X$ be injective. Call $p\in X$ a *left limit* of $a$
at $c<\omega_1$ if every neighbourhood of $p$ contains $a[(b,c)]$ for
some $b<c$. If the set of $c$ at which $a$ has a left limit is
[stationary](../glossary/club-and-stationary-sets.md), then $X$
has no [small diagonal](../properties/small-diagonal.md).

## Proof

Consider the uncountable family of pairs $(a(z),a(z+1))$. If
the diagonal were small there would be an uncountable subfamily
whose closure misses the diagonal. Let $R$ be the complement
of that closure. For each $b$ choose $z(b)>b$ such that
$(a(z(b)),a(z(b)+1))\notin R$.

Choose a left limit cut $c$ in the closed unbounded set of
ordinals satisfying $z(b)+1<c$ for every $b<c$. Let $p$ be the
left limit at $c$. Take an open neighbourhood $U$ of $p$ with
$U^2\subseteq R$. Some final interval $(b,c)$ below $c$ maps
into $U$. Then $a(z(b))$ and $a(z(b)+1)$ both belong to $U$,
a contradiction. $\blacksquare$
