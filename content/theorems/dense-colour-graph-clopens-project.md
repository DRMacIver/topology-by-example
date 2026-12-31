---
name: Every nonempty clopen set on the graph projects onto all colours
kind: general
concerns: {properties: [p-space, baire, zero-dimensional, connected]}
status: lean
lean: TopologyByExample.ColourGraph.GraphMap.Full.clopen_projects
---
## Statement

Let $D$ be a [Baire](../properties/baire.md) [P-space](../properties/p-space.md) and $Y$ a connected regular second-countable
space. Suppose $X\subseteq D\times Y$ is a graph on which every
vertical value occurs over every nonempty open subset of $D$.
Every nonempty clopen subset $A$ of $X$ projects onto $Y$.

## Proof

Choose an open rectangle $H\times K$ meeting the graph whose trace
lies in $A$. On a nonempty open subset of $H$ membership in $A$
is [determined by a clopen subset $V$ of $Y$](dense-colour-graph-local-clopen.md).
Every colour in $K$ occurs over that open subset, so
$\varnothing\ne K\subseteq V$. Connectedness forces $V=Y$ and
every colour therefore occurs on $A$. $\blacksquare$
