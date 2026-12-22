---
name: Artinian spaces of dimension at most one with the fixed-point property are simply connected
kind: implication
hypotheses: [artinian, dim-at-most-one, fixed-point-property]
conclusion: simply-connected
status: lean
lean: TopologyByExample.ArtinianSpace.simplyConnected_of_fixedPoint
---
## Statement

Every [Artinian space](../properties/artinian.md) of
[covering dimension at most one](../properties/dim-at-most-one.md)
with the [fixed-point property](../properties/fixed-point-property.md)
is [simply connected](../properties/simply-connected.md).

## Proof

Pass to a [finite T₀ retract](artinian-finite-algebraic-retract.md)
which inherits the hypotheses and detects simple connectivity.
It is nonempty and connected by the fixed-point property.

Cover the retract by its inclusion-maximal principal opens, the
smallest neighbourhoods of its closed points. Each closed point lies
in just one member, which cannot be shrunk at that point. Thus the
cover already has multiplicity at most two.

Make a graph with these open sets as vertices and one edge for each
connected component of each pairwise intersection. The graph is connected.
Its incidence poset, ordered with edges below their endpoints and
given the lower set topology, is a retract. Indeed send each point
lying in just one open set to its vertex and each other point to its
intersection component. This map is continuous because the components
of the intersections are open and the inverse images of the principal
opens at vertices are the original open sets. For the section take
the defining closed point at each vertex and a point of the corresponding
component at each edge. This is continuous since every neighbourhood
of a chosen vertex point contains its chosen incident edge points.

The graph must be a tree. Otherwise take a shortest cycle in the
bipartite incidence graph, allowing two parallel edges in the original
graph to give a cycle of length four. Write its length as $2k$ and
choose an edge of the original graph as a starting node $a$ on this
cycle. At distance $d<k$ from $a$ the shortest path is unique, since
two such paths would contain a shorter cycle. Send each node at this
distance along the cycle for $d$ steps in the direction in which its
shortest path begins. There are only two choices since $a$ has degree
two. Send all remaining nodes to the opposite node of the cycle.

This fixes the cycle, since a shortcut would contradict minimality.
Adjacent nodes have distances differing by one, and below distance
$k$ their shortest paths agree up to the nearer node. Their images
are therefore equal or adjacent with the same vertex and edge types.
The map is order preserving. Following it by a rotation through two
steps gives a continuous self-map of the incidence poset without a
fixed point, a contradiction.

Finally each principal open is contractible, and every nonempty
pairwise intersection is path connected because there are no parallel
edges and the space is locally path connected. Starting at one vertex
of the tree, add the remaining open sets in order of increasing
distance. Each meets the preceding union in one path connected
intersection. The van Kampen theorem gives simple connectivity.
$\blacksquare$
