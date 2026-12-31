---
name: 'Failure of shrinking in a W-space'
kind: general
concerns:
  properties: [w-space]
status: lean
lean: TopologyByExample.WSpace.shrinking_obstruction
---
## Statement

Let $X$ be a [$W$-space](../properties/w-space.md).
If $x$ and a set $F$ have no disjoint open neighbourhoods, then
there are decreasing sets $B_n$ such that each neighbourhood of $x$
contains some $B_n$ and every $\overline{B_n}$ meets $F$.

## Proof

In any neighbourhood of $x$ choose an open neighbourhood $U$.
Its closure meets $F$ since otherwise $U$ and the complement of its
closure would separate $x$ and $F$. Choose $y\in F\cap\overline U$.
The space is [Fréchet–Urysohn](../properties/frechet-urysohn.md)
by the [neighbourhood game](w-space-implies-frechet-urysohn.md).
The range of a sequence in $U$ converging to $y$ is a countable set
whose closure meets $F$. This property passes to supersets, so apply
the [shrinking countable witnesses lemma](w-space-decreasing-witnesses.md). $\blacksquare$
