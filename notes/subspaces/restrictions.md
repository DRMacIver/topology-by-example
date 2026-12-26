# What passes along an inclusion?

Let $e:Y\to X$ be a topological embedding and $A=e[Y]$. Throughout, imposing
two conditions on $A$ refers to one choice of $e$. All the results below
can be used without choosing set-theoretic hypotheses. The
[query registry](../../src/topology_by_example/query_relations.py) gives
the precise property names, the guards on each endpoint and the Lean terms.
The [map lemmas](../../lean/TopologyByExample/Theorems/SubspaceMaps.lean)
control what happens to the image under composition.

## Restricting tests

* A continuous injection pulls back separating functions, singleton tests
  and suitable tests on the diagonal. Inducing the topology also lets us
  restrict local bases and separating neighbourhoods. In particular,
  a coarser separable metrizable topology on $X$ induces one on $Y$.
  See [Separation](../../lean/TopologyByExample/Theorems/Subspaces/Separation.lean).
* A compact subset of $Y$ is compact in $X$. If $A$ is closed, compact
  subsets of $X$ also have compact preimages. This distinction explains
  why a condition on the images of compact test maps can restrict to
  arbitrary subspaces while a condition that such maps detect all closed
  sets can need a hypothesis on $A$. See
  [CompactTests](../../lean/TopologyByExample/Theorems/Subspaces/CompactTests.lean).
* For a closed embedding, lift each member of an open cover of $Y$ to an
  ambient open set, adjoining the exterior of $A$. An extra exterior set
  covers the empty case. Take traces of a refinement and discard empty
  traces. Point finiteness, local finiteness and their countable variants
  survive. Doing the lifting one move at a time works for selection games,
  including strategies with restricted memory. See
  [Refinements](../../lean/TopologyByExample/Theorems/Subspaces/Refinements.lean)
  and [Selection](../../lean/TopologyByExample/Theorems/Subspaces/Selection.lean).
* Open images allow local choices to be made inside $A$. An ordered
  neighbourhood can first be shrunk to a convex open set. The strong
  Choquet game can be played entirely in the open set, starting with
  the first move. For a clopen image every connected set meeting the
  image lies wholly in it, since the image and its complement would
  otherwise separate the set. For a nonempty
  clopen image we can also retract the entire space onto the image by
  sending the exterior to a fixed point. Pulling two disjoint zero sets
  back by this retraction preserves disjointness. See
  [Charts](../../lean/TopologyByExample/Theorems/Subspaces/Charts.lean),
  [Open](../../lean/TopologyByExample/Theorems/Subspaces/Open.lean),
  [Neighbourhoods](../../lean/TopologyByExample/Theorems/Subspaces/Neighbourhoods.lean)
  and [Clopen](../../lean/TopologyByExample/Theorems/Subspaces/Clopen.lean).

## Locally closed images

If $A$ is locally closed, $A\cup(X\setminus\overline A)$ is open. Thus one
can choose local tests at points of $A$ avoiding the boundary
$\overline A\setminus A$. For example an ambient weak base restricts to
a weak base by taking traces. To see that it detects open sets, adjoin
the exterior of $\overline A$ to the proposed relatively open set and
use the ambient test. One can also factor $e$ through a closed subspace
in which the image is open. In particular sequentiality, weak first
countability, symmetrizability and pseudoradiality pass to locally closed
subspaces. See [LocallyClosed](../../lean/TopologyByExample/Theorems/Subspaces/LocallyClosed.lean).

For a subset $S$ of $A$, take its saturation in $X$, the intersection
of the open sets containing it. Within $\overline A$ this is exactly
the saturation in $A$. In fact the ambient open set above keeps it
away from the boundary. This allows compact saturated sets and filtered
families to be tested in the larger space.
[Saturation](../../lean/TopologyByExample/Theorems/Subspaces/Saturation.lean)
handles coherence, core compactness, the $d$-space property of domain
theory and well-filteredness.

## Using density in either direction

A nonempty ambient open set has nonempty trace on a dense subspace.
In particular two open sets with disjoint traces must themselves be
disjoint. This gives the countable chain condition in either direction.
Regular open sets have regular open traces. A countable $\pi$-base
restricts to one on the dense subspace. For the converse, if $X$ is
semiregular, choose open representatives for the members of a $\pi$-base
of $Y$. Every nonempty open set in $X$ contains a nonempty regular
open set. An open representative whose trace lies inside that regular
open set is contained in its closure, hence in the regular open set itself.
See [Traces](../../lean/TopologyByExample/Theorems/Subspaces/Traces.lean)
and [PiBases](../../lean/TopologyByExample/Theorems/Subspaces/PiBases.lean).

In the other direction a continuous real function bounded on the dense
image has the same bound everywhere, so pseudocompactness goes from
$Y$ to $X$. Separability, connectedness, weak Lindelöfness and the Baire
property also pass to the ambient space.
[Dense](../../lean/TopologyByExample/Theorems/Subspaces/Dense.lean) gives
the precise hypotheses. Every isolated point of $X$ belongs to $A$.
If $X$ is $T_1$, isolation in $A$ also implies isolation in $X$, since
an open set with singleton trace loses its entire trace on removing
that closed point. See [Points](../../lean/TopologyByExample/Theorems/Subspaces/Points.lean).

## Arbitrary subspaces of particular spaces

* Every path component of a subspace of a biconnected space is contractible.
  Indeed the component is a connected subspace, hence itself biconnected,
  and we can apply the contraction theorem for path connected biconnected
  spaces. Based cubes of positive dimension lie in one path component.
  Thus the fundamental group at each point and all higher homotopy groups
  vanish. This applies in particular in the presence of a dispersion point.
  There is also a well-filteredness test on irreducible closed subspaces,
  which are connected and therefore still biconnected. If $X$ has a
  dispersion point, every subspace is quasi-sober. See
  [Biconnected](../../lean/TopologyByExample/Theorems/Subspaces/Biconnected.lean)
  and [Dispersion](../../lean/TopologyByExample/Theorems/Subspaces/Dispersion.lean).
* A locally ordered chart gives a generalized ordered chart on the
  subspace. Local connectedness of the subspace suffices to recover
  locally ordered charts. Even without local connectedness, the subspace
  is aspherical and its fundamental groups and homology have no torsion.
  See [LocalOrder](../../lean/TopologyByExample/Theorems/Subspaces/LocalOrder.lean).
* Every subspace of an ordinal is linearly orderable. The inherited order
  can give the wrong topology at a point isolated from the left in the
  subspace but preceded by no greatest element. Reversing suitable
  intervals repairs these cuts. The same subspaces are cozero complemented
  by a separate argument using the first subsequent point of a given
  cozero set. See [OrdinalOrder](../../lean/TopologyByExample/Theorems/Subspaces/OrdinalOrder.lean)
  and [OrdinalCozero](../../lean/TopologyByExample/Theorems/Subspaces/OrdinalCozero.lean).
* For a subspace of a CW complex, intersect the subspace with the closed
  layers in the cell decomposition. The pieces in one layer lie in
  individual cells and are relatively open and disjoint. Solve partition
  problems separately in each Euclidean piece and apply the closed cover
  theorem. This gives [weak infinite dimension](../../lean/TopologyByExample/Theorems/Subspaces/CWDimension.lean)
  even for a subspace which is not a subcomplex.
* The [D-space theorem for Corson compacta](corson.md) uses closed discrete
  kernels for assignments of neighbourhoods. Every subspace of a
  symmetrizable space also has this D-space property. In the latter case
  lift the assigned open sets to $X$ and select points in increasing order
  of the symmetric ball index needed at each point, breaking ties by a
  well-order. Keep a point only if earlier selections do not cover it.
  Testing openness in the union of the lifted sets shows that every
  subset of the selected points is relatively closed. See
  [Symmetric](../../lean/TopologyByExample/Theorems/Subspaces/Symmetric.lean).

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
