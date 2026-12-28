---
name: Disjoint hyperconnected open sets in nodec $k_1$-spaces
kind: general
concerns:
  properties: [nodec, k1-space, hyperconnected, discrete]
status: lean
lean: TopologyByExample.NodecSpace.disjoint_cover
---
## Statement

Every [nodec](../properties/nodec.md)
[$k_1$-space](../properties/k1-space.md) $X$ has a pairwise disjoint
family of nonempty [hyperconnected](../properties/hyperconnected.md)
open sets whose union is dense and whose complement is closed
and [discrete](../properties/discrete.md).

## Proof

Let $O$ be the union of all hyperconnected open sets.
Every subset of $X\setminus O$ intersects each compact set
in [finitely many closed points](nodec-compact-hyperconnected.md).
The $k_1$ property makes every such subset closed in $X$.

Thus $O$ is dense. Otherwise take a point in a nonempty open
set disjoint from $O$. Removing the other points of that set
would leave an open singleton, itself hyperconnected.

By Zorn's lemma choose a maximal disjoint family of nonempty
hyperconnected open sets, taking unions along chains of families.
Its union is dense, since any nonempty open set meets $O$ and
thus contains a nonempty open subset of some hyperconnected open
set. This subset is itself hyperconnected, so it cannot miss
the entire family. The complement of the union is closed and
nowhere dense, hence [discrete](nodec-iff-nowhere-dense-discrete.md).
$\blacksquare$
