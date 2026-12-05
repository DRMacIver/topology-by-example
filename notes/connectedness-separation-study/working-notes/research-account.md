# The Conjecture 5 investigation: results, failed routes, and remaining questions

This account records the investigation through 5 December 2026. It separates
the mathematical outcome from the order in which it was found. It is a working
document outside the published site. The accompanying archive preserves the
intermediate arguments, including proposals later corrected or superseded.
Neither an archived claim nor an unsuccessful construction is a published
theorem. No novelty is claimed for any result or example.

## The question and what has been settled

The project's Conjecture 5 asked whether every nontrivial completely metrizable
biconnected space has a dispersion point. A space is biconnected when it is
connected and cannot be partitioned into two nondegenerate connected sets;
equivalently, among connected spaces, it has no two disjoint nondegenerate
connected subsets. A dispersion point of a connected space is a point whose
removal leaves a totally disconnected space.

Under CH the original assertion is false. The
[construction](../conjecture-5-ch-counterexample.md) produces a nonseparable
complete metric biconnected space without a dispersion point. Every finite
complement is connected. Its construction and these properties are formalized;
the example was already published on `main` before this publication pass.

The separable question is whether there is a **Polish** counterexample, that
is, one which is both separable and completely metrizable. This is the
separable question in Lipham's numbered Question 1, whereas the project's
Conjecture 5 omitted separability. It remains unresolved in this investigation;
the [bounded literature search](archive/n-source-status.md) found no resolution.
The CH construction does not reduce to such an example:
every separable subspace of it is totally disconnected. This stronger negative
result is also formalized.

The search then pursued two kinds of argument: constructions of a Polish
counterexample, and universal restrictions on any hypothetical counterexample.
The latter produced useful theorems, but not an impossibility proof. In
particular, neither the case of a closed discrete countable dispersion set nor
the case of two disjoint closed countable dispersion sets has been excluded.

## The principal results and where their proofs live

The [formalization record](../conjecture-5-formalization.md) gives exact
declarations, proof dependencies, and the earlier validation evidence.
The [publication plan](../publication/plan.md) tracks the present integration.
The [formal proof index](formal-proof-index.md) is the current declaration map.

| Result | Mathematical content | Current proof status |
| --- | --- | --- |
| CH complete metric example | Nonseparable, biconnected, no dispersion point; every finite complement connected | Complete formal proof; already published |
| Separable-subspace obstruction | Every separable subspace of that example is totally disconnected | Complete formal proof |
| Countable dispersion theorem | Every Polish biconnected space has a countable set with totally disconnected complement | Complete formal proof; canonical theorem and property pages |
| Intersection theorem | Two connected Polish subspaces of a biconnected space have a countable subset of their intersection dispersing at least one of them | Complete formal proof |
| Compact countable transversal theorem | A compact countable subset meeting every nonempty clopen of a normal totally disconnected space equals the whole space | Complete formal proof |
| Two-closed-set obstruction | A nontrivial connected normal space cannot be covered by two closed totally disconnected sets with compact countable intersection | Complete formal proof |
| Compact-separator normalization | In a nontrivial Polish biconnected space without a dispersion point, at most one puncture removes all compact countable dispersion sets and separators | Complete formal proof; the dispersion-set conclusion also holds in metrizable spaces |
| Unsplittable subgroup | There is a subgroup of binary sequences with no nonzero finite support, but every two-colouring has a monochromatic nonzero support in the group | Complete formal proof of the algebraic assertion |
| Two-core/ultrafilter alternative | A Polish subcandidate has two disjoint countable dispersion sets, or a normalized restoration family is a free ultrafilter | Complete formal proof, including the exact restoration equivalence and all §17 consequences |
| Uniform connected diameter | After at most one puncture, every compatible complete metric has a positive lower bound on the diameters of nondegenerate connected subsets | Complete formal proof of the uniform-scale lemma and the puncture normalization |
| Closed core from a real map | In a metrizable biconnected space, a continuous countable-to-one real map gives a closed countable dispersion set | Complete formal proof, also for completely regular $T_1$ biconnected spaces |
| Perfect-core reduction | After at most two punctures, a hypothetical Polish counterexample has disjoint dense countable and closed nowhere dense perfect totally disconnected dispersion sets; every nondegenerate connected subset meets the latter uncountably | Complete formal proof |
| Further closed-core consequences | The wide branch has two closed cores; failure of closed cores gives an uncountable canonical kernel | Informal proofs, with their stated hypotheses |

“Countable dispersion set” means a countable set with totally disconnected
complement. It does not mean closed, discrete, or minimal. Much of the later
work concerns exactly the difficulty of obtaining those additional properties.

## Examples worth retaining

Four examples were selected for publication. Their distinguishing properties
now have complete formal proofs; the exact endpoints are in the
[formal proof index](formal-proof-index.md).

1. **The oscillatory graph.** Enumerate the rationals as $q_n$ and sum
   $2^{-n-1}\sin(1/(x-q_n))$, setting the singular summand to zero at $q_n$.
   The graph is connected and Polish, and projects continuously and bijectively
   onto the real line. Every compact connected subset has at most one point.
   Every point is a cut point. The disjoint nondegenerate connected graph
   portions above two disjoint open intervals show it is not biconnected. The
   [graph proof](archive/n-punctiform-graph.md) explains both the $G_\delta$
   calculation and the countable-boundary connectedness argument. A later
   [bounded source check](archive/n-source-countable-height.md) located the
   same kind of phenomenon in the literature; the construction is not presented
   as new.
2. **A compact Cantor clopen transversal.** An unthinned version of the
   completed-jump strip is Polish and totally disconnected. Its clopens factor
   through a Cantor coordinate. A compact section of that coordinate map meets
   every nonempty clopen, yet is a proper subset. This proves that countability
   cannot be dropped from the compact-countable-transversal theorem. See
   [countable carriers §5](../conjecture-5-countable-carriers.md#5-compact-clopen-transversals-need-not-be-countable).
3. **The clopen-dispersion tree.** Glue copies of the preceding seed along a
   rooted countably branching tree, using the boundary ports to attach children.
   Identify a distinct closed discrete family of upper ports with an apex
   and equip the resulting set with the shortcut metric. The metric space
   $X$ is Polish and has a dispersion point. Write $T$ for the uncollapsed
   tree and $Y$ for $T$ with all upper ports deleted. The one-point puncture
   of $X$ is homeomorphic to $Y$ and has no countable family of nonempty clopens refining
   all nonempty clopens, although its ordinary topology is second countable.
   The compact-open binary function groups of $T$ and $Y$ are Polish;
   these are distinct from the binary function
   group of the connected collapsed space, which contains only constants. See
   [cut algebras §11](../conjecture-5-separable-cut-algebras.md#11-a-polish-dispersion-point-puncture-without-a-countable-clopen-π-base).
4. **The two-point dispersion double.** Glue two copies of a Polish
   dispersion-point space at the apex and one other point. The double remains
   Polish and has a dispersion point. Mapping the two copies around opposite
   semicircles gives a circle-valued map without a continuous real lift. Thus
   biconnectedness alone does not eliminate this lifting obstruction. See
   [the open-cover analysis §2](archive/n-open-cover.md#2-an-explicit-nonliftable-circle-map).

Other constructions serve as auxiliary examples rather than solutions of the
original question. A connected Polish light resolution of any nontrivial
countable first-countable connected $T_1$ space has totally disconnected
fibres, but the particular resolution constructed has two disjoint
nondegenerate connected subspaces. A completed double-fan matching has a
zero-dimensional Polish source and a connected Hausdorff quotient with only
countably many two-point fibres, but the quotient is not metrizable. The
glued-square example below isolates a failure of connected limits. These
constructions and their exact limitations are retained in the working record.

## How the nonseparable construction succeeded

The earlier [Conjecture 5 handoff](../conjecture-5-complete-metric-biconnected.md)
also records a ZFC reduction: either the ambient space has a closed Polish
subspace that is a counterexample, or after at most one puncture every
separable connected subspace has at most one point. The CH construction
realizes the latter behavior.

The successful construction separates the tasks of producing connectedness,
controlling intersections, and obtaining completeness.

* A CH recursion constructs a planar carrier inside an indecomposable
  continuum. It inserts Cantor witnesses obstructing all relevant colourings
  of a countable core while arranging that nondegenerate connected carrier
  subsets meet in that core.
* Explicit completed-jump strips supply Polish totally disconnected pieces.
  Their closed discrete ports detect clopen sets. Appropriate Cantor
  parametrizations obstruct prescribed two-colour limits.
* Normalize the metrics so the ports form a common unit-discrete core, and
  take the complete metric amalgam. An uncountable family of pieces enforces
  all the required colour restrictions.

Relative Cantor extension, compact graph avoidance, the CH recursion, strip
crossing, parametrization, metric normalization, and final assembly were
formalized separately and checked together. The
[construction note](../conjecture-5-ch-counterexample.md) contains the full
argument. The need for uncountably many pieces is substantive: a separable
subspace meets only countably many open piece interiors, and its carrier image
then lies in a totally disconnected sigma-compact subspace. Consequently this
particular complete example contains no useful separable connected candidate.

## Construction routes that did not give a Polish counterexample

### Countable gluing and compact carriers

**Countably retaining the Cantor witnesses.** The CH construction cannot be
made separable by simply retaining countably many obstruction pieces. The
resulting carrier image is contained in the countable core plus countably many
compact Cantor sets. The sigma-compact obstruction makes it totally
disconnected. This is the mechanism behind the formal separable-subspace
theorem, not just a failed choice of enumeration.

**Two densely mixed pieces.** Countable versions of the seed amalgam can be
connected and stay connected after finite deletions. Their port colourings can
still be split into two independently connected parts. Finite-deletion
connectedness is therefore insufficient to certify biconnectedness. See
[construction notebook §§1–5](archive/p2.md).

**Finitary symmetrization.** Attach a copy of a seed for every finitely
supported permutation of its countable ports. Transpositions force every
global binary colouring to be constant, giving connectedness. But choose two
disjoint seed clopens and restrict permutations to each one's ports: the same
argument constructs two disjoint nondegenerate connected subspaces. This
excludes the actual construction, including versions containing those slices.
See [construction notebook §6](archive/p2.md).

**Parameterized amalgams.** Metric normalization makes several parameterized
gluing schemes complete and separable. The metric construction itself was not
the missing step. Control of the connected subspaces and of the full clopen
trace algebra remained missing. In particular, regularity of the amalgam does
not automatically transfer to a quotient of its clopen reflections.

**Identity doubling and robust strips.** Identifying two dispersion-point
models along a common countable core does not automatically remove their
dispersion behaviour in the required way. Identity doubles have a direct
splitting obstruction. Stronger strip arguments exclude arbitrary gluing when
the stipulated deletion-robust reflection laws hold. These exclusions do not
apply to every possible pair of Polish endpoint spaces. See
[construction notebook §23](archive/p2.md) and
[separator notebook, identity doubles](archive/p3.md).

### Countable carriers and matching quotients

**Countable carriers.** A countable first-countable connected $T_1$ carrier can
be resolved by a connected Polish space with closed totally disconnected
fibres. The reference-vector construction makes all core colourings continuous
on the carrier and hence constant. The metric proof requires common control
of neighbourhoods at every port. The fibre retractions are continuous, but
are not claimed to be globally Lipschitz: shortcuts through other carrier
labels can shorten ambient distances.

The construction nevertheless splits. Divide the carrier into two dense
subsets and follow two disjoint attachment genealogies. Boundary-port deletion
preserves enough reflection to make each genealogy connected. The result is
not biconnected for any permitted carrier. The complete proof and the thin
versus unthinned seed distinction are in the
[countable-carrier note](../conjecture-5-countable-carriers.md) and
[light-fibre audit](archive/n-light-fibers.md).

**Ultrafilter carriers and ordinary sequences.** Some countable connected
Hausdorff carriers have only eventually constant convergent sequences. Ordinary
fan legs cannot implement their free-ultrafilter convergence. This invalidates
a proposed transfer by first-countable sequential gadgets; it does not exclude
all Polish light maps onto non-first-countable carriers. See
[the carrier check](archive/n-countable-carriers.md).

**A closed discrete matching.** Realizing all infinite-subspace indicators as
edge cuts forces distinct endpoint pairs to have no convergent subsequence.
For a zero-dimensional Polish source with finite fibres and only countably
many exceptional fibres, assume that the ordered off-diagonal fibre relation
is closed discrete in the entire square of the source. Under this hypothesis,
the matching cannot have a nontrivial connected *metrizable* quotient. The proof
uses the quotient map's actual topology and
the restriction to the closure of singleton-fibre points. It does not show
that all Hausdorff such quotients are metrizable or totally separated.

**The double-fan counter-obstruction.** A fair countable iteration gives a
connected Hausdorff quotient of a zero-dimensional Polish space, with a closed
discrete matching and only countably many two-point fibres. Every continuous
real-valued function on the quotient is constant, so it is not metrizable.
The matching constraints split by parity of a sequence index: either half
already forces constancy. Thus this is a genuine quotient example but not the
required unsplittable realization. See the
[full construction](../conjecture-5-connected-quotient.md).

**Fans, finite paths, and inverse limits.** Countably many subsequence-stable
fan certificates can be retained in both colours by a diagonal argument.
Finite-path substitutes also split when they can avoid any prescribed finite
set of edges. A singleton-apex inverse-limit strategy retains a dispersion
point. The exact inverse limit of successive closed-core collapses is the
original space with one ideal point having a specified neighbourhood filter;
replacing that ideal point by a connected tail needs a further theorem.
See [fan splitting](archive/n-fan-splitting.md),
[inverse limits](archive/n-descent-inverse-limit.md), and
[construction notebook §§8–10](archive/p2.md).

## The algebraic route and its obstructions

The hoped-for algebraic shortcut was that a sufficiently definable family of
infinite clopen supports would admit a two-colouring splitting them all.
It is essential to distinguish additive subgroups, Boolean algebras, and
actual cuts of continuous potentials on a topological endpoint diagram.

**An unsplittable subgroup exists.** On the nonzero vectors of the countable
direct sum of copies of $\mathbb F_2$, generate a subgroup by indicators of
infinite-dimensional subspaces. A finite-coset parity argument excludes all
nonzero finitely supported elements. Hindman's theorem ensures that every
finite colouring has a monochromatic infinite-dimensional subspace. This
refutes the proposed abstract subgroup splitting lemma. The algebraic result
is formalized; the accompanying descriptive-set assertions were initially
informal. See [the subgroup proof](archive/n-borel-subgroup.md).

**The exact coset ring cannot be realized.** A finite Fourier estimate shows
that the coset ring does not contain all unions of any infinite disjoint
family of nonempty members. A clopen-partition argument then rules out the
proposed exact realization by second-countable endpoint spaces. This excludes
that ring, not every possible enlargement. See
[cut algebras §§1–3](../conjecture-5-separable-cut-algebras.md).

**The norm hull survives one test but fails others.** An explicit
$F_{\sigma\delta}$ enlargement avoids nonzero finite supports and escapes the
exact-coset-ring argument. Clopen-separated port models nevertheless produce
cuts violating its finite norm conditions. A separable Baire group topology
with continuous coordinate maps is also impossible for every subgroup between
the original indicators and this norm hull: countably many closed norm kernels
would cover the group while each has uncountable index. Neither argument
excludes arbitrary Polishable enlargements. See
[cut algebras §§4, 6, 9](../conjecture-5-separable-cut-algebras.md) and
[the norm-topology proof](archive/n-polishable-norms.md).

**The moment hull defeats the broader Polishability shortcut.** Requiring all
bounded-degree moment vectors to vanish eventually gives a larger subgroup
with a compatible Polish group topology, continuous coordinates, no nonzero
finite supports, and unsplittable supports. Its topology can be described as
a product of countable discrete coefficient groups. It does not supply the
Boolean multiplication and endpoint realization needed for a space. See
[the complete moment-hull note](../conjecture-5-polishable-moment-hull.md).

**CH Boolean lifts.** A CH recursion gives an abstract Boolean algebra of
endpoint potentials whose cut image has the desired additive obstruction.
The cut image is an additive group; closure under multiplication was not
established. The potential algebra's Stone space is separable compact
but not metrizable. No realization by the required Polish endpoints was found.
Adding generators by the usual avoidance step also destroys a proposed fixed
countable clopen refinement family. Restricting to sigma-compact parameter
families cannot contain all the original indicators. See
[cut algebras §7](../conjecture-5-separable-cut-algebras.md) and
[base refinement](archive/n-base-refinement.md).

**Forest diagrams and sequential roots.** Uniform finite restrictions yield
common annihilators and repeated Boolean patterns. These rule out one-way
path integration, a dense connected-tree realization, and any realization in
which finitely many combinatorial components have dense union. Sequential
root characters admit finite-evaluation localization, but the attempted
metrizable group completion still introduces forbidden cuts. The theorem's
finite-density hypothesis cannot be silently extended to countably many
components. See [the null-path note](../conjecture-5-null-paths.md) and
[sequential roots](archive/n-sequential-roots.md).

**Local compactness is decisive for a restricted model.** In locally compact
zero-dimensional second-countable endpoint spaces, a closed discrete matching
realizes every binary cut, using compact clopen exhaustions. Such a model
therefore admits singleton cuts and cannot realize the proposed obstruction.
The non-locally-compact case remains outside the argument.

**One algebra is not two algebras.** An analytic Boolean algebra with no
nonempty finite members can be split; the analogous additive-group statement
is false. For two analytic endpoint Boolean algebras, the question concerns
their additive sum. Passing to the generated Boolean algebra can introduce
finite supports and loses the hypothesis. A specific finite example shows
that this replacement is invalid. Baire-property hypotheses on an algebra
are also weaker than the needed analytic assumption. The two-algebra question
remains unresolved. See [the exact boundary](archive/n-source-two-analytic-algebras.md)
and [separator notebook, analytic sums](archive/p3.md).

## Universal impossibility routes

The [impossibility-route note](../conjecture-5-impossibility-route.md) contains
the detailed proofs. The equivalent target is: a nontrivial connected Polish
space which stays connected after every finite deletion must contain two
disjoint nondegenerate connected subsets.

### Countable cores and finite normalization

**A countable core always exists.** Assuming otherwise, select the unique
nondegenerate component after each countable deletion. Second countability
gives a least ambient closure among them. A countable separator of the
selected Polish component contradicts leastness. This is the main published
theorem; it supplies a countable dispersion set, not a closed one.

**Finite traces have one common apex.** Nondegenerate connected subsets
meeting a fixed dispersion set finitely have a common dispersion point.
Deleting that point, if present, makes every such trace infinite. A countable
core then gives an increasing cover by co-countable totally disconnected
$G_\delta$ Polish subspaces. The cover is open only under the additional
closed-discrete-core hypothesis. See §§3–4.

**Compact countable obstructions can be removed.** Compact countable
transversals force the whole totally disconnected normal space. Collapsing
compact countable pieces gives the separator normalization theorem. If any
compact countable dispersion set exists, there is a point common to all such
sets; deleting at most one point eliminates all such cores and separators.
Compactness cannot be
dropped, as the closed discrete port examples show. Countability cannot be
dropped, as the compact Cantor transversal shows.

**Cantor–Bendixson reduction.** With a closed countable core, take the first
derivative stage at which a nondegenerate component has no dispersion point.
A successor stage gives a closed discrete core. A limit stage gives an
increasing open totally disconnected cover, or decreasing closed countable
cores with empty intersection. The limit alternative has not been excluded.

### Heights, transversals, and connected limits

**Proper heights on a discrete core.** A continuous height tending to infinity
along the core gives either high dispersion levels or nested closed connected
tails. In the latter case the tails can escape every height bound. Completeness
does not prevent this escape. See §§5 and 12.

**Separator hitting families.** A family hitting every closed separator can
produce a connected subset. Countable-chain-condition or crossing arguments
can sometimes produce one such transversal. Producing two disjoint ones is
a separate requirement. Generic compactness and uncrossing arguments did not
prove it. The checked Whyburn theorem has an additional hypothesis absent
here. See §6 and [the separator analysis](archive/n-universal-separators.md).

**Deletion families need not be ideals.** In the actual CH example, two
subsets of a countable closed discrete set can each have connected complement,
while their union disconnects the space. Thus the family of sets with
connected complement need not be closed under unions, even in the no-dispersion
case. A proof for Polish spaces would need to use separability essentially.
See [separator notebook, opening example](archive/p3.md).

**Finite-change stability does not imply regularity.** Restoration families
are invariant under finite changes, so a Baire-property proof would make
category splitting plausible. But the Baire property was not established.
Coding open or $G_\delta$ parameterized domains does not make the quantifier
over continuous clopen witnesses Borel. See §7 and
[trace regularity](archive/n-trace-regularity.md).

**Minimal closed candidates.** If an inclusion-minimal closed Polish
counterexample existed, at most one puncture would make it widely connected.
A basis-guided descent either reaches that case or has a totally disconnected
intersection after at most one further puncture. Existence of a minimal
candidate was never proved. Zorn's lemma cannot supply it without the missing
intersection property. See §§8 and 12.

**Uniform scale defeats shrinking-diameter fusion.** After at most one
puncture the candidate has totally disconnected neighbourhoods at every
point. In a compatible complete metric, pairwise intersection of connected
sets then forces a positive lower bound on their nonzero diameters. Shrinking
diameters cannot provide a connected limit. A lower bound, however, supplies
neither boundedness nor total boundedness.

**Compact traces and Helly arguments.** Compactly accumulating countable
deletions can be controlled after the compact-separator normalization.
Compact core-trace closures lead to a common-point alternative, but traces
need not be relatively open, so the proposed iterative pruning need not
produce a discrete core. Pairwise intersection of connected subsets also does
not by itself prove finite Helly or countable intersection. The existing CH
example satisfies a stronger finite-core property, so it does not refute the
particular finite-Helly conjecture. See §§10–11 and
[the Helly audit](archive/n-helly.md).

**A compact anchor does not fix decreasing limits.** Glue countably many
squares along a common Cantor subset of an edge. Each tail of pages stays
path connected after every countable deletion, yet the intersection of all
tails is the totally disconnected Cantor set. This refutes a proposed
argument using only compact anchoring and deletion robustness. The example is
not biconnected, the anchor is not a dispersion core, and the tails are not
generated by countable deletions. Those limitations leave the actual kernel
problem open. See [the glued-square proof](archive/fresh-impossibility.md).

### Closed cores, intersections, and ultrafilters

**A countable-to-one real map would help.** In a biconnected metrizable space,
such a map yields a closed countable dispersion set. Images of nondegenerate
connected sets are pairwise intersecting intervals. After bounding the map,
their closures have a common point; a convergent countable set approaching
that point from both sides meets every image interval. Its inverse image is
the required core. No proof supplies such a map on every hypothetical
candidate. The oscillatory graph shows that punctiform Polishness alone does
not forbid countable-to-one real maps. See §13.

**Perfect dispersion cores.** Sigma-compact dispersion sets can be chosen
away from prescribed countable sets. Closed connected hulls then yield a
closed perfect totally disconnected dispersion set after finite normalization.
Every nondegenerate connected subset has an uncountable trace on that core.
The core need not be compact. Localization into it either supplies a countable
core on one subcandidate or preserves a robust noncompact remainder. See
§§14–15 and [strong-core analysis](archive/n-strong-core.md).

**The intersection theorem closes a real gap.** For two connected Polish
subspaces, a countable portion of their intersection disperses one side.
The proof extracts subspaces robust under the prescribed countable deletions
and uses a Bernstein allocation to contradict biconnectedness. It requires no
CH and no regularity of the continuum. It does not give one countable set
meeting all pairwise intersections simultaneously. See §16.

**Two cores or an ultrafilter.** If no Polish subcandidate has two disjoint
countable dispersion sets, the restoration family is closed under intersections
and chooses one side of every complementary pair. After one possible puncture,
it becomes an exact free-ultrafilter normal form. Every nondegenerate connected
subset then has ultrafilter-large core trace. Neither this ultrafilter nor
the two-core alternative has been ruled out. See §17.

**Transfinite separation certificates.** Iterating quasicomponent splits in a
second-countable space gives countable certificates and projective complexity
bounds. It does not give analytic or Baire-measurable restoration families.
The second-stage equivalence relation need not be closed. A fixed closed
discrete core can already have a coanalytic-complete witness relation. General
component-incidence complexity examples do not automatically transfer to
the special totally disconnected core situation. See §18,
[certificate analysis](archive/n-two-core-certificates.md), and
[the bounded source audit](archive/n-source-component-complexity.md).

**P-points and exact closed cells.** If the restoration ultrafilter is a
P-point, a pseudointersection controls a component limit and yields a closed
discrete core. This is a conditional reduction; no P-point property is
proved for the actual ultrafilter. Closed clopen-cell restrictions provide an
exact restoration formula once a closed countable core exists, without
requiring that core to be discrete. See §§19–20 and
[the independent P-point audit](archive/n-ppoint-reduction-audit.md).

**The wide branch improves to two closed cores.** A widely connected
candidate has a closed countable core. Its restoration ultrafilter alternative
contradicts the available closed-separator geometry, leaving, in a co-countable
subcandidate, two disjoint closed countable cores. This is a reduction, not a
construction of two disjoint connected subsets. See §21 and
[the wide-core analysis](archive/n-wide-core.md).

**Failure of closed cores has a canonical kernel.** If no Polish connected
no-dispersion subcandidate has a closed countable core, intersect the ambient
closures of its distinguished components after all closed countable deletions.
The intersection is a proper uncountable closed kernel. After at most one
puncture it is a dispersion core; deleting a closed countable set preserves
actual membership of the surviving kernel in the distinguished component.
Every relevant subcandidate has an uncountable kernel inside it. Neither
connectedness nor total disconnectedness of the kernel follows. Arbitrary
closed descents cannot be assumed to arise from the particular deletion
process. See §22 and [construction notebook §§51–52](archive/p2.md).

**Circle lifts and quasicomponents are insufficient shortcuts.** Two open
connected extensions of the same totally disconnected overlap, with disjoint
closed cores, produce a nonliftable circle map. Biconnected dispersion-point
doubles show that this is not a contradiction by itself. Likewise, distinct
points of a totally disconnected Polish space can remain in the same
quasicomponent after every countable deletion: take a suitable seed times a
Cantor set. Quasicomponent membership does not produce connected subsets.
See [open covers](archive/n-open-cover.md) and
[construction notebook §51](archive/p2.md).

## What remains plausible, and what would count as progress

There is no established route from these reductions to a solution. The
following are specific remaining tasks, not predictions of success.

1. **The two closed-core configuration.** Decide whether a connected Polish
   biconnected space without a dispersion point can have two disjoint closed
   countable dispersion sets. This is already forced in the wide branch and
   is more concrete than arbitrary component complexity. The obstruction must
   use both sides' topology, not just an arbitrary additive cut group.
2. **Closed-core extraction.** Prove that some Polish subcandidate has a closed
   countable dispersion set, or realize the canonical-kernel alternative.
   Countable-to-one real maps would suffice, but their existence is a separate
   problem. Any limit argument must control actual connected components of
   deletion complements, rather than only their closures or quasicomponents.
3. **Actual Polish cut algebras.** Determine whether two analytic Boolean
   algebras arising from genuine endpoint spaces can have a finite-support-free
   unsplittable additive sum. The existing abstract groups, moment hull, and
   nonmetrizable Stone realization settle neither this algebraic question nor
   its topological realization.
4. **A topology-specific restoration theorem.** Establish useful regularity or
   a structural splitting principle for the restoration family using the
   special totally disconnected overlap. General coanalytic coding is too
   weak. Assuming the Baire property or the P-point property would omit the
   difficult step.

Repeatedly modifying countable fan or finite-path gadgets without changing
their subsequence-stable certificates is unlikely to help: those certificates
already have a general splitting argument. Repeating compact connected-limit
arguments without adding an invariant that survives the limit also repeats
an identified gap.

## Literature checks and their limits

The main investigation used direct constructions and proofs. Delegated source
checks addressed bounded questions: Polish widely connected examples,
countable carriers, countable-to-one real maps, clopen trace representation,
analytic gaps, coanalytic independent families, and component complexity.
Their [source-status record](archive/n-source-status.md) and individual audits
preserve the exact sources and the hypotheses that did or did not apply.
They are not a claim of an exhaustive literature search or of novelty.

In particular, widely connected completely metrizable examples already exist
in the checked literature, so an impossibility proof cannot simply rule out
all Polish widely connected spaces. Some such examples remain connected after
every countable deletion; that property belongs to the specified construction,
not to every widely connected Polish space. The rational-curve dispersion-point
examples concern spaces with a dispersion point and do not settle its absence.

## Reading the archive

The [archive index](archive-index.md) lists every preserved mathematical
notebook and audit, with its section headings. The long notebooks `p2`, `p3`,
and `n` record concurrent investigations and corrections; the focused notes
give cleaner individual arguments. The tracked thematic notes linked above
are the preferred mathematical statements. Compilation logs and temporary
Lean experiments remain scratch artifacts; the formalization record and
publication verification record identify the checked declarations.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
