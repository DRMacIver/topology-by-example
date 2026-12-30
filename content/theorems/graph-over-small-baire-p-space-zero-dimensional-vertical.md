---
name: Ultraparacompact graphs with a zero-dimensional vertical factor
kind: general
concerns: {properties: [ultraparacompact, zero-dimensional, second-countable, baire, p-space, cardinality-at-most-c]}
status: lean
lean: TopologyByExample.ColourGraph.GraphMap.ultraparacompact
---
## Statement

Let $D$ be a $T_1$ [P-space](../properties/p-space.md) of size at most
$\mathfrak c$ such that each nowhere dense subset has a clopen
neighbourhood inside each of its open neighbourhoods. Let $Y$ be
[zero-dimensional](../properties/zero-dimensional.md) and
[second countable](../properties/second-countable.md). Every subspace
$X\subseteq D\times Y$ on which the first projection is injective is
[ultraparacompact](../properties/ultraparacompact.md).

## Proof

Nowhere dense subsets of $D$ are closed, since each point outside one
is missed by a clopen neighbourhood of it. As $D$ is also an
[almost P-space](p-space-implies-almost-p-space.md), it is
[Baire](nodec-almost-p-space-imply-baire.md).

For an open cover of $X$ take [disjoint strips carrying uniform
vertical refinements](graph-uniform-vertical-strips.md). On each
strip the vertical sets of this refinement cover an open subspace
of $Y$. This subspace is zero-dimensional and Lindelöf, hence
[ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md).
Pull a disjoint vertical refinement back to the strip. Combining
the resulting disjoint families covers the graph over a dense
open subset of $D$.

Around each remaining graph point take a rectangle whose trace
refines the given cover. Shrink its vertical side to a clopen
neighbourhood. Since the horizontal projections are distinct and
form a nowhere dense set of size at most $\mathfrak c$, shrink the
horizontal sides simultaneously to [disjoint locally finite clopen
neighbourhoods](clopen-cuts-continuum-disjoint-neighbourhoods.md).
The new rectangle traces are disjoint clopen sets with clopen
union, by local finiteness. Remove that union from the first
refinement and add the new traces. This gives a disjoint open
refinement of the whole cover. $\blacksquare$
