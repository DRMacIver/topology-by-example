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
Cantor space, CH and 𝔡), `BorelConjecture` (Borel's conjecture, 𝔟 and cov(ℳ)) and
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
cov(ℳ) and non(ℳ) large (`exists_ctm_finiteSupportRandom`). `HechlerIteration` iterates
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
form for models of ZFC, expressed by a closed sentence. The following directories contain the models.

* perfect normality of compacta and L-spaces (L, N, K): `OstaszewskiFull`, `OstaszewskiModels`,
  `OstaszewskiTrees`, `GradedFull`, `HitSystems`, `SplittingCompacta`, `RandomSplitting`,
  `SubOstaszewski`, `CompactLSpaces`, `ForestSystems`, `GenericLSpace`, `LindelofCones`,
  `CoveredNodes`,
  `CountableTightness`, `PointFamilies`, `FreePoints`, `FilterLaver`;
* tightness and sequential compactness (A, B, J): `FarRelationRows`, `JointFar`, `CompactPoints`,
  `SequentialModels`, `SymmetricSystems`, `TightnessKept`, `TightnessModels`, `UnseparatedSteps`,
  `OneSidedCoding`, `EfimovTree`, `EfimovSpace`, `ProperTreeAxiom`;
* cardinality of separable compacta and compactness (T, V, I): `HereditaryRows`, `ColumnModels`,
  `ConvergenceModels`, `CompactnessFails`, `LongMixedTower`, `IndependentSplitting`,
  `ConvergentCompacta`, `GoodnessModels`;
* normality (Hp, F): `CoherentNormality`, `LadderRows`, `LadderPoints`, `UniformisingRows`, `Unpredictable`,
  `TreeNormality`, `DiamondModels`;
* products and convergence (Mp, Al): `MillerModels`, `AlphaModels`, `UltrafilterTower`,
  `FanGuessing`, `SilverModels`;
* automorphisms of the subsets of `ω` modulo finite sets (Tr): `TrivialAutomorphisms`,
  `TrivialGluing`, `TrivialMiller`, `TrivialInPowerRows`, `SplittingTrees`, `BranchingTower`,
  `TowerAutomorphisms`, `FilledTowers`, `AutomorphismModels`, `OCAZFC`, `OpenColouringRow`.

`JointProfiles` proves several of these principles in one model with a given assignment to the
thirteen exact properties. `Principles` has the closed sentences of these principles, and
`GoodnessModels/Bounded` further tools for them. The [construction guide](../../../notes/forcing/topological-models/handoff.md)
links the joint statements to the [matrix](../../../notes/forcing/topological-models/matrix.md).
In particular, [ladder uniformisation](LadderPoints/Rows.lean) can be combined with compact points,
and [weighted hits](HitSystems/Weighted/Rows.lean) give countably compact dense systems in the
four profiles with Borel's conjecture and an uncountable $Q$-set.

## Models with a large power of ℵ₁

`LargePower` starts from a model of CH with 2^ℵ₁ > ℵ₂ and a Souslin tree.
`Models` iterates random, Sacks, Laver and Miller forcing over it, and obtains the usual
cardinal invariants with 𝔠 = ℵ₂ < 2^ℵ₁. `Iteration/Continuum` proves 𝔠 ≤ ℵ₂ using only CH.
Over GCH, `Iteration/PowerBounds` proves 2^ℵ₁ ≤ ℵ₂.

## The partition principle at the continuum

`ContinuumPartition` forces over a model with a weakly compact cardinal κ by the pseudo-product of κ
Cohen orders. A condition has countable domain, and an extension changes only finitely many old
coordinates. `WeakCompact` states weak compactness by the partition property for triples. `Proper`
proves that the order is proper and `ChainCondition` that it has the κ-chain condition. `Uniform`,
`Rows` and `Density` thin a matrix of conditions, and `Partition` obtains the two alternatives in the
extension, where κ is the continuum. `Consistent` defines `ConsistentRelativeToWeaklyCompact` and gives
the certificate. `FromSupercompact` proves that supercompact cardinals are weakly compact, and
`Axioms/Independence/ContinuumPartition` restates the certificate relative to a supercompact cardinal.

## Miller and Laver forcing

### Preservation theorems for countable support iterations

`ProperIteration` and `ProperPreservation` prove once for all iterations what the models below need from
each poset separately.

* `ProperIteration/Pic` has the isomorphism condition for elementary submodels. Over a model of CH it gives
  the ℵ₂-chain condition (`ChainCondition`), CH at the stages before the last (`CH`) and 𝔠 ≤ ℵ₂
  (`Continuum`). `Alternate` and `Souslin` add steps which destroy all Souslin trees.
* `ProperPreservation/Iterate` preserves the Laver property. A function of the last extension with a bound
  in an earlier one is captured there by a slalom of prescribed width. `Category` and `SparseAgreement`
  draw the conclusions for cov(ℳ) and for Borel's conjecture.
* `ProperPreservation/ClosedFamily` preserves families of closed sets, among them splitting families
  (`Splitting`) and sets of reals which are not meagre.
* `ProperPreservation/TreeFusion` describes tree forcings with fusion orders, and `OneStep` and `TreeSouslin`
  prove for them the Laver property and that Souslin trees survive. `Laver/TreeFusion` and
  `Miller/TreeFusion` check the assumptions.
* `Iteration/LabelledFusion` has the limit step which many of these proofs share: a sequence of master
  conditions for countably many labels of which finitely many are treated at a time.
* `PPoint/Iteration` preserves P-points. `PPoint/CH` constructs a P-point under CH.

`ProperIteration/Iterands` gives Laver, Miller, Sacks and Mathias forcing as iterands, and
`ProperModels/TreeReals` describes the reals which they add.

### Miller forcing

`Miller/Tree` defines Miller trees on finite sequences of natural numbers. `Fusion` has the fusion orders,
which keep the splitting nodes reached through a bounded prefix and finitely many of their successors.
`Real` constructs the generic branch and proves that no function in the ground model eventually bounds it.
`Spec` defines the countable support iteration of length ω₂, and `Proper` proves that it is proper and has
the ℵ₂-chain condition over CH.

Miller forcing preserves P-points (`PPoint`), so a P-point of the ground model generates a reaping family
of size ℵ₁ in the last extension (`Reaping`). It keeps the reals of the ground model from being meagre
(`Uniformity`) and preserves Souslin trees (`Souslin`). `Grouping` uses the record values of the generic
branch. `Predict` treats a real `x` which is approximated along the generic branch by finite families of the
ground model. There is a sequence `a` of sets in the ground model such that, for each function `b` of the
ground model, `x` and `a n` agree below `b n` for some `n` with `b n < d n`. Here `d` is one function of
the extension.

`Miller/Model` puts the three resulting principles in a single extension, in which also 𝔟 = ℵ₁ < 𝔡 and
MA(ℵ₁) fails. `Principles/Miller` gives their joint sentence, and `Axioms/Independence/MillerPrinciples`
proves its independence with a model of CH for the negative side. The topological applications use
implications from these hypotheses. Four pairs of such implications are in
`OpenProblems/Resolved/MillerSolutionsSplit`.

`ReapingDichotomy` starts from a supercompact cardinal and obtains reaping and grouping together with the
P-ideal dichotomy on every set. `Axiom` gives the forcing axiom for proper posets preserving one P-point and
`Ground` a model of it in which the P-point has a base of size ℵ₁. `Grouping` applies the axiom to Miller forcing,
and `Dichotomy` applies it to the totally proper order of `Order`. The certificate is in
`Axioms/Independence/ReapingGroupingDichotomy`.

### Laver forcing

`Laver/Trees` defines Laver trees and `Iteration` the countable support iteration of length ω₂.
`Decision`, `PureFusion` and `SlalomSequence` give pure decision, simultaneous pruning at all nodes and
localization of sequences of finite choices for one step. `Localization` has the Laver property of the
iteration over every earlier stage. `DominatingReal` and `Model` compute 𝔟 = 𝔠 = ℵ₂ in the last extension, and
`Splitting` proves 𝔰 = ℵ₁ there.

In `Laver/SparseAgreement` the Laver real added after a family has been captured witnesses sparse
agreement. The proof combines localization with avoidance of finite lists at a single step.
`Theorems/BorelSequencesEquiv` identifies this form with Borel's conjecture for sets of reals.
`Principles/SparseAgreement` and `Principles/BorelConjecture` express it in set theory. The certificates in
`Axioms/Independence` are `sparseAgreementConsistent` and `borelConjectureConsistent`.

`Theorems/BorelWords` transfers the countability conclusion to the prefix metric on sequences over any
countable alphabet. The applications to integer sequences and to ordinal-length Rothberger games are in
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

`Principles/SmallHitting` gives the joint sentence and
`Axioms/Independence/LaverPrinciples` certifies both it and its negation.
`OpenProblems/Resolved/AlphaImplicationsLaver` combines these results
with the CH counterexample for the two universal implications.

### Finite blocks and finite intersections in the Laver model

`LaverBlocks/` treats tests consisting of members of the Schreier family.
`Ranks` and `Read` label the nodes of a Laver tree by blocks, and
`Preserved` shows that families closed under admissible unions keep meeting
all tests through the iteration. `Roots`, `Capture`, `Prune` and `Windows`
show that a small family traps all sufficiently rapid selections. `Model`
has all three principles in one extension, and `Axioms/Independence/SchreierPrinciples` gives the certificate.

`LaverMasks/` proves selection for finite intersections. `Limits` and
`Tables` attach finitely many limits to each node, `Common` finds a common
integer and `Model` combines this with reflection and localization.
`Axioms/Independence/LaverIntersections` certifies its conjunction with the
principles for the Schreier family. The applications to covering properties
are in `Theorems/LaverIntersections` and `Theorems/SchreierPytkeev`.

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

`CountableTests/Extension` proves the countable test principle
by matching the supports of nice names. `Axioms.Independence.PropertyDCohenConsistency`
certifies its interpretation. `Theorems.PropertyDCohenSeparation`
applies the principle to first countable regular spaces, and
`Theorems.PropertyDCohenMooreCases` compares the two models for
σ-discrete collectionwise Hausdorff Moore spaces. The negative side
of TBE-OP-3672 is in `OpenProblems.Resolved.PropertyDCohenSolution`.

### Countable traces

`CohenRowTraces/Model` finds, for every sequence of ω₂ subsets of ω in the
extension adding ℵ₂ Cohen reals, countably many supersets of cofinally many
terms which detect simultaneous tests. `Countable` bounds the number of
traces and `Meeting` finds one term meeting every test.
`Axioms/Independence/CohenRowTraces` certifies the conjunction with 𝔠 = ℵ₂ and
cov(ℳ) > ℵ₁. The applications are in `Theorems/CohenRowTraces`.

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

`Principles/Meagre` relates the internal cover of Cantor space by
nowhere dense trees to the usual covering number on Baire space and
gives its first-order expression.
`Axioms/Independence/MeagreCovering` checks independence of cov(ℳ) = ℵ₁.
`Axioms/Independence/CohenEscape` gives the joint certificate. Its
`escapeIndependent` separates escape itself in two models with
cov(ℳ) > ℵ₁. `Spaces/PoolRothberger` proves the two
implications about a k-Rothberger example of compact cofinality ℵ₁.
As in `Certificates/Basic`, the consistency claims concern the hypotheses.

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
conclusions about Model A. `Principles/Meagre` also supplies the uniformity part of the joint certificate in
`Axioms/Independence/RandomEscape`. Both comparison models satisfy
cov(ℳ) > ℵ₁ and non(ℳ) > ℵ₁.

## Further directories

The directories which are not mentioned above, by subject. The comment at the top of each file has the exact statements.

### Splitting, bounding and towers

| Directory | Subject |
|---|---|
| `BoundedLocalization/` | bounded localisation in countable support iterations whose iterands have the Laver property |
| `PartitionLocalization/` | posets of fat trees: localisation below one bound together with a partition of Cantor space into $\aleph_1$ closed sets and $\mathfrak d=\aleph_1<\mathrm{non}(\mathcal M)$ |
| `HechlerSplitting/` | copies of Hechler forcing with fixed codes, and models with $\mathfrak c$ splitting reals which have countable supports |
| `HittingRows/` | models in which each $\omega$-hitting family has an $\omega$-hitting subfamily of size at most $\aleph_1$, from Laver or Hechler forcing, with or without Souslin trees or a Q-set |
| `NarrowSplitting/` | $\mathfrak s\le\aleph_2$ in ccc iterations of length $\omega_3$ of orders on $\omega_1$, if the stages have common splitters |
| `NarrowColumns/` | splitting columns in ccc iterations of length $\omega_3$, and Martin's axiom for posets whose product with a Souslin tree is ccc |
| `SmallSplitting/` | models with $\mathfrak s\le\aleph_2<\mathfrak c$: one of $\mathrm{MA}(\aleph_1)$ with $\mathfrak s=\aleph_2$ and $\mathfrak c=\aleph_3$, and others in which $\mathrm{MA}(\aleph_1)$ fails |
| `LargeMASplitting/` | Martin's axiom at $\aleph_1$ with $\mathfrak s=\aleph_2<\mathfrak c$, where $\mathfrak c$ is above $\aleph_\omega$ |
| `ShortMathias/` | an iteration of length $\omega_1$ of Hechler forcing and Mathias forcing for ultrafilters, which keeps Souslin trees |
| `TowerFamily/` | a tower family with more than $\mathfrak c$ chains and $\mathfrak s=\mathfrak b=\mathrm{cov}(\mathcal M)=\aleph_1$, after Cohen and random reals |
| `Tall/` | the iteration for $\mathfrak t=\mathfrak c=2^{\aleph_2}=\aleph_3$; the model is built in `UniverseSpectrum/Joint/TallTower` |
| `CanjarNodes/` | an iteration for a Q-set with $\mathfrak b=\aleph_1<\mathfrak s$ and without Souslin trees; the stages which do not destroy a tree are $\sigma$-centred |
| `FilteredReals/` | filtrations of the subsets of $\omega$ with countable traces, for example in Cohen extensions |

### Martin's axiom and its restrictions

| Directory | Subject |
|---|---|
| `PaddedMartin/` | $\mathrm{MA}(\aleph_1)$ with a dominating family of size at most $\aleph_2$, by an iteration of small ccc orders and Hechler forcing in blocks of $\aleph_3$ stages |
| `RestrictedMartin/` | larger models with the same countable sequences: which characteristics and which ccc posets they keep |
| `FillingAxiom/` | Martin's axiom for filling posets in a model with $\mathfrak t>\aleph_1$ in which $\mathrm{MA}(\aleph_1)$ fails |
| `Precaliber/` | Martin's axiom at $\aleph_1$ from uncountable centred subsets of ccc posets |
| `SmallPrecaliber/` | the small precaliber principle: it follows from Martin's axiom and is refuted by a Souslin tree |
| `PnRows/` | Martin's axiom for $\sigma$-centred posets with $\mathfrak c=2^{\aleph_1}=\aleph_2$, without Souslin trees, and with finite covers for compact L-spaces, so that $\mathrm{MA}(\aleph_1)$ fails |

### Q-sets, partitions and families on $\omega_1$

| Directory | Subject |
|---|---|
| `QSetColumns/` | small sets of tests for free filters and dense families in the last model of a Q-set iteration |
| `ConvergenceRows/` | random extensions without a partition of Cantor space into $\aleph_1$ closed sets, and Q-sets with $\mathfrak b=\aleph_1<\mathfrak s$ |
| `OstaszewskiPreservation/` | posets which keep a dense system of neighbourhoods on $\omega_1$, and such a system with $\mathfrak t>\aleph_1$ |
| `RandomTrees/` | the principle for directed ideals on $\omega_1$: iterations which give it, and random reals over such models, which add no Souslin trees |
| `AutomorphismModels/` | models in which every automorphism of the algebra of subsets of $\omega$ modulo finite sets is induced by a function |

### Category, measure and Cohen or random reals

| Directory | Subject |
|---|---|
| `BorelGuesses/` | sequences of $\omega_1$ Borel sets which are missed, in models with a Souslin tree |
| `CohenPairs/` | an array of $\omega_1$ Cohen reals which meets the dense relations on pairs |
| `FiniteSupportAlpha/` | $\mathrm{cov}(\mathcal N)=\mathfrak c$ after random reals, and the equation $\mathrm{non}(\mathcal N)=\aleph_1$ in a model |
| `OmegaOneRandom/` | random reals over models with $\mathfrak d=\aleph_1$, with the splitting diamond and without Souslin trees |
| `RandomBorel/` | Borel's conjecture after adding random reals to a model with $\mathfrak b>\aleph_1$ which avoids sparse hit relations, for example the Laver model |
| `StringMeasure/` | the weight of sets of finite binary strings, and families of sets which are not meagre |
| `TestSystems/` | systems of tests avoided almost always and caught infinitely often, and their preservation by iterations |

### Large powers

| Directory | Subject |
|---|---|
| `CountablePower/` | bounds for $\kappa^\omega$ above the continuum, with a high splitting family and $2^{\aleph_1}<2^{\mathfrak c}$, and models with many countable sequences in $\aleph_\omega$ over a ground model which has them |

### Families of rows and Q-sets as sentences

| Directory | Subject |
|---|---|
| `Examples/ThinBranch*` | a consistency certificate: more than $\lvert I\rvert$ nonempty countable subsets of an infinite set $I$, only countably many of them inside each countable set |
| `Examples/TaggedRows*` | a consistency certificate: more than $\aleph_2$ unbounded subsets of $\omega_2$ with bounded pairwise intersections and countable representatives |
| `GammaTowerQ*` | a closed sentence for uncountable Q-sets and its meaning in the universe |
