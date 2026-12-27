---
name: Testing compatible indices with closed sets
kind: general
concerns:
  properties: [normal, paracompact]
status: lean
lean: TopologyByExample.HasCompatibleIndices.iff_closed
---
## Statement

A [normal](../properties/normal.md) space $X$
[admits compatible indices](weak-dimension-compatible-indices.md)
if and only if for every sequence of increasing open covers
$(E_{ij})_{j\in\mathbb N}$ there are closed sets $K_i$ such that

* every point belongs to $K_i$ for arbitrarily large $i$,
* $K_i\cap K_j\subseteq E_{ij}$ for $i<j$.

## Proof

Given compatible functions $u_i$, use $K_i=u_i^{-1}(\{1\})$.

Conversely, suppose the closed sets have been chosen. For each $i$ put
$$
B_i=\bigcup_{j>i}(K_j\setminus E_{ij}).
$$
This is closed. Each point has a neighbourhood $E_{iN}$ meeting
none of the displayed sets with $j\ge N$, so locally only finitely
many closed sets enter the union. Also $K_i$ misses $B_i$.
Choose an open neighbourhood $W_i$ of $K_i$ whose closure misses
$B_i$. Put
$$
V_j=W_j\setminus\bigcup_{i<j}(\overline{W_i}\setminus E_{ij}).
$$
Each $V_j$ is open and still contains $K_j$, since $K_j\setminus E_{ij}$
lies in $B_i$ for $i<j$. Now $V_i\cap V_j\subseteq E_{ij}$ whenever
$i<j$. By [Urysohn's lemma](urysohns-lemma.md) choose $u_i$ equal
to one on $K_i$ and zero outside $V_i$. $\blacksquare$

## Consequences

In a normal paracompact space the same test works with open sets.
Indeed, given open $V_i$ with the two stated properties,
[shrink](normal-paracompact-implies-shrinking.md) each cover
$(V_i)_{i\ge m}$ to a closed cover. For fixed $i$ take the union of
the finitely many closed sets assigned to $V_i$. Every point still
occurs arbitrarily late. Conversely, compatible functions give the
open sets $\{u_i>0\}$.
