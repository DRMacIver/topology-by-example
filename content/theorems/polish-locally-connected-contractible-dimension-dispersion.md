---
name: Countable dispersion in locally connected contractible Polish spaces of dimension at most one
kind: implication
hypotheses: [completely-metrizable, separable, locally-connected, contractible, dim-at-most-one]
conclusion: has-countable-dispersion-set
status: lean
lean: TopologyByExample.DendriteTheory.hasCountableDispersionSet_of_contractible_dimAtMostOne
---
## Statement

A [locally connected](../properties/locally-connected.md)
[contractible](../properties/contractible.md) [Polish](../properties/polish.md)
space of [dimension at most one](../properties/dim-at-most-one.md)
has a [countable dispersion set](../properties/has-countable-dispersion-set.md).
The [converse](polish-locally-connected-contractible-dispersion-dimension.md) holds as well
on locally connected contractible Polish spaces.

## Proof

An embedded circle would be a retract by the circle extension theorem,
contradicting contractibility. The space is locally path connected since
it is completely metrizable and locally connected. Thus any two distinct
points are joined by a unique arc, which lies in every connected set
containing its endpoints.

Fix a countable basis. For each pair of basic open sets for which some
point belongs to every connected set meeting both, choose one such point.

Suppose a connected set contains distinct points $x,y$. Take disjoint
connected open neighbourhoods $U,V$ of $x,y$. The arc between $x$ and $y$
contains a point $z$ outside their union. Every connected set meeting
both neighbourhoods contains $z$, since its union with $U$ and $V$ is
connected and contains the arc. Choose basic neighbourhoods of $x,y$
inside $U,V$ respectively. The point chosen for this pair therefore
belongs to the original connected set. Removing all the chosen points
leaves a totally disconnected space. $\blacksquare$
