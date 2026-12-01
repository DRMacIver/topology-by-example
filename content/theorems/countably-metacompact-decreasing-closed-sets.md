---
name: Open supersets of decreasing closed sets in countably metacompact spaces
kind: general
status: lean
lean: TopologyByExample.exists_open_supersets_of_countablyMetacompactSpace
concerns:
  properties: [countably-metacompact]
---
## Statement

In a countably metacompact space, every decreasing sequence of closed sets
$F_n$ with empty intersection admits open supersets $G_n\supseteq F_n$ with
empty intersection.

## Proof

The complements of the $F_n$ form a countable open cover. Take a point-finite
open refinement $\mathcal V$, and for each $V\in\mathcal V$ choose an index
$i(V)$ such that $V\subseteq X\setminus F_{i(V)}$. Put
$G_n=\bigcup\{V\in\mathcal V:i(V)>n\}$.

A point of $F_n$ belongs to some refinement member $V$. Since the $F_n$
decrease, the inclusion $V\subseteq X\setminus F_{i(V)}$ forces $i(V)>n$,
so $F_n\subseteq G_n$. Each point belongs to only finitely many refinement
members, so their chosen indices are bounded. That point therefore lies
outside some $G_n$, proving that the intersection is empty. $\blacksquare$
