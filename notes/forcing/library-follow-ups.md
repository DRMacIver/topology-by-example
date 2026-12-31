# Guide to the forcing library after the December overhaul

This page records where to find the shared arguments from the follow-up list. Paths below
are relative to [the forcing library](../../lean/TopologyByExample/Forcing/README.md).
For the model constructions and the Boolean arguments, see the
[roadmap](../ROADMAP.md#forcing) and [Rodrigues's results](boolean/rodrigues.md).

## Random forcing

[TreeMeasure](../../lean/TopologyByExample/Forcing/Random/TreeMeasure.lean) defines the density
of a tree at a finite level and its measure, the infimum of those densities. For a tree, these densities
are nonincreasing. The forcing uses this measure. A null code is defined by counting nodes on the same
levels, and by `IsNullCodeIn.le_rndMeas` its tree with index $k$ has measure at least $k/(k+1)$.
The estimates in [TreeEstimates](../../lean/TopologyByExample/Forcing/Random/TreeEstimates.lean)
and the [finite exhaustion argument](../../lean/TopologyByExample/Forcing/Random/CylinderExhaustion.lean)
are independent of any particular iteration.

[Random/Definable](../../lean/TopologyByExample/Forcing/Random/Definable.lean)
keeps the bounded formulas for being a pruned tree and for having positive measure.
By `rndMeas_pos_iff_hasInjectionIn`, a tree has positive measure exactly when one
natural number bounds the ratios at every level, as witnessed by injections in the
model. Even for a tree in an extension, the finite witnesses can be taken from
the ground by `fsRnd_posMeas_iff_finInj` in
[FSRandom/Forcing](../../lean/TopologyByExample/Forcing/FSRandom/Forcing.lean).

The general facts about adding a coordinate and avoiding a tail are in
[Coordinates](../../lean/TopologyByExample/Forcing/Iteration/FiniteSupport/Coordinates.lean).
[Capture](../../lean/TopologyByExample/Forcing/Iteration/Capture.lean) treats a single subset.
[CaptureFamilies](../../lean/TopologyByExample/Forcing/Iteration/CaptureFamilies.lean) finds
one stage below $\omega_2$ for a whole family of at most $\aleph_1$ subsets of a ground set
of size at most $\aleph_1$. The random iteration uses its pointwise corollary
`fsIter_aleph1_subset_stage`.

| Question | Where to start in `FSRandom/` |
|---|---|
| Which trees do the names represent? | `Names`, `Syntax`, `Forcing`, `TreeSpec` |
| What poset occurs at a stage? | `Stage`, `StageNames`, `StageEvaluation`, `StageCCC`, `Spec` |
| Which real does a coordinate add? | `BitNames`, `Coordinate`, `Real` |
| When does a finite family of trees cover at least three quarters of a cylinder? | `Covers`, `CoverSoundness`, `Exhaust` |
| How does a tail of random coordinates give a Cohen real? | `CohenNames`, `CohenAvoidance` |
| What are the cardinal characteristics in the final model? | `Bounding`, `Cichon`, `Model` |

The model formerly in `Examples/LargeMAModel` is in
[MartinAxiom/LargeContinuum](../../lean/TopologyByExample/Forcing/MartinAxiom/LargeContinuum.lean).
The companion `Examples/RandomAndLargeMA` moved to
[Random/AndLargeMA](../../lean/TopologyByExample/Forcing/Random/AndLargeMA.lean).

### Building an order

Use the constructors of [Poset/Inclusion](../../lean/TopologyByExample/Forcing/Poset/Inclusion.lean)
for orders given by inclusion, extension or a definable relation. The clients now include
`CreatureQSet/Poset`, both `PartitionForcing` orders, `PartitionLocalization/Poset`,
`RandomGuess/CodePoset`, `TrivialGluing/RandomTrees`, `CoherentTree/Poset`,
`OstaszewskiPreservation/{Antichain,Discrete}`, `PowerCollapse/Collapse` and the Boolean
cone in `Boolean/Below/Basic`. The last of these supplies the order used by [`Joint.restrict`](../../lean/TopologyByExample/Forcing/Boolean/Joint/Canonical.lean).

## Definability

[The forcing formula](../../lean/TopologyByExample/Forcing/Forces/Formula.lean)
`ZFFormula.forcesF` takes the carrier, ordering and condition as its first three variables.
[UniformForces](../../lean/TopologyByExample/Forcing/Iteration/UniformForces.lean) assigns
these variables and reindexes the names. Equality and membership take two names.
The proofs over a single ground, the uniform rules for Boolean values and the Cichoń
and sequential-model constructions all use this formula. The passage from a formula
without parameters to a predicate definable in one model stays in
[PureToDefinable](../../lean/TopologyByExample/Forcing/Definability/PureToDefinable.lean).

Import `Iteration/UniformForces` for the two atomic relations `UniformForcesEq`
and `UniformForcesMem`. The bridge to forcing on a poset is `uniformForces_iff_forces`.
Proofs that unfolded the old recursion can use this theorem or the corresponding
atomic equivalences.

[Choice](../../lean/TopologyByExample/Forcing/Definability/Choice.lean) gives one selector,
`exists_definable_selector`, for any list of free parameters. It uses the first witness
in a fixed enumeration of the proposed range. The results for one, two and three
parameters specify how to arrange those variables and restrict the domain.

The tactic [`zfdef`](../../lean/TopologyByExample/Forcing/PartitionForcing/Definability.lean)
also handles variables for natural numbers. It replaces `tvdef`. The extra rules for codes of natural numbers
and shifted predicates are registered in
[Precaliber/Toolkit](../../lean/TopologyByExample/Forcing/Precaliber/Toolkit.lean).
The formula tactics use `PureDelta0.ball_pair_mem`, `PureDelta0.bex_pair`,
`TreePoset.Uniform.of_pure`, `TreePoset.uniform_countable`, `TreePoset.uniform_finite`,
`PureDelta0.isInjection` and `PureFormula.hasInjectionIn` directly.

[Sentences/Closed](../../lean/TopologyByExample/Forcing/Sentences/Closed.lean) gives the
rules for conjunction and negation of closed sentences. The following predicates now
get their sentences from `zf_sentence`.

| Module | Predicates |
|---|---|
| [SmallPrecaliber/Sentence](../../lean/TopologyByExample/Forcing/SmallPrecaliber/Sentence.lean) | `SmallPrecaliberIn` |
| [Sentences/Cardinals](../../lean/TopologyByExample/Forcing/Sentences/Cardinals.lean) | `ContinuumGtAleph2In`, `ContinuumGeAlephOmegaIn`, `PowerContinuumGeAlephOmegaIn` |
| [Sentences/Reals](../../lean/TopologyByExample/Forcing/Sentences/Reals.lean) | `TowerNumberEqContinuumIn`, `DiamondIn`, `ClubGuessingStarIn` |

For each such predicate `P`, the formula `P.exists_sentence.{u}.choose` works in all
transitive models at universe level `u`. The usual name, for instance `diamondSentence`,
abbreviates the choice at level zero. It is noncomputable. Use
`isSentence_diamondSentence` for closure at level zero and
`DiamondIn.exists_sentence.{u}.choose_spec.1` at arbitrary levels.
Where a client computes with a specific formula or reduces its variable bound by
definition, the formula remains explicit. For example, the certificates for
TBE-OP-5612 and TBE-OP-5613 use `towerNumberEqAleph1Sentence`.

## Limits of countable support iterations

The [stage sequence](../../lean/TopologyByExample/Forcing/Iteration/LabelledFusion/Sequence.lean)
is increasing and cofinal in the submodel below the limit stage. Along it, the fusion
argument constructs master conditions and states from a fixed set in the ground.
An invariant guarantees that a further step is possible. Each step gives a master
condition restricting to the previous one and preserves the invariant. The transition
relation must be definable. The invariant itself need not be.

`RandomGuess.StageSequence.fusion` is the general result. Its `labelled_fusion`
specialisation records a task at a successor when one is required. The four applications
are `PartitionForcing/LabelFusion`, `AlphaModels/LevelLimit`,
`SouslinFree/Countable/LimitFusion` and `PPoint/LimitFusion`.
The two Laver arguments also share
[the witness records](../../lean/TopologyByExample/Forcing/SouslinFree/Countable/Records.lean).
For the earlier recursion lemma `partial_sequence`, import
[PPoint/LimitPairs](../../lean/TopologyByExample/Forcing/PPoint/LimitPairs.lean) directly.

## Shared definitions and lemmas

The sequence modules `Append`, `Finite`, `BinaryAll`, `Binary`, `Nodes` and `Levels`
supply the finite-function arguments for the tree orders. In particular,
[`snoc`](../../lean/TopologyByExample/Forcing/Sequence/Append.lean) appends a value at
the old domain, including when that domain is an ordinal in a higher Souslin tree.
If a proof used `Append`, `Finite` or `Binary` to bring in results from `Proper`,
`Laver` or `Random`, import the modules defining those results directly.

Two older names remain as restatements of the shared lemmas: `rnd_pureDelta0_pairPairMem` of
`PureDelta0.tripleMem`, which many proofs still use, and `rnd_pureDelta0_domEq` of `pureDelta0_dom_eq`.
Use the shared names in new proofs.

| Use | Module | Declaration |
|---|---|---|
| Sections of a relation | `Model/Sections` | `sectionIn` |
| Finite sequences of natural numbers | `Sequence/NaturalNumbers` | `natSeqs` |
| Domain and values of a binary sequence | `Sequence/Nodes` | `exists_isFunc_of_mem_rndBinSeqs` |
| Domain and nested-pair predicates | `Definability/PurePairs` | `pureDelta0_dom_eq`, `PureDelta0.tripleMem` |
| Forced membership in a name at a finite-support stage | `Iteration/FiniteSupport/Frame` | `FSInA` |
| Assigning four parameters | `Logic/Realize` | `env4`, `env4_mem` |
| Size at most $\aleph_1$ | `Cardinals/SmallSets` | `SmallIn` |
| Density on a specified set with a given relation | `Poset/Basic` | `IsDenseRel` |
| Bounds on natural numbers | `Model/Elements` | `mem_omega_of_mem_zfNat`, `union_mem_omega` |
| Numerals | `Model/Naturals` | `finite_zfNat`, `zero_mem_two` |
| Evaluation and ranges | `Model/FunctionValues` | `pair_mem_iff_eq_apply`, `pair_apply_mem_of_isFunc`, `ran_subset_of_isFunc`, `apply_mem_ran_of_isFunc` |
| Comparing two restrictions | `Model/FunctionValues` | `subset_of_dom_subset` |
| Definability of evaluation | `Definability/Operations` | `definable_value` |
| Meeting a dense requirement below conditions in a generic | `Poset/Generic` | `IsGeneric.meets_of_refinements` |
| A bound on a finite set of countable ordinals | `Cardinals/AlephOneBounds` | `exists_aleph1In_above_finite` |
| Check names | `Names/CheckInjective` | `check_injective` |

## Closure and model constructions

[Countable closure](../../lean/TopologyByExample/Forcing/Preservation/Closed.lean) uses
`IsCountablyClosedIn` with natural number indices. `IsSigmaClosed` abbreviates it.
The theorem `isCountablyClosedIn_iff_funsIn` gives the test on internal graphs.
Use `ClosedBelow.bound` for the bound below a given ordinal. The theorems
`chain_bound`, `closedBelow`, `sequences`, `exists_lower_generic`,
`mem_of_subset_countable` and `lift_hasCCC` are in the namespace `IsCountablyClosedIn`. The last of these is
in [ClosedCCC](../../lean/TopologyByExample/Forcing/Preservation/ClosedCCC.lean).
Field notation such as `hc.chain_bound` also works for `hc : IsSigmaClosed M P`.

[CountablyClosed/Models](../../lean/TopologyByExample/Forcing/CountablyClosed/Models.lean)
uses `exists_ctm_nsv_ma_aleph1_with_power_bound` in `NSVTower/Model` for the model
with Martin's axiom at $\aleph_1$ and an NSV tower. This construction uses
`exists_ctm_sigmaCentredNSVTower_with_power_bound` in `NSVTower/CentredModel`.
Both retain $2^{\aleph_2}\leq\aleph_3$. For the profile with
$\mathfrak c = \aleph_2 < 2^{\aleph_1}$, `exists_ctm_largePowerAleph1_profile`
uses the common tower construction in `Cohen/NSVTower`.

The centring proof for Hechler forcing uses `isSigmaCentredIn_of_directed_stems`.
The ground of `CompactnessFails` extends the general `CohenExtension`.

[OpenColouring/NoTower](../../lean/TopologyByExample/Forcing/OpenColouring/NoTower.lean)
keeps the final theorem. The accompanying directory separates the triples and colouring,
countable covers and fibres, the club argument, and the dense sets and labels for the
suborder.

Claude (Anthropic's AI model) wrote the original list under the direction of David R. MacIver.
Codex (OpenAI's AI model) wrote this guide under the direction of Vinicius de Oliveira Rodrigues.
