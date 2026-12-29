# Worked examples and classification

[Survey](README.md) · [Library](library.md) · [Questions](questions.md) · [Inventory](verification.md)

## Fixed points on compact connected CW-complexes

Write **FPP** when every continuous self-map has a fixed point
and **HFPP** when every homeomorphism has one. The distinction is
already visible on the [connected sum](../../content/spaces/projective-plane-circle-connected-sum/index.md)
$$M=\mathbb{CP}^2\mathbin{\#}(S^1\times S^3).$$
The integral homology is infinite cyclic in degrees zero through
four and zero above. Every homeomorphism acts by a sign on each
of these five groups. Its Lefschetz number is odd, so it fixes a
point. Yet $M$ retracts onto a circle. Follow the retraction by a
nonidentity rotation and include the circle again. Any fixed point
would lie on the circle and be fixed by the rotation.

This gives a general recipe. On a compact CW-complex suppose every
rational Betti number is at most one. In each rank-one group the
image of integral homology is a lattice. A self-map with a homotopy
left inverse acts on that lattice by an integer with an integer
left inverse, hence by a sign. The [parity formula](../../content/theorems/lefschetz-number-parity.md)
gives $L(f)\equiv\chi(X)\pmod2$, so [odd Euler characteristic
suffices for HFPP](../../content/theorems/cw-odd-euler-homeomorphism-fixed-point.md).
The [quaternionic plane example](../../content/spaces/quaternionic-projective-plane-sphere-connected-sum/index.md)
uses $S^3\times S^5$ and a three-sphere retract to obtain the
same separation in a simply connected eight-manifold. A
[product calculation](../../content/theorems/lefschetz-numbers-acyclic-product.md) allows
one to change the fundamental group or integral torsion without
changing these rational traces.

### Two four-manifolds from pentagons

Start with two pentagons and join every vertex of one to every
vertex of the other. In a cube with one coordinate per vertex, keep
those faces whose varying coordinates form a clique. Label the
vertices by vectors over $\mathbb F_2$ and divide by the sign
changes with zero sum of labels. [Independence on cliques](../../content/theorems/cubical-graph-cw.md)
makes this a free action. The [asphericity](../../content/theorems/cubical-graph-aspherical.md)
and [manifold](../../content/theorems/cubical-graph-manifold.md) arguments can be checked
separately from the rational calculation.

* With the labels of the [pentagon small cover](../../content/spaces/pentagon-small-cover/index.md)
  the positive rational Betti numbers are $1,1,0,0$.
  This gives HFPP. A [quarter turn on the boundary of a square](../../content/spaces/pentagon-small-cover/fixed-point-property.md)
  gives a self-map with no fixed orbit.
* For the [rationally acyclic small cover](../../content/spaces/rationally-acyclic-small-cover/index.md)
  subdivide one edge joining the two pentagons and choose the
  indicated eleven labels. By [transfer](../../content/theorems/cubical-graph-quotient-homology.md)
  keep the characters trivial on the dividing group. There are
  sixteen. For each one, [delete dominated vertices](../../content/theorems/cubical-graph-character-deletion.md)
  in its support. The [final support](../../content/spaces/rationally-acyclic-small-cover/rationally-acyclic.md)
  is empty or a singleton, so no positive rational homology survives.
  Every self-map has Lefschetz number one. This is the homogeneous
  aspherical example of [TBE-OP-11645](../../data/open-problems/solutions/TBE-OP-11645.yaml).

These constructions use Deklan Webster's proofs. They also serve as
building blocks. For example the [connected sums with powers of the
second cover](../../content/families/small-cover-connected-sums/index.md) have torsion-free
fundamental group and torsion in integral homology. A simply connected
retract with nonzero second homology prevents asphericity.

### Getting FPP at Euler characteristic zero

The identity itself has Lefschetz number zero. Change the space by
a wedge and test maps summand by summand. If $f$ moves the common
vertex $p$, restrict to the summand containing $f(p)$ and collapse
the other summands. A fixed point of the composite differs from
$p$, so its retraction fibre is a singleton. This proves the
[wedge theorem](../../content/theorems/wedge-fixed-point-property.md).

The [four-square complex](../../content/spaces/four-square-complex/index.md) contributes
$1+3+4=8$ to the Euler characteristic. Each
[suspended complex projective plane](../../content/spaces/suspended-complex-projective-plane/index.md)
has reduced Euler characteristic $-2$. Four copies therefore give a
[wedge with Euler characteristic zero](../../content/spaces/four-square-suspension-wedge/index.md)
and FPP. The [extensions](../../content/families/cw-zero-extension/index.md) add rationally acyclic
pieces and allow a choice between finitely and infinitely many
homeomorphism orbits.

For [aspherical wedges](../../content/families/aspherical-wedges/index.md) first replace the
summands using [finite Kan–Thurston](../../content/theorems/kan-thurston-finite-orders.md).
Homology equivalence alone is no general transfer principle for
FPP. The [four-square test](../../content/theorems/four-square-homology-equivalence.md)
uses integral and rational comparisons to that particular target.
For the [suspended plane](../../content/theorems/suspended-plane-homology-equivalence.md)
the mod-two comparison matters too. Asphericity of a wedge needs
its own [gluing argument](../../lean/TopologyByExample/Theorems/WedgeAspherical.lean). The resulting examples
have infinite nonabelian torsion-free fundamental groups. They vary
first homology, higher torsion and the number of orbits.

### How 70 more assignments are realised

The [ordered list of nineteen properties](../../content/slices/compact-connected-cw-complexes.md)
fixes the meaning of the bit strings in the
[witness file](../../content/certificates/compact-connected-cw-complexes/witnesses.json).
Comparing the distinct strings to the 320 at `1e7f54333`
retains all 320 and adds the following disjoint sets. Counts here
are counts of assignments, even for infinite families. The product
of a projective-plane connected sum with a small cover is counted
with the projective-plane sums.

| Construction | Added | What varies |
|---|---:|---|
| [Euler-zero extensions](../../content/families/cw-zero-extension/index.md) | 18 | Fundamental group, torsion and orbits with FPP |
| [Aspherical wedges](../../content/families/aspherical-wedges/index.md) | 6 | The aspherical Euler-zero cases with FPP outside homogeneity |
| [Blow-ups around finite orders](../../content/families/order-complex-blow-ups/index.md) | 7 | Fundamental group and integral homology with FPP |
| [Blow-ups with odd sphere factors](../../content/families/odd-sphere-blow-ups/index.md) | 7 | Two odd generators, HFPP and failure of FPP |
| [Circle handles](../../content/families/circle-handle-blow-ups/index.md) | 3 | A free generator and a circle retract |
| [Small-cover connected sums](../../content/families/small-cover-connected-sums/index.md) | 1 | Failure of asphericity with rational acyclicity |
| Two small covers and three products with the rationally acyclic cover | 5 | Asphericity, fundamental groups and fixed points |
| Two projective-plane connected sums and five products using them | 7 | Group and homology changes while separating HFPP from FPP |
| [Seven-sphere](../../content/spaces/seven-sphere/index.md), [real projective seven-space](../../content/spaces/real-projective-seven-space/index.md) and products with a circle | 4 | Homogeneous H-spaces without a group law |
| [Four seven-spheres times the octonion automorphism group](../../content/spaces/octonion-automorphism-group-cross-seven-sphere-fourth-power/index.md), with and without a circle | 2 | Integral torsion in homogeneous H-spaces without a group law |
| [Eighty-vertex order complex](../../content/spaces/eighty-vertex-order-complex/index.md) and [torus bundle](../../content/spaces/seifert-torus-bundle/index.md) | 2 | Torsion with Euler characteristic and first homology both zero |
| [Pentagon–heptagon small cover](../../content/spaces/pentagon-heptagon-small-cover/index.md) | 1 | Asphericity and FPP with nonzero first homology |
| [Octagon of pages](../../content/spaces/octagon-of-pages/index.md) and [five-letter bundle](../../content/spaces/five-letter-surface-bundle/index.md) | 2 | A free involution with and without homology torsion |
| [Triangle fibre product](../../content/spaces/triangle-fibre-product-manifold/index.md) and [permuted power](../../content/spaces/permuted-power-bundle/index.md) | 2 | FPP with and without homology torsion |
| [Reflected power](../../content/spaces/reflected-power-bundle/index.md) and [triple triangle manifold](../../content/spaces/triple-triangle-manifold/index.md) | 2 | HFPP without FPP, with and without homology torsion |
| [Marked triangle cover](../../content/spaces/marked-triangle-cover/index.md) | 1 | HFPP without FPP with infinite first homology |
| **Total** | **70** | **390 of 412 candidates realised** |

In the [blow-up construction](../../content/theorems/blow-up-around-order.md)
start from a finite order $P$ with rationally acyclic order
complex. Take dimension $d=4k>|P|$.
Duality for the disjoint face construction and Mayer–Vietoris give
a rational homology sphere. Blowing up gives the rational homology
of $\mathbb{CP}^{2k}$. The [cup-power calculation](../../lean/TopologyByExample/Theorems/CupPowerTrace.lean)
yields $1+a+\cdots+a^{2k}$, which has no real root. The variants
with odd generators retain the parity argument while allowing a
fixed-point-free map. The comparison works in families of varying
dimension, beyond the representatives needed in the table.

### What the count leaves

The [index of unresolved assignments](../../monographs/wip/compact-connected-cw-complexes/generated/frontier_triage.tex)
counts each at its first applicable condition. All 22 require
homogeneity, so the maximal open cell gives manifold charts everywhere.
Of these, **21** require Euler characteristic zero and HFPP.
They could only occur in [dimension three](../../content/theorems/cw-homogeneous-homeomorphisms-three.md).
A [triangulation](../../content/theorems/triangulated-three-manifold-motion.md)
or a [compatible differentiable structure](../../content/theorems/cw-manifold-euler-isotopy.md)
would rule them out. Every closed three-manifold is known to admit both,
by theorems of Moise and Bing, but neither existence theorem is in the library.
These are the remaining cases of TBE-OP-11643.
The [simplicial argument](pl-topology.md) constructs a motion directly from
a triangulation. Without one, an alternative is to start from
[finitely many stationary points](../../content/theorems/three-dimensional-stationary-affine.md)
and [reduce the question](../../content/theorems/three-dimensional-prepared-removal.md)
to cancelling an opposite pair on a coordinate segment. Its image
and the segment bound a disk between their common tails. We can
[order short returns](../../content/theorems/three-dimensional-return-order.md)
to this disk. The [vertical cancellation](../../content/theorems/three-dimensional-vertical-return.md)
applies if no one-step return rises along its own vertical segment.

The other assignment requires an aspherical H-space with abelian
fundamental group and no compatible topological group law. It has
the [homotopy type of a torus](../../content/theorems/cw-abelian-aspherical-torus.md).

Dropping compactness changes the role of local finiteness.
[Symmetrizability](../../content/theorems/cw-symmetrizable-closed-cells.md) for a CW-complex
says exactly that each point belongs to only finitely many closed
cells. The [cylinder on a countable star](../../content/spaces/countable-star-times-interval/index.md)
has FPP and fails the Fréchet–Urysohn property. The [line with
attached lines](../../content/spaces/real-line-with-attached-lines/index.md) separates
symmetrizability and the Fréchet–Urysohn property even under
contractibility.

## Changing topology without changing the algebraic tests

The following constructions preserve different amounts of information.
In particular a projection can be useful on singular simplices without
being a retraction of spaces.

### Convergence and separation

Retain the empty set and the open sets with countable complement.
On a sequential space with unique sequential limits, the [coarsening
preserves all sequential limits](../../content/theorems/global-cocountable-coarsening-sequences.md).
A bijection of two such spaces is a [homeomorphism](../../content/theorems/global-cocountable-coarsening-homeomorphisms.md)
exactly when it is one after coarsening. The original
[FPP passes to the coarsening](../../content/theorems/global-cocountable-coarsening-fixed-points.md).
For a continuous family with compact regular hereditarily
Lindelöf parameter space and $T_1$ target one must check a different
condition. For each target point $y$, the union of its preimages over
the nonconstant members must be [countable](../../content/theorems/global-cocountable-coarsening-continuous-families.md).
Examples are the [coarsened circle](../../content/spaces/global-cocountable-circle/index.md) and
the [coarsened product](../../content/spaces/global-cocountable-sphere-product/index.md).

For a different separation phenomenon replace the limit of an
[ultrafilter on the natural numbers](../../content/theorems/ultrafilter-fibre.md) by an
arbitrary space $X$. The resulting space $E_p(X)$ is extremally
disconnected. For a free ultrafilter, the [sequence comparison](../../content/theorems/ultrafilter-fibre-sequences.md)
is with $X\sqcup\mathbb N$ where the second summand is discrete.
This accounts for [all positive homotopy groups at fibre points](../../content/theorems/ultrafilter-fibre-homotopy.md)
and [positive homology](../../content/theorems/ultrafilter-fibre-homology.md). Degree zero
sees the extra isolated components. For Hausdorff $X$ the
extension is [sober](../../content/theorems/ultrafilter-fibre-sober.md), yet the fibre
[cannot be a retract](../../content/theorems/ultrafilter-fibre-retraction.md) if $X$ has
two distinct points. The same ultrafilter on the isolated points
converges to both.

Two related examples use a weaker test.

* For compact first countable Hausdorff $X$ the [punctured double](../../content/theorems/punctured-double-projection.md)
  has a coordinate projection which is continuous after composition
  with maps from first countable locally connected domains.
  This [splits homology](../../content/theorems/punctured-double-homology.md) in every
  degree over every commutative ring.
* The [cofinite-point extension of $S^2$](../../content/spaces/cofinite-point-sphere/index.md)
  retains higher homotopy from the sphere. The whole space has
  dimension at most one and passes the $k_3$ test. Compare this
  with the $G_\delta$ point hypothesis in [the curve theorem](questions.md).
  For $T_1$ input the [dimension bound detects Hausdorffness](../../content/theorems/cofinite-point-hausdorff.md).

### Replacing each point of an order by a ray

A [ray resolution](../../content/operators/ray-resolution.md)
gives a positive ray to each label. Neighbourhoods on one ray also
contain initial segments on all strictly higher rays. This gives
a [$T_1$ space](../../content/theorems/ray-space-t1.md). The [relative lifting criterion](../../content/theorems/ray-space-lifting-criterion.md)
says the projection has relative lifting for metrizable pairs
exactly when every sequence converging to $p$ in the label space
eventually stays at or strictly above $p$. This holds in particular
for $T_0$ Alexandrov spaces, giving the
[homotopy](../../content/theorems/ray-space-homotopy.md) and [homology](../../content/theorems/ray-space-homology.md)
transfers.

The [projective rays](../../content/spaces/projective-rays/index.md) have fundamental group of
order two, torsion in integral homology, a countable dispersion set
and local arc connectedness. Nevertheless [no ray space contains an
embedded circle](../../content/theorems/ray-space-no-embedded-circle.md). Indeed every
[weak Hausdorff subspace](../../content/theorems/ray-space-weak-hausdorff-homotopy.md)
has trivial positive homotopy groups. Thus the image of an essential loop in the projective rays
cannot even be weak Hausdorff. The [$k_3$ criterion](../../content/theorems/ray-space-compact-tests.md) is
absence of an infinite strictly increasing sequence of labels.
For arbitrary labels even the [equality of homology classes](../../content/theorems/ray-space-homology-equality.md)
can be witnessed by adjoining points on only countably many rays.

## How to recognise a contraction

### What can move in a homotopy?

For a totally separated space $X$, adjoin a vertex for each finite
subset to form the [finite support extension](../../content/operators/finite-support-extension.md).
Two maps to this space are [homotopic](../../content/theorems/finite-support-extension-homotopy.md)
exactly when locally in the source there is a single finite bound
on the supports of both values **where they differ**. The
[relative version](../../content/theorems/finite-support-extension-relative.md) requires
only agreement on the prescribed set in addition. A map from a
compact source is [nullhomotopic precisely for finite image](../../content/theorems/finite-support-extension-nullhomotopy.md).
The extension is always weakly contractible, but
[contractibility, local contractibility and semilocal contractibility](../../content/theorems/finite-support-extension-contractions.md)
are each equivalent to discreteness of $X$.

By contrast the [finite-range evaluation space](../../content/spaces/finite-range-evaluations/index.md)
$X_A$ on a label set $A$ has convex basic neighbourhoods.
It is locally contractible. For $f,g:X_A\to X_B$, count the labels
$b$ for which some principal evaluation $e_a$ has
$f(e_a)=e_b\ne g(e_a)$. [Homotopy](../../content/theorems/finite-range-homotopy.md)
is equivalent to countability of this set and of the corresponding
set with $f,g$ interchanged. Thus [contractibility](../../content/theorems/finite-range-contractible.md)
is equivalent to countability of $A$, and [homotopy type](../../content/theorems/finite-range-types.md)
distinguishes all uncountable cardinalities. On the real label set
the example is shrinking and fails strong collectionwise normality.

### Positive and negative tests for contractions

* A curve converging to every point of the image of a continuous
  map supplies a [nullhomotopy](../../content/theorems/common-limit-map-contraction.md).
  For a nonempty space of countable $\pi$-weight such a curve
  converges to every point of the space exactly under
  [hyperconnectedness and local path connectedness](../../content/theorems/common-limit-countable-pi-weight.md).
  In a nonempty target directed by specialisation,
  [maps from separable domains](../../content/theorems/directed-specialisation-separable-nullhomotopy.md)
  contract.
* The [reduced rational tree](../../content/spaces/reduced-rational-tree/index.md) gives a
  countable homogeneous $T_0$ space which contracts and fails
  local connectedness. Its [comparison with the unreduced tree](../../lean/TopologyByExample/Spaces/RationalTreeQuotient.lean)
  identifies the Kolmogorov quotient and the deformation
  retraction. The [tree of pointed lines](../../content/spaces/tree-of-pointed-lines/index.md)
  instead has local arc connectedness. The initial segments of its
  words yield a contraction, despite uncountable local $\pi$-character.
* [Adjoining two open points](../../content/operators/two-open-points.md)
  to a nondiscrete totally separated space leaves a dense pair and
  [preserves the P-space property](../../content/theorems/two-open-points-p-space.md).
  At a nonisolated old point choose two old points in a neighbourhood
  and separate them by a clopen partition. Together with the new pair
  these give a [four-point pseudocircle retract](../../content/theorems/two-open-points-pseudocircle.md)
  obstructing [semilocal contractibility](../../content/theorems/two-open-points-semilocal.md).
* To prescribe compact homotopy type independently of a covering
  game take the [closed extension and a compact factor](../../content/theorems/menger-prescribed-homotopy-type.md).
  For nonempty compact $K$ the product has the homotopy type of $K$.
  It reflects as well as preserves Menger and the strategic,
  two-step Markov and Markov variants from the original space.
  [Taking $K=S^1$](../../content/spaces/closed-extension-menger-set-times-circle/index.md)
  gives vanishing Euler characteristic with the distinction between
  Menger and strategically Menger intact.

### Final-time and instantaneous avoidance

For a [homotopically unstable point](../../content/theorems/unstable-point-localization.md)
of a metric space, arbitrarily small deformations of the identity
can miss the point at their final time. They can be confined to a
prescribed neighbourhood. Deleting the point preserves the
[quotient space of path components](../../content/theorems/unstable-point-path-components.md),
[positive homotopy groups](../../content/theorems/unstable-point-homotopy-groups.md) and
[all singular homology](../../content/theorems/unstable-point-homology.md). This is a
[local invariant](../../content/theorems/unstable-point-local-invariance.md).

The [gate space](../../content/spaces/gate-space/index.md) is a contractible Polish example.
The apex can be removed in this sense. Requiring it to be missed
at **every positive time** is stronger. That would give a homotopy
equivalence with the [punctured space](../../content/spaces/punctured-gate-space/index.md),
which is weakly contractible but cannot contract. The
[parameter space](../../content/spaces/rigid-parameter-space/index.md) uses repeated winding
tests to constrain a deformation. In fact every self-homotopy
equivalence of the parameter space induces a
[homeomorphism on the parameters](../../content/theorems/rigid-parameter-equivalences.md).

For a homotopically unstable point, instantaneous avoidance
follows if a neighbourhood admits a
[proper map to a normal paracompact C-space](../../content/theorems/unstable-point-property-c.md).
One can work relative to a [zero set](../../lean/TopologyByExample/Theorems/UnstablePointRelative.lean)
if the given map already misses the point there and every map
on the source cylinder admits such instantaneous avoidance. This applies to [Menger sources](../../content/theorems/unstable-point-menger-cylinder.md)
and [sources with suitable proper maps](../../content/theorems/unstable-point-proper-cylinder.md).
Thus many maps into the punctured gate space contract even though
its identity does not. The [product of countably many closed rays](../../content/theorems/ray-power-proper-haver.md)
also obstructs proper mappings into these C-spaces.

If the parameter is a nondegenerate metric continuum instead of an
interval, one obtains [pseudo-instability](../../content/theorems/pseudo-unstable-point-criterion.md)
by requiring avoidance at every parameter except the distinguished
one. In a compact metric space, if each of countably many
closed sets admits a pseudo-deformation off it, then so does
[their nonempty union](../../content/theorems/pseudo-avoidance-countable-unions.md). Yet [locality fails](../../content/theorems/pseudo-instability-not-local.md).
The [weighted subset cone](../../content/spaces/pseudo-arc-subset-cone/index.md) and its
[extension by an interval](../../content/spaces/extended-pseudo-arc-subset-cone/index.md) agree
at positive heights. A point on the spine there can be avoided in
the first and is forced into the image of every sufficiently small
perturbation in the second.

## Continua and families of maps

* A [compact contractible curve is a dendroid](../../content/theorems/contractible-curve-dendroid.md).
  [Retractions to finite trees](../../content/theorems/dendroid-tree-retractions.md)
  and [trimming](../../content/theorems/dendroid-endpoint-avoidance.md) give uniformly small
  idempotent approximations missing **all** endpoints. This proves instability
  of every endpoint for the identity in [the proof of 2030](../../lean/TopologyByExample/OpenProblems/Resolved/ContractibleCurveUnstable.lean).
  [Every dendroid is weakly contractible](../../content/theorems/dendroid-weak-contractibility.md).
  A map homotopic to the identity of a noncontractible dendroid
  cannot have [locally connected image](../../content/theorems/dendroid-deformation-images.md).
* The [spoked circle](../../content/spaces/spoked-circle/index.md) is an image of the Cantor fan
  with no nullhomotopic self-surjection. Its core circle suffices
  for homotopy groups and singular homology, yet no locally connected
  space dominates it up to homotopy. The [folded fan](../../content/spaces/folded-fan/index.md)
  addresses a different approximation question, concerning avoidance
  of two closed sets by subcontinua.
* On the [pseudo-arc](../../content/spaces/pseudo-arc/index.md) the
  [diagonal condition](../../lean/TopologyByExample/Spaces/PseudoArcDiagonal.lean) forces a continuous binary
  operation $m$ with $m(x,x)=x$ to be a projection. The
  [arbitrary-arity theorem](../../lean/TopologyByExample/Spaces/PseudoArcPowers.lean) and the
  [factor argument](../../lean/TopologyByExample/Spaces/PseudoArcFactors.lean) classify homeomorphisms
  between powers. They reindex the coordinates and apply a
  homeomorphism in each coordinate. In particular the topology
  determines the index cardinal. [Graph closures](../../lean/TopologyByExample/Spaces/PseudoArcGraphFamily.lean)
  and [controlled extensions](../../lean/TopologyByExample/Spaces/PseudoArcExtension.lean) address the
  connected-family questions without replacing connectedness by
  the existence of a path.
* The [line theorem](../../content/theorems/homogeneous-contractible-dimension-one-line-characterisation.md)
  applies to nondegenerate homogeneous contractible second countable
  normal Hausdorff Baire spaces of covering dimension at most one.
  A circle would contradict [the dimension obstruction](../../content/theorems/dimension-one-contractible-no-circle.md).
  In the absence of circles the [recognition proof](../../content/theorems/homogeneous-contractible-no-circle-line.md)
  gives a homeomorphism with $\mathbb R$. This is the exclusion used
  in the [Polish study](../../content/slices/polish-spaces.md).

## Size constraints on paths

Let $\kappa$ be the least number of compact pieces partitioning
Baire space. Then [the dominating number is at most $\kappa$ and
$\kappa$ is at most the continuum](../../content/theorems/compact-partition-number.md).
A [nonconstant path into a $T_1$ space](../../content/theorems/compact-partition-path-bound.md)
has image of size at least $\kappa$. For the
[cofinite topology](../../content/theorems/cofinite-path-threshold.md) this is sharp.
With at least continuum many points and infinitely many factors,
[arcs in products](../../content/theorems/cofinite-products-arcs.md) can even join two
distinct points while avoiding a specified finite set in each
coordinate, provided both endpoints avoid it.

In a Toronto space, a subspace of the same cardinality is
homeomorphic to the whole space. For an infinite path connected
$T_1$ Toronto space a [full-sized continuous image
of a compact second countable space](../../content/theorems/toronto-full-compact-image-contraction.md) supplies a contraction.
It follows that [both Toronto questions](../../content/problems/toronto-fundamental-groups.md)
require examples of size strictly above $\kappa$.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
