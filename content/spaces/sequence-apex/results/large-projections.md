---
name: 'The graph meets every Gδ set with a label projection of size continuum in continuum many points'
order: 2
status: lean
lean: TopologyByExample.SequenceApex.many
---
## Statement

In the notation of the [definition](../index.md), every $G_\delta$ subset of
the strip $C\times\mathbb R$ whose label projection has cardinality
$\mathfrak c$ meets the graph in $\mathfrak c$ points.

## Proof

Given fewer than $\mathfrak c$ forbidden labels, also exclude
the countable set $D$. There remains a label in the projection.
Choose a point of the given $G_\delta$ at this label and two
sequences converging to it from $D\times H$, possible by density
and first countability. The $\mathfrak c$ choices for this set in the second family are therefore
required, and they occupy distinct labels. $\blacksquare$

In particular let $U\subseteq C$ be nonempty and open and let
$t\in\mathbb R$. The projection $U$ of $U\times\{t\}$ contains a copy of
Cantor space, obtained by fixing a finite initial segment, so has
cardinality $\mathfrak c$. Thus the graph meets $U\times\{t\}$ in
$\mathfrak c$ points. Hence the graph is dense in the strip, and so in $Z$.
