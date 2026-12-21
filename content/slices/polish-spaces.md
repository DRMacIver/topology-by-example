---
name: Polish spaces
ambient:
- completely-metrizable
- separable
properties:
- connected
- path-connected
- locally-connected
- biconnected
- has-dispersion-point
- totally-path-disconnected
- totally-disconnected
- totally-separated
- zero-dimensional
- scattered
- discrete
- punctiform
- has-countable-dispersion-set
- contractible
- fixed-point-property
- compact
- locally-compact
- sigma-compact
- nowhere-locally-compact
- has-isolated-point
- homogeneous
- bihomogeneous
- countable-dense-homogeneous
- admits-topological-group-structure
- rigid
- linearly-orderable
- embeddable-in-real-line
- dim-at-most-one
- finite-dimensional
- countable-dimensional
- weakly-infinite-dimensional
order: 10
sparse:
  witnesses: certificates/polish-spaces/witnesses.json
  allow_unresolved: true
---
This work-in-progress collection investigates thirty-one properties of
[completely metrizable](../properties/completely-metrizable.md)
[separable](../properties/separable.md) (Polish) spaces, organised into five groups:

- eleven connectedness and disconnectedness properties:
  [connected](../properties/connected.md), [path connected](../properties/path-connected.md),
  [locally connected](../properties/locally-connected.md),
  [biconnected](../properties/biconnected.md),
  [has a dispersion point](../properties/has-dispersion-point.md),
  [totally path disconnected](../properties/totally-path-disconnected.md),
  [totally disconnected](../properties/totally-disconnected.md),
  [totally separated](../properties/totally-separated.md),
  [zero-dimensional](../properties/zero-dimensional.md),
  [scattered](../properties/scattered.md) and [discrete](../properties/discrete.md);
- four Polish connectedness and homotopy properties:
  [punctiform](../properties/punctiform.md),
  [has a countable dispersion set](../properties/has-countable-dispersion-set.md),
  [contractible](../properties/contractible.md) and
  [fixed-point property](../properties/fixed-point-property.md);
- five compactness and local structure properties:
  [compact](../properties/compact.md), [locally compact](../properties/locally-compact.md),
  [$\sigma$-compact](../properties/sigma-compact.md),
  [nowhere locally compact](../properties/nowhere-locally-compact.md) and
  [has an isolated point](../properties/has-isolated-point.md);
- five homogeneity and group-structure properties:
  [homogeneous](../properties/homogeneous.md), [bihomogeneous](../properties/bihomogeneous.md),
  [countable dense homogeneous](../properties/countable-dense-homogeneous.md),
  [admits a topological group structure](../properties/admits-topological-group-structure.md) and
  [rigid](../properties/rigid.md);
- six order and dimension properties:
  [linearly orderable](../properties/linearly-orderable.md),
  [embeddable in the real line](../properties/embeddable-in-real-line.md),
  [covering dimension at most one](../properties/dim-at-most-one.md),
  [finite-dimensional](../properties/finite-dimensional.md),
  [countable-dimensional](../properties/countable-dimensional.md) and
  [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md).

Every Polish space is second countable, paracompact, perfectly normal, Baire and hereditarily
Lindelöf; restricting to this ambient class collapses the standard separation, countability and
covering hierarchies and concentrates attention on homotopy, local compactness, homogeneity,
groupability, orderability and infinite-dimensional theory.

A connected countable dense homogeneous Polish
space is [strongly $2$-homogeneous](../theorems/connected-polish-cdh-implies-strongly-2-homogeneous.md).
More generally, any homogeneous countable dense homogeneous Polish space
[allows any two points to be swapped](../theorems/homogeneous-polish-cdh-implies-bihomogeneous.md).

In any countable dense homogeneous Polish space, points in different
components [can be separated by a clopen set](../theorems/separable-cdh-quasicomponents.md).
In particular, total disconnectedness implies total separation in this class.

A homogeneous Polish space with a cut point is
[homeomorphic to the real line](../theorems/homogeneous-polish-cut-point-characterisation.md).
For example, the wedge of two [pseudo-arcs](../spaces/pseudo-arc/index.md)
is compact and [has a cut point](../theorems/wedge-has-cut-point.md),
so it cannot be homogeneous.

In a locally connected contractible Polish space,
[a countable dispersion set forces dimension at most one](../theorems/polish-locally-connected-contractible-dispersion-dimension.md),
and [the converse holds](../theorems/polish-locally-connected-contractible-dimension-dispersion.md).
In either case there is a unique arc between any two distinct points.

Two embeddings constrain locally compact Polish groups. A nontrivial connected
component gives [an arc through the identity](../theorems/locally-compact-group-arc.md).
Infinite covering dimension gives [a closed Hilbert cube](../theorems/locally-compact-group-hilbert-cube.md),
so [weak infinite dimensionality forces finite dimension](../theorems/locally-compact-group-weakly-infinite-dimensional-implies-finite-dimensional.md).

## Examples in ZFC

The examples include named Polish spaces and
operator constructions built from them, spanning manifolds and real-line subspaces
([circle](../spaces/circle/index.md), [torus](../spaces/torus/index.md),
[plane](../spaces/plane/index.md), [real line](../spaces/real-line/index.md),
[real line plus a point](../spaces/real-line-plus-point/index.md)), zero-dimensional Polish
models ([Cantor set](../spaces/cantor-set/index.md), [Baire space](../spaces/baire-space/index.md),
[metric fan](../spaces/metric-fan/index.md),
[discrete rational extension](../spaces/discrete-rational-extension/index.md)), continua and
pathological curves ([comb space](../spaces/comb-space/index.md),
[Hawaiian earring](../spaces/hawaiian-earring/index.md),
[topologist's sine curve](../spaces/topologists-sine-curve/index.md),
[closed topologist's sine curve](../spaces/closed-topologists-sine-curve/index.md)),
rigid dendrites ([rigid compact dendrite](../spaces/rigid-dendrite/index.md),
[open rigid dendrite](../spaces/open-rigid-dendrite/index.md)), and infinite-dimensional spaces
([disjoint union of finite cubes](../spaces/disjoint-cubes/index.md),
[one-point compactification of disjoint finite cubes](../spaces/compact-cubes/index.md),
[Hilbert cube with an attached interval](../spaces/hilbert-cube-with-tail/index.md),
[countable power of the real line](../spaces/real-power/index.md)).

In the [arcless frame](../spaces/arcless-frame/index.md), every path is
constant, but cyclic permutation of the four coordinates moves every
point. The frame is compact and connected and has a countable dispersion set.
Its [nontrivial point stabilizers](../spaces/arcless-frame/nontrivial-point-stabilizers.md)
also [rule out rigidity](../theorems/wedge-nontrivial-point-stabilizers.md)
when the frame is wedged with any nonempty Polish space.

The [marked railway tree](../operators/marked-railway.md) illustrates
the distinction between total disconnectedness and total separation.
Over an infinite totally separated Polish space it is
[Polish](../theorems/marked-railway-topology.md), rigid and totally
disconnected. Its [finite markers](../theorems/marked-railway-markers.md)
are the nonsingleton quasi-components. The closed root determines the
[dimension bounds above zero](../theorems/marked-railway-dimension.md).

The [double away from a dispersion point](../operators/dispersion-double.md)
shows how the choice of gluing points affects connectedness.
Two copies of the [complete Erdős dispersion space](../spaces/complete-erdos-dispersion-space/index.md)
joined away from their dispersion points still have the
[fixed-point property](../theorems/dispersion-double-fixed-point-property.md),
but [fail to be biconnected](../theorems/dispersion-double-connectedness.md).
Starting with the [rigid marked tree over the natural numbers](../spaces/marker-tree-nat-rigid/index.md)
and choosing different gluing points gives a
[rigid example](../theorems/dispersion-double-rigidity.md).

Joining two copies at two points in opposite orders gives the cycle
in the [dispersion cycle construction](../operators/dispersion-cycle.md).
Exchanging the copies interchanges the junctions. Attaching a third
copy at one junction retains a
[fixed-point-free map](../theorems/dispersion-cycle-fixed-points.md)
by retraction. The choice of attachment site on this copy ensures
that [rigidity is preserved and reflected](../theorems/dispersion-cycle-rigidity.md).
The resulting space is [punctiform](../theorems/dispersion-cycle-connectedness.md)
and retains the [dimension bounds](../theorems/dispersion-cycle-dimension.md)
of the original space.

The [cone](../operators/uniform-cone.md) gives two contrasting
infinite-dimensional examples. Over the
[Rubin–Schori–Walsh space](../spaces/rsw-space/index.md) it has the
[fixed-point property](../theorems/uniform-cone-fixed-point-property.md)
and is strongly infinite-dimensional. Over
[Pol's compactum](../spaces/pol-compactum/index.md) it is
[weakly infinite-dimensional](../theorems/uniform-cone-weakly-infinite-dimensional.md)
but fails to be [countable-dimensional](../theorems/uniform-cone-countable-dimensional.md).
The latter construction uses the
[product theorem](../theorems/product-weakly-infinite-dimensional-countable-dimensional.md)
on the part of positive height.

The [arcless resolution of Pol's compactum](../spaces/arcless-pol-compactum/index.md)
gives a connected compact example with the same two dimension properties
in which [every path is constant](../spaces/arcless-pol-compactum/totally-path-disconnected.md).
Its wedge with the [arcless frame](../spaces/arcless-frame/index.md)
admits a [nonidentity homeomorphism](../theorems/wedge-nontrivial-point-stabilizers.md)
and a [fixed-point-free continuous map](../theorems/wedge-fixed-point-property.md).
The [frame attachment](../operators/frame-attachment.md) gives a rigid
example with a fixed-point-free continuous map.

The [Peano extension of Pol's compactum](../spaces/peano-pol-compactum/index.md)
has the same two dimension properties and is both path connected and
[locally connected](../spaces/peano-pol-compactum/locally-connected.md).
Its wedge with a circle [fails the fixed-point property](../theorems/wedge-fixed-point-property.md).
On the other hand, the cone on the arcless resolution
[has the fixed-point property](../theorems/uniform-cone-fixed-point-property.md).

The [complete rationally branching tree](../spaces/complete-q-branching-tree/index.md)
has both [pointed contractions](../spaces/complete-q-branching-tree/pointed-contractions.md)
and [nontrivial point stabilizers](../spaces/complete-q-branching-tree/nontrivial-point-stabilizers.md)
at every point. Wedging it with a nonempty contractible Polish space
[preserves contractibility](../theorems/wedge-pointed-contractions.md)
and [rules out rigidity](../theorems/wedge-nontrivial-point-stabilizers.md).

The [repeated dense attachment](../operators/dense-attachment.md)
of that tree to the Hilbert cube is
[nowhere locally compact](../theorems/dense-attachment-topology.md).
It retains the [fixed-point property](../theorems/dense-attachment-fixed-points.md)
and [strong infinite dimension](../theorems/dense-attachment-dimension.md)
of the cube. Exchanging two copies attached at the same point gives a
[nonidentity homeomorphism](../theorems/dense-attachment-separation.md).

The [arcless attachment](../operators/arcless-attachment.md) uses
a tree of pseudo-arcs to [force rigidity](../theorems/arcless-attachment-rigidity.md)
while preserving [total path disconnectedness](../theorems/arcless-attachment-connectedness.md),
[dimension bounds of at least one](../theorems/arcless-attachment-dimension.md)
and the [fixed-point property](../theorems/arcless-attachment-fixed-points.md).
To force dimension greater than one, one can take a
[product with a nondegenerate continuum](../theorems/product-connected-continuum-dimension.md).
A nondegenerate connected subset in the other factor suffices, even
if it contains no nondegenerate compact connected subset.

In the [frame attachment](../operators/frame-attachment.md), the
building blocks are frames whose edges are minimal continua joining
their endpoints. The [rigidity argument](../theorems/frame-attachment-rigidity.md)
still works. This construction preserves
[countable dispersion](../theorems/frame-attachment-dispersion.md)
and always admits a [fixed-point-free self-map](../theorems/frame-attachment-fixed-points.md).

For the [pruned frame attachment](../operators/pruned-frame-attachment.md),
first delete a countable dense set of infinite branches from the model
tree. Then choose distinct surviving noncut points as roots and attach
copies of the pruned tree.
It is [nowhere locally compact](../theorems/pruned-frame-attachment-topology.md),
and [puncture counts](../theorems/pruned-frame-attachment-rigidity.md)
still distinguish the marks. The dimension argument uses the
[bound for arbitrary subspaces](../theorems/dispersion-sigma-compact-subspace-dimension.md)
of a $\sigma$-compact metric space with countable dispersion.

A nonempty homogeneous locally connected Polish space with countable
dispersion [admits a compatible group structure](../theorems/homogeneous-polish-dispersion-admits-group.md).
If it has no isolated points, it has [local real coordinates](../theorems/homogeneous-dispersion-one-manifold.md).
Its components are then open copies of the same line or circle, and
the discrete component index can be made into a cyclic group.

## Status of the classification

The classification is partial. A combination left unresolved may still
have a known example or obstruction in the literature.

A locally connected Polish space with countable dispersion and the
[fixed-point property](../problems/polish-fixed-point-countable-dispersion-dimension.md)
is contractible and has dimension at most one. The dimension bound for
[contractible spaces with countable dispersion without local connectedness](../problems/polish-contractible-countable-dispersion-dimension.md)
remains open, even though it holds for certain
[countable closed covers](../theorems/contractible-dispersion-closed-cover.md).

Other questions concern [local connectedness in connected CDH spaces](../problems/polish-connected-cdh-local-connectedness.md),
[biconnected spaces without a dispersion point](../problems/polish-biconnected-no-dispersion-point.md)
and [fixed points and dimension in spaces with a dispersion point](../problems/polish-dispersion-point-fixed-points.md).
