# Triangulations and motion

[Survey](README.md) · [Library](library.md) · [Examples](examples.md) · [Questions](questions.md)

The [three-dimensional theorem](../../content/theorems/triangulated-three-manifold-motion.md)
takes a triangulation and ordinary charts into open subsets of three-space.
It gives an isotopy starting at the identity which has no fixed points at
any positive time. Neither orientability, compactness, connectedness nor a
common countable base enters the construction. Boundary charts would change
the link conditions and are outside the statement.

## Applying the results

The overview import is
[`TopologyByExample.Theorems.PL`](../../lean/TopologyByExample/Theorems/PL.lean).
The names below are in `TopologyByExample.PL`. The links give narrower imports.

* [`Triangulation X V`](../../lean/TopologyByExample/Theorems/PL/Triangulation/Weak.lean)
  packages a `PreAbstractSimplicialComplex V` with a homeomorphism from its
  weak realisation to the given space. The labels may live in another universe
  and some may be unused. For `T : Triangulation X V` and
  `h : ∀ x : X, LocalModels.At x (Fin 3 → ℝ)`, use
  [`T.motion_of_three h`](../../lean/TopologyByExample/Theorems/PL/ThreeManifold.lean)
  or `T.not_homeomorphismFixedPointProperty_of_three h`.
* With a chosen `ChartedSpace E X` over a finite-dimensional real normed space,
  [`T.motion_of_chartedSpace E hd`](../../lean/TopologyByExample/Theorems/PL/Triangulation/Charted.lean)
  needs only `hd : Module.finrank ℝ E = 3`. The same file gives
  `FiniteTriangulation.sphere n` on `Fin (n + 2)` for `EuclSphere n`.
* A [finite triangulation](../../lean/TopologyByExample/Theorems/PL/Triangulation/Basic.lean) uses ordinary barycentric
  coordinates. Use `T.toTriangulation` to pass to the weak topology. In the
  other direction, for compact `X`, `T.finitelyTriangulable` supplies a
  finite presentation after discarding unused labels. `FinitelyTriangulable X`
  is a proposition and entails `CompactSpace X` and `CWComplexSpace X`.
* For a finite presentation the [small motion theorems](../../lean/TopologyByExample/Theorems/PL/Triangulation/Small.lean)
  control the whole path using a prescribed neighbourhood of the diagonal
  or any positive metric bound. The [Euler criterion](../../lean/TopologyByExample/Theorems/PL/Triangulation/Euler.lean)
  concerns the endpoint and requires a connected nonempty space.
  [Odd-dimensional vanishing](../../lean/TopologyByExample/Theorems/PL/Triangulation/Odd.lean) itself has no connectedness
  hypothesis.

## Independent parts of the proof

1. **Realisation.** A compact subset of a weak realisation meets only finitely
   many open simplices. In particular,
   [local compactness detects finite stars](../../lean/TopologyByExample/Theorems/PL/Weak/FiniteStars.lean).
   [Barycentric subdivision](../../lean/TopologyByExample/Theorems/PL/Subdivision/Homeomorph.lean) works for an arbitrary
   vertex set. The [parameter theorem](../../lean/TopologyByExample/Theorems/PL/Weak/Parameter.lean) lets us check
   continuity simplex by simplex even with a locally compact parameter.
2. **Recognition.** At the barycentre of each face the
   [space of directions](../../lean/TopologyByExample/Theorems/PL/Manifold/Directions.lean) has the homotopy type of a
   sphere. This is enough for the
   [codimension-one incidence count](../../lean/TopologyByExample/Theorems/PL/Manifold/Pairing.lean) in every positive
   dimension. In dimension three, [one chart at a vertex](../../lean/TopologyByExample/Theorems/PL/LocalStar/Vertex.lean)
   determines the combinatorics required of its link. The
   [global criterion](../../lean/TopologyByExample/Theorems/PL/LocallyFinite/Recognition.lean) uses finite restrictions
   containing full vertex stars, so Euler sums are always finite.
3. **Discs and spheres.** A [shelling of the vertex deletion](../../lean/TopologyByExample/Theorems/PL/Surface/Puncture.lean)
   and [bistellar changes](../../lean/TopologyByExample/Theorems/PL/Bistellar/Homeomorphism.lean) identify the deletion with
   a cone on its actual boundary. This relative conclusion lets the construction
   use both halves of the sphere with a common equator. It also gives the
   [sphere homeomorphism](../../lean/TopologyByExample/Theorems/PL/Sphere/Classification.lean).
4. **Matching.** The [pairing](../../lean/TopologyByExample/Theorems/PL/InfiniteMatching/Infinite.lean) matches every
   face to an incident face of adjacent dimension. The
   [two Hall inequalities](../../content/theorems/simplicial-three-manifold-matching.md)
   use the incidence counts and the subgraph bound in each finite link.
   No acyclicity of the matching is required.
5. **Motion.** In an order complex, [reparametrisation of cumulative weights](../../lean/TopologyByExample/Theorems/PL/Motion/Flow.lean)
   moves every point except the vertices. A second isotopy slides along
   all the matched edges in disjoint regions. Their [comparison](../../lean/TopologyByExample/Theorems/PL/Motion/Compare.lean)
   gives a pair of maps with no coincidences, so following the first by
   the inverse of the second removes every fixed point. The finite
   [matched poset theorem](../../lean/TopologyByExample/Theorems/PL/Motion/Matched.lean) and its
   [local version](../../lean/TopologyByExample/Theorems/PL/LocallyFinite/Matching.lean) apply to any poset with the
   stated matching and transverse coordinates.

## Scope

The motion is proved as a topological isotopy, with joint continuity of
evaluation and inverse evaluation. A triangulation of the space alone gives
no certificate that a chosen self-map is piecewise linear. In particular,
the [collar used in the splitting](../../lean/TopologyByExample/Theorems/PL/Realization/Collar.lean) uses normalised
coordinates.

For the [compact connected CW study](examples.md) the remaining step
along this route to TBE-OP-11643 is the existence of a triangulation for the
topological three-manifold obtained from homogeneity. The simplicial
argument assumes that step, a known theorem of Moise which is not yet in the library. It does not change the recorded CW assignments
or earn a solution award.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
