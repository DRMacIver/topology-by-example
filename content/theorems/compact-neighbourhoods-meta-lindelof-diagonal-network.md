---
name: A $\sigma$-locally finite network from compact neighbourhoods and a $G_\delta$ diagonal
kind: implication
hypotheses: [weakly-locally-compact, meta-lindelof, gdelta-diagonal]
conclusion: sigma-locally-finite-network
status: lean
lean: TopologyByExample.GDeltaSpace.sigmaNetwork_of_metaLindelof_diagonal
---
## Statement

A [weakly locally compact](../properties/weakly-locally-compact.md),
[meta-Lindelöf](../properties/meta-lindelof.md) space with a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md) has a
[$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md).

## Proof

Take a point-countable open refinement of the cover by interiors of
compact neighbourhoods. Each member inherits a
[countable network](compact-subspace-diagonal-network.md) from its
compact superset, so it is separable. Each member therefore meets
only countably many others, since any that meet it contain a point
of a fixed countable dense subset of it.

Group members joined by finite chains of intersections. Each group
is countable, and its union is open and disjoint from the other
groups' unions. Combine the countable networks within each group
and number the resulting sets by distinct natural numbers within
that group. Sets with any one number form a locally finite family,
since each point belongs to just one open group union. Together
these families form a network for the space. $\blacksquare$
