---
name: "Comeagre sections over a second-countable space"
kind: general
concerns:
  properties: [second-countable]
status: lean
lean: TopologyByExample.Miller.sections
---
## Statement

A set is *comeagre* if it contains a countable intersection of dense
open sets. Let $X$ be [second countable](../properties/second-countable.md)
and $Y$ any space. If $Q$ is comeagre in $X\times Y$, then
$$\{y\in Y:\{x\in X:(x,y)\in Q\}\text{ is comeagre in }X\}$$
is comeagre in $Y$.

## Proof

First let $Q$ be dense open. For each nonempty member $V$ of a
countable base of $X$ project $Q\cap(V\times Y)$ to $Y$. Its
projection is open. It meets each nonempty open $W\subseteq Y$
because $Q$ meets $V\times W$. At every point of the intersection
of these dense open projections the section is dense open.

For a general comeagre $Q$, take dense open sets $Q_n$ whose
intersection is contained in $Q$. Intersect the comeagre sets
of parameters obtained for each $Q_n$. This is comeagre by
countability of $\mathbb N^2$, and at each of its points the
section of $Q$ contains a countable intersection of dense open sets. $\blacksquare$
