# Models built with the forcing library

This page lists the iterations and extensions of the library and says which directories prove what about them. The
[README](README.md) describes the general theory which they use. Paths are relative to this directory, except that
`Theorems/`, `Axioms/`, `Spaces/` and `OpenProblems/` are directories of the whole library.

## The thirteen properties of a universe

`Universe/Properties` defines the internal forms of thirteen statements equivalent to
topological propositions, and `UniverseProfile.Realised` says that some countable transitive
model gives them prescribed truth values. `Universe/Realised` proves this for the models of
the library. The implications used there are in `Universe/QSet` (𝔱 > ℵ₁ gives an uncountable
Q-set), `Universe/Rows` (which makes 2^ℵ₁ = 𝔠), `Universe/Partition` (closed partitions of
Cantor space, CH and 𝔡), `Universe/Borel` (Borel's conjecture, 𝔟 and cov(ℳ)) and
`Universe/Splitting` (𝔰 ≤ non(ℳ)).

`Capture` proves the [eight assignments](../../../notes/forcing/eight-models/lean.md) with an
uncountable strong measure zero set and cov(ℳ) = ℵ₁ < 𝔟 which the older models do not give. They
need an iteration in which a guide at each coordinate limits the choice of conditions. The opening
comment of `Capture` explains how to use it for other models. The theorems are in
`Capture/Models` and `Capture/Mixed/Final/Models`.

`Universe/OpenCells` proves constraints on these eight assignments. If
cov(ℳ) < 𝔟, a strong measure zero set with fewer than 𝔟 points has no fat subset, up to a countable
closed cover (`IsStrongMeasureZero.isSigmaScattered`). Such a set satisfies a joint condition with
every set of fewer than 𝔟 reals (`measure_limsup_strongMeasureZero_eq_zero`). There is no uncountable
Q-set when the reals are an increasing union of ℵ₁ proper subsets with a closure property
(`not_isQSet_of_increasing_union`).

`Theorems/RothbergerQSet` uses these definitions. Over a strong measure zero set of size
less than 𝔟, the union of the countable sections of a closed relation has strong measure
zero. If cov(ℳ) = ℵ₁ < 𝔟 it meets every Q-set countably. If the parameter set also has
size less than 𝔰, every sequence of continuous maps of Cantor space has a subsequence
converging on the parameter set with only countably many limits in any given Q-set.
Under cov(ℳ) = ℵ₁ < 𝔟, `Theorems/StrongMeasureZeroAvoidance` gives a bounded family
of ℵ₁ words for any prescribed list widths. Lists read from finite prefixes of
points of a strong measure zero set hit only countably many words infinitely
often, even allowing a different point of the set for each word.
See [the proofs and the obstruction to forcing a capture](../../../notes/forcing/open-cell-obstructions.md).

`SouslinExtension` computes the effect of forcing with a Souslin tree. It adds no
reals, keeps the cardinal invariants and leaves no uncountable Q-set. `SouslinPair`
uses diamond to construct two Souslin trees with ccc product, coded by one Souslin tree.
Then forcing with one of them keeps the other.

In all models below, unless something else is said, 𝔱 = ℵ₁ < 𝔠 = ℵ₂. A theorem with an argument
`power` covers both 2^ℵ₁ > 𝔠 and 2^ℵ₁ = 𝔠, and one with an argument `sh` covers a universe with a
Souslin tree and one without. `Universe/RealisedSouslinFree` lists the results on Souslin's
hypothesis with one theorem for each value of `power`.

### Finite support iterations

`FSRandom` iterates random forcing with finite supports. It keeps 𝔟 = ℵ₁ and makes
cov(ℳ) and non(ℳ) large (`exists_ctm_modelA_fsRandom`). `HechlerIteration` iterates
Hechler forcing and gets 𝔰 = ℵ₁ with 𝔟 and cov(ℳ) large; the profiles are in
`Universe/RealisedHechler`. `CanjarIteration` uses posets given by ultrafilters which keep
a family of functions unbounded, and gets 𝔟 = ℵ₁ with 𝔰 and cov(ℳ) large (`realised_canjar` and
`realised_canjar_power`). All of these keep Souslin trees.

`MixedIteration` destroys all Souslin trees and gives Martin's axiom for σ-centred posets,
while MA(ℵ₁) fails (`exists_ctm_martinAxiomSigmaCentred_noSouslin_notMartinAxiom`). Here 𝔱 > ℵ₁.
`CoherentTree` proves Martin's axiom for the posets whose product with a coherent Souslin
tree is ccc, and then forces with the tree. Souslin's hypothesis holds afterwards, no uncountable
Q-set exists, and 𝔰, 𝔟 and cov(ℳ) are large (`exists_ctm_noSouslin_noQSet`).
`HechlerSouslin` combines this with Hechler forcing to make 𝔰 = ℵ₁
(`realised_hechler_noTree`).

`SouslinFree` gives Souslin's hypothesis with non(ℳ) = ℵ₁ < cov(ℳ) and no uncountable
Q-set (`realised_noSouslin_cohen`). Its subdirectory `Countable` contains the property
`RowPreserving` of a poset. Countable support iterations of posets with this property keep
non(ℳ) = ℵ₁. `RandomTreeIteration` makes cov(ℳ) and non(ℳ) large and keeps 𝔰 = 𝔟 = ℵ₁. It
proves Souslin's hypothesis without uncountable Q-sets (`realised_noSouslin_narrow`), and both
cases with one (`realised_qset_narrow`).

`RandomSouslin` adds ℵ₂ random reals to a model of Martin's axiom, or of a restricted
form of it with 𝔟 = ℵ₁ < 𝔡. Souslin's hypothesis holds in the extension. The profiles are
`realised_random_martin` in `Universe/RealisedRandomMartin` and `realised_random_keeping` in
`RandomSouslin/Bounding/Realised`, each with a version for 2^ℵ₁ > 𝔠.

### Countable support iterations and Souslin's hypothesis

`TreePoset` defines a poset of countable trees which gives every Souslin tree of the
ground model an uncountable antichain. It is totally proper and satisfies the isomorphism
condition for countable elementary submodels (`isPicIn_treePoset`). `NoNewReals` proves
that its countable support iteration adds no reals. This is Jensen's theorem that CH is consistent
with Souslin's hypothesis (`exists_ctm_ch_souslinHypothesis`).

`ProperIteration` alternates two kinds of iterands (`alternate`) and proves the ℵ₂-chain
condition from the isomorphism condition (`csIter_hasAleph2CC`). If the poset of trees is used
cofinally often, then no Souslin tree is left. `ProperPreservation` proves that countable
support iterations preserve the Laver property (`laver_iteration`), and gives tests for keeping
𝔟 = ℵ₁, 𝔰 = ℵ₁ and Borel's conjecture.

`ProperModels` alternates the poset of trees with a second iterand.
`realised_souslinFree` reduces a profile with Souslin's hypothesis to the values of the cardinals
in this iteration. The results are `realised_noSouslin_miller`, `realised_noSouslin_mathias`,
`realised_noSouslin_laver`, `realised_noSouslin_hechler`, `realised_noSouslin_narrowSets`,
`realised_noSouslin_cohen_power`, `realised_noSouslin_mathias_cohen` and
`realised_noSouslin_bigFamilies_cohen`.

`PowerCollapse` collapses the power set of ω₁ to ω₂ with conditions of size ℵ₁. If a
profile with 𝔠 = ℵ₂ < 2^ℵ₁ occurs, then so does the profile which differs only in 2^ℵ₁ = 𝔠
(`realised_of_collapse`).

`FilterMiller` forces with big families of finite sets. The generic real is not split by
the old reals, and P-points survive, so 𝔟 = cov(ℳ) = ℵ₁ < 𝔰 (`realised_filterMiller`,
`realised_filterMiller_power` and `realised_noSouslin_filterMiller`).

### Partitions of Cantor space into closed sets

`ShortIteration` shows that Cantor space is a union of ℵ₁ disjoint nonempty closed sets
after iterating Sacks forcing over a model of diamond (`sacksIter_closedPartitionIn`).

`PartitionForcing` destroys such partitions by adding points outside point-countable
families of closed sets. The result has 𝔡 = non(ℳ) = ℵ₁ and no partition
(`realised_noPartition`). Its subdirectory `Different` adds the forcing with wide trees, which
makes the old reals meagre, and so gets 𝔡 = ℵ₁ < non(ℳ) (`realised_noPartition_uniformity`).
`PartitionPromise` uses one definable poset of perfect trees with promises in place of
bookkeeping. This allows 2^ℵ₁ > 𝔠 (`realised_noPartition_power` and
`realised_noPartition_uniformity_power`) and Souslin's hypothesis
(`realised_noSouslin_noPartition` and `realised_noSouslin_noPartition_uniformity`).

`PartitionTight` builds a partition under CH which survives many iterations. A line is a
sequence of requirements on the closed sets, and `PreservesLines` says that a poset keeps the
property that certain trees meet a line. `preservesLines_iterate` proves this property for
countable support iterations, and `preservesLines_of_fusing` for posets with suitable fusion
orders, such as Sacks forcing and the forcing with wide trees. With Souslin's hypothesis this gives
a partition with non(ℳ) = ℵ₁ (`realised_noSouslin_sacks`) and with non(ℳ) > ℵ₁
(`realised_noSouslin_partition_uniformity`). In both, 𝔡 = ℵ₁.

### Uncountable Q-sets

In these models 2^ℵ₁ = 𝔠, and each of them is constructed with a Souslin tree and without one.

`HechlerQSet` makes a set of ℵ₁ reals a Q-set while 𝔰 = ℵ₁ and 𝔟 and cov(ℳ) are large
(`realised_hechler_qset`). `TowerQSet` keeps a tower of length ω₁ while 𝔰, 𝔟 and cov(ℳ) are
large (`realised_tower_qset`). `CanjarQSet` keeps 𝔟 = ℵ₁ while 𝔰 and cov(ℳ) are large
(`realised_qset_largeSplitting`). `QSetIteration` gets non(ℳ) = ℵ₁ < cov(ℳ)
(`exists_ctm_qset_souslinTree` and `exists_ctm_qset_not_souslinTree`).

`BoundedQSet` codes subsets of ω₁ by a proper forcing which localizes functions
(`codePoset_slalom`), so that 𝔡 = ℵ₁. In the same iteration partitions into ℵ₁ closed sets are
destroyed. The results are `realised_qSet_noPartition` for non(ℳ) = ℵ₁ and
`realised_qSet_noPartition_uniformity` for non(ℳ) > ℵ₁, each with a version for Souslin's
hypothesis. `PartitionQSet` proves that the coding forcing preserves lines
(`preservesLines_codePoset`). So the partition of `PartitionTight` survives, and the results are
`realised_qSet_partition` and `realised_qSet_partition_uniformity`, with the same versions.

`CreatureQSet` studies a poset of finitely branching trees whose sets of labels are big at
certain levels. The generic branch splits the graphs of a family of functions as prescribed
(`poset_splits`). The poset localizes functions with suitable bounds (`poset_localizes`), keeps
Souslin trees (`poset_souslin`) and makes the old reals meagre (`poset_meagre`). It is used in
three iterations:

* `CreatureModel` alternates it with Miller forcing and gets 𝔰 = 𝔟 = cov(ℳ) = ℵ₁ with 𝔡
  and non(ℳ) large (`realised_qSet_splitting`).
* `CreatureTower` adds a tower by Mathias forcing relative to selective coideals, and
  splits graphs along its sets. This gives Borel's conjecture and cov(ℳ) = ℵ₁ with 𝔰 and 𝔟 large
  (`realised_qSet_borel`).
* `FiniteNorm` adds unsplit reals by a forcing with good families of finite sets, which is
  almost bounding. This gives 𝔟 = cov(ℳ) = ℵ₁ < 𝔰 (`realised_qSet_unsplit`).

The number of labels and the notion of a big set are parameters of the poset. `MeasuredQSet`
takes sets of labels which are large for a measure, and proves that the poset keeps certain reals
random (`keepsValues`). `StemForcing/Laver/OneStep` proves this for
Laver forcing (`exists_oneStepR_laver_base`), and `PointKept` proves for the poset that a point of a set
from an earlier model still avoids narrow sets (`keepsPoints`). `LaverAlternation` alternates
Laver forcing with the poset, `SuppliedRates` finds the splitting number of the last model,
and `MeasuredModel` proves Borel's conjecture there. The result is 𝔰 = cov(ℳ) = ℵ₁ with 𝔟
and non(ℳ) large (`realised_qSet_measured`).

`RandomGuess` codes subsets of a set of random reals by trees with few forbidden labels
(`codePoset`) and alternates this with Miller forcing. A pair consisting of a random real and a
sequence of small sets is kept at each step (`oneStep_miller` and `exists_oneStep_codePoset`).
`extendsAt_all` gives the iteration theorem for such relations, and `Relative.extendsAt_all` the
version for tests from an intermediate stage, which `MeasuredModel` uses. The result is
𝔰 = 𝔟 = non(ℳ) = ℵ₁ < 𝔡 (`realised_qSet_coding`).

## Fourteen further properties of a universe

`OpenProblems/Resolved/UniverseProperties` proves which set-theoretic principles decide fourteen
topological statements without an exact translation into cardinal invariants. The statements are
listed with their letters in [universe-properties](../../../notes/forcing/universe-properties.md), the
theorems in [universe-theorems.yaml](../../../notes/forcing/universe-theorems.yaml). Each principle has a
form for models of ZFC, expressed by a closed sentence, and the models are in ``:

* perfect normality of compacta and L-spaces (L, N, K): `OstaszewskiFull`, `OstaszewskiModels`,
  `OstaszewskiTrees`, `GradedFull`, `HitSystems`, `SplittingCompacta`, `RandomSplitting`,
  `SubOstaszewski`, `CompactLSpaces`, `GenericLSpace`, `LindelofCones`, `CoveredNodes`,
  `CountableTightness`, `PointFamilies`, `FreePoints`, `FilterLaver`;
* tightness and sequential compactness (A, B, J): `FarRelationRows`, `JointFar`, `CompactPoints`,
  `SequentialModels`, `SymmetricSystems`, `TightnessKept`, `TightnessModels`, `UnseparatedSteps`,
  `OneSidedCoding`, `EfimovTree`, `EfimovSpace`, `ProperTreeAxiom`;
* cardinality of separable compacta and compactness (T, V, I): `HereditaryRows`, `ColumnModels`,
  `ConvergenceModels`, `CompactnessFails`, `LongMixedTower`, `IndependentSplitting`,
  `ConvergentCompacta`, `GoodnessModels`;
* normality (Hp, F): `CoherentNormality`, `LadderRows`, `UniformisingRows`, `Unpredictable`,
  `TreeNormality`, `DiamondModels`;
* products and convergence (Mp, Al): `MillerModels`, `AlphaModels`, `UltrafilterTower`,
  `FanGuessing`, `SilverModels`;
* automorphisms of the subsets of `ω` modulo finite sets (Tr): `TrivialAutomorphisms`,
  `TrivialGluing`, `TrivialMiller`, `TrivialInPowerRows`, `SplittingTrees`, `BranchingTower`,
  `TowerAutomorphisms`, `FilledTowers`, `OCAZFC`, `OpenColouringRow`.

`JointProfiles` proves several of these principles in one model with a given assignment to the
thirteen exact properties. `InternalForms` and `GoodnessModels/Bounded` contain the tools for the
closed sentences. A note lists the [unfinished models](../../../notes/forcing/universe-unfinished.md)
and where their files are.

## Models with a large power of ℵ₁

`LargePower` starts from a model of CH with 2^ℵ₁ > ℵ₂ and a Souslin tree.
`Models` iterates random, Sacks, Laver and Miller forcing over it, and obtains the usual
cardinal invariants with 𝔠 = ℵ₂ < 2^ℵ₁. `Iteration/Continuum` proves 𝔠 ≤ ℵ₂ using only CH.
Over GCH, `Iteration/PowerBounds` proves 2^ℵ₁ ≤ ℵ₂.

## Miller and Laver forcing

### Fusion in countable support iterations

`TreeIteration/Basic` gives a common interface for the Laver and
Miller iterations. At each coordinate we need fusion, a uniform test of
the fusion order and a finite bound on the number of colours needed to
refine a predense antichain. The instances in `Laver` and `Miller` are
local, so that the two iterations can be used in the same library.

`Fusion` assembles the coordinatewise lower bounds, `Local` preserves
a finite set of coordinates while reducing the possible decisions and
`Prefix` handles requirements over an initial segment. `MixRange`
allows an arbitrary antichain of prefixes provided only countably
many distinct continuations are needed. `Schedule` meets a sequence
of requirements while eventually protecting every active coordinate.

`Souslin` proves that these iterations keep Souslin trees, provided the iterand decides
dense sets of pairs consisting of a condition and a node of the tree. `SouslinDistributive`
chooses a node meeting countably many requirements. `Laver/Souslin` and `Miller/Souslin` check
the condition on the iterand.

### Miller forcing

`Miller/Tree` defines Miller trees on finite sequences of natural
numbers. The fusion orders in `Le` retain the first split above each
bounded prefix and finitely many of its children. `Fusion`, `Antichain`
and `Proper` prove Axiom A and properness. `Real` constructs the generic
branch and proves that no function in the ground model eventually bounds
it. `Narrow` gives a finite bound on colours compatible with a refinement
at a fixed fusion level.

`Spec` defines the countable support iteration of length ω₂.
`ChainCondition` proves the ℵ₂ chain condition over CH. The general
argument in `Iteration/CH` and its application in
`Miller/CH` give CH in every strictly earlier extension.

The `PPoint` modules construct a P-point under CH and prove
preservation at limits of countable support iterations. The argument
uses `Iteration/Mix` to mix countably many possible continuations
along an antichain of initial conditions. `Iteration/Succ` identifies
the extension at a successor stage with the two successive extensions.

`Miller/PPoint` proves preservation at one Miller step. Thus the
ultrafilter generated by a ground-model P-point survives the entire
iteration. In particular `Miller/IterationReaping` supplies a reaping
family of size at most ℵ₁ in the final extension.

The `Miller/Reflect` modules find initial stages closed under given
families of tests. `Grouping` uses the strict record values of the next
generic branch. For `Approximation`, use `StagePredictor` to approximate
a final real by a sequence in the earlier extension. The fusion proof
is in `Step` and `Schedule`, with the interpretation of the names in
`ApproximationSound` and `Read`.

`Miller/Model` puts all three principles in a single extension. It
also gives 𝔟 = ℵ₁ < 𝔡 and rules out CH and MA(ℵ₁) there.
`Bridge/MillerPrinciplesSentence` gives their joint first-order
sentence. `Axioms/Independence/MillerPrinciples` proves its independence
using a model of CH for the negative side. The topological applications
use implications from the certified hypotheses. Four pairs of such
implications are in `OpenProblems/Resolved/MillerSolutionsSplit`.

### Laver forcing

`Proper/CountableCover` proves countable covering for proper forcing.
Every countable subset of a ground-model set in the extension is covered by
a countable set in the ground model. `Examples/LaverCountable` applies this
at each stage of the Laver iteration. The catching lemma in
`Examples/LaverModel` captures a family of at most ℵ₁ reals as a set in an
intermediate extension. `Laver/Decision`, `Laver/PureFusion`
and `Laver/SlalomSequence` give pure decision, simultaneous pruning
at all nodes and localization of sequences of finite choices for one step
of Laver forcing.

`Laver/TailLocalization` proves the Laver property relative to
any intermediate stage of the countable support iteration. For a real
of the final extension and a bound in the earlier extension, an earlier
sequence of finite sets captures every value below or equal to its bound.
One real in the original ground model bounds the sizes of these sets.
The proof combines fusion on countably many coordinates with a finite
list of possibilities at each protected level. `TreeIteration/Prefix` keeps these
possibilities available densely below the earlier restriction, and
`TreeIteration/Extract` makes the sequence of choices in that extension.

In `Laver/SparseAgreement` the next Laver real after a family
has been captured witnesses sparse agreement. The proof combines
localization with avoidance of finite lists at a single Laver step.
`Theorems/BorelSequencesEquiv` identifies the nested partition formulation
with Borel’s conjecture for sets of reals. The `BorelIn` modules in
`Bridge` express this formulation in set theory. The resulting
certificates in `Axioms/Independence` are `sparseAgreementConsistent` and
`borelConjectureConsistent`.

`Theorems/BorelWords` transfers the countability conclusion to the
prefix metric on sequences over any countable alphabet. The applications
to integer sequences and to ordinal-length Rothberger games are in
`OpenProblems/Resolved/BorelFurther` and `BorelSpectrum`.

### Convergent sets in the Laver model

`Theorems/HittingPrinciples` states the two assumptions used in
`Theorems/AlphaHitting`. An ω-hitting subfamily of size at most ℵ₁
and a bound on its cutoff functions suffice to amalgamate the original
rows. Passing to their countable union with the limit point makes
the result independent of the size of the space.

In `ConvergenceModels/OmegaHitting`, a trace of the given family
is ω-hitting at an earlier stage of the iteration. The single-step proof in
`LaverHitting/Master` combines pure decisions with fusion on
supported trees.

The preservation theorem is in `SouslinFree/Countable`, for all
countable support iterations and for tests indexed by any set. `Successor`
passes the tests to the quotient at the last coordinate. `Limit` mixes the
extensions for countably many labels and takes the union of the resulting
coherent prefixes. The comparison at a coordinate uses
`PPoint/LimitFollow` and `LimitCompare`. `Preserved` concludes that
ω-hitting families stay ω-hitting from each initial stage.
`LaverHitting/Model` combines reflection and preservation with the
calculation of the bounding number in the same extension.

`Bridge/LaverPrinciplesSentence` gives the joint sentence and
`Axioms/Independence/LaverPrinciples` certifies both it and its negation.
`OpenProblems/Resolved/AlphaImplicationsLaver` combines these results
with the CH counterexample for the two universal implications.

## Cohen reals

### Symmetries of names

`CohenSymmetry/` develops nice names for subsets of countable
ground sets. `Forces.lean` transports forced membership by partial
renamings. `Delta.lean` proves the countable Δ-system theorem inside
a transitive model of CH. `Principle.lean` uses common supports and
identical patterns of conditions to select independent rows in a
Cohen extension for any countable ground set of columns.

`CohenSymmetry/Model.lean` establishes the two-column principle
and the coding of tagged subsets in the extension adding ℵ₂ Cohen reals
to a countable transitive model of GCH. `Axioms/Independence/CohenTwoColumns.lean`
combines its first-order sentence and faithfulness proof with this model.
The conditional topological application is `CompactHausdorff.Cohen.containsBetaNat`
in `Theorems/Consolidated/GeneralLayer025.lean`.

### Countable tests

`Forcing.PropertyDCohenExtension` proves the countable test principle
by matching the supports of nice names. `Axioms.Independence.PropertyDCohenConsistency`
certifies its interpretation. `Theorems.PropertyDCohenSeparation`
applies the principle to first countable regular spaces, and
`Theorems.PropertyDCohenMooreCases` compares the two models for
σ-discrete collectionwise Hausdorff Moore spaces. The negative side
of TBE-OP-3672 is in `OpenProblems.Resolved.PropertyDCohenSolution`.

### Escape from partial rules

`CohenEscape/Statement.lean` formulates escape for partial rules
using finite positive observations. `Records` and `Support` bound the
coordinates needed by a rule and by individual branch bits. `Gaps` uses
`Cohen/Gaps` to put the family of functions in the extension.
`Meeting`, `Witnesses` and `Density` handle definability, finite common
extensions and escape at a stage. `Model` proves the joint result with
cov(ℳ) > ℵ₁. `Syntax` supplies the closed sentence. `Bounding` derives
𝔟 = ℵ₁ internally from singleton observations, and `Bridge` proves the
implication to stationary escape for tables.

`Bridge/MeagreCovering` and `MeagreCoveringSyntax` relate the
internal cover of Cantor space by nowhere dense trees to the usual
covering number on Baire space and give its first-order expression.
`Axioms/Independence/MeagreCovering` checks independence of cov(ℳ) = ℵ₁.
`Axioms/Independence/CohenEscape` gives the joint certificate. Its
`escapeIndependent` separates escape itself in two models with
cov(ℳ) > ℵ₁. `Spaces/PoolRothberger` proves the two
implications about a k-Rothberger example of compact cofinality ℵ₁.
As in `Bridge/Basic`, the consistency claims concern the hypotheses.

## Random reals

### Random reals over other models

`RandomExtension` adds ℵ₂ random reals to a countable transitive model of
𝔠 ≤ ℵ₂. `Splitting` proves that a Sierpiński set gives a splitting family of size
ℵ₁. `Bounding` proves that the truth of 𝔟 = ℵ₁ and of 𝔡 = ℵ₁ does not change.
`Model` computes 𝔠 and 2^ℵ₁ and preserves a Souslin tree. Applied to six ground
models, this gives every possible pattern of 𝔟 and 𝔡 at ℵ₁, both with 2^ℵ₁ = 𝔠
and with 2^ℵ₁ > 𝔠.

### Changing one coordinate of an iteration

`RandomEscape` builds a symmetry of the finite-support iteration of
random forcing that complements the bits of the random real at one stage.
`Strings` complements binary strings, `Relation` matches the conditions
of the iteration, `Names` translates tree names, and `Total` shows that
every condition has a match. `Book` bundles the stage enumerations.
`Evaluation`, `Order` and `Transfer` show that the matching preserves the
order and transports generic filters. `Support` puts any countable family of
conditions in a countable closed one, `Fixed` shows that conditions avoiding
the changed stage are fixed, `Bits` follows the first-bit conditions, and
`Columns` reserves stages outside the supports of ℵ₁ many families.
`Axioms/Independence/RandomSymmetry` combines these in
`exists_exchange_support`. This is a theorem about generic filters and gives
no independence result by itself.

### Escape in the iterated extension

This uses the symmetry of the previous section. `RandomEscape/Induction` proves density for invariant relations,
`Extension` applies it to the finite observation principle of
`CohenEscape/Statement`, and `Model` assembles the result with all the
conclusions about Model A. `Bridge/MeagreUniformity` and its
syntax companion supply the uniformity part of the joint certificate in
`Axioms/Independence/RandomEscape`. Both comparison models satisfy
cov(ℳ) > ℵ₁ and non(ℳ) > ℵ₁.
