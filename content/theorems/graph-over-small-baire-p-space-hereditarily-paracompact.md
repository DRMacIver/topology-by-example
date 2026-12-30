---
name: Hereditary paracompactness for graphs over P-spaces of size at most the continuum
kind: general
concerns: {properties: [hereditarily-paracompact, baire, p-space, second-countable, cardinality-at-most-c]}
status: lean
lean: TopologyByExample.ColourGraph.GraphMap.hereditarily_paracompact
---
## Statement

Let $D$ be a $T_1$ [P-space](../properties/p-space.md) of cardinality
at most $\mathfrak c$ in which each nowhere dense subset has a clopen
neighbourhood inside each prescribed open neighbourhood. Let $Y$ be
[regular](../properties/regular.md) and
[second countable](../properties/second-countable.md). Every subspace
$X\subseteq D\times Y$ on which the first projection is injective is
[hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

Nowhere dense subsets of $D$ are closed, since each point outside one
is missed by a clopen neighbourhood of it. As $D$ is also an
[almost P-space](p-space-implies-almost-p-space.md), it is
[Baire](nodec-almost-p-space-imply-baire.md).

An arbitrary subspace is still a graph over the same ambient
factors. It suffices to prove paracompactness.

Take an open cover. Choose [disjoint horizontal strips carrying
uniform vertical refinements](graph-uniform-vertical-strips.md).
Over each strip the union of the vertical open sets is a regular
second-countable space, hence paracompact by pseudometrizability.
Refine there by a locally finite open cover and pull back along
vertical projection. Combining the refinements over the strips gives
an open refinement locally finite at every point over the union
$G$ of their horizontal sets. The set $G$ is dense open in $D$.

The set $F$ of graph points over $D\setminus G$ is closed.
Around each of its points choose a rectangle whose trace refines
the cover. The horizontal projections of these points are distinct
and form a nowhere dense set of size at most $\mathfrak c$.
Shrink the horizontal factors to [locally finite disjoint clopen
neighbourhoods](clopen-cuts-continuum-disjoint-neighbourhoods.md).
The new rectangle traces form a family locally finite everywhere
and covering $F$.

By [complete normality](graph-over-baire-p-space-completely-normal.md)
take an open neighbourhood $O$ of $F$ whose closure lies inside
the union of this second family. Remove $\overline O$ from the
first family. It is now locally finite also at the points of $F$.
Together the two families give a locally finite open refinement
of the whole cover. $\blacksquare$
