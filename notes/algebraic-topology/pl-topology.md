# Triangulations and motion

[Survey](README.md) · [Library](library.md) · [Examples](examples.md) · [Questions](questions.md)

The [three-dimensional theorem](../../content/theorems/triangulated-three-manifold-motion.md)
takes a triangulation and ordinary charts into open subsets of three-space.
It gives an isotopy starting at the identity which has no fixed points at
any positive time. Neither orientability, compactness, connectedness nor a
common countable base enters the construction. Boundary charts would change
the link conditions and are outside the statement.

For a compact Hausdorff space locally homeomorphic to three-space,
[finite triangulation](../../content/theorems/closed-three-manifold-triangulation.md)
is automatic. Thus every closed topological three-manifold admits a
[CW structure](../../content/theorems/closed-three-manifold-cw.md), has
[Euler characteristic zero](../../content/theorems/closed-three-manifold-euler.md)
and admits an [arbitrarily small isotopy](../../content/theorems/closed-three-manifold-motion.md)
moving every point at every positive time.

## Starting with topological charts

* [Moise](../../lean/TopologyByExample/Theorems/PL/Moise.lean) gives
  `PL.finitelyTriangulable_of_three`. With a charted space modelled on
  three-dimensional Euclidean space one can instead use
  `PL.finitelyTriangulable_of_chartedSpace_three`.
  [The general reduction](../../lean/TopologyByExample/Theorems/PL/Approximation.lean)
  works in any dimension admitting PL approximation.
  [PL approximation in dimension three](../../lean/Moise/README.md)
  permits gluing PL atlases along open overlaps. The resulting PL
  manifold has a finite geometric triangulation by compactness.
* [Geometric comparison](../../lean/TopologyByExample/Theorems/PL/Geometric/Triangulation.lean)
  turns the vertices and faces of a finite geometric simplicial complex into
  a finite abstract triangulation. If two barycentric vectors map to the
  same point, represent it on the intersection of their supporting
  simplices and use affine independence twice. This comparison works
  over a Hausdorff real topological vector space in any dimension.
* [ClosedThree](../../lean/TopologyByExample/Theorems/PL/ClosedThree.lean)
  applies the results below. Use `PL.motion_in_of_three` for an open
  neighbourhood of the diagonal or `PL.small_motion_of_three` for
  a metric bound. The [homology applications](../../lean/TopologyByExample/Theorems/PL/ThreeHomology.lean)
  remove the CW and fixed-point hypotheses from the earlier torsion
  and multiplication arguments.

The import for a specific application is
`TopologyByExample.Theorems.PL.ClosedThree` or
`TopologyByExample.Theorems.PL.EulerCriterion`. The overview import
below keeps the simplicial constructions independent of the
[triangulation library](../../lean/Moise/README.md).

## Starting with a triangulation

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

## Fixed points on homogeneous complexes

On any nonempty compact connected topological manifold without
boundary with a CW structure, the [Euler criterion](../../lean/TopologyByExample/Theorems/PL/EulerCriterion.lean)
characterises when the identity is isotopic to a fixed-point-free
homeomorphism. The proof by cancelling opposite indices applies
in dimensions at least four. The three-dimensional proof uses the
two isotopies above and requires no control of returns of a
prescribed arc.

The [answer to TBE-OP-11643](../../lean/TopologyByExample/OpenProblems/Resolved/CWHomeomorphism.lean)
uses the criterion on a compact homogeneous CW-complex. A point of
a top-dimensional open cell supplies Euclidean coordinates, which
homogeneity transports everywhere. A counterexample would have to
be nonempty and connected since every homeomorphism would have a
fixed point. The [study](examples.md) loses 21 candidates.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
