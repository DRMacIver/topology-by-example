# Library guide

[Survey](README.md) · [Examples](examples.md) · [Questions](questions.md) · [Inventory](verification.md)

## The predicates

The property pages give the exact predicates and their Lean names.
Here are the distinctions that matter when looking for a theorem.

* [Weak contractibility](../../content/properties/weakly-contractible.md) includes nonemptiness
  and nullhomotopy of every sphere map, starting at $S^0$.
  [Asphericity](../../content/properties/aspherical.md) starts at $\pi_2$ and quantifies over
  every basepoint. It allows several path components.
  [Contractibility](../../content/properties/contractible.md) asks for a homotopy on the whole
  space. [Pointed contractions](../../content/properties/pointed-contractions.md) fix a prescribed
  point throughout and must exist for every such point.
* [Unique path class](../../content/properties/unique-path-class.md) says that each pair of
  points is joined by precisely one path up to homotopy relative to
  its endpoints. Add nonemptiness to get
  [simple connectivity](../../content/properties/simply-connected.md). The four fundamental
  group tests, [abelian](../../content/properties/abelian-fundamental-group.md),
  [finite](../../content/properties/finite-fundamental-group.md),
  [finitely generated](../../content/properties/finitely-generated-fundamental-group.md)
  and [torsion-free](../../content/properties/torsion-free-fundamental-group.md), apply at
  **all** basepoints, even without path connectedness.
* An [H-space](../../content/properties/h-space.md) has a chosen point $e$ and continuous multiplication
  with $ee=e$. Both unit homotopies fix $e$. Neither associativity
  nor inverses enter the definition. [Path connectedness makes the
  fundamental groups abelian](../../content/theorems/path-connected-h-space-implies-abelian-fundamental-group.md).
  Check the basepoint in a transfer argument. A contraction moving
  $e$ need not supply the required stationary homotopies.
* [Integral](../../content/properties/acyclic.md) and [rational](../../content/properties/rationally-acyclic.md)
  acyclicity include path connectedness and nonemptiness. The
  [first homology](../../content/properties/trivial-first-homology.md) and
  [torsion](../../content/properties/torsion-free-homology.md) tests use integral coefficients.
  [Finite generation](../../content/properties/finitely-generated-homology.md) requires the
  **total** integral homology to be finitely generated, so there is
  a last possible nonzero degree. [Euler characteristic zero](../../content/properties/euler-characteristic-zero.md)
  includes finite total rational rank. An infinite alternating sum
  with cancelling terms does not qualify.
* A [CW-complex](../../content/properties/cw-complex.md) is Hausdorff and has an actual cell
  structure giving the topology. Having the homotopy type of a
  complex would give little control over neighbourhoods or orbits.

### Four local questions

[LocalHomotopy](../../lean/TopologyByExample/Theorems/LocalHomotopy.lean) puts the quantifiers in the
definitions. For each $x$, compare the following conditions.

| Requirement | Contractions | Paths and loops |
|---|---|---|
| A basis of open sets | [Each contracts in itself](../../content/properties/locally-contractible.md) | [Each is simply connected](../../content/properties/locally-simply-connected.md) |
| Given any neighbourhood $U$, find a smaller neighbourhood $V$ | [The inclusion into $U$ contracts](../../content/properties/lc.md) | [$V$ is path connected and paths there with the same endpoints agree up to homotopy in $U$ relative to endpoints](../../content/properties/lc-one.md) |
| One neighbourhood, possibly the whole space | [It contracts in itself](../../content/properties/weakly-locally-contractible.md) | [It is simply connected](../../content/properties/weakly-locally-simply-connected.md) |
| One neighbourhood, using the ambient space | [Its inclusion contracts](../../content/properties/semilocally-contractible.md) | [Loops there at $x$ contract in the space through based loops](../../content/properties/semilocally-simply-connected.md) |

In particular Mathlib's `LocallyContractibleSpace` is the second
entry in the middle column, called $LC$ here. For behaviour under
[products](../../lean/TopologyByExample/Theorems/LocalHomotopyProduct.lean), [sums](../../lean/TopologyByExample/Theorems/LocalHomotopySum.lean) and
[Kolmogorov quotients](../../lean/TopologyByExample/Theorems/QuotientLocalHomotopy.lean) check the particular row.
For examples separating the conditions use the
[local homotopy study](../../content/slices/local-homotopy.md).

The [inventory](verification.md) keeps 18 related predicates distinct
from these 26. The former include paths and arcs, fixed points,
retracts and Euclidean charts. For instance
[closed retracts](../../content/properties/closed-retracts.md) asks whether every retract of
a space is closed. This has a different quantifier from asking
whether the space is a retract whenever it embeds as a closed subset
of some member of a class.

## Moving between spaces

A comparison theorem should say which maps and homotopies it
transports. Use the weakest test that still sees the required data.

| Input | What to use | Why it works |
|---|---|---|
| Homotopy equivalence | [FundamentalGroupMaps](../../lean/TopologyByExample/Theorems/FundamentalGroupMaps.lean) | The induced isomorphism at the actual image point can be composed with maps of inclusions. |
| Bijection preserving convergence to each limit both ways | [CoarseningSingular](../../lean/TopologyByExample/Theorems/CoarseningSingular.lean) | Cubes, simplices and their homotopy cylinders are sequential. Postcomposition commutes with reparametrisation and faces. |
| Lifts of maps on metrizable spaces extending prescribed lifts on closed subsets | [Paths](../../lean/TopologyByExample/Theorems/MetrizableLifts.lean), [higher groups](../../lean/TopologyByExample/Theorems/MetrizableLiftGroups.lean), [homology](../../lean/TopologyByExample/Theorems/MetrizableLiftHomology.lean) | To lift a homotopy prescribe both ends and the stationary part. For homology use surjectivity and compact metrizable tests. |
| Retraction $r$ with section $i$ and $f\simeq irf$ for every map $f$ from a compact Hausdorff space | [Homotopy groups](../../content/theorems/compact-tests-homotopy-groups.md) | Test representatives and their homotopies, allowing for the track of the basepoint. |
| Control over images of compact metrizable spaces | [Support](../../lean/TopologyByExample/Theorems/HomologySupportTest.lean) and [finite diagrams](../../content/theorems/compact-metrizable-homology-diagram.md) | A chain uses finitely many simplices. Record the face identifications and, when a class dies, the bounding chain too. |

The [relative homotopy classes](../../lean/TopologyByExample/Theorems/RelativeHomotopyClasses.lean) of
extensions with prescribed values are useful when a plain bijection
of free homotopy classes would lose information. The
[compact factorisation test](../../content/theorems/compact-test-homology.md) remembers
a relation $mv=0$ on a class. Merely lifting a representative of
$v$ could introduce an element of infinite order upstairs.

## Fundamental groups, covers and gluing

For products the [evaluation maps](../../lean/TopologyByExample/Theorems/FundamentalGroupPi.lean) give the
joint isomorphism for any family. For unions the relevant maps
are inclusions. A good starting point is the universal property
before choosing generators.

1. [Group-valued transport](../../lean/TopologyByExample/Theorems/VanKampen/Groupoid.lean) on path classes
   can be specified on any open cover, provided the specifications
   agree on overlaps. A path can be subdivided. For independence of
   path homotopy one also has to subdivide a square. This form of
   Seifert–van Kampen works across disconnected overlaps.
2. For [two path connected open sets with path connected overlap](../../lean/TopologyByExample/Theorems/VanKampen/Binary.lean)
   and a point in the overlap the answer is a pushout. No
   injectivity assumption on the two maps is needed. With simply
   connected overlap it becomes a [free product](../../lean/TopologyByExample/Theorems/VanKampen/Union.lean)
   with specified inclusions. The [many-set version](../../lean/TopologyByExample/Theorems/VanKampen/Free.lean)
   has an additional compatibility requirement on paths.
3. [Attaching a cell of dimension at least three](../../lean/TopologyByExample/Theorems/CellFundamentalGroup.lean)
   to a nonempty path connected subspace preserves its fundamental
   group when the total space is Hausdorff. Puncture the
   cell at its centre, apply the open-cover calculation and retract
   the puncture. The dimension threshold is where the boundary sphere
   is simply connected.
4. With **contractible** open overlap, both open pieces inject on
   [positive homotopy groups](../../lean/TopologyByExample/Theorems/ContractibleAttachmentHomotopy.lean).
   The proof replaces a homotopy using the other piece by one in the
   first, respecting the prescribed part. This is different from
   [asphericity of a union](../../content/theorems/aspherical-union.md), which uses local
   path and homotopy hypotheses, asphericity of both pieces and
   of the overlap, and injectivity on fundamental groups into the union.

There are several routes to computations with coverings. Introduce
local sheets and use path lifting when the cover is explicit, as for
the [Klein bottle](../../lean/TopologyByExample/Spaces/CWKlein.lean) or the [flat examples](../../lean/TopologyByExample/Spaces/CWFlat.lean).
For an [aspherical compact CW target](../../lean/TopologyByExample/Theorems/AsphericalImage.lean) one can lift
to its contractible path-class cover under suitable hypotheses on
the source and induced map. The [extremally disconnected case](../../lean/TopologyByExample/Theorems/ExtremallyDisconnectedCovers.lean)
uses a different feature of a covering. Two distinct points of a
fibre would have disjoint open neighbourhoods, impossible in a
preconnected extremally disconnected cover.

A global covering can be far too much to ask. Finite multiplication
tables of loops have [compact supports](../../lean/TopologyByExample/Theorems/FundamentalGroupSupports.lean).
Suppose paths with the same endpoints in sufficiently small
neighbourhoods are homotopic in the space relative to their
endpoints, and open covers have finite open refinements of
multiplicity at most two over every compact support. Then these
tables admit [partial lifts](../../lean/TopologyByExample/Theorems/FundamentalGroupLifts.lean) to a free group.
Alternatively
[mark a singular simplex by a path](../../lean/TopologyByExample/Theorems/MarkedSingularChains.lean) from
a chosen basepoint to its initial vertex, up to endpoint homotopy.
In the aspherical case this gives the chain resolution needed for
[comparison over the fundamental group](../../lean/TopologyByExample/Theorems/AsphericalComparison.lean)
without a universal covering hypothesis. Work one component at a time.
Consequences include [unbounded homology for a nontrivial finite
fundamental group](../../content/theorems/aspherical-finite-group-unbounded-homology.md)
and the [odd-degree test](../../content/theorems/aspherical-odd-homology-detects-torsion.md)
for torsion in finitely generated abelian fundamental groups.

## Singular chains and homology

Start with [the concrete chains and comparison maps](../../lean/TopologyByExample/Theorems/SingularHomologyBase.lean).
A simplex is a generator, so extending constructions linearly gives
chain operations. There are three common uses of this presentation.

* **Low degrees.** Augmentation on each path component computes
  $H_0$. Finite generation over a nonzero commutative ring therefore
  bounds the number of path components. The [degree-zero arguments](../../lean/TopologyByExample/Theorems/DegreeZeroHomology.lean)
  turn this into bounds on families of disjoint open sets in
  extremally disconnected spaces and on ranges of continuous
  real-valued functions in locally countable spaces. In degree one
  [Hurewicz](../../content/theorems/degree-one-hurewicz.md) identifies integral homology
  with the abelianisation of the fundamental group for a path
  connected space. The [chain proof](../../lean/TopologyByExample/Theorems/SingularHomologyHurewicz.lean)
  makes explicit where the relations come from.
* **Vanishing.** [Componentwise cones](../../lean/TopologyByExample/Theorems/ComponentHomology.lean)
  handle spaces with trivial positive homotopy groups.
  [Weak contractibility implies acyclicity](../../content/theorems/weakly-contractible-implies-acyclic.md).
  In the other direction [simple connectivity and integral
  acyclicity imply asphericity](../../content/theorems/acyclic-simply-connected-implies-aspherical.md).
  The [Hurewicz argument](../../lean/TopologyByExample/Theorems/PromotedHurewiczAcyclicProof.lean) also
  supports a decision rule for finite spaces. The conclusion for
  arbitrary spaces still leaves the problem of contracting the
  identity map.
* **Gluing.** [Subdivision and its chain homotopy](../../lean/TopologyByExample/Theorems/SingularHomologySubdivision.lean)
  replace chains by chains small for a binary open cover. This is the
  input to [Mayer–Vietoris](../../lean/TopologyByExample/Theorems/SingularHomologyMayerVietoris.lean), including
  sphere and torus calculations. Use [naturality](../../lean/TopologyByExample/Theorems/MayerVietorisNaturality.lean)
  to follow a particular map, [comparison](../../lean/TopologyByExample/Theorems/MayerVietorisComparison.lean)
  to test injectivity and surjectivity separately, and
  [splitting](../../lean/TopologyByExample/Theorems/MayerVietorisSplitting.lean) for a direct sum. In degree
  one check injectivity of the map from $H_0(U\cap V)$ to
  $H_0(U)\oplus H_0(V)$. This holds for a contractible overlap.

For coefficient changes distinguish [integral acyclicity and general
coefficients](../../lean/TopologyByExample/Theorems/AcyclicCoefficients.lean), [localisation at the positive
integers](../../lean/TopologyByExample/Theorems/HomologyLocalization.lean) and [reduction modulo a prime](../../lean/TopologyByExample/Theorems/PrimeCoefficientHomology.lean).
In the last calculation a class one degree lower can contribute
torsion. Rational ranks alone cannot distinguish the two torsion
questions about $\pi_1$ and integral homology.

For products with the [unit circle](../../lean/TopologyByExample/Theorems/SingularHomologyMayerVietoris.lean) the Künneth splitting
in positive degrees allows an arbitrary second factor. For
[higher spheres](../../lean/TopologyByExample/Theorems/SparseTwin033.lean) the splitting in every degree assumes
a nonempty path connected second factor.
For [projection away from an acyclic factor](../../lean/TopologyByExample/Theorems/AcyclicFactor.lean),
the section at a point is inverse on homology. The proof uses
[natural fillings](../../lean/TopologyByExample/Theorems/AcyclicModels.lean). For infinite powers do not
iterate a finite product formula. Instead compare the space to
its own square using [independent summands](../../lean/TopologyByExample/Theorems/InfinitePowerHomology.lean).
For a nonempty base and infinite index set, any nonzero
positive-degree homology module of the power fails to be finitely
generated. In particular the power cannot have Euler characteristic
zero.

## Finite spaces and finite models

In the [finite $T_0$ library](../../lean/TopologyByExample/Slices/FiniteT0/)
some files combine several topics. These are useful entry points into
the current files, including sections which used to be separate imports.

* [Beat points and the McCord map](../../lean/TopologyByExample/Slices/FiniteT0/BundlePart03.lean)
  illustrate two kinds of reduction. Removing a beat point gives a
  deformation retraction. Passing from the order complex to the
  finite space computes [homotopy groups](../../lean/TopologyByExample/Slices/FiniteT0/BundlePart04.lean)
  and [homology](../../lean/TopologyByExample/Slices/FiniteT0/BundlePart03.lean). One cannot infer
  homotopy equivalence from the group comparison.
* The [fundamental groupoid of a preorder](../../lean/TopologyByExample/Slices/FiniteT0/BundlePart05.lean)
  and the [two presentation constructions](../../lean/TopologyByExample/Slices/FiniteT0/BundlePart04.lean)
  identify the groups occurring at points of finite spaces as exactly
  the finitely presented groups. The same files contain Stong's
  rigidity for a minimal finite space and covering constructions via
  transition functions.
* The [Euler and trace calculations](../../lean/TopologyByExample/Slices/FiniteT0/BundlePart02.lean)
  use chains in the order, and give a [fixed-point theorem](../../lean/TopologyByExample/Slices/FiniteT0/BundlePart03.lean) for
  rationally acyclic finite orders. For particular orders use the
  [fundamental group](../../lean/TopologyByExample/Slices/FiniteT0/Pi1CertificatesPart01.lean) and
  [homology](../../lean/TopologyByExample/Slices/FiniteT0/HomologyCertificatesPart01.lean) certificates.
  There is [an eleven-point example](../../lean/TopologyByExample/Slices/FiniteT0/BundlePart11.lean)
  showing the distinction between the fixed-point property and
  simple connectivity. Two calculations on main after the inventory
  make the comparison particularly concrete. The order complex of
  the [eleven-point space](https://github.com/DRMacIver/topology-by-example/blob/f5e71b49762054d3de966afda410cd434c82475e/lean/TopologyByExample/Spaces/ElevenCircle/Homotopy.lean)
  has the homotopy type of the circle. That of a
  [ten-point space](https://github.com/DRMacIver/topology-by-example/blob/f5e71b49762054d3de966afda410cd434c82475e/lean/TopologyByExample/Spaces/TenSphere/Model.lean)
  is homeomorphic to the two-sphere. Each finite space has the
  fixed-point property and the singular homology of the corresponding
  sphere over every commutative ring.
* In the same revision, the [Euler formula](https://github.com/DRMacIver/topology-by-example/blob/f5e71b49762054d3de966afda410cd434c82475e/lean/TopologyByExample/Slices/FiniteT0/AbelianEuler.lean)
  for a finite aspherical $T_0$ space with abelian fundamental groups
  counts its simply connected path components. Each component has
  the rational Betti numbers of a torus. Only rank zero contributes
  to the alternating sum.
* A finite model may also retain parameters. In an
  [Artinian space](../../lean/TopologyByExample/Theorems/ArtinianMarkedDeformation.lean) a finite set of
  marks lies in a finite retract, with the homotopy relative to
  the marks. This permits pointed contraction tests that a plain
  equivalence could lose. See [the account with two marks](../../journal/00113-finite-homotopy-models/article.md).
* [Finite Kan–Thurston replacement](../../content/theorems/kan-thurston-finite-orders.md)
  goes in another direction. Given a finite order $P$, construct
  a monotone surjection $T\to P$ whose map of order complexes
  induces homology isomorphisms over **every commutative ring**.
  The source complex is aspherical. [Induction over lower sets](../../lean/TopologyByExample/Spaces/KanThurston/Induction.lean)
  keeps the inverse images of principal lower sets acyclic and the
  [replacement theorem](../../lean/TopologyByExample/Spaces/KanThurston/Replacement.lean) also treats
  disconnected orders. Preservation of homology here is compatible
  with deliberately changing higher homotopy.

## Products on chains, cohomological tests and fixed points

The [Lefschetz theorem for compact finite-dimensional metric spaces
satisfying $LC$](../../lean/TopologyByExample/Theorems/Consolidated/LefschetzPart02.lean) and its
[compact CW applications](../../lean/TopologyByExample/Theorems/CWLefschetz.lean) make the alternating trace
a practical test. Nonzero trace sum forces a fixed point. A zero sum
by itself says nothing about whether the map has one. Use the
[rank-one sign](../../content/theorems/rank-one-homology-sign.md),
[parity](../../content/theorems/lefschetz-number-parity.md) and [acyclic factor](../../lean/TopologyByExample/Theorems/LefschetzCompression.lean)
results to reduce the number of traces that need to be computed.

Several proofs use cochains directly, without having to classify
the full cohomology ring.

* [Cup powers](../../lean/TopologyByExample/Theorems/CupPower.lean) and [naturality](../../content/theorems/cup-powers-natural.md)
  relate evaluations on cycles to maps. When a degree-two class
  generates the relevant powers and the corresponding rational groups
  have rank one, [the traces are powers of one scalar](../../lean/TopologyByExample/Theorems/CupPowerTrace.lean).
  The [comparison lemma](../../content/theorems/cup-power-comparison.md) transports the test
  even when the spaces have different fundamental groups.
* Over $\mathbb F_2$ there is a [cup-one square from degree three
  to degree five](../../lean/TopologyByExample/Spaces/CWPowerCup.lean). [Detection](../../lean/TopologyByExample/Theorems/CupOneDetection.lean) transfers
  the property of detecting every nonzero degree-three class
  from target to source. This uses
  injectivity on third homology and surjectivity on fifth homology
  modulo two. The input maps need only have the required behaviour
  in the relevant degrees.
* For an H-space use the [cap product and multiplication](../../lean/TopologyByExample/Theorems/CWHopf.lean).
  In the first relevant positive degree a graded commutator gives
  an Euler obstruction. With finitely generated total homology a
  [path connected H-space with positive rational homology](../../content/theorems/path-connected-h-space-fg-homology-euler-zero.md)
  has Euler characteristic zero. The [rationally acyclic case](../../content/theorems/h-space-rationally-acyclic-fg-homology-acyclic.md)
  uses prime coefficients. On a [compact connected CW-complex](../../content/theorems/cw-compact-connected-h-space-not-contractible-implies-euler-zero.md)
  noncontractibility already suffices for the Euler conclusion.
* Another example added on main after the inventory concerns a
  **mean**, a continuous symmetric idempotent binary operation.
  An edge labelling modulo two is [exact](https://github.com/DRMacIver/topology-by-example/blob/f5e71b49762054d3de966afda410cd434c82475e/lean/TopologyByExample/Theorems/MeanChainable/Exact.lean)
  if one can label the vertices so that each edge label is the
  sum of its endpoint labels.
  [Transport across a square](https://github.com/DRMacIver/topology-by-example/blob/f5e71b49762054d3de966afda410cd434c82475e/lean/TopologyByExample/Theorems/MeanChainable/Transport.lean)
  uses such local descriptions to constrain the boundary values.
  The [application to 0940](https://github.com/DRMacIver/topology-by-example/blob/f5e71b49762054d3de966afda410cd434c82475e/lean/TopologyByExample/OpenProblems/Resolved/MeanChainable.lean)
  shows that a nondegenerate chainable metric continuum with a mean
  is an arc.

For nonempty compact Hausdorff manifolds without boundary,
[top homology modulo two](../../content/theorems/compact-manifold-mod-two-top-homology.md)
in dimensions at least two avoids a choice of orientation.
[Puncturing a chart](../../lean/TopologyByExample/Theorems/ManifoldCellHomology.lean) compares the global
top group with a local line. For connected Hausdorff $d$-manifolds
without boundary, $d\ge2$, a continuous map which restricts to
a homeomorphism from the **entire preimage** of one nonempty open
set onto that set induces an [isomorphism in degree $d$](../../content/theorems/manifold-local-degree-isomorphism.md)
over a field if the source group is nonzero. A single branch
mapping homeomorphically would be insufficient.

For a nonempty connected closed manifold with a CW structure the
[Euler criterion](../../content/theorems/cw-topological-manifold-euler-isotopy.md)
gives a fixed-point-free homeomorphism isotopic to the identity
exactly when the Euler characteristic is zero. In dimension three the
[triangulation theorem](pl-topology.md) supplies the CW structure
and Euler characteristic zero. The [torsion argument](../../content/theorems/closed-three-manifold-torsion-free.md)
applies when the first homology vanishes. In the simply connected
case the contractible puncture and quaternion multiplication yield
[an H-space structure](../../content/theorems/closed-three-manifold-h-space.md).

The [CW fixed-point category argument](../../content/theorems/cw-fixed-point-second-category.md)
does not need a finite trace. Even for an arbitrary CW-complex the
fixed-point property implies second category. [The category proofs](../../lean/TopologyByExample/Theorems/CWFixedCategory.lean)
are useful alongside the manifold, cylinder and ray constructions
because compactness has to be proved or assumed separately.

## Where the rest lives

* [Operators](../../content/operators/) include transfer laws on
  products, sums, powers, wedges, attachments and changes of topology.
  Check the signed clauses and side conditions on individual theorem
  pages. For example, a power with empty index set is a singleton
  even when a factor has nontrivial homology. The
  [examples guide](examples.md) traces particular uses, including
  local and relative questions about continua and function spaces.
* The [finite $T_0$ volume](../../monographs/03-finite-t0-spaces/),
  [Local Homotopy and Paths](../../monographs/wip/local-homotopy/),
  [Homology and Networks](../../monographs/wip/homology-and-networks/),
  [Compact Connected CW-Complexes](../../monographs/wip/compact-connected-cw-complexes/)
  and [Polish Spaces](../../monographs/wip/polish-spaces/) give longer arguments.
  [Non-Hausdorff spaces](../../monographs/wip/non-hausdorff-domain-theory/) and
  [homeomorphism groups](../../monographs/wip/homeomorphism-groups/) are particularly
  relevant when a proposed invariant fails to distinguish spaces.
* There are several routes into the [journal](../../journal/README.md).
  For continua read [finite-tree approximations](../../journal/00011-knaster-epsilon-retraction-dendroids/article.md),
  [symmetric products](../../journal/00012-symmetric-products-dendroids-fpp/article.md),
  the [curves survey](../../journal/00065-homogeneous-curves-solenoids-fixed-point-survey/article.md)
  and [Polish trees](../../journal/00081-polish-trees/article.md).
  For small domains see [one-dimensional tests](../../journal/00076-one-dimensional-tests/article.md),
  [coarsening](../../journal/00077-cocountable-coarsening/article.md),
  [finite graphs](../../journal/00078-circles-and-finite-graphs/article.md)
  and [sections](../../journal/00079-sections-and-circle-products/article.md).
  For fundamental groups see [marked chains](../../journal/00094-marked-chains/article.md),
  [dimension and torsion](../../journal/00105-dimension-torsion-free-fundamental-groups/article.md),
  [monotone–light factorisation](../../journal/00106-non-hausdorff-monotone-light-factorisation/article.md)
  and [local freeness](../../journal/00111-locally-free-fundamental-groups-dim-one/article.md).
  These are reading pointers to existing publications. The survey
  changes no journal article.
* The [Hilbert–Smith port](../../lean/HilbertSmith/README.md)
  contains a substantial additional body of homological algebra,
  including homotopy categories of complexes. The
  [catalogue application](../../lean/TopologyByExample/OpenProblems/Resolved/ExternalHilbertSmith.lean) concerns effective
  and free $p$-adic actions on manifolds (0028 and 0114).
  The [Glasner construction](../../lean/Farhangi/README.md)
  (0078 and 0079) includes [constrained homotopies](../../lean/Farhangi/Katznelson/Deform.lean)
  and [based circle maps](../../lean/Farhangi/Katznelson/Pinch.lean).
  The [nonexpansive fixed-point theorem](../../lean/TopologyByExample/OpenProblems/Resolved/ExternalOAI.lean) (0074)
  belongs to Banach space theory. A nonexpansive map need only
  satisfy a Lipschitz bound of one. No deformation is required.
  The [Vaught port](../../lean/Vaught/README.md) concerns logic.
  The separate [textbooks](../../lean/Textbooks/) are a source of
  leads subject to the [bridge policy](../../docs/textbook-imports.md).
* [Working files](../../lean/TopologyByExample/Wip/) include
  extensive finite-space experiments. The
  [homology](../../tools/finite_t0_homology_certificates.py) and
  [fundamental group](../../tools/finite_t0_pi1_certificates.py)
  scripts help explain the certificates. An experiment, a search
  log or an older name in a research note carries no proof status.
  For differences in terminology compare the
  [source crosswalks](../../data/crosswalks/) and the property
  pages. For instance, the basis, relative contraction and relative
  path conditions above correspond to three distinct π-Base entries
  P000223, P000225 and P000232.

## Limits of the comparisons

These arguments use a mix of general theorems and calculations
tailored to a family. The lifting condition for metrizable pairs
prescribes arbitrary closed boundary data. Ordinary path lifting
alone gives no such theorem. The split calculations for sphere
products leave the general integral Künneth extension problem
outside their scope. The cup and cap operations used here do not
supply a general Poincaré duality theorem or a computation of the
whole Steenrod algebra. Likewise a local degree calculation
cannot construct a CW structure on an arbitrary manifold.
These distinctions matter in applying the library to the
[remaining questions](questions.md).

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
