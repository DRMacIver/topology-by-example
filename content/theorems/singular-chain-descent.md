---
name: Descending invariant singular chain maps
kind: general
concerns:
  properties: [torsion-free-homology, trivial-first-homology]
status: lean
lean: TopologyByExample.SingularDescent.descend
---
## Statement

Let $p\colon D\to X$ be a
[quotient covering](flat-bundle-cover.md) by a group $G$. Let
$C_*(-)$ denote the singular chain complex with coefficients in a
commutative ring $R$, and write $f_\#$ for the chain map induced
by a continuous map $f$. If a chain map
$$
k\colon C_*(D)\to C_*(Y)
$$
satisfies $k g_\#=k$ for all $g\in G$, then there is a chain map
$t\colon C_*(X)\to C_*(Y)$ with $t p_\#=k$.

## Proof

Every singular simplex of $X$ lifts through $p$, since its domain
is contractible. Thus $p_\#$ is surjective in every degree. For
each simplex $\sigma$ of $X$ choose a lift $\widetilde\sigma$ and
set $t(\sigma)=k(\widetilde\sigma)$, extending linearly.

Two lifts agree at the first vertex after translating one of them by
a suitable $g\in G$. Uniqueness of lifts then gives equality on the
whole simplex. Invariance of $k$ proves independence of the choice,
so $t p_\#=k$. Finally,
$$
\partial t p_\#=\partial k=k\partial=t p_\#\partial
=t\partial p_\#.
$$
Surjectivity of $p_\#$ makes $t$ a chain map. $\blacksquare$
