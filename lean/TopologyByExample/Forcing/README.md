# The forcing library

This directory holds the forcing used for the consistency and independence results of the library: posets and their
extensions, iterations, Boolean completions, tools for definability, and the models. The arguments, plans and
inventories of models are in [`notes/forcing/`](../../../notes/forcing/).

For the models realising additional properties over the 101 exact profiles,
see the [construction guide](../../../notes/forcing/topological-models/handoff.md).
It links the joint model statements, the reusable preservation lemmas for
measured trees and finitely decisive orders, and the checks for model data.

## General theory

### `Iteration/`

- `FiniteSupport/`: iterations with finite support, of any length `L`, whose iterands are preorders on a fixed set `W`.
  A frame (`FSFrame`, in `Frame`) consists of `L`, `W` and the class of the names which are used.
  `ChainCondition` has the countable chain condition, also for the product with a ccc poset of the ground model, `Bookkeeping`
  and `Recursion` have sequences of names, and `ForcingAxiom` has the forcing axiom for a class of names in the last model.
  `SigmaCentred` and `SouslinTree` treat $\sigma$-centred iterands. The module `FiniteSupport` is the case
  `FSFrame.cccPreorders` with $W=\omega_1$ and $L=\omega_2$. A poset given in another way is brought into this form with
  `Transfer`. `Kept` is the general preservation theorem: a sequence of the ground model which hits all large sets of a
  given kind (`EventuallyHits`, in `Preservation/Hitting`) still does so in the last model if each iterand satisfies one
  condition. `Narrow` (towers and splitting families) and `Unbounded` (unbounded families of functions) are cases of it.
  **To preserve another family with a finite support iteration**, describe it by `EventuallyHits` and prove `HitsBelow` for
  the iterands. `CountableTraces` has a class of orders to which this applies.
  [Density](Iteration/FiniteSupport/Density.lean) gives Rodrigues's Theorem 16.4.12 for iterations of preorders on a
  fixed ground set of labels.
  If an infinite ground cardinal $\kappa$ bounds the density of each iterand in every evaluation,
  `FSFrame.dense_bound_of_size` bounds the density at $\gamma$ by $\max(\kappa,|\gamma|)$ in the ground.
  [The proof](../../../notes/forcing/boolean/rodrigues.md#how-large-a-dense-presentation-is-needed)
  works on the actual finite functions, with no bound on the size of the set of labels.
- `TwoStep/`: the iteration of two posets, with names for the second.
- `CS/`: iterations with countable support. `Recursion`, `Poset` and `Restrict` define them and compare the stages;
  `Proper` has the theorem that an iteration of proper posets is proper, whose limit step is in `LimitStep`; `KappaCC` and
  `Aleph2CC` have the chain conditions. A file which only defines or reads an iteration needs no more than `Restrict`.
- `Iterand/`: the iterands of iterations with countable support. `Iterand` (in `Basic`) consists of a set of names for the
  conditions, a definable relation which says when a condition forces one name below another, and the poset itself in
  each extension. The iteration is `Iterand.spec`, and `Iterand.supplies_spec` says that each iterand has the
  properties which the poset has in all extensions. `Described` is the case to start from, see below.
- `Support`, `Splice`: bounds on supports, and replacement of an initial part of a condition.
- [LabelledFusion/Sequence](Iteration/LabelledFusion/Sequence.lean) constructs a sequence of master
  conditions along cofinal stages. Use `RandomGuess.StageSequence.fusion` for a general definable step and
  `RandomGuess.StageSequence.labelled_fusion` when the state at a successor includes a task from a list.
- `Capture` reads a small subset of an arbitrary ground set in an earlier extension by bounding one function
  in the last extension (Theorem 16.4.10 of Vinicius de Oliveira Rodrigues, *Teoria dos Conjuntos*).
  At length $\omega_2$, `CaptureFamilies` reads a whole family of subsets. It assumes the ground set has size
  at most $\aleph_1$ in the ground, the family has size at most $\aleph_1$ in the extension and, for countable
  support, the first two uncountable cardinals are preserved. For finite support the chain condition preserves them.
  [FiniteSupport/Families](Iteration/FiniteSupport/Families.lean) and
  [ProperIteration/Families](ProperIteration/Families.lean) pass a captured family to a later step.
  [BoundedFamilies](Iteration/BoundedFamilies.lean) works at any cofinality given a bound on the supports.
  For a family of names see [FamilyMemory](Cichon/Windows/FamilyMemory.lean) and
  [FamilySlot](Cichon/Preparation/FamilySlot.lean).
- `Maximum`: the maximum principle for properties given by a formula. If every generic extension through a condition has
  a witness, one name supplies all of them.
- `CH`, `CHIso`, `CHRows`, `Continuum`, `PowerBounds`, `SmallFamilies`, `ValuationGraph`: the continuum hypothesis at
  the stages, and bounds on powers.
- `Mix*`, `Succ*`: mixing of conditions, functions and names, and the successor stages.

**To iterate a new poset with countable support**, define a term of `Iterand.Described`: a set of the ground model which
includes all conditions, the poset in every larger transitive model, one formula for its order which is the same in all
these models, and the proof that it defines the order. The tactics below usually find the formula. This gives the names,
the iteration `Described.spec` with a bookkeeping function, and its properties. `ProperIteration.mix` and `alternate` (in
`Iterand/Mix`) combine several iterands, and `ForcingPoset.guarded` (in `Poset/OnePoint`) is a poset used only under a
condition.

**For a countable support iteration of length $\omega_2$ over a model of the continuum hypothesis**, prove
`ProperIteration.CHStages`: the iterands are proper, the iteration has the $\aleph_2$-chain condition, and the
continuum hypothesis holds at every stage before the last. Use
`AllPic.chStages` when each iterand satisfies the isomorphism condition for elementary submodels. For the
condition at stationarily many heights see `PicAt.chStages` in [OffIteration](LadderRows/OffIteration.lean).
For proper iterands with isomorphic stages see `csIter_chStages` in [CHStages](Iteration/CHStages.lean).

The following results about the last model are in the namespace `ProperIteration.CHStages`.

- [Iteration/Continuum](Iteration/Continuum.lean) gives `alephNatIn_eq` for the finite-index alephs.
- If cofinally many iterands add reals, [ProperIteration/Continuum](ProperIteration/Continuum.lean)
  gives `continuumEqAleph2In`.
- If cofinally many iterands destroy all Souslin trees of their models,
  [ProperIteration/Souslin](ProperIteration/Souslin.lean) gives `not_existsBinarySouslinTreeIn`.
- For iterands adding dominating or unsplit reals cofinally often, see `not_bounding` and `not_splitting`
  respectively in [ProperModels/Reals](ProperModels/Reals.lean).

### `Boolean/`

Boolean completions coded in the ground model, truth values, and constructions composed from several forcings. The
[guide](../../../notes/forcing/boolean/README.md) describes how to use them, which parts the models use, and which
parts are general theory without a client.

- The files at the top level treat regular open sets, names, evaluation, truth values, chain conditions, projections,
  quotient ideals, recipes and histories of runs. `Trace` has the relations which read a set from a generic
  (`ForcingPoset.exists_readRelation`).
- `Elementary/` has countable elementary submodels, generics over them, their lifts to extensions, and reflection.
- `Reading/` has names of reals and of countable objects, and catalogues of all such names.
- `Algebra/`, `Embedding/`, `Factorization/` and `Quotient/` compare complete embeddings, quotients and two-step
  iterations. `Label/`, `Total/` and `Tower/` present iterations by labels with ground-coded comparison values.
- `Joint/`, `Marked/` and `Lottery/` decide several assertions about one generic, keep track of named objects, and
  combine finitely many forcings into one.
- `ChangeGround/` compares truth values over two ground models.

### `FormulaMeta/` and `Definability/`

Tactics which find first-order definitions, in the namespace `TopologyByExample.Forcing.FormulaMeta`. `pure_delta0`,
`pure_formula`, `uform_auto` and `zf_sentence` prove that a predicate is given by a bounded formula, a formula, a
uniform formula or a sentence. `elem_sep_mem`, `elem_witness` and `elem_unique_mem` find definable sets in elementary
submodels. The attributes `zf_formula` and `zf_term` register lemmas for them. `zfdef` proves that a relation is
definable in a model with parameters. For coded natural numbers, import [Precaliber/Toolkit](Precaliber/Toolkit.lean).
The forcing predicate in [UniformForces](Iteration/UniformForces.lean) and its atomic cases
are instances of [`ZFFormula.forcesF`](Forces/Formula.lean).

`Definability/` has the notions behind these tactics. `Choice` is the usual way to obtain a function in a model: if each
member of `A` is related to some member of `B` by a definable relation, a function in the model chooses one
(`exists_selector_of_definable`). The underlying `exists_definable_selector` keeps any number of free parameters.
`ChoiceTables` and `InductiveClosure` have families of such choices and inductive
definitions.

### `Principles/`, `Sentences/` and `Certificates/`

From a statement inside a model to a theorem on consistency. `Principles/` has one file for each of the principles
defined for this library, for example `Meagre`, `SmallHitting` or `TowerTree`: its form inside a model, the closed sentence
which expresses it, and its meaning in the universe. `Coding` and `Sentences` have the tools for writing a further one.
`Sentences/` has the sentences for the axioms and cardinal characteristics, and `Certificates/` has the notions
`ConsistentWithZFC` and `IndependentOfZFC` with their scope (`Basic`).

### The basic theory

**Look here before proving a small lemma.** These modules hold the elementary facts which the models use again and again.

| Subject | Module |
|---|---|
| members of pairs, successors and natural numbers; values, restrictions and ranges of functions | `Model/Elements`, `Model/Functions`, `Model/FunctionValues` |
| the section of a relation at a point | `Model/Sections` |
| definability of values, unions, products and one-term extensions; choosing witnesses | `Definability/Operations`, `Definability/Choice` |
| injections from definable relations; countable sets and countable unions | `Cardinals/Injection`, `Cardinals/Countable`, `Cardinals/CountableCovers` |
| bounds of finitely many, or of countably many, countable ordinals; sets of size at most $\aleph_1$; unions of small sets | `Cardinals/AlephOneBounds`, `Combinatorics/Club`, `Cardinals/SmallSets`, `Cardinals/Unions` |
| the set of finite or countable subsets of a set, and of finite or countable partial functions between two sets | `Cardinals/FiniteSubsets`, `Cardinals/CountableSubsets`, `Cardinals/PartialFunctions` |
| pairs, sets and finite sequences of natural numbers; nodes and subtrees | `Sequence/NaturalNumbers`, `Sequence/Nodes`, `Sequence/Subtrees` |
| infinite subsets of $\omega$ and almost inclusion; arbitrarily large numbers with a property | `Combinatorics/InfiniteSets`, `Combinatorics/Often` |
| thinning an uncountable family; the $\Delta$-system lemma | `Combinatorics/UncountableFamilies`, `Combinatorics/DeltaSystem` |
| posets from definable orders, inclusion or extension; common lower bounds | `Poset/Inclusion`, `Poset/Meets` |
| countable elementary submodels of $H(\theta)$; clubs of closure points | `Submodels/CountableModel`, `Submodels/SkolemClub` |
| a relation of the ground model which decides a set of the extension | `Extension/Decisions` |

- `Logic/`, `Model/`, `Satisfaction/`: formulas and provability, transitive models of ZFC, and satisfaction inside a model.
- `Poset/`, `Names/`, `Forces/`, `Extension/` treat posets and generic filters, names and their values, the forcing
  relation with the truth lemma, and the extension as a model of ZFC. For a ground set with a definable preorder
  and a greatest condition, use `ForcingPoset.ofRelation` in [Poset/Inclusion](Poset/Inclusion.lean). The file
  also treats inclusion and extension. For `ofExtension` the set must contain the empty condition. Products
  are in `Poset/Product`.
- `Cardinals/`, `Combinatorics/`, `Souslin/`, `Submodels/`, `Sequence/`: cardinal arithmetic, clubs and diamonds, Souslin
  trees, elementary submodels, and finite and binary sequences, all inside a model. `Ambient/` compares cardinals,
  orders, trees and posets inside a model with those of the universe.
- `Preservation/`: one theorem for each fact on chain conditions, closed forcing and powers. `KappaCC`, `PropertyK`,
  `SigmaCentred` and `ProductCCC` treat chain conditions and products, `PartialFunctions` and `AddSubsets` posets of small
  partial functions and the subsets which they add, `Closed` and `ClosedCCC` closed forcing, and `NiceNames`, `PowerBounds`
  and `GCH` the powers in an extension.
- `Proper/`: proper forcing. `Definition` has the definitions; `Closed` and `AxiomA` show that posets with the ccc,
  countably closed posets and posets with Axiom A are proper; `HTheta*` and `GenericSubmodel*` treat $H(\theta)$ of an
  extension, and `IsomorphicSubmodels` finds isomorphic submodels under CH.
- `Constructible/`, `LargeCardinals/`: the constructible universe, and models with supercompact cardinals.
- `Cohen/`, `Random/`, `CountablyClosed/`, `Collapse/`, `AddOmegaOne/`, `AddOmegaTwo/`, `PowerFunction/`,
  `HighSplitting/`, `Square/`, `Sacks/`, `Miller/`, `Laver/`, `Mathias/`: the basic posets with their models.
  `Mathias/Coideal*` treats Mathias forcing with a selective coideal, and plain Mathias forcing is its case for the
  coideal of all infinite sets.
- [Random/TreeMeasure](Random/TreeMeasure.lean) defines the measure of a tree, used for random forcing and to bound null codes.
  For the finite-support iteration, see the [guide to FSRandom](../../../notes/forcing/library-follow-ups.md#random-forcing).
- `CantorSpace/`: nowhere dense trees and codes of null sets inside a model, Luzin and Sierpiński sets, and the
  inequalities between the characteristics of category and measure.
- `MartinAxiom/`: Martin's axiom inside a model. `Statement` has the axioms at $\aleph_1$ for ccc and for $\sigma$-centred
  posets of size at most $\aleph_1$, and the axiom for $\sigma$-centred posets and fewer than $\mathfrak c$ dense sets, with
  the notion of filters which meet given dense sets (`HasFiltersFor`). `SmallSubposets` extends the axiom for
  $\sigma$-centred posets to such posets of any size. `Centred` has criteria for $\sigma$-centred posets, and
  `Approximation` the poset of finite approximations with finitely many promises, of which the posets in `MathiasPrikry`
  and `Hechler` are cases. `SouslinTrees` and `ClubGuessing` have further consequences, `AlephOneModel`, `CentredModel`
  and `Models` the models, and `Sentences` the independence of the axioms.
- `HigherSouslin/`, `LeftSeparated/`: models of GCH with Souslin trees of larger heights, and with small neighbourhood
  bases on $\omega_2$.
- `BorelConjecture/`, `PsiCohen/`, `NSVTower/`, `OpenColouring/`, `ProperForcingAxiom/`: the principles in their names, with
  the posets and models which belong to them.
- `Examples/`: longer constructions of single models. `Examples/StemForcing/` iterates products of Mathias and
  Hechler forcing with finite supports and gives a model with a Souslin tree in which $\aleph_1<\mathfrak s$ and
  $\aleph_1<\mathfrak b$.

## The thirteen properties of a universe

- **`Universe/`** defines a profile, that is an assignment of truth values to the thirteen exact
  [properties](../../../notes/forcing/universe-properties.md) (`UniverseProfile` and `UniverseProfile.Holds`), and proves for many
  profiles that some countable transitive model has them.
- **`UniverseSpectrum/`** gives a recipe for each realised profile over every ground with GCH and a binary
  Souslin tree. The list `profiles` in `Rows/Table` has 101 entries. By `UniverseProfile.realised_iff`, a
  profile is realised exactly when it is on the list. Over the same ground, `UniverseProfile.exists_spectrum_profiles`
  in `Spectrum/` gives one Boolean forcing whose possible profiles are exactly those on the list.
  Over a ground with GCH and diamond, `Signed.packed_spectrum` in `Joint/` also supplies an outcome for each
  of twenty joint requirements on further properties.
- [Search/](../../../notes/forcing/boolean/search.md) composes the construction steps.
  `UniverseProfile.Search.find_iff` proves that the default search from a common ground finds exactly the
  realised profiles matching a query. `UniverseProfile.Search.possible_iff` tests whether one generic can
  meet all the requests about named objects.
  `TreeSentences/` has the sentences for uncountable Q-sets and for partitions of Cantor space
  into $\aleph_1$ closed sets; the one for Borel's conjecture is in `Principles/BorelConjecture`.

## Cichoń's maximum

`Cichon/` proves Cichoń's maximum without large cardinals, after
[Goldstern, Kellner, Mejía and Shelah](https://arxiv.org/abs/1906.06608). The entries of Cichoń's diagram other than
$\aleph_1$, $\mathrm{add}(\mathcal M)$ and $\mathrm{cof}(\mathcal M)$ can take any suitable values at the same time.

| Theorem | Module | Statement |
|---|---|---|
| `Cichon.maximum_nine` | [`Cichon/Ambient/Nine`](Cichon/Ambient/Nine.lean) | For a weakly increasing sequence of nine uncountable cardinals, of which the first eight are regular and the last satisfies $\kappa^{\aleph_0}=\kappa$, a ccc poset forces them to be $\mathrm{add}(\mathcal N)$, $\mathrm{cov}(\mathcal N)$, $\mathfrak b$, $\mathrm{non}(\mathcal M)$, $\mathrm{cov}(\mathcal M)$, $\mathfrak d$, $\mathrm{non}(\mathcal N)$, $\mathrm{cof}(\mathcal N)$ and $\mathfrak c$. |
| `Reflection.maximum_ambient`, `Reflection.maximum_ambient_joint` | [`Cichon/Ambient/Maximum`](Cichon/Ambient/Maximum.lean) | The same with the first eight cardinals arranged in four pairs. The second also gives the Boolean value and the sentence for the pattern of gaps. |
| `Reflection.diagram_independent` | [`Cichon/Reflection/Sentence`](Cichon/Reflection/Sentence.lean) | For each admissible pattern of equalities and strict inequalities, the sentence which describes it is neither provable nor refutable in ZFC. |
| `Cichon.cube` | [`Cichon/Alephs/Cube`](Cichon/Alephs/Cube.lean) | One generic extension of a model of CH contains, for each of the 512 patterns of strict gaps, an intermediate model with this pattern, and the models are ordered as the patterns. |
| `Cichon.Master.supports_iff` | [`Cichon/Alephs/Criterion`](Cichon/Alephs/Criterion.lean) | Which finite diagrams of values $\aleph_n$ occur in this way. |

The order of the argument is as follows.

1. `Preparation/`, `Iterands/`, `Bookkeeping/`, `Windows/`: a finite-support iteration which separates the left half
   of the diagram, with the names on which each coordinate depends.
2. `Thinning/`, `Maximum/`: complete subalgebras, closed under countable operations and under chosen bounds, which
   give all the entries their prescribed values.
3. `Families/`, `Localization/`, `MeagreOrder/`, `Category/`, `InternalCategory/`, `InternalNull/`: the relations
   between reals which describe the characteristics, in the universe and inside a model.
4. `Submodel/`, `Shift/`, `Collapse/`, `Renumber/`, `SmallChange/`, `Reflection/`, `Ambient/`: the passage from
   countable transitive models to the forcing relation over the universe.
5. `Alephs/`, `Easton/`, `Return/`: the cube of intermediate models, and its comparison with the 101 profiles.

`Diagram/`, `System/` and `Joint/` have the statements about diagrams of forcings which these steps share. The namespaces
are not those of the directories: most of the last step is in `Forcing.Reflection`.

## Constructions of models

### `Capture/`

Models with an uncountable strong measure zero set and $\mathrm{cov}(\mathcal M)=\aleph_1<\mathfrak b$, by iterations
with countable supports in which a guide at each coordinate names a set of conditions from which the next one is
chosen. **Start from the comment in [`Capture.lean`](Capture.lean)**: it says how to build a new model, what to prove
about a new order (`CaptureWide.Guides`), and which theorems then give the final universe.

- `Frame/`: the protected set of reals, configurations of its points, Borel tests on them, names for tests, and the
  preparation.
- `Iteration/`: guided iterations, quotients and projections. `Iteration/Wide/` has the iteration which chooses
  between several orders at a coordinate.
- `Interface/`: what an order and a task have to satisfy (`Guides`, `Task`, `Service`), and the final theorems for
  them.
- `Localize/`: short lists of values for new bounded sequences.
- `Steps/`: fans of filters, positive cones and trees, and their transfer to larger preparations.
- `Signs/`: polynomials in signs, labels of names, and the preservation of a small splitting family. `Certificates/`,
  `Polynomials/` and `Choices/` have the estimates for one step, `Arithmetic/` and `Names/` their formulas and names, and
  `Tests/` and `SignedGuides/` the guides which respect the signs. `Steps/` applies them to the three orders.
- `Mixed/`: the second iteration, which adds antichains to all trees at once and leaves $2^{\aleph_1}$ large.
- `Models/`: the resulting universes. [lean.md](../../../notes/forcing/eight-models/lean.md) lists the theorems and
  matches the written arguments with modules.

The namespaces do not follow the directories. For example `CaptureWords` covers `Localize/Words`, and `CaptureWide`
covers `Interface` and `Iteration/Wide`. Two parts are also useful elsewhere: `FanOrder/` has the Laver trees whose
successors above the stem are large in given ultrafilters, and `OneRandomReal/` shows that one random real adds a small
splitting family and keeps an uncountable Q-set, Souslin trees and $\mathrm{cov}(\mathcal M)=\aleph_1<\mathfrak b$.

### The other directories

Each of the other directories is one construction or one preservation theorem, described in the comments at the top
of its files. [MODELS.md](MODELS.md) groups them by subject. The table
[universe-theorems.yaml](../../../notes/forcing/universe-theorems.yaml) lists the theorems which realise values of
these properties, and `uv run python -m topology_by_example.universes table` prints the models.

[JointFar](JointFar/Iteration.lean) supplies the free-sequence iterands for
[FarRelationRows](FarRelationRows/JointRows.lean). [MeasuredTrees](MeasuredTrees/Iterand.lean)
provides the tree stages of the [automorphism construction](AutomorphismModels/Silver/SlotSchedule.lean).
[Weighted hits](HitSystems/Weighted/Rows.lean) preserve a countably compact dense system
through the splitting tasks, with Laver and optionally Mathias forcing.
The [matrix](../../../notes/forcing/topological-models/matrix.md) lists witnesses and remaining gaps.
[Universe unfinished](../../../notes/forcing/universe-unfinished.md) describes an earlier stage of the work.

## Notes

- [design.md](../../../notes/forcing/design.md): the design of the forcing library.
- [set-theory-by-example.md](../../../notes/forcing/set-theory-by-example.md): the axioms and their models.
- [universe-properties.md](../../../notes/forcing/universe-properties.md): the properties of a universe, with
  [their combinations](../../../notes/forcing/universe-combinations.md) and
  [the implications between them](../../../notes/forcing/universe-implications.md).
- [discovery-engine.md](../../../notes/forcing/discovery-engine.md): how further combinations are searched for.
- [Shared forcing arguments](../../../notes/forcing/library-follow-ups.md) lists the common definitions and their clients.
