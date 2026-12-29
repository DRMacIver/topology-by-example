# Where the theory answers a question

[Survey](README.md) · [Library](library.md) · [Examples](examples.md) · [Inventory](verification.md)

The numbers below abbreviate **TBE-OP-** identifiers in the
[problem catalogue](../open-problems-survey/catalogue.json).
A sign refers to the formal statement. For an existence problem a
negative answer can be a useful positive theorem about every space
satisfying the hypotheses.

## Answers and equivalences

The sixteen entries discussed below in the
[solution ledger](../../data/open-problems/solutions/) comprise five proofs, ten refutations
and one equivalence. Some have a common example. The award records
give the declarations and credit. The links below go to the arguments.

### Low dimension and separation

* **11339 and 11500, no.** Dimension at most one with $G_\delta$
  points forces [asphericity](../../content/theorems/gdelta-dimension-one-aspherical.md)
  and [torsion-free integral homology](../../content/theorems/gdelta-dimension-one-torsion-free-homology.md).
  The [two deductions](../../lean/TopologyByExample/OpenProblems/Resolved/CurveGdelta.lean) use the same
  [factorisation](../../content/theorems/gdelta-dimension-one-factorisation.md) of maps from
  compact metrizable spaces. A singular cycle $z$ and a chain $b$
  witnessing $\partial b=nz$ involve only
  [finitely many simplices](../../content/theorems/finite-homology-support.md).
  Thus the dimension bound can be used on a compact intermediate
  space even when the target is nonmetrizable.
* **11437 and 11480, yes.** The [projective rays](../../content/spaces/projective-rays/index.md)
  have a countable dispersion set, and are both locally arc connected
  and a $k_3$-space. The [two witnesses](../../lean/TopologyByExample/OpenProblems/Resolved/ProjectiveRaysProblems.lean)
  need torsion in different places. The fundamental group is cyclic of
  order two, so the same element survives abelianisation. The lifting
  comparison controls homotopy and the rational heights give the
  dispersion set.
* **11402, yes.** [Finite-range functions](../../lean/TopologyByExample/OpenProblems/Resolved/BingFunctions.lean) give
  a shrinking $LC^1$ space failing strong collectionwise normality.
  Convex neighbourhoods give the local contractions. Controlling the
  closures of tubes about principal evaluations uses the finite range
  of each function. The evaluations do not admit pairwise disjoint
  open neighbourhoods.
* **5499, no.** A homogeneous contractible Polish space of dimension
  at most one [embeds in the line](../../lean/TopologyByExample/OpenProblems/Resolved/HomogeneousCurvesLine.lean).
  The nondegenerate case gives [the whole line](../../content/theorems/homogeneous-contractible-dimension-one-line-characterisation.md).
  This excludes ten complete assignments in the Polish study. Two
  compact cases were already ruled out by the [orbit obstruction](../../content/theorems/nondegenerate-contractible-compact-metrizable-dim-one-not-open-orbits.md),
  leaving eight additional exclusions.

### Continua

* **1630, yes.** For the pseudo-arc $P$, a retraction of $P\times P$
  onto the diagonal amounts to a binary continuous operation with
  $m(x,x)=x$. The [projection theorem](../../lean/TopologyByExample/OpenProblems/Resolved/Lysko.lean) leaves exactly the
  two coordinate choices. Its proof uses the folded chart in
  Deklan Webster's proof of Illanes' theorem. See also
  [homeomorphisms between powers](../../lean/TopologyByExample/Spaces/PseudoArcFactors.lean).
* **2030, yes.** A [contractible curve is a dendroid](../../content/theorems/contractible-curve-dendroid.md).
  There are [endpoints](../../content/theorems/dendroid-endpoints-exist.md) and one can
  [miss all of them simultaneously](../../content/theorems/dendroid-endpoint-avoidance.md)
  by maps arbitrarily close to the identity. This uses small
  retractions from [0058](../../data/open-problems/solutions/TBE-OP-0058.yaml).
  The [conclusion](../../lean/TopologyByExample/OpenProblems/Resolved/ContractibleCurveUnstable.lean) is ordinary instability.
  It does not supply a homotopy through small maps.
* **2464 and 4031, no.** The [spoked circle](../../lean/TopologyByExample/OpenProblems/Resolved/Bellamy.lean) is uniformly
  pathwise connected and a continuous image of the Cantor fan. A
  nullhomotopic self-map would lift in the circle coordinate and
  therefore [cannot be onto](../../content/theorems/spoked-circle-lift-obstruction.md).
  Both proposed sufficient conditions for $g$-contractibility fail.
  A negative answer to 2464 was published by Krzemińska and Prajs
  (Topology Appl. 91 (1999), 151–158).
* **3336, no.** In the [folded fan](../../lean/TopologyByExample/OpenProblems/Resolved/DisjointShore.lean) each of two
  disjoint closed levels can be avoided by subcontinua approximating
  the whole space. Every continuum meeting a suitable bottom and
  top region crosses at least one level. The union fails the shore
  condition. A negative answer was published by Bobok, Marciňa, Pyrih
  and Vejnar (Topology Appl. 161 (2014), 206–214).
* **4444, no.** [Pseudo-instability fails to be local](../../lean/TopologyByExample/OpenProblems/Resolved/PseudoInstabilityLocality.lean).
  Two contractible metric continua agree near the designated point.
  A [family parametrised by a pseudo-arc](../../content/theorems/pseudo-instability-not-local.md)
  avoids it away from the initial parameter in one space. Every
  sufficiently small perturbation in the other hits the point.

### H-spaces

* **11640, no.** A compact connected CW H-space with the
  [fixed-point property is contractible](../../content/theorems/cw-compact-connected-h-space-euler-zero-no-fixed-point-property.md).
  In particular it has trivial reduced rational homology. The
  [catalogue proof](../../lean/TopologyByExample/OpenProblems/Resolved/CWHSpace.lean)
  uses the Euler characteristic obstruction and a decomposition into
  closed pieces with finite overlaps. No homogeneity or manifold
  structure is required.

### Two pairs of equivalent questions

**4673 and 4674, both false.** For a homotopy starting at the identity,
missing a given point at every positive time means precisely that
its fibre under the associated cylinder retraction consists of the
single initial point. The [equivalence](../../lean/TopologyByExample/OpenProblems/Resolved/UnstablePoint.lean) reduces one
to the other, and the [gate space](../../content/spaces/gate-space/index.md) gives
[refutations of both statements](../../lean/TopologyByExample/OpenProblems/Resolved/GatePoint.lean). Its apex can be
pushed off at the end of arbitrarily small deformations. An
instantaneous push would contradict a cubical parity computation.

**3372 → 1212, still open.** In any nondegenerate connected set of
self-maps of the pseudo-arc, must all the maps be constant?
One can [equivalently ask](../../lean/TopologyByExample/OpenProblems/Resolved/LewisConnectedFamilies.lean) whether every
connected family containing a homeomorphism is a singleton.
Indeed, the presence of even one nonconstant member of a nondegenerate
connected family forces the whole self-map space to be connected.
This does not decide between the alternatives. In particular the
rigidity of the binary operation in 1630 does not resolve 1212.

## Reusing answers already in the ledger

There are two distinct obligations when moving a solution into the
theory. The original declaration must still answer the original
question. The more general theorem or space must be usable without
importing the open problems.

* The [rationally acyclic small cover](../../lean/TopologyByExample/OpenProblems/Resolved/CubeAnswers.lean) for **11637** and **11645**,
  [odd cover](../../lean/TopologyByExample/OpenProblems/Resolved/OddAnswers.lean) for **11639**, and blow-ups for
  [**11642**](../../lean/TopologyByExample/OpenProblems/Resolved/BlowTorsionAnswer.lean) and [**11644**](../../lean/TopologyByExample/OpenProblems/Resolved/BlowAnswer.lean)
  retain Deklan Webster's solutions. The
  [aspherical rationally acyclic manifold](../../content/problems/aspherical-rationally-acyclic-manifold.md)
  is now also marked solved on its question page. The
  [worked examples](examples.md) explain how the cubical and
  blow-up arguments give further families of witnesses.
* **11641** already has [Deklan Webster’s solution](../../data/open-problems/solutions/TBE-OP-11641.yaml).
  The [eighty-vertex order complex](../../content/spaces/eighty-vertex-order-complex/index.md)
  supplies another example, with torsion-free integral homology.
* For **8531** and **9076**, the theory gives
  [second category](../../content/theorems/cw-fixed-point-second-category.md) and
  [the Baire property](../../content/theorems/cw-fixed-point-baire.md) for CW-complexes
  with FPP. For **10313**, [a cylinder on a star](../../content/spaces/countable-star-times-interval/index.md)
  separates FPP from the Fréchet–Urysohn property. Compare the earlier
  [infinite book](../../data/open-problems/solutions/TBE-OP-10313.yaml).
* The component calculation for finitely generated total homology
  gives the [countable chain condition](../../content/theorems/extremally-disconnected-finitely-generated-homology-implies-countable-chain-condition.md)
  under extremal disconnectedness (**11328**) and
  [basic disconnectedness](../../content/theorems/locally-countable-finitely-generated-homology-implies-basically-disconnected.md)
  under local countability (**11421**).
* The filter constructions (**11407**, **11423**, **11441**) and
  countable-complement constructions (**11436**, **11457**) ask
  how to retain an invariant despite strong restrictions on the
  open sets. Compare [the convergence tests](library.md) with the
  [worked constructions](examples.md). For **11428** the
  [product construction](../../content/theorems/menger-prescribed-homotopy-type.md)
  allows any nonempty compact homotopy model while preserving the
  Menger game distinction. [Choosing the circle](../../content/spaces/closed-extension-menger-set-times-circle/index.md)
  gives the vanishing Euler characteristic required in the question.
  Other overlaps with earlier answers include **3624**, **11370**,
  **11433**, **11451**, **11465**, **11479** and **11481**.
* **9275** is a special case in the count below. The
  [tree of rational choices](../../content/spaces/reduced-rational-tree/index.md) supplies the
  homogeneous contractible example without local connectedness, even
  with $T_0$ separation. The earlier [pull request 1886](https://github.com/DRMacIver/topology-by-example/pull/1886)
  already addresses the triple. The
  [ledger](../../data/open-problems/solutions/TBE-OP-9275.yaml)
  now records a solution.
* **1615** was answered separately on main after the inventory.
  [Rigidity for products](../../lean/TopologyByExample/Spaces/PseudoArcFactors.lean)
  controls full products. A subcontinuum of a finite power need
  not come with a splitting of a coordinate map. The
  [fourth-power construction](https://github.com/DRMacIver/topology-by-example/blob/f5e71b49762054d3de966afda410cd434c82475e/lean/TopologyByExample/Theorems/BellamyPower/Product.lean)
  gives a nondegenerate subcontinuum $K$. Every continuous map
  $X\to K$ is constant if $X$ is connected and each continuous map
  $X\to S^1$ has a continuous real argument. The pseudo-arc has
  this lifting property. Thus the subcontinuum
  [contains no copy of the pseudo-arc](https://github.com/DRMacIver/topology-by-example/blob/f5e71b49762054d3de966afda410cd434c82475e/lean/TopologyByExample/OpenProblems/Resolved/BellamyPseudoArc.lean).

## What the partial results leave open

**Homotopy extension, 3478.** Suppose $A$ is closed in a normal space
$X$ and $Y$ is an absolute neighbourhood retract for normal spaces.
Start with a map on $(A\times I)\cup(X\times\{0\})$. The following
are separate sufficient conditions for extension over $X\times I$.

* $X$ is [countably paracompact and $T_1$](../../content/theorems/countably-paracompact-homotopy-extension.md).
* $Y$ has a [$G_\delta$ diagonal](../../content/theorems/normal-homotopy-gdelta-diagonal.md).
* $Y$ is [Čech-complete and the image is Lindelöf](../../content/theorems/normal-homotopy-lindelof-range.md).
* $Y$ is paracompact and the initial map **on $A$** is
  [closed with compact fibres](../../content/theorems/normal-homotopy-proper-start.md).

The catalogue asks for extension for every normal $T_1$ source $X$.
The last three criteria work without the $T_1$ assumption on $X$.
Normality of $X$ alone does not justify using normality of $X\times I$.

**Dendroids, 1618, 4008 and 4007.** The kernel of steadiness is the
intersection of the images of maps homotopic to the identity.
[Helly's property](../../content/theorems/dendroid-helly.md) reduces nonemptiness to a
[pairwise intersection test](../../content/theorems/dendroid-kernel.md). If two such images
are disjoint, every point track of a homotopy between the maps
contains a [common part of an arc](../../content/theorems/dendroid-common-track.md).
A positive answer on noncontractible dendroids in 1618
[implies a positive answer to 4008](../../lean/TopologyByExample/OpenProblems/Conditional/Steadiness.lean).
A proper nonempty homotopically fixed set rules out a contraction,
and any point in a nonempty kernel gives a singleton steady set.
This implication leaves both questions open. The
[kernel is compact and path connected when nonempty](../../content/theorems/dendroid-kernel-continuum.md).
When the kernel is nondegenerate, 4007 asks whether collapsing it
gives a contractible quotient.

**Toronto spaces, 11570 and 11571.** A counterexample to finite
generation of the fundamental group or to semilocal simple
connectedness would have to be path connected, $T_1$, and larger
than the least size of a compact partition of Baire space. Every
compact second countable source would have smaller image than the
whole space. See [both bounds](../../content/problems/toronto-fundamental-groups.md).

**Compact connected CW-complexes, 11643.** A homogeneous example
with Euler characteristic zero and HFPP must be a
[three-manifold](../../content/theorems/cw-homogeneous-homeomorphisms-three.md).
In every dimension it has a
[fixed-point-free continuous self-map](../../content/theorems/cw-homogeneous-euler-zero-no-fixed-point-property.md).
For a [differentiable manifold](../../content/theorems/cw-manifold-euler-isotopy.md)
there is a fixed-point-free homeomorphism isotopic to the identity.
The same conclusion follows in dimension three from
[any triangulation](../../content/theorems/triangulated-three-manifold-motion.md).
Closed three-manifolds are known to be triangulable and smoothable
(Moise, Bing), but neither theorem is yet in the library. A homotopy
equivalence to a simplicial complex does not transport a homeomorphism
back to the given space.
The [outstanding assignments](examples.md) record the scope of the
remaining case in this library. In another direction,
even a CW model up to homotopy would leave
open the [existence of a cell structure on the given manifold](../../content/problems/manifold-cw-structures.md)
in **11574** and **11575**.

**Other question pages.** The [Dowker question](../../content/problems/contractible-dowker.md)
requires a contraction of the entire space. Weak contractibility
of the interval fan falls short of that. The
[Polish dispersion question](../../content/problems/polish-contractible-countable-dispersion-dimension.md)
concerns contractibility without assuming local connectedness.
The [fixed-point version with local connectedness](../../content/problems/polish-fixed-point-countable-dispersion-dimension.md)
is settled. For the [93-point space](../../content/spaces/finite-presentation-22851dff/index.md),
acyclicity still leaves questions about
[simple connectedness](../../content/problems/finite-presentation-22851dff-simple-connectedness.md),
[finiteness](../../content/problems/finite-presentation-22851dff-fundamental-group-finiteness.md)
and [torsion](../../content/problems/finite-presentation-22851dff-fundamental-group-torsion.md)
of the fundamental group and
[asphericity](../../content/problems/finite-presentation-22851dff-asphericity.md).
The [locally orderable question](../../content/problems/locally-orderable-fundamental-group.md)
is recorded as solved elsewhere.

## A subject index to the remaining matches

The [inventory](verification.md) at revision `634f5ce85` assigned
a core topic to 675 catalogue entries. It recorded 601 solutions, six
mergers and 68 open entries. Checking those 68 identifiers against the
ledger on 29 December finds fourteen further solutions, to 0249, 0330,
1598, 2054, 2074, 2088, 2530, 4242, 4467, 4608, 4736, 9275, 11598 and
11640. Here are the remaining 54 from that inventory, grouped once each
for lookup. For the original hypotheses, look up the identifier
in `questions.csv` and follow its file and line number. A question
can be indexed through a hypothesis or a construction even when
the requested conclusion concerns something else.

| Topic | Identifiers |
|---|---|
| Manifold rigidity, cell structures, factors and absolute suspensions | 0032, 0507, 2064, 2496, 11574, 11575 |
| Coverings, bundles, inverse limits and lifting | 0720, 0938, 1638, 1639 |
| Simple connectivity, disks, local connectivity and homogeneity of continua | 0251, 0908, 2084, 11257, 11262, 11269 |
| Homogeneous contractible continua, cones and absolute retracts | 0173, 2079, 2500 |
| Compacta, fixed points, periodic maps and deformations | 0505, 1227, 1228, 2076, 2901, 3648, 4040 |
| Rational homology, Euler characteristic and fixed points on CW-complexes | 11643 |
| Dendroids, fans, kernels, means and selections | 1614, 1618, 2043, 2487, 2896, 3618, 4007, 4008 |
| Pseudo-contractions and pseudo-instability | 1601, 2049, 3609, 4202 |
| Extension, selections and deformations of hyperspaces | 3478, 3659 |
| Essential circle maps and acyclicity in plane decompositions | 2884, 4470 |
| Ordinariness of polyhedra and suspensions | 4609 |
| Contractibility and topological groups, including restrictions on the group structure | 1143, 1533, 1959, 3262, 3263, 5492, 5506 |
| Disjoint disks and dimension | 4026 |
| Toronto spaces | 11570, 11571 |

There are two reasons to read beyond this list. First, language
is overloaded. The excision question **4736** concerns ordinariness
of a subpolyhedron. It is not the singular homology excision theorem.
Similarly **2076** concerns Čech cohomology. A computation of singular
homology alone would need a comparison argument. Second, a result
about maps can be relevant even when the formal statement uses none
of the core vocabulary. Examples include **1212**, **1615** and the
[Polish dispersion-point fixed-point problem](../../content/problems/polish-dispersion-point-fixed-points.md).
The inventory retains the unfiltered questions and records interface
matches separately.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
