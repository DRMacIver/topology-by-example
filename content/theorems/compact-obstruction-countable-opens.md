---
name: 'Meeting countably many open sets in a compact trace'
kind: general
concerns:
  properties: [k2-space, compact, countably-compact, sequential]
status: lean
lean: TopologyByExample.CompactRadialLayers.constraints_of_compact_tests
---
## Statement

Let $X$ be a [$k_2$-space](../properties/k2-space.md) and $A$ a
nonclosed subset. Suppose $A\cap C$ is compact whenever $C$ is compact,
and $f^{-1}A$ is [countably compact](../properties/countably-compact.md)
for every continuous map $f$ from a compact Hausdorff space to $X$.

There are a compact set $C$, a closed set $D$ and a point
$p\in (C\cap D)\setminus A$ such that every countable family of open
sets meeting $D$ has a common point in $A\cap C\cap D$.

## Proof

Take a compact Hausdorff test $f:K\to X$ and a point
$t\in\overline{f^{-1}A}\setminus f^{-1}A$. Set $p=f(t)$, $C=f[K]$.
Among the closed sets meeting $A\cap f[N]$ for every closed
neighbourhood $N$ of $t$, take a minimal one $D$. The whole space
qualifies. Intersecting a chain works by compactness of each
$A\cap f[N]$, so Zorn's lemma applies. We have $p\in D$, since
otherwise some closed neighbourhood of $t$ maps into $X\setminus D$.

If $U_n$ is open and meets $D$, minimality applied to $D\setminus U_n$
gives a closed neighbourhood $N_n$ of $t$ with
$A\cap f[N_n]\cap D\subseteq U_n$. Take
$t_n\in\bigcap_{i\le n}N_i$ with $f(t_n)\in A\cap D$. A cluster point
of this sequence in $f^{-1}A$ belongs to the closed set $f^{-1}D$ and
to every $N_i$. Its image works. $\blacksquare$
