---
name: A Baire theorem for graphs with every colour dense
kind: general
concerns: {properties: [p-space, baire, second-countable]}
status: lean
lean: TopologyByExample.ColourGraph.GraphMap.Full.baire
---
## Statement

Let $D$ be a [Baire](../properties/baire.md) [P-space](../properties/p-space.md) and $Y$ a second-countable Baire space.
Suppose $X\subseteq D\times Y$ is a graph on which every vertical
value occurs over each nonempty open subset of $D$. Then $X$ is
[Baire](../properties/baire.md).

## Proof

Write a sequence of dense open subsets of $X$ as traces of open
$V_n\subseteq D\times Y$. Start with an open rectangle $H\times K$
meeting $X$. For each $n$ and each nonempty member $B$ of a fixed
countable base of $Y$, the first projection of
$V_n\cap(D\times B)$ is open and dense in $D$. Indeed $X$ meets
every nonempty open rectangle and the trace of $V_n$ is dense.

Choose $d\in H$ in all these projections by Baire. Each vertical
section of $V_n$ at $d$ is now dense open in $Y$. Choose $y\in K$
in all those sections by Baire again. The intersection of $H$ and
the horizontal sections of the $V_n$ at $y$ is an open neighbourhood
of $d$ by the P-space property. Some point of $X$ over this
neighbourhood has value $y$, as required. $\blacksquare$
