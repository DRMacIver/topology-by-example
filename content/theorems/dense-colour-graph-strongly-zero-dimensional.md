---
name: Strong zero-dimensionality descends from a graph with every colour dense
kind: general
concerns: {properties: [p-space, baire, strongly-zero-dimensional]}
status: lean
lean: TopologyByExample.ColourGraph.GraphMap.Full.strongly_zero_dimensional
---
## Statement

Let $D$ be a nonempty [Baire](../properties/baire.md) [P-space](../properties/p-space.md) and $Y$ a regular second-countable
space. Suppose $X\subseteq D\times Y$ is a graph on which every
vertical value occurs over each nonempty open subset of $D$.
If $X$ is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md),
so is $Y$.

## Proof

Pull two disjoint zero sets in $Y$ back along the continuous second
projection. Separate the resulting zero sets in $X$ by a clopen set
and [descend the separation](dense-colour-graph-clopen-separator.md)
to $Y$. $\blacksquare$
