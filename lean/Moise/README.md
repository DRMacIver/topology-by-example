# Triangulation in dimension three

This directory contains the part of the DifferentialGeometry contributors'
[v1.0.0 release](https://github.com/qinz1yang/differential-geometry/tree/260d78bde1734eea2c25ed8b015c254d680f481f)
used for piecewise linear approximation and triangulation. Its Git revision is
`260d78bde1734eea2c25ed8b015c254d680f481f`. The release uses Lean and Mathlib
v4.36.0. For background on the formalization see Ziyang Qin, Yuan Liao,
Ayush Khaitan and Bennett Chow, [A Lean Formalization of the Hamilton–Perelman
Proof of the Three-Dimensional Poincaré Conjecture](https://arxiv.org/abs/2609.33842v1).
The revision above is the source of the Lean files here.

## What the proof uses

All three entry points are in `DifferentialGeometry.Topology.PiecewiseLinear`.

1. [Approximation/Manifold](DifferentialGeometry/Topology/PiecewiseLinear/Approximation/Manifold.lean)
   gives `plApproximation_three`. An open homeomorphism between PL manifolds
   of dimension three can be approximated by a PL homeomorphism with the same
   source and target. The allowed error can vary continuously with the point.
2. [ChartGluing](DifferentialGeometry/Topology/PiecewiseLinear/ChartGluing.lean)
   gives `exists_chartedSpace_hasGroupoid_plGroupoid_of_plApproximation`.
   Starting with ordinary charts on a compact Hausdorff manifold, this uses
   approximation on overlaps to construct an atlas with PL changes of charts.
   The topology of the manifold stays fixed.
3. [TriangulationExistence](DifferentialGeometry/Topology/PiecewiseLinear/TriangulationExistence.lean)
   gives `exists_pLPiece_univ` for a nonempty compact Hausdorff PL manifold.
   The resulting [piece](DifferentialGeometry/Topology/PiecewiseLinear/PLPiece/Defs.lean)
   supplies a finite geometric simplicial complex in a Euclidean space
   and a continuous bijection from its underlying space to the manifold.

The [barycentric comparison](../TopologyByExample/Theorems/PL/Geometric/Triangulation.lean)
is part of Topology by Example. It identifies such a complex with the
realization used for the constructions of homeomorphisms. Compactness and
the Hausdorff condition give continuity of the inverse. The empty space
has its own triangulation with no vertices.

[Approximation](../TopologyByExample/Theorems/PL/Approximation.lean)
combines steps 2 and 3 with this comparison in any dimension admitting
PL approximation. [Moise](../TopologyByExample/Theorems/PL/Moise.lean)
applies step 1 in dimension three. The [closed manifold applications](../TopologyByExample/Theorems/PL/ClosedThree.lean)
use the resulting triangulation to construct an isotopy of the original
space. The simplicial construction itself can be imported separately
through [PL](../TopologyByExample/Theorems/PL.lean).

## Changes from the release

* The source files are built as the `DifferentialGeometry` library by the
  enclosing [Lake package](../lakefile.toml), using its pinned Mathlib.
  No second Lake package, downloaded proof objects or upstream build
  scripts are needed.
* We stop at the construction of a PL atlas. We omitted the subsequent
  construction of a smooth structure, Ricci flow and the Poincaré theorem.
  Some files combine several arguments. For example, we retained the
  degree-one Hurewicz argument for a space homotopy equivalent to a circle,
  the top Betti number calculation with coefficients modulo two and the
  polygonal arc collars. Unused higher Hurewicz theorems, smooth fundamental
  classes and sections about smooth extensions were removed.
* We separated general position into coface, fibre, vertex perturbation,
  preimage and extension arguments. The basic orientation, relative
  subdivision, gluing and subdivision arguments also have separate
  modules. The original module names re-export the retained results.
* The [component closure argument](DifferentialGeometry/Topology/Connected/ComponentIn.lean)
  proves its inclusion directly. This avoids declaring a second
  `IsClosed.connectedComponentIn` when the simplicial theory and the
  planar topology library in [ComplexDynamics](../ComplexDynamics/README.md)
  are imported together.
* Adaptations to the local pin include renamed lemmas, explicit conversions
  of homeomorphisms and paths to continuous maps, the direction of the
  commutative square in `cokernel.map`, and changes to extensionality and
  elaboration of the homology arguments. Files changed here carry a notice.
  Original attributions are retained.

## Provenance

The [licence](LICENSE) and [notice](NOTICE) are from DifferentialGeometry.
The notice covers the complete release. The following three third-party
source trees contribute code to this selection. All use Apache-2.0.

* [Schoenflies](DifferentialGeometry/External/Schoenflies/), by Álvaro Begué,
  derives from [schoenflies-lean](https://github.com/alonamaloh/schoenflies-lean/tree/05a43d29cde026618777db3d4e4316204ccca237).
  See its [licence](DifferentialGeometry/External/Schoenflies/LICENSE) and
  [change record](DifferentialGeometry/External/Schoenflies/MODIFICATIONS.md).
* [CanonicalTopology](DifferentialGeometry/External/CanonicalTopology/)
  derives from Ayush Khaitan and contributors' `canonical-topology/Poincare`
  at `4ca15d0de4c41f22bccc635a15178dfac88336bf`. See its
  [licence](DifferentialGeometry/External/CanonicalTopology/LICENSE),
  [source map](DifferentialGeometry/External/CanonicalTopology/SOURCE_MAP.json)
  and [change record](DifferentialGeometry/External/CanonicalTopology/MODIFICATIONS.md).
* [ClassificationOfSurfaces](DifferentialGeometry/External/ClassificationOfSurfaces/)
  incorporates work by the ClassificationOfSurfaces contributors, Steven
  Sivek and Kai Lam. The [change record](DifferentialGeometry/External/ClassificationOfSurfaces/MODIFICATIONS.md)
  identifies the [base revision](https://github.com/mccorvie/classification-of-surfaces/tree/e3c7230fe78d7b056a415d9ecae6f77887046b32)
  and [further planar arguments](https://github.com/mccorvie/classification-of-surfaces/tree/54ad4d8ec0408e71da2247daed5ecee2a574f7ec).
  See the [licence](DifferentialGeometry/External/ClassificationOfSurfaces/LICENSE).

The source maps and change records describe the upstream integrations.
Their file lists, checksums and references to archived sources refer to
that stage. We include the selected Lean sources and attribution records.

This port was made by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
