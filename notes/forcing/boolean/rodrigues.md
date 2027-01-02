# Using Rodrigues’s forcing arguments in Lean

Vinicius de Oliveira Rodrigues, [*Teoria dos Conjuntos*](https://github.com/vo-rodrigues/settheory/tree/6a81d1e248c1807a9060fab8299e7e2f30102d2f),
preliminary version of 26 November 2026, is the source for the four arguments
below. References use the numbering and printed pages of that version. The page
links open the published PDF, which can change. We adapted the mathematical
arguments to the existing Lean library and wrote the proofs here.

The [design of the library](README.md) uses diagrams of forcing orders over
one ground. Keep the actual orders for supports and dense sets. Use the internal
Boolean algebras to combine questions about the same generic. These arguments
give a useful test of that division of labour.

## When was an object available?

Rodrigues’s [Definition 15.6.9, p. 408](https://vo-rodrigues.github.io/settheory/settheory.pdf#page=418)
tests whether a name denotes an old set. Densely below the condition, one must
be able to decide equality with a check name. Different refinements may choose
different witnesses.

[Earlier.Source](../../../lean/TopologyByExample/Forcing/Boolean/Joint/Earlier.lean)
takes a definable class of candidate names. By separation in the ground, the
conditions deciding equality with some candidate form a set. Its regular open
gives the Boolean value. `ground_iff` takes the check names as candidates.

**Intermediate stages.** Given a complete embedding $i:P\to Q$, take all
$Q$-names recursively supported on the range of $i$. Every translated $P$-name
qualifies. In the other direction, the trace of a $Q$-generic $H$ on the range
belongs to the earlier extension, so it can evaluate every candidate.
For an arbitrary later name $\tau$, `stage_iff` therefore gives

$$
H\models b_i(\tau) \quad\Longleftrightarrow\quad
\tau^H\in M[i^{-1}H].
$$

Here the left side means the point of the completion determined by $H$ takes
the value one on $b_i(\tau)$. This lets us ask about the past even if we
first specified the object at $Q$. A bounded request suffices for this test.
Quantification over a distinguished earlier universe is outside the interface.

* `through` transports the test and the name along another embedding.
  `later` gives monotonicity as the stage being tested moves forward.
* `between` asks for presence at one cut and absence at an earlier cut of the
  same run. For a translated name from the upper cut, `between_map` reduces
  this to transporting the complement of the lower test.
* In [the examples](../../../lean/TopologyByExample/Forcing/Boolean/Joint/EarlierExamples.lean),
  `product_between` locates the generic of a splitting right factor between
  the left projection and the product, even after further forcing.
  `strict_value` recovers the existing strictness test by asking whether the
  generic is old. In `no_uniform_check` the selector of a two-atom lottery
  is always old, but no fixed ground value works for both outcomes.

## Recovering a small set at a limit

The proof of [Theorem 16.4.10, pp. 468–469](https://vo-rodrigues.github.io/settheory/settheory.pdf#page=478)
uses one positive membership witness per element. Suppose $X\subseteq A$
in the final extension, with $A$ in the ground. A [ground relation](../../../lean/TopologyByExample/Forcing/Boolean/Trace.lean)
reads $X$ from the generic $G$. In the extension, select for each $x\in X$ a
stage at which a witness for $x$ is available. Bound that one function. Reading
with the earlier part of $G$ gives all of $X$, and a subset of $G$ cannot supply
false positives. No bound on the size of $A$ occurs here.

[StageCapture.capture](../../../lean/TopologyByExample/Forcing/Iteration/Capture.lean)
assumes `BoundedMaps`, meaning that every function from $X$ to $\delta$
in the **final extension** has bounded range. This expresses the relevant
cofinality condition at a limit. `boundedMaps_of_regular` discharges it from
regularity there and an injection into a smaller ordinal when $\delta$ is
uncountable. Availability of the conditions at some earlier stage is a separate
hypothesis.

| Application | How conditions become available |
| --- | --- |
| `finiteSupport` | The existing finite-support order at the ground $\omega_2$ has finite domains. |
| `countableSupport` | The length is regular uncountable in the ground, where the domains are countable. |
| [DenseChain.capture](../../../lean/TopologyByExample/Forcing/Boolean/DenseUnion.lean) | Increasing ranges of complete embeddings have dense union, and a single ground relation records membership in the ranges. |

In the third case, refine in the generic into some earlier range. The upward
closure of the image of the restricted filter is available at the chosen
stage. This handles completions in which individual conditions may lie outside
the union.

**Families as parameters.** If a family $F$ contains new reals, taking the
old reals for $A$ would be invalid. Instead use the [section argument](../../../lean/TopologyByExample/Forcing/Iteration/SmallFamilies.lean)
from the Mathias iteration. Encode a nonempty family of subsets of $B$ by
one relation on the old $\omega_1\times B$ and recover the family as its
sections. The empty case is immediate. [CaptureFamilies](../../../lean/TopologyByExample/Forcing/Iteration/CaptureFamilies.lean)
applies this at the ground $\omega_2$. The **family itself** belongs to
an earlier model when $B$ has
ground size at most $\aleph_1$, $F$ has final size at most $\aleph_1$ and
the requisite cardinals are preserved.

* In [finite support](../../../lean/TopologyByExample/Forcing/Iteration/CaptureFamilies.lean),
  ccc gives preservation. The random iteration uses `fsIter_aleph1_subset_stage`,
  which follows by transitivity from `finiteSupport_family`.
* [Mathias forcing](../../../lean/TopologyByExample/Forcing/Mathias/Catch.lean)
  supplies preservation from its iteration hypotheses.
  `countableSupport_family` itself only needs preservation of $\omega_1$
  and $\omega_2$ in addition to the family and iteration data.

**The order of quantifiers matters.** For each generic meeting an event $a$
there may be a different capturing stage. In [Earlier.cover_of_dense_union](../../../lean/TopologyByExample/Forcing/Boolean/Joint/Capture.lean)
the values $a\wedge b_{i_\alpha}(\tau)$ have least upper bound $a$.
Testing upper bounds on generic points proves this particular join.
The algebra need only support joins of ground-coded families in general.
For a stage or window chosen once for a name, keep the [uniform dependency
proofs](../../../lean/TopologyByExample/Forcing/Cichon/Windows/Generation.lean)
used in Cichoń bookkeeping.

## Passing a family to a later step

In the [Solovay–Tennenbaum iteration](../../../lean/TopologyByExample/Forcing/Iteration/FiniteSupport/Families.lean),
let the book list every nice preorder name cofinally often. Fix a final
generic, a preorder on the ground $\omega_1$ with top $\varnothing$ and
bounded antichains, and at most $\aleph_1$ dense sets in the final model.
Beyond the capture stage for this family and the stage at which a name for
the preorder becomes admissible, take any occurrence of that name.
`StageCapture.finiteSupport_dense_family` gives the coordinate filter in
the immediate successor. It is generic over the prefix, so it meets
every set in the family. Such stages occur arbitrarily late.

For [countable support](../../../lean/TopologyByExample/Forcing/ProperIteration/Families.lean),
with proper iterands, the $\aleph_2$-chain condition and CH at every stage
before the last, `CHStages.exists_family_step` restricts the same generic first to a suitable
successor and then to its predecessor. The family belongs to the prefix,
and the actual successor is obtained by forcing over this prefix with the
chosen iterand. The [sparse agreement argument](../../../lean/TopologyByExample/Forcing/ProperPreservation/SparseAgreement.lean)
uses the family as a parameter at this step.

At countable cofinality a countable support can be unbounded. For either
support convention, if all conditions used by a ground relation already
have domain in a fixed prefix, its [family of sections](../../../lean/TopologyByExample/Forcing/Iteration/BoundedFamilies.lean)
is unchanged by restriction to this prefix, for every generic.

For Cichoń's maximum we can choose a slot **before** the generic assignment.
The [join of the memories](../../../lean/TopologyByExample/Forcing/Cichon/Windows/FamilyMemory.lean)
of a family of names is the least window from which the family descends.
The embeddings are injective, so the descent is unique and keeps the
cardinality. For a family of fewer than `h.hi i` names, where `h.hi i` is
the regular cardinal which the preparation assigns to the task $i$,
[`Construction.family_slots`](../../../lean/TopologyByExample/Forcing/Cichon/Preparation/FamilySlot.lean)
chooses a tag in every sufficiently late rectangle. The first three
tasks take exactly this descent and the fourth takes all available names.
For each such tag the bound holds under every generic assignment there.

## How large a dense presentation is needed?

The input to [Lemma 16.3.7, pp. 460–461](https://vo-rodrigues.github.io/settheory/settheory.pdf#page=470)
is an existence assertion. Fix a ground index set $I$. In every prefix
extension suppose some function on $I$ has dense range in the iterand.
For a ground dense set in the prefix injecting into $K$, we get a dense
subset of the original two-step forcing injecting into $K\times I$ in the
ground. The names, the dense set and its injection can all be used again.

1. [ForcingPoset.uniform_name_iff](../../../lean/TopologyByExample/Forcing/Iteration/Maximum.lean)
   proves the maximum principle below a condition for `PureFormula`, following
   [Theorem 15.10.3, p. 426](https://vo-rodrigues.github.io/settheory/settheory.pdf#page=436).
   Collection over the cone bounds a pool of local witness names. The existing
   mixing lemma then produces a single name. This is the library’s ordinary
   language of set theory.
2. [dense_enumeration_name](../../../lean/TopologyByExample/Forcing/Boolean/Total/Enumeration.lean)
   applies the principle to the whole function. Then
   [dense_labels_of_name](../../../lean/TopologyByExample/Forcing/Boolean/Total/Density.lean)
   mixes a total label for each entry. The forcing relation makes this selection
   definable in the ground, so its range is a single small ground family.
3. [BooleanStage.dense_labels_iff](../../../lean/TopologyByExample/Forcing/Boolean/Label/Density.lean)
   characterises which ground families work in every evaluation. Pair one
   with the dense prefix set and transfer the pairs back through totalisation.
   `twoStep_dense_bound_of_size` even accepts an internal injection of some
   dense subset into $I$ at each evaluation. Density gives a default element
   below the top, so the inverse can be extended to a surjection.

The [finite-support bound](../../../lean/TopologyByExample/Forcing/Iteration/FiniteSupport/Density.lean)
`FSFrame.dense_bound_of_size` proves
[Theorem 16.4.12, p. 469](https://vo-rodrigues.github.io/settheory/settheory.pdf#page=479)
for the library's iterations of preorders on a fixed set of labels. Suppose
$\kappa$ is an infinite cardinal in the ground. In every prefix extension,
each active iterand must have a dense set which injects into $\kappa$ there.
The dense set can depend on the generic. At any stage $\gamma$, the ground
contains a dense subset of the finite-support order and an injection of
that subset into $\mu=\max(\kappa,|\gamma|)$. The label set may be larger,
and $\kappa$ need not remain a cardinal.

Fix $\mu$ throughout the induction up to $\gamma$. At zero the empty
function suffices. Two points of the induction explain the role of the ground.

* **Successors.** The [Boolean table](../../../lean/TopologyByExample/Forcing/Iteration/FiniteSupport/BooleanStage.lean)
  records each comparison of labels by the regular open generated by its
  column in the name. An inactive coordinate gives the indiscrete preorder.
  The two-step estimate gives a dense set of size at most $\mu\cdot\kappa$,
  but its pairs may contain mixed names. In the ground, choose a refinement
  of each pair whose second entry is a check name. Append its label to the
  refined prefix. The [order comparison](../../../lean/TopologyByExample/Forcing/Iteration/FiniteSupport/SuccessorDensity.lean)
  `insert_le_iff_twoStep` gives density of the resulting range, including
  below conditions which omit the last coordinate.
* **Limits.** The recursion graph of the orders makes the test “$D$ is
  dense at $\beta$ and injects into $\mu$” definable with $\beta$ variable.
  At a limit $\delta$, every candidate lies in the ground power set of the
  conditions at $\delta$. Thus [one selector](../../../lean/TopologyByExample/Forcing/Iteration/FiniteSupport/LimitDensity.lean)
  in the ground chooses all the $D_\beta$ for $\beta<\delta$. Their union
  has size at most $\mu$ there. The stage maps are inclusions, and the
  finite domain of any condition is bounded in $\delta$, even if
  $\operatorname{cf}(\delta)=\omega$. Refining it in an earlier order
  proves density of the union.

This bounds the size of a dense presentation. The full completion may be much
larger.

## Which searches can symmetry discard?

[Definition 16.1.23 and Theorem 16.1.24, p. 452](https://vo-rodrigues.github.io/settheory/settheory.pdf#page=462)
use dense self-embeddings moving any $p$ compatibly with any $q$.
[IsDenselyHomogeneous](../../../lean/TopologyByExample/Forcing/Boolean/Reflector/Homogeneity.lean)
uses regular density, which suffices for density after Boolean completion.
The existing automorphism criterion implies it, and the property passes to the
positive completion. Any invariant Boolean event is zero or one.

[UniverseProfile.unique_of_homogeneous](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Spectrum/Homogeneity.lean)
applies this to the thirteen endpoint properties. Over a fixed ground there is
at most one possible profile for such a forcing. Even the original presentation
of the Boolean lottery over the 101 profiles therefore fails this symmetry test.
The criterion alone cannot identify the profile. When a question mentions
a named witness, prove invariance before applying it. The
[named search](search.md#one-order-and-one-generic) proves the symmetry for
the Cohen preparation and gives a pair of individually possible requests
on names whose meet is zero.

This note was written by Codex (OpenAI’s AI model) working under the direction of David R. MacIver.
The family, density and search arguments were added by Codex (OpenAI's AI model) working under the direction
of Vinicius de Oliveira Rodrigues.
