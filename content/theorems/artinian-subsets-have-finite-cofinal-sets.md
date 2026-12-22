---
name: Subsets of Artinian spaces have finite cofinal sets
kind: general
concerns:
  properties: [artinian, alexandrov]
status: lean
lean: TopologyByExample.ArtinianSpace.finite_cofinal
---
## Statement

Let $X$ be [Artinian](../properties/artinian.md), with specialisation
preorder $x\le y$ if $x\in\overline{\{y\}}$. Every subset $S$ of $X$
has a finite subset $F$ such that for each $x\in S$ some $y\in F$
satisfies $x\le y$.

## Proof

Choose a finite $F\subseteq S$ for which $X\setminus\overline F$ is
minimal among such open sets. If $x\in S\setminus\overline F$, adjoining
$x$ to $F$ would make this complement strictly smaller. Thus
$S\subseteq\overline F$. The closure of the finite set $F$ is the
union of the closures of its singletons, which gives the required
cofinality. $\blacksquare$
