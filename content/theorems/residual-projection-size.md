---
name: 'Every nonempty open part of a dense Gδ set in a product has a projection of size at least the continuum'
kind: general
concerns:
  properties: [baire, second-countable, polish, has-isolated-point]
status: lean
lean: TopologyByExample.SequenceApex.projection_large
---
## Statement

Let $L$ be [Polish](../properties/polish.md) without isolated points.
Let $Y$ be [second countable](../properties/second-countable.md)
and [Baire](../properties/baire.md). Suppose $G$ is a dense $G_\delta$
in $L\times Y$ and $P$ a nonempty open set in that product.
The projection of $G\cap P$ on $L$ has at least
$\mathfrak c$ points.

## Proof

Write $G=\bigcap_n V_n$ with each $V_n$ open dense.
For each $n$ and each nonempty member $B$ of a countable basis of
$Y$, the projection of $V_n\cap(L\times B)$ is open dense in $L$.
Their intersection $H$ is a dense $G_\delta$ since $L$ is Baire.
For $q\in H$, every section $(V_n)_q$ is open dense in $Y$.
The Baire property makes $G_q$ dense in $Y$. Thus every
$q\in H\cap\operatorname{pr}_L P$ belongs to the required projection.

A dense $G_\delta$ in $L$ has uncountably many points in each
nonempty open set. Removing countably many points preserves density
by the Baire property. Its intersection with the open set is itself
Polish, hence contains a copy of Cantor space by the perfect set
theorem. $\blacksquare$
