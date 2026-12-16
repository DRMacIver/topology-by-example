/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Logic.Equiv.List
public import Mathlib.Topology.WithTopology
import TopologyByExample.ForbiddenTriples.GamesCompact
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.General.Bundle13
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle07
public import TopologyByExample.Spaces.Polish.Bundle03
public import TopologyByExample.Spaces.Polish.Bundle04
public import TopologyByExample.Spaces.Polish.Bundle15
public import TopologyByExample.Theorems.CompactHausdorff.Bundle06
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.Compactness.Bundle02
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.MetricAndDimension.Bundle06
public import TopologyByExample.Theorems.Polish.Bundle04
public import TopologyByExample.Theorems.Polish.Bundle07
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.T1BiconnectedTPD

/-!
# `TopologyByExample.Spaces.Polish.Bundle16`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
section _Consolidated_001

/-!
# Paracompactness profiles of ultrafilter bridge trees

This file settles paracompactness on the existing normal bridge trees (`Point`, `Plank`) and adds
the three remaining Hausdorff normal bridge-tree profiles needed for the 30-property classification
in ZFC:

* `ClosedOrdinal` (`BiconnectedBridgeTree (OnePoint OmegaOne)`): $T_5^*$, not $T_6^*$, paracompact.
* `BingH` (`BiconnectedBridgeTree BingExampleH.Space`): $T_6^*$, not metrizable, not paracompact.
* `PlankOrdinal` (`BiconnectedBridgeTree (CompactPlank ⊕ OmegaOne)`): $T_4^*$, not $T_5^*$,
  not paracompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.BridgeProfiles

attribute [local instance] BiconnectedBridgeTree.t1Space BiconnectedBridgeTree.regularSpace
  BiconnectedBridgeTree.biconnectedSpace BiconnectedBridgeTree.functionallyHausdorffSpace
  BiconnectedBridgeTree.completelyRegularSpace BiconnectedBridgeTree.normalSpace
  BiconnectedBridgeTree.completelyNormalSpace BiconnectedBridgeTree.countablyMetacompactSpace

private theorem not_paracompactSpace_omegaOne : ¬ParacompactSpace OmegaOne := fun _ ↦
  OmegaOne.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace

private theorem not_paracompactSpace_bingH : ¬ParacompactSpace BingExampleH.Space := fun _ ↦
  BingExampleH.not_metacompactSpace inferInstance

private instance : TotallyDisconnectedSpace (OnePoint OmegaOne) := by
  let : TotallySeparatedSpace (OnePoint OmegaOne) :=
    (Homeomorph.totallySeparatedSpace_iff (onePointHomeomorphWithTop OmegaOne)).2
      totallySeparatedSpace_of_wellFoundedLT
  infer_instance

private instance : TotallyDisconnectedSpace BingExampleH.Space := inferInstance

private instance : CompletelyNormalSpace (OnePoint OmegaOne) :=
  (Homeomorph.completelyNormalSpace_iff OmegaOnePlusOne.homeomorphWithTop).mpr inferInstance

private instance : CountablyMetacompactSpace BingExampleH.Space :=
  countablyMetacompactSpace_of_closed_gdelta fun _ hs ↦ PerfectlyNormalSpace.closed_gdelta hs

/-! ### Paracompactness on existing bridge trees -/

/-- The bridge tree over a point is paracompact. -/
theorem Point.paracompactSpace : ParacompactSpace Point :=
  BiconnectedBridgeTree.paracompactSpace

/-- The bridge tree over the compact Tychonoff plank is paracompact. -/
theorem Plank.paracompactSpace : ParacompactSpace Plank :=
  BiconnectedBridgeTree.paracompactSpace

/-! ### Bridge tree over `[0, ω₁]` -/

/-- The bridge tree over the closed ordinal space `[0, ω₁]`. -/
abbrev ClosedOrdinal := BiconnectedBridgeTree (OnePoint OmegaOne)

namespace ClosedOrdinal

/-- The tree is Hausdorff. -/
theorem t2Space : T2Space ClosedOrdinal :=
  inferInstance

/-- The tree is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace ClosedOrdinal :=
  inferInstance

/-- No single point disperses the tree. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint ClosedOrdinal :=
  BiconnectedBridgeTree.not_hasDispersionPoint

/-- Two apexes are distinguished by a continuous real function. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace ClosedOrdinal :=
  BiconnectedBridgeTree.not_stronglyConnectedSpace

/-- The tree is hereditarily normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace ClosedOrdinal :=
  inferInstance

/-- The open subspace `ω₁` of `[0, ω₁]` obstructs perfect normality. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace ClosedOrdinal := by
  intro _
  have h1 : PerfectlyNormalSpace (OnePoint OmegaOne) :=
    (BiconnectedBridgeTree.isClosedEmbedding_base
      (B := OnePoint OmegaOne)).isInducing.perfectlyNormalSpace
  have h2 : PerfectlyNormalSpace OmegaOne :=
    (OnePoint.isOpenEmbedding_coe (X := OmegaOne)).isInducing.perfectlyNormalSpace
  exact OmegaOne.not_perfectlyNormalSpace h2

/-- Every countable open cover has a point-finite open refinement. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace ClosedOrdinal :=
  inferInstance

/-- The compact seed `[0, ω₁]` yields a paracompact bridge tree. -/
theorem paracompactSpace : ParacompactSpace ClosedOrdinal :=
  BiconnectedBridgeTree.paracompactSpace

end ClosedOrdinal

/-! ### Bridge tree over Bing's Example H -/

/-- The bridge tree over Bing's Example H. -/
abbrev BingH := BiconnectedBridgeTree BingExampleH.Space

namespace BingH

/-- The tree is Hausdorff. -/
theorem t2Space : T2Space BingH :=
  inferInstance

/-- The tree is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace BingH :=
  inferInstance

/-- No single point disperses the tree. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint BingH :=
  BiconnectedBridgeTree.not_hasDispersionPoint

/-- Two apexes are distinguished by a continuous real function. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace BingH :=
  BiconnectedBridgeTree.not_stronglyConnectedSpace

/-- The tree is perfectly normal. -/
theorem perfectlyNormalSpace : PerfectlyNormalSpace BingH :=
  ⟨fun {_} hs ↦ BiconnectedBridgeTree.closed_gdelta hs⟩

/-- The embedded bridge obstructs metrizability. -/
theorem not_metrizableSpace : ¬MetrizableSpace BingH :=
  BiconnectedBridgeTree.not_metrizableSpace

/-- Every countable open cover has a point-finite open refinement. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace BingH :=
  inferInstance

/-- The closed copy of Bing's Example H obstructs paracompactness. -/
theorem not_paracompactSpace : ¬ParacompactSpace BingH :=
  BiconnectedBridgeTree.not_paracompactSpace_of_not not_paracompactSpace_bingH

end BingH

/-! ### Bridge tree over the Tychonoff plank plus `ω₁` -/

private instance : TotallyDisconnectedSpace (OnePoint OmegaOne × OnePoint ℕ) := by
  let : TotallySeparatedSpace (OnePoint OmegaOne) :=
    (Homeomorph.totallySeparatedSpace_iff (onePointHomeomorphWithTop OmegaOne)).2
      totallySeparatedSpace_of_wellFoundedLT
  let : TotallySeparatedSpace (OnePoint ℕ) :=
    (Homeomorph.totallySeparatedSpace_iff (onePointHomeomorphWithTop ℕ)).2
      totallySeparatedSpace_of_wellFoundedLT
  infer_instance

/-- The bridge tree over the disjoint sum of the compact Tychonoff plank and `ω₁`. -/
abbrev PlankOrdinal := BiconnectedBridgeTree ((OnePoint OmegaOne × OnePoint ℕ) ⊕ OmegaOne)

namespace PlankOrdinal

/-- The tree is Hausdorff. -/
theorem t2Space : T2Space PlankOrdinal :=
  inferInstance

/-- The tree is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace PlankOrdinal :=
  inferInstance

/-- No single point disperses the tree. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint PlankOrdinal :=
  BiconnectedBridgeTree.not_hasDispersionPoint

/-- Two apexes are distinguished by a continuous real function. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace PlankOrdinal :=
  BiconnectedBridgeTree.not_stronglyConnectedSpace

/-- The tree is normal. -/
theorem normalSpace : NormalSpace PlankOrdinal :=
  inferInstance

/-- The compact plank summand contains a nonnormal subspace. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace PlankOrdinal := by
  intro _
  have h := (BiconnectedBridgeTree.isClosedEmbedding_base
    (B := (OnePoint OmegaOne × OnePoint ℕ) ⊕ OmegaOne)).comp IsClosedEmbedding.inl
  exact TychonoffPlank.not_completelyNormalSpace_onePoint h.isInducing.completelyNormalSpace

/-- Every countable open cover has a point-finite open refinement. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace PlankOrdinal :=
  inferInstance

/-- The closed `ω₁` summand obstructs paracompactness. -/
theorem not_paracompactSpace : ¬ParacompactSpace PlankOrdinal := by
  intro _
  have h := (BiconnectedBridgeTree.isClosedEmbedding_base
    (B := (OnePoint OmegaOne × OnePoint ℕ) ⊕ OmegaOne)).comp IsClosedEmbedding.inr
  exact not_paracompactSpace_omegaOne h.paracompactSpace

end PlankOrdinal

end TopologyByExample.BridgeProfiles

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.DiscreteErdosStars
section _Consolidated_002

/-!
# Erdős stars over discrete label spaces

For a set `I`, the Erdős star over the discrete space on `I` glues `I × Bool` copies of the
complete Erdős dispersion space at their points at infinity. It is completely metrizable, its
tip is a dispersion point, every continuous self-map has a fixed point, and it contains a
closed discrete copy of `I`. Large label sets therefore give completely metrizable spaces with a
dispersion point and arbitrarily large weight.

Two instances are recorded:

* `PowerSetErdosStar`, labelled by the discrete power set of the reals: it has cardinality
  `2 ^ 𝔠`, is realcompact and fails the countable chain condition.
* `DoublePowerSetErdosStar`, labelled by the discrete double power set of the reals: it has
  more than `2 ^ 𝔠` points, is still realcompact, and has weight above the continuum.

For the unboundedness of clopen sets in the seed, see J. J. Dijkstra and J. van Mill,
*Characterizing Complete Erdős Space*, Canadian Journal of Mathematics 61 (2009),
Lemma 4.2, p. 131. The dyadic instance is `CompleteErdosSpace.not_clopen_bounded`.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal TopologicalSpace

namespace TopologyByExample

/-- A metric space of weight above the continuum fails the countable chain condition. -/
theorem not_ccc_of_not_weightAtMostContinuum {M : Type} [MetricSpace M]
    (hw : ¬WeightAtMostContinuum M) :
    ¬∀ S : Set (Set M), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro h
  let : SigmaLocallyFiniteBase M := sigmaLocallyFiniteBase_of_pseudoMetricSpace
  let := secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc h
  exact hw CompactHausdorff.secondCountable_weightAtMostContinuum

namespace DiscreteErdosStar

/-- The complete metric chosen on the discrete label space. -/
@[instance_reducible] def labelMetric (I : Type) : MetricSpace (WithDiscreteTopology I) :=
  completelyMetrizableMetric _

attribute [local instance high] labelMetric

local instance (I : Type) : CompleteSpace (WithDiscreteTopology I) :=
  complete_completelyMetrizableMetric _

/-- The Erdős star over the discrete space on `I`. -/
abbrev Space (I : Type) := @ErdosFamily.Space (WithDiscreteTopology I) (labelMetric I)

variable (I : Type) [Nonempty I]

local instance : Nonempty (WithDiscreteTopology I) := (WithTopology.equiv I ⊥).nonempty

/-- The common point of the branches. -/
def tip : Space I := ErdosFamily.tip (WithDiscreteTopology I)

omit [Nonempty I] in
private theorem mk_label : #(WithDiscreteTopology I) = #I := mk_congr (WithTopology.equiv I ⊥)

/-- The common tip disperses the star. -/
theorem hasDispersionPoint : HasDispersionPoint (Space I) := ErdosFamily.hasDispersionPoint

/-- The metric on the star is complete. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace (Space I) :=
  ErdosFamily.isCompletelyMetrizableSpace_of_completeSpace _

/-- Every continuous self-map of the star has a fixed point. -/
theorem fixedPointProperty : FixedPointProperty (Space I) := ErdosFamily.fixedPointProperty

/-- The star contains a closed copy of its label set. -/
theorem mk_le : #I ≤ #(Space I) :=
  (mk_label I).symm.le.trans
    (mk_le_of_injective (ErdosFamily.closed_label (X := WithDiscreteTopology I)).injective)

/-- With at least continuum many labels, the star has as many points as there are labels. -/
theorem mk_eq (hI : 𝔠 ≤ #I) : #(Space I) = #I :=
  (ErdosFamily.mk_eq (WithDiscreteTopology I) (hI.trans_eq (mk_label I).symm)).trans (mk_label I)

/-- A star over a label set below every measurable cardinal is realcompact. -/
theorem realcompactSpace (hI : BelowMeasurable I) : RealcompactSpace (Space I) :=
  ErdosFamily.realcompactSpace (WithDiscreteTopology I) (BelowMeasurable.of_le (mk_label I).le hI)

/-- With more than `2 ^ 𝔠` labels, the star has weight above the continuum. -/
theorem not_weightAtMostContinuum (hI : ¬ #I ≤ 2 ^ 𝔠) : ¬WeightAtMostContinuum (Space I) := by
  intro h
  exact hI ((mk_le I).trans
    CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum)

end DiscreteErdosStar

/-- The Erdős star labelled by the discrete power set of the reals. -/
abbrev PowerSetErdosStar := DiscreteErdosStar.Space (Set ℝ)

namespace PowerSetErdosStar

/-- The joint tip of the star is a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint PowerSetErdosStar :=
  DiscreteErdosStar.hasDispersionPoint _

/-- The star admits a complete metric. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace PowerSetErdosStar :=
  DiscreteErdosStar.isCompletelyMetrizableSpace _

/-- Every continuous self-map of the star has a fixed point. -/
theorem fixedPointProperty : FixedPointProperty PowerSetErdosStar :=
  DiscreteErdosStar.fixedPointProperty _

/-- The star has as many points as there are subsets of the reals. -/
theorem cardinality : #PowerSetErdosStar = 2 ^ 𝔠 := by
  have h : #(Set ℝ) = 2 ^ 𝔠 := by rw [mk_set, mk_real]
  exact (DiscreteErdosStar.mk_eq _ ((cantor 𝔠).le.trans_eq h.symm)).trans h

/-- A metrizable space of this cardinality is realcompact. -/
theorem realcompactSpace : RealcompactSpace PowerSetErdosStar :=
  DiscreteErdosStar.realcompactSpace _ (BelowMeasurable.two_continuum (by rw [mk_set, mk_real]))

/-- A sequential Hausdorff space of this cardinality has weight above the continuum. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum PowerSetErdosStar := by
  intro h
  have hle : #PowerSetErdosStar ≤ 𝔠 :=
    CompactHausdorff.t2_sequential_weightAtMostContinuum_cardAtMostContinuum
  exact (cantor 𝔠).not_ge (cardinality.ge.trans hle)

/-- The star fails the countable chain condition. -/
theorem not_ccc :
    ¬∀ S : Set (Set PowerSetErdosStar),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  not_ccc_of_not_weightAtMostContinuum not_weightAtMostContinuum

end PowerSetErdosStar

/-- The Erdős star labelled by the discrete double power set of the reals. -/
abbrev DoublePowerSetErdosStar := DiscreteErdosStar.Space (Set (Set ℝ))

namespace DoublePowerSetErdosStar

private theorem mk_labels : #(Set (Set ℝ)) = 2 ^ ((2 : Cardinal) ^ 𝔠) := by
  rw [mk_set, mk_set, mk_real]

/-- The common tip disperses the star. -/
theorem hasDispersionPoint : HasDispersionPoint DoublePowerSetErdosStar :=
  DiscreteErdosStar.hasDispersionPoint _

/-- The metric on the star is complete. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace DoublePowerSetErdosStar :=
  DiscreteErdosStar.isCompletelyMetrizableSpace _

/-- Every continuous self-map of the star has a fixed point. -/
theorem fixedPointProperty : FixedPointProperty DoublePowerSetErdosStar :=
  DiscreteErdosStar.fixedPointProperty _

/-- The star has as many points as there are sets of subsets of the reals. -/
theorem cardinality : #DoublePowerSetErdosStar = 2 ^ ((2 : Cardinal) ^ 𝔠) :=
  (DiscreteErdosStar.mk_eq _ (by
    rw [mk_labels]
    exact ((cantor _).trans (cantor _)).le)).trans mk_labels

/-- The closed copy of the label space already exceeds two to the continuum. -/
theorem not_cardinal_le : ¬ #DoublePowerSetErdosStar ≤ 2 ^ 𝔠 := by
  rw [cardinality]
  exact (cantor _).not_ge

/-- The star is realcompact: its cardinality is below every measurable cardinal. -/
theorem realcompactSpace : RealcompactSpace DoublePowerSetErdosStar :=
  DiscreteErdosStar.realcompactSpace _ (BelowMeasurable.double_power mk_labels)

/-- The cardinality bound for T₀ spaces rules out weight at most the continuum. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum DoublePowerSetErdosStar :=
  DiscreteErdosStar.not_weightAtMostContinuum _ (by rw [mk_labels]; exact (cantor _).not_ge)

/-- The star fails the countable chain condition. -/
theorem not_ccc :
    ¬∀ S : Set (Set DoublePowerSetErdosStar),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  not_ccc_of_not_weightAtMostContinuum not_weightAtMostContinuum

end DoublePowerSetErdosStar

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.KnasterOmegaOneDispersionSpaces
section _Consolidated_003

/-!
# Non-paracompact normal dispersion-point examples over `ω₁`

This file defines three ZFC examples of non-paracompact, countably metacompact, normal spaces with
a dispersion point that are neither strongly connected nor locally connected:

1. `TopologyByExample.KnasterOmegaOneTychonoffBouquet`: the Knaster–Kuratowski bouquet over
   `ω₁ ⊕ TychonoffPlank`, which is Hausdorff, normal, not completely normal, countably
   metacompact, and not paracompact.
2. `TopologyByExample.AttachedKnasterOmegaOneBouquet`: attaching an open point specializing to the
   apex of `KnasterOmegaOneBouquet`, yielding a T₀, non-T₁, completely normal, countably
   metacompact, non-paracompact dispersion-point space.
3. `TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet`: attaching an open point
   specializing to the apex of `KnasterOmegaOneTychonoffBouquet`, yielding a T₀, non-T₁, normal,
   non-completely-normal, countably metacompact, non-paracompact dispersion-point space.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The disjoint sum of `ω₁` and the Tychonoff plank `OnePoint OmegaOne × OnePoint ℕ`. -/
abbrev OmegaOneSumTychonoffPlank : Type :=
  OmegaOne ⊕ (OnePoint OmegaOne × OnePoint ℕ)

/-- The Knaster–Kuratowski bouquet over `ω₁ ⊕ (OnePoint OmegaOne × OnePoint ℕ)`. -/
abbrev KnasterOmegaOneTychonoffBouquet : Type :=
  KnasterDowkerBouquet OmegaOneSumTychonoffPlank

namespace KnasterOmegaOneTychonoffBouquet

private theorem totallyDisconnectedBase : TotallyDisconnectedSpace OmegaOneSumTychonoffPlank := by
  have : TotallySeparatedSpace OmegaOne := totallySeparatedSpace_of_wellFoundedLT
  have : TotallySeparatedSpace (WithTop OmegaOne) := totallySeparatedSpace_of_wellFoundedLT
  have : TotallyDisconnectedSpace (OnePoint OmegaOne) :=
    (Homeomorph.totallyDisconnectedSpace_iff OmegaOnePlusOne.homeomorphWithTop).2 inferInstance
  have : TotallySeparatedSpace (Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
    totallySeparatedSpace_of_wellFoundedLT
  have : TotallyDisconnectedSpace (OnePoint ℕ) :=
    (Homeomorph.totallyDisconnectedSpace_iff TychonoffPlank.natHomeomorphIio).2 inferInstance
  exact totallyDisconnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩

private theorem normalBase : NormalSpace OmegaOneSumTychonoffPlank := by
  have : NormalSpace OmegaOne := inferInstance
  have : NormalSpace (OnePoint OmegaOne × OnePoint ℕ) := inferInstance
  exact normalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩

private theorem countablyMetacompactBase : CountablyMetacompactSpace OmegaOneSumTychonoffPlank := by
  have : CountablyMetacompactSpace OmegaOne := inferInstance
  have : CountablyMetacompactSpace (OnePoint OmegaOne × OnePoint ℕ) := inferInstance
  exact countablyMetacompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩

/-- `KnasterOmegaOneTychonoffBouquet` is nonempty. -/
theorem nonempty : Nonempty KnasterOmegaOneTychonoffBouquet := inferInstance

/-- `KnasterOmegaOneTychonoffBouquet` is nontrivial. -/
theorem nontrivial : Nontrivial KnasterOmegaOneTychonoffBouquet := inferInstance

/-- `KnasterOmegaOneTychonoffBouquet` is Hausdorff. -/
theorem t2Space : T2Space KnasterOmegaOneTychonoffBouquet := inferInstance

/-- `KnasterOmegaOneTychonoffBouquet` is normal. -/
theorem normalSpace : NormalSpace KnasterOmegaOneTychonoffBouquet := by
  have := normalBase
  exact inferInstance

/-- `KnasterOmegaOneTychonoffBouquet` is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace KnasterOmegaOneTychonoffBouquet := by
  refine KnasterDowkerBouquet.not_completelyNormalSpace_of_not fun h ↦ ?_
  exact TychonoffPlank.not_completelyNormalSpace_onePoint (completelyNormalSpace_sum_iff.1 h).2

/-- `KnasterOmegaOneTychonoffBouquet` is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace KnasterOmegaOneTychonoffBouquet := by
  have := countablyMetacompactBase
  exact inferInstance

/-- `KnasterOmegaOneTychonoffBouquet` is not paracompact. -/
theorem not_paracompactSpace : ¬ParacompactSpace KnasterOmegaOneTychonoffBouquet := fun _ ↦ by
  have hbase : ParacompactSpace OmegaOneSumTychonoffPlank :=
    (KnasterDowkerBouquet.isClosedEmbedding_base (D := OmegaOneSumTychonoffPlank)).paracompactSpace
  have : ParacompactSpace OmegaOne := (paracompactSpace_sum_iff.1 hbase).1
  exact OmegaOne.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace

/-- `KnasterOmegaOneTychonoffBouquet` has a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint KnasterOmegaOneTychonoffBouquet := by
  have := totallyDisconnectedBase
  exact inferInstance

/-- `KnasterOmegaOneTychonoffBouquet` is not strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace KnasterOmegaOneTychonoffBouquet :=
  KnasterDowkerBouquet.not_stronglyConnectedSpace

/-- `KnasterOmegaOneTychonoffBouquet` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace KnasterOmegaOneTychonoffBouquet :=
  KnasterDowkerBouquet.not_locallyConnectedSpace

/-- `KnasterOmegaOneTychonoffBouquet` has a closed point. -/
theorem hasClosedPoint : HasClosedPoint KnasterOmegaOneTychonoffBouquet :=
  ⟨KnasterDowkerBouquet.apex, isClosed_singleton⟩

end KnasterOmegaOneTychonoffBouquet

/-! ### `AttachedKnasterOmegaOneBouquet` -/

/-- `KnasterOmegaOneBouquet` with an open point specializing to its apex. -/
abbrev AttachedKnasterOmegaOneBouquet : Type :=
  PointAttachment (KnasterDowkerBouquet.apex : KnasterOmegaOneBouquet)

namespace AttachedKnasterOmegaOneBouquet

/-- `AttachedKnasterOmegaOneBouquet` is nonempty. -/
theorem nonempty : Nonempty AttachedKnasterOmegaOneBouquet :=
  ⟨PointAttachment.point _⟩

/-- `AttachedKnasterOmegaOneBouquet` is nontrivial. -/
theorem nontrivial : Nontrivial AttachedKnasterOmegaOneBouquet :=
  ⟨⟨PointAttachment.point _, PointAttachment.base _ KnasterDowkerBouquet.apex,
    fun h ↦ true_ne_false (congrArg (fun z : AttachedKnasterOmegaOneBouquet ↦ z.val.2) h)⟩⟩

/-- `AttachedKnasterOmegaOneBouquet` is T₀. -/
theorem t0Space : T0Space AttachedKnasterOmegaOneBouquet := inferInstance

/-- `AttachedKnasterOmegaOneBouquet` is not T₁. -/
theorem not_t1Space : ¬T1Space AttachedKnasterOmegaOneBouquet :=
  PointAttachment.not_t1Space _

/-- `AttachedKnasterOmegaOneBouquet` is completely normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace AttachedKnasterOmegaOneBouquet :=
  inferInstance

/-- `AttachedKnasterOmegaOneBouquet` is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace AttachedKnasterOmegaOneBouquet :=
  inferInstance

/-- `AttachedKnasterOmegaOneBouquet` is not paracompact. -/
theorem not_paracompactSpace : ¬ParacompactSpace AttachedKnasterOmegaOneBouquet := fun _ ↦
  CompactParacompactProfiles.knasterOmegaOneBouquet_not_paracompactSpace
    (PointAttachment.isClosedEmbedding_base
      (KnasterDowkerBouquet.apex : KnasterOmegaOneBouquet)).paracompactSpace

/-- `AttachedKnasterOmegaOneBouquet` has a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint AttachedKnasterOmegaOneBouquet := by
  have : TotallySeparatedSpace OmegaOne := totallySeparatedSpace_of_wellFoundedLT
  have : PreconnectedSpace KnasterOmegaOneBouquet :=
    BiconnectedSpace.toPreconnectedSpace (X := KnasterOmegaOneBouquet)
  exact PointAttachment.hasDispersionPoint _
    (KnasterDowkerBouquet.isTotallyDisconnected_compl_apex (D := OmegaOne))

/-- `AttachedKnasterOmegaOneBouquet` is not strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace AttachedKnasterOmegaOneBouquet :=
  fun _ ↦ KnasterOmegaOneBouquet.not_stronglyConnectedSpace
    (PointAttachment.stronglyConnectedSpace_base
      (KnasterDowkerBouquet.apex : KnasterOmegaOneBouquet))

/-- `AttachedKnasterOmegaOneBouquet` is not path connected. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace AttachedKnasterOmegaOneBouquet :=
  fun _ ↦ by
    have : PathPreconnectedSpace KnasterOmegaOneBouquet :=
      PointAttachment.pathPreconnectedSpace_base
        (KnasterDowkerBouquet.apex : KnasterOmegaOneBouquet)
    have : HasDispersionPoint KnasterOmegaOneBouquet :=
      KnasterOmegaOneBouquet.hasDispersionPoint
    have : TotallyPathDisconnectedSpace KnasterOmegaOneBouquet :=
      BiconnectedSpace.totallyPathDisconnectedSpace
    have : Subsingleton KnasterOmegaOneBouquet := TotallyPathDisconnectedSpace.subsingleton
    exact KnasterOmegaOneBouquet.not_locallyConnectedSpace inferInstance

/-- `AttachedKnasterOmegaOneBouquet` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace AttachedKnasterOmegaOneBouquet :=
  fun _ ↦ KnasterOmegaOneBouquet.not_locallyConnectedSpace
    (PointAttachment.locallyConnectedSpace_base
      (KnasterDowkerBouquet.apex : KnasterOmegaOneBouquet))

/-- `AttachedKnasterOmegaOneBouquet` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace AttachedKnasterOmegaOneBouquet := fun _ ↦ by
  have : ScatteredSpace KnasterOmegaOneBouquet := ScatteredSpace.of_injective
    (PointAttachment.isClosedEmbedding_base
      (KnasterDowkerBouquet.apex : KnasterOmegaOneBouquet)).injective
    (PointAttachment.continuous_base _)
  have : PreconnectedSpace KnasterOmegaOneBouquet :=
    BiconnectedSpace.toPreconnectedSpace (X := KnasterOmegaOneBouquet)
  have : Subsingleton KnasterOmegaOneBouquet := subsingleton_of_preconnected_totallyDisconnected
  exact KnasterOmegaOneBouquet.not_locallyConnectedSpace inferInstance

/-- `AttachedKnasterOmegaOneBouquet` has a closed point. -/
theorem hasClosedPoint : HasClosedPoint AttachedKnasterOmegaOneBouquet := by
  refine ⟨PointAttachment.base _ KnasterDowkerBouquet.apex, ?_⟩
  simpa only [image_singleton] using
    (PointAttachment.isClosedEmbedding_base
      (KnasterDowkerBouquet.apex : KnasterOmegaOneBouquet)).isClosedMap _ isClosed_singleton

end AttachedKnasterOmegaOneBouquet

/-! ### `AttachedKnasterOmegaOneTychonoffBouquet` -/

/-- `KnasterOmegaOneTychonoffBouquet` with an open point specializing to its apex. -/
abbrev AttachedKnasterOmegaOneTychonoffBouquet : Type :=
  PointAttachment (KnasterDowkerBouquet.apex : KnasterOmegaOneTychonoffBouquet)

namespace AttachedKnasterOmegaOneTychonoffBouquet

/-- `AttachedKnasterOmegaOneTychonoffBouquet` is nonempty. -/
theorem nonempty : Nonempty AttachedKnasterOmegaOneTychonoffBouquet :=
  ⟨PointAttachment.point _⟩

/-- `AttachedKnasterOmegaOneTychonoffBouquet` is nontrivial. -/
theorem nontrivial : Nontrivial AttachedKnasterOmegaOneTychonoffBouquet :=
  ⟨⟨PointAttachment.point _, PointAttachment.base _ KnasterDowkerBouquet.apex,
    fun h ↦ true_ne_false
      (congrArg (fun z : AttachedKnasterOmegaOneTychonoffBouquet ↦ z.val.2) h)⟩⟩

/-- `AttachedKnasterOmegaOneTychonoffBouquet` is T₀. -/
theorem t0Space : T0Space AttachedKnasterOmegaOneTychonoffBouquet := inferInstance

/-- `AttachedKnasterOmegaOneTychonoffBouquet` is not T₁. -/
theorem not_t1Space : ¬T1Space AttachedKnasterOmegaOneTychonoffBouquet :=
  PointAttachment.not_t1Space _

/-- `AttachedKnasterOmegaOneTychonoffBouquet` is normal. -/
theorem normalSpace : NormalSpace AttachedKnasterOmegaOneTychonoffBouquet := by
  have : NormalSpace KnasterOmegaOneTychonoffBouquet :=
    KnasterOmegaOneTychonoffBouquet.normalSpace
  exact inferInstance

/-- `AttachedKnasterOmegaOneTychonoffBouquet` is not completely normal. -/
theorem not_completelyNormalSpace :
    ¬CompletelyNormalSpace AttachedKnasterOmegaOneTychonoffBouquet := fun _ ↦ by
  have h := (PointAttachment.isClosedEmbedding_base
    (KnasterDowkerBouquet.apex : KnasterOmegaOneTychonoffBouquet)).isInducing.completelyNormalSpace
  exact KnasterOmegaOneTychonoffBouquet.not_completelyNormalSpace h

/-- `AttachedKnasterOmegaOneTychonoffBouquet` is countably metacompact. -/
theorem countablyMetacompactSpace :
    CountablyMetacompactSpace AttachedKnasterOmegaOneTychonoffBouquet := by
  have : CountablyMetacompactSpace KnasterOmegaOneTychonoffBouquet :=
    KnasterOmegaOneTychonoffBouquet.countablyMetacompactSpace
  exact inferInstance

/-- `AttachedKnasterOmegaOneTychonoffBouquet` is not paracompact. -/
theorem not_paracompactSpace : ¬ParacompactSpace AttachedKnasterOmegaOneTychonoffBouquet :=
  fun _ ↦ KnasterOmegaOneTychonoffBouquet.not_paracompactSpace
    (PointAttachment.isClosedEmbedding_base
      (KnasterDowkerBouquet.apex : KnasterOmegaOneTychonoffBouquet)).paracompactSpace

/-- `AttachedKnasterOmegaOneTychonoffBouquet` has a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint AttachedKnasterOmegaOneTychonoffBouquet := by
  have : TotallySeparatedSpace OmegaOne := totallySeparatedSpace_of_wellFoundedLT
  have : TotallySeparatedSpace (WithTop OmegaOne) := totallySeparatedSpace_of_wellFoundedLT
  have : TotallyDisconnectedSpace (OnePoint OmegaOne) :=
    (Homeomorph.totallyDisconnectedSpace_iff OmegaOnePlusOne.homeomorphWithTop).2 inferInstance
  have : TotallySeparatedSpace (Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
    totallySeparatedSpace_of_wellFoundedLT
  have : TotallyDisconnectedSpace (OnePoint ℕ) :=
    (Homeomorph.totallyDisconnectedSpace_iff TychonoffPlank.natHomeomorphIio).2 inferInstance
  have : TotallyDisconnectedSpace OmegaOneSumTychonoffPlank :=
    totallyDisconnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  have : HasDispersionPoint KnasterOmegaOneTychonoffBouquet :=
    KnasterOmegaOneTychonoffBouquet.hasDispersionPoint
  have : PreconnectedSpace KnasterOmegaOneTychonoffBouquet :=
    BiconnectedSpace.toPreconnectedSpace (X := KnasterOmegaOneTychonoffBouquet)
  exact PointAttachment.hasDispersionPoint _
    (KnasterDowkerBouquet.isTotallyDisconnected_compl_apex (D := OmegaOneSumTychonoffPlank))

/-- `AttachedKnasterOmegaOneTychonoffBouquet` is not strongly connected. -/
theorem not_stronglyConnectedSpace :
    ¬StronglyConnectedSpace AttachedKnasterOmegaOneTychonoffBouquet := fun _ ↦
  KnasterOmegaOneTychonoffBouquet.not_stronglyConnectedSpace
    (PointAttachment.stronglyConnectedSpace_base
      (KnasterDowkerBouquet.apex : KnasterOmegaOneTychonoffBouquet))

/-- `AttachedKnasterOmegaOneTychonoffBouquet` is not path connected. -/
theorem not_pathPreconnectedSpace :
    ¬PathPreconnectedSpace AttachedKnasterOmegaOneTychonoffBouquet := fun _ ↦ by
  have : PathPreconnectedSpace KnasterOmegaOneTychonoffBouquet :=
    PointAttachment.pathPreconnectedSpace_base
      (KnasterDowkerBouquet.apex : KnasterOmegaOneTychonoffBouquet)
  have : HasDispersionPoint KnasterOmegaOneTychonoffBouquet :=
    KnasterOmegaOneTychonoffBouquet.hasDispersionPoint
  have : TotallyPathDisconnectedSpace KnasterOmegaOneTychonoffBouquet :=
    BiconnectedSpace.totallyPathDisconnectedSpace
  have : Subsingleton KnasterOmegaOneTychonoffBouquet := TotallyPathDisconnectedSpace.subsingleton
  exact KnasterOmegaOneTychonoffBouquet.not_locallyConnectedSpace inferInstance

/-- `AttachedKnasterOmegaOneTychonoffBouquet` is not locally connected. -/
theorem not_locallyConnectedSpace :
    ¬LocallyConnectedSpace AttachedKnasterOmegaOneTychonoffBouquet := fun _ ↦
  KnasterOmegaOneTychonoffBouquet.not_locallyConnectedSpace
    (PointAttachment.locallyConnectedSpace_base
      (KnasterDowkerBouquet.apex : KnasterOmegaOneTychonoffBouquet))

/-- `AttachedKnasterOmegaOneTychonoffBouquet` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace AttachedKnasterOmegaOneTychonoffBouquet := fun _ ↦ by
  have : ScatteredSpace KnasterOmegaOneTychonoffBouquet := ScatteredSpace.of_injective
    (PointAttachment.isClosedEmbedding_base
      (KnasterDowkerBouquet.apex : KnasterOmegaOneTychonoffBouquet)).injective
    (PointAttachment.continuous_base _)
  have : HasDispersionPoint KnasterOmegaOneTychonoffBouquet :=
    KnasterOmegaOneTychonoffBouquet.hasDispersionPoint
  have : PreconnectedSpace KnasterOmegaOneTychonoffBouquet :=
    BiconnectedSpace.toPreconnectedSpace (X := KnasterOmegaOneTychonoffBouquet)
  have : Subsingleton KnasterOmegaOneTychonoffBouquet :=
    subsingleton_of_preconnected_totallyDisconnected
  exact KnasterOmegaOneTychonoffBouquet.not_locallyConnectedSpace inferInstance

/-- `AttachedKnasterOmegaOneTychonoffBouquet` has a closed point. -/
theorem hasClosedPoint : HasClosedPoint AttachedKnasterOmegaOneTychonoffBouquet := by
  refine ⟨PointAttachment.base _ KnasterDowkerBouquet.apex, ?_⟩
  simpa only [image_singleton] using
    (PointAttachment.isClosedEmbedding_base
      (KnasterDowkerBouquet.apex : KnasterOmegaOneTychonoffBouquet)).isClosedMap _
      isClosed_singleton

end AttachedKnasterOmegaOneTychonoffBouquet

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.LuzinDeletion
section _Consolidated_004

/-!
# The generic Luzin set refined by deleting countable sets

Divide a sequence of covers into blocks indexed by finite strings. On each block use the
original selection property modulo countably many points. At a child insist on capturing
one additional exceptional point outright. A fixed finite set is caught after finitely
many such corrections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace
open Cardinal (continuum aleph)

namespace TopologyByExample.LuzinDeletion

open CoverGames

/-- The generic Luzin set with the topology allowing countable deletions. -/
@[expose] noncomputable def Space : Type := GenericLuzinSpace

/-- The original subspace of the line. -/
noncomputable abbrev Base : Type := GenericLuzinSpace

/-- The topology generated by deleting countable sets from open sets. -/
@[instance_reducible] def refined : TopologicalSpace Base where
  IsOpen U := ∀ x ∈ U, ∃ V : Set GenericLuzinSpace, IsOpen V ∧ x ∈ V ∧ (V \ U).Countable
  isOpen_univ x _ := ⟨univ, isOpen_univ, mem_univ _, by simp⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨V, hv', hxv, hvc⟩ := hu x hx.1
    obtain ⟨W, hw, hxw, hwc⟩ := hv x hx.2
    refine ⟨V ∩ W, hv'.inter hw, ⟨hxv, hxw⟩, (hvc.union hwc).mono ?_⟩
    rintro y ⟨⟨hy, hz⟩, hn⟩
    exact or_iff_not_imp_left.mpr fun h ↦
      ⟨hz, fun hb ↦ h ⟨hy, fun ha ↦ hn ⟨ha, hb⟩⟩⟩
  isOpen_sUnion _ hu x hx := by
    obtain ⟨u, h, hx⟩ := mem_sUnion.mp hx
    obtain ⟨V, ho, hv, hc⟩ := hu u h x hx
    exact ⟨V, ho, hv, hc.mono (sdiff_subset_sdiff_right (subset_sUnion_of_mem h))⟩

instance : TopologicalSpace Space := refined

/-- Every countable set is closed in the refinement. -/
theorem closed : CountableSetsClosed Space := by
  change @CountableSetsClosed Base refined
  have hv : IsOpen (univ : Set Base) := isOpen_univ
  let : TopologicalSpace Base := refined
  refine ⟨fun A hA ↦ isOpen_compl_iff.mp fun x _ ↦ ⟨univ, hv, mem_univ _, ?_⟩⟩
  simpa using hA

/-- A winning strategy in the refinement would work on the original covers. -/
theorem not_strategic (ch : continuum.{0} = aleph 1) : ¬Wins .point .fin .history Space := by
  change ¬@Wins .point .fin .history Base refined
  rintro ⟨F, agree, wins⟩
  refine ForbiddenTriples.k8_1 Base inferInstance inferInstance ?_
    (GenericLuzinSpace.not_sigmaCompactSpace ch)
  refine ⟨F, agree, fun U hu ↦ wins U fun i ↦ ?_⟩
  exact ⟨(hu i).1, fun u h x hx ↦ ⟨u, (hu i).2.1 _ h, hx, by simp⟩,
    (hu i).2.2.1, (hu i).2.2.2⟩

private def approx (D : Finset Base) (U : Set (Set Base)) :=
  {v : Set Base | IsOpen v ∧ v ≠ univ ∧ ∃ u ∈ U, ↑D ⊆ u ∧ (v \ u).Countable}

private theorem legal (D : Finset Base) {U : Set (Set Base)} (hu : @Legal Base refined .omega U) :
    Legal .omega (approx D U) := by
  classical
  have aux (s : Set Base) (hs : s.Finite) : ∃ v ∈ approx D U, s ⊆ v := by
    obtain ⟨u, hm, hsub⟩ := hu.2.2.2 _ (hs.union D.finite_toSet)
    have hn : u ≠ univ := fun h ↦ hu.2.2.1 (by simp) (h ▸ hm)
    obtain ⟨x, hx⟩ := not_forall.mp (mt eq_univ_of_forall hn)
    choose! V hv hmem hc using (hu.2.1 _ hm)
    let W := ⋃ y ∈ s, V y
    have ho : IsOpen W := isOpen_biUnion fun y hy ↦ hv y (hsub (Or.inl hy))
    have hw : (W \ u).Countable := by
      apply (hs.countable.biUnion fun y hy ↦ hc y (hsub (Or.inl hy))).mono
      rintro z ⟨hz, hnz⟩
      obtain ⟨y, hy, hz⟩ := mem_iUnion₂.mp hz
      exact mem_iUnion₂.mpr ⟨y, hy, hz, hnz⟩
    refine ⟨W \ {x}, ⟨ho.sdiff isClosed_singleton, ?_, u, hm, subset_union_right.trans hsub,
      hw.mono (sdiff_subset_sdiff_left sdiff_subset)⟩, fun y hy ↦ ?_⟩
    · intro h
      exact (show x ∈ W \ {x} from h.symm ▸ mem_univ x).2 rfl
    · exact ⟨mem_iUnion₂.mpr ⟨y, hy, hmem y (hsub (Or.inl hy))⟩,
        fun h ↦ hx ((mem_singleton_iff.mp h) ▸ hsub (Or.inl hy))⟩
  obtain ⟨v, hv, -⟩ := aux _ finite_empty
  exact ⟨⟨v, hv⟩, fun _ h ↦ h.1, fun _ h ↦ h.2.1 rfl, aux⟩

private theorem block (ch : continuum.{0} = aleph 1) (D : Finset Base)
    (U : ℕ → Set (Set Base)) (hu : ∀ j, @Legal Base refined .omega (U j)) :
    ∃ (f : ℕ → Set Base) (g : ℕ → Base), (∀ j, f j ∈ U j ∧ ↑D ⊆ f j) ∧
      ∀ s : Finset Base, ∃ j, ∀ x ∈ s, x ∈ f j ∨ x ∈ range g := by
  classical
  obtain ⟨v, hv, hc⟩ := GenericLuzinSpace.sOne_omega_omega ch (fun j ↦ approx D (U j))
    (fun j ↦ legal_omega (legal D (hu j)))
  choose f hf hd he using fun j ↦ (hv j).2.2
  let b := Classical.choice (GenericLuzinSpace.nonempty ch)
  have hc' : (insert b (⋃ j, v j \ f j)).Countable := (countable_iUnion he).insert _
  obtain ⟨g, hg⟩ := hc'.exists_eq_range (insert_nonempty _ _)
  refine ⟨f, g, fun j ↦ ⟨hf j, hd j⟩, fun s ↦ ?_⟩
  obtain ⟨_, ⟨j, rfl⟩, hs⟩ := hc.2.finite_subset s
  refine ⟨j, fun x hx ↦ or_iff_not_imp_left.mpr fun h ↦ ?_⟩
  rw [← hg]
  exact Or.inr (mem_iUnion.mpr ⟨j, hs hx, h⟩)

private def forced [DecidableEq Base] (g : List ℕ → Finset Base → ℕ → Base) :
    List ℕ → Finset Base
  | [] => ∅
  | i :: a => insert (g a (forced g a) i) (forced g a)

private theorem pickAll (ch : continuum.{0} = aleph 1)
    (U : ℕ → Set (Set Base)) (hu : ∀ j, @Legal Base refined .omega (U j)) :
    ∃ F : ℕ → Set Base, (∀ j, F j ∈ U j) ∧ ∀ s : Finset Base, ∃ j, ↑s ⊆ F j := by
  classical
  let e := Denumerable.eqv (List ℕ × ℕ)
  choose f g hf hc using fun (a : List ℕ) (D : Finset Base) ↦
    block ch D (fun j ↦ U (e (a, j))) (fun j ↦ hu _)
  let F (j : ℕ) := f (e.symm j).1 (forced g (e.symm j).1) (e.symm j).2
  have hit (s : Finset Base) (a : List ℕ) : ∃ j, ↑s ∪ (forced g a : Set Base) ⊆ F j := by
    induction s using Finset.strongInductionOn generalizing a with
    | _ s ih =>
      obtain ⟨j, hj⟩ := hc a (forced g a) s
      by_cases h : ↑s ⊆ f a (forced g a) j
      · refine ⟨e (a, j), ?_⟩
        simp only [F, Equiv.symm_apply_apply]
        exact union_subset h (hf a _ j).2
      obtain ⟨x, hx, ho⟩ := not_subset.mp h
      obtain ⟨i, hi⟩ := (hj x hx).resolve_left ho
      obtain ⟨l, hl⟩ := ih _ (Finset.erase_ssubset hx) (i :: a)
      rw [forced, hi, Finset.coe_insert] at hl
      refine ⟨l, fun y hy ↦ hl ?_⟩
      rcases hy with hy | hy
      · by_cases he : y = x
        · exact Or.inr (Or.inl he)
        · exact Or.inl (Finset.mem_erase.mpr ⟨he, hy⟩)
      · exact Or.inr (Or.inr hy)
  refine ⟨F, fun j ↦ ?_, fun s ↦ ?_⟩
  · simpa only [F, Prod.mk.eta, Equiv.apply_symm_apply] using
      (hf (e.symm j).1 (forced g (e.symm j).1) (e.symm j).2).1
  obtain ⟨j, hj⟩ := hit s []
  exact ⟨j, subset_union_left.trans hj⟩

/-- Under CH the refinement retains the ω-Rothberger property. -/
theorem omega (ch : continuum.{0} = aleph 1) : Wins .omega .one .sequence Space := by
  classical
  change @Wins .omega .one .sequence Base refined
  choose! F hf hc using pickAll ch
  let : TopologicalSpace Base := refined
  refine ⟨fun U j ↦ {F U j}, fun U V _ he ↦ ?_, fun U hu ↦ ?_⟩
  · rw [show U = V from funext fun i ↦ he i trivial]
  refine ⟨fun j ↦ ⟨singleton_subset_iff.mpr (hf U hu j), _, rfl⟩, fun s hs ↦ ?_⟩
  change s.Finite at hs
  obtain ⟨j, hj⟩ := hc U hu hs.toFinset
  exact ⟨_, mem_iUnion.mpr ⟨j, rfl⟩, by simpa using hj⟩

end TopologyByExample.LuzinDeletion

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.RationalSlopeErdos
section _Consolidated_005

/-!
# A meagre realcompact space with a dispersion point

Let `E` be the complete Erdős space with its point at infinity `p`, a connected separable metric
space in which `p` is a dispersion point. The witness is the subspace of `E × ℝ` of the points
`(e, dist e p * q)` with `q` rational. For each rational `q` the points with second coordinate
`dist e p * q` form a closed copy `C q` of `E` through `(p, 0)`, so the witness is connected.

Away from `(p, 0)` the continuous maps `(e, t) ↦ t / dist e p` (with rational values) and
`(e, t) ↦ e` (with values in `E \ {p}`) separate points and have totally disconnected targets, so
`(p, 0)` is a dispersion point. Each copy `C q` is closed with empty interior, since changing `q`
slightly, or moving `e` towards `p` on another copy, approaches every point from outside `C q`; so
the witness is a countable union of nowhere dense sets. It is a separable metric space of
cardinality at most `𝔠`, hence realcompact.

The declarations are in the namespace `TopologyByExample.RationalSlopeErdos`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Cardinal

namespace TopologyByExample.RationalSlopeErdos

/-- The complete Erdős space with its point at infinity. -/
abbrev E : Type := CompleteErdosInfinity

/-- The point at infinity. -/
noncomputable abbrev p : E := CompleteErdosInfinity.point

/-- The points `(e, dist e p * q)` with `q` rational. -/
def carrier : Set (E × ℝ) := {z | ∃ q : ℚ, z.2 = dist z.1 p * q}

/-- The witness. -/
abbrev Space : Type := carrier

/-- The copy of `E` with ratio `q`. -/
noncomputable def copy (q : ℚ) (e : E) : Space := ⟨(e, dist e p * q), q, rfl⟩

/-- Each copy is a continuous image of `E`. -/
theorem continuous_copy (q : ℚ) : Continuous (copy q) :=
  (continuous_id.prodMk ((continuous_id.dist continuous_const).mul continuous_const)).subtype_mk _

/-- The common point of all copies. -/
noncomputable def tip : Space := copy 0 p

/-- All copies pass through the tip. -/
theorem copy_p (q : ℚ) : copy q p = tip := by
  simp [copy, tip]

/-- The point at infinity is not isolated in `E`. -/
theorem p_mem_closure : p ∈ closure ({p}ᶜ : Set E) := by
  by_contra h
  have hopen : IsOpen ({p} : Set E) := by
    rw [← compl_compl ({p} : Set E), isOpen_compl_iff, ← closure_eq_iff_isClosed]
    refine (closure_minimal subset_rfl ?_).antisymm subset_closure
    rw [← isOpen_compl_iff, compl_compl, isOpen_iff_mem_nhds]
    intro x hx
    rw [mem_singleton_iff] at hx
    subst hx
    rw [mem_closure_iff_nhds] at h
    push Not at h
    obtain ⟨t, ht, hte⟩ := h
    exact mem_of_superset ht fun y hy ↦ by
      by_contra hyp
      exact (eq_empty_iff_forall_notMem.1 hte) y ⟨hy, hyp⟩
  have := (isClopen_iff.1 ⟨isClosed_singleton, hopen⟩).resolve_left (singleton_nonempty p).ne_empty
  have hx : CompleteErdosInfinity.ofErdos 0 ∈ ({p} : Set E) := this ▸ mem_univ _
  exact CompleteErdosInfinity.ofErdos_ne_point 0 hx

/-- The witness is the union of the copies. -/
theorem iUnion_range_copy : ⋃ q : ℚ, range (copy q) = Set.univ := by
  refine eq_univ_of_forall fun z ↦ ?_
  obtain ⟨⟨e, t⟩, q, hq⟩ := z
  exact mem_iUnion.2 ⟨q, e, Subtype.ext (Prod.ext rfl hq.symm)⟩

/-- The witness is connected. -/
theorem preconnectedSpace : PreconnectedSpace Space := by
  refine ⟨?_⟩
  rw [← iUnion_range_copy]
  exact isPreconnected_iUnion ⟨tip, mem_iInter.2 fun q ↦ ⟨p, copy_p q⟩⟩
    fun q ↦ isPreconnected_range (continuous_copy q)

/-- Away from the tip, the first coordinate differs from `p`. -/
theorem fst_ne_p {z : Space} (hz : z ≠ tip) : z.val.1 ≠ p := by
  intro h
  obtain ⟨⟨e, t⟩, q, hq⟩ := z
  simp only at h hq
  subst h
  exact hz (Subtype.ext (Prod.ext rfl (by simpa [tip, copy] using hq)))

/-- The complement of the tip is totally disconnected. -/
theorem isTotallyDisconnected_compl_tip : IsTotallyDisconnected ({tip}ᶜ : Set Space) := by
  intro A hA hpre
  -- the ratio is constant on `A`
  let r : Space → ℝ := fun z ↦ z.val.2 / dist z.val.1 p
  have hr : ContinuousOn r {tip}ᶜ := by
    refine ContinuousOn.div (continuous_snd.comp continuous_subtypeVal).continuousOn
      ((continuous_fst.comp continuous_subtypeVal).dist continuous_const).continuousOn ?_
    intro z hz
    exact dist_ne_zero.2 (fst_ne_p hz)
  have hrat : r '' A ⊆ range ((↑) : ℚ → ℝ) := by
    rintro _ ⟨z, hzA, rfl⟩
    obtain ⟨⟨e, t⟩, q, hq⟩ := z
    have hne : dist e p ≠ 0 := dist_ne_zero.2 (fst_ne_p (hA hzA))
    refine ⟨q, ?_⟩
    simp only [r] at hq ⊢
    rw [hq, mul_div_cancel_left₀ _ hne]
  have hrsub : (r '' A).Subsingleton :=
    (countable_range ((↑) : ℚ → ℝ)).isTotallyDisconnected _ hrat ((hpre.image r (hr.mono hA)))
  -- the first coordinate is constant on `A`
  have hfsub : ((fun z : Space ↦ z.val.1) '' A).Subsingleton :=
    CompleteErdosInfinity.isTotallyDisconnected_compl_point _
      (by rintro _ ⟨z, hzA, rfl⟩; exact fst_ne_p (hA hzA))
      (hpre.image _ (continuous_fst.comp continuous_subtypeVal).continuousOn)
  intro z hz w hw
  have h1 : z.val.1 = w.val.1 := hfsub ⟨z, hz, rfl⟩ ⟨w, hw, rfl⟩
  have h2 : r z = r w := hrsub ⟨z, hz, rfl⟩ ⟨w, hw, rfl⟩
  have hne : dist z.val.1 p ≠ 0 := dist_ne_zero.2 (fst_ne_p (hA hz))
  simp only [r, h1] at h2
  rw [← h1] at h2
  refine Subtype.ext (Prod.ext h1 ?_)
  have := congrArg (· * dist z.val.1 p) h2
  simpa [div_mul_cancel₀ _ hne] using this

/-- The tip is a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint Space :=
  { preconnectedSpace with exists_point := ⟨tip, isTotallyDisconnected_compl_tip⟩ }

/-- The witness is realcompact. -/
theorem realcompactSpace : RealcompactSpace Space := by
  refine realcompactSpace_of_metrizable_of_belowMeasurable (BelowMeasurable.two_continuum ?_)
  exact cardinal_mk_le_continuum_of_secondCountable_t0.trans (cantor 𝔠).le

/-- Each copy is closed with empty interior. -/
theorem isNowhereDense_range_copy (q : ℚ) : IsNowhereDense (range (copy q)) := by
  have hrange : range (copy q) = {z : Space | z.val.2 = dist z.val.1 p * q} := by
    ext z
    refine ⟨?_, fun h ↦ ⟨z.val.1, Subtype.ext (Prod.ext rfl h.symm)⟩⟩
    rintro ⟨e, rfl⟩
    rfl
  have hcl : IsClosed (range (copy q)) := by
    rw [hrange]
    exact isClosed_eq (continuous_snd.comp continuous_subtypeVal)
      (((continuous_fst.comp continuous_subtypeVal).dist continuous_const).mul continuous_const)
  rw [hcl.isNowhereDense_iff, eq_empty_iff_forall_notMem]
  intro z hz
  obtain ⟨W, hWsub, hWo, hzW⟩ := mem_interior.1 hz
  obtain ⟨⟨e, t⟩, q₀, hq₀⟩ := z
  by_cases he : e = p
  · -- approach the tip along another copy
    subst he
    obtain ⟨u, hu, hut⟩ := mem_closure_iff_seq_limit.1 p_mem_closure
    have hz' : (⟨(p, t), q₀, hq₀⟩ : Space) = tip := Subtype.ext (Prod.ext rfl (by
      simpa [tip, copy] using hq₀))
    have hlim : Tendsto (fun n ↦ copy (q + 1) (u n)) atTop (𝓝 tip) := by
      rw [← copy_p (q + 1)]
      exact ((continuous_copy (q + 1)).tendsto p).comp hut
    rw [hz'] at hzW
    obtain ⟨n, hn⟩ := (hlim.eventually (hWo.mem_nhds hzW)).exists
    have hmem : copy (q + 1) (u n) ∈ {z : Space | z.val.2 = dist z.val.1 p * q} :=
      hrange ▸ hWsub hn
    have hd : dist (u n) p ≠ 0 := dist_ne_zero.2 (hu n)
    change dist (u n) p * ((q + 1 : ℚ) : ℝ) = dist (u n) p * q at hmem
    have h3 : ((q + 1 : ℚ) : ℝ) = q := mul_left_cancel₀ hd hmem
    have h4 : (q + 1 : ℚ) = q := by exact_mod_cast h3
    linarith
  · -- change the ratio slightly
    have hd : dist e p ≠ 0 := dist_ne_zero.2 he
    have hzq : (⟨(e, t), q₀, hq₀⟩ : Space) = copy q₀ e := Subtype.ext (Prod.ext rfl hq₀)
    have hzq' : (⟨(e, t), q₀, hq₀⟩ : Space) ∈ range (copy q) := hWsub hzW
    have hq : q₀ = q := by
      obtain ⟨e', he'⟩ := hzq'
      have h1 := congrArg (fun z : Space ↦ z.val) he'
      simp only [copy, Prod.mk.injEq] at h1
      obtain ⟨rfl, h2⟩ := h1
      exact_mod_cast (mul_left_cancel₀ hd (h2.trans hq₀)).symm
    subst hq
    -- the copies with ratio `q + 1 / (n + 1)` approach the point
    let qn : ℕ → ℚ := fun n ↦ q₀ + 1 / (n + 1)
    have hqn : Tendsto (fun n ↦ ((qn n : ℚ) : ℝ)) atTop (𝓝 q₀) := by
      have h := (tendsto_const_nhds (x := (q₀ : ℝ))).add
        (tendsto_one_div_add_atTop_nhds_zero_nat : Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) atTop
          (𝓝 0))
      rw [add_zero] at h
      refine h.congr fun n ↦ ?_
      simp [qn]
    have hlim : Tendsto (fun n ↦ (⟨(e, dist e p * qn n), qn n, rfl⟩ : Space)) atTop
        (𝓝 ⟨(e, t), q₀, hq₀⟩) := by
      refine tendsto_subtype_rng.2 ?_
      refine tendsto_const_nhds.prodMk_nhds ?_
      have hq₀' : t = dist e p * q₀ := hq₀
      rw [hq₀']
      exact tendsto_const_nhds.mul hqn
    obtain ⟨n, hn⟩ := (hlim.eventually (hWo.mem_nhds hzW)).exists
    obtain ⟨e', he'⟩ := hWsub hn
    have h1 := congrArg (fun z : Space ↦ z.val) he'
    simp only [copy, Prod.mk.injEq] at h1
    obtain ⟨rfl, h2⟩ := h1
    have : ((qn n : ℚ) : ℝ) = q₀ := (mul_left_cancel₀ hd h2).symm
    have hqq : qn n = q₀ := by exact_mod_cast this
    have h3 : (1 : ℚ) / (n + 1) > 0 := by positivity
    simp only [qn] at hqq
    linarith

/-- The witness is meagre in itself. -/
theorem isMeagre_univ : IsMeagre (Set.univ : Set Space) := by
  rw [← iUnion_range_copy]
  exact isMeagre_iUnion fun q ↦ (isNowhereDense_range_copy q).isMeagre

end TopologyByExample.RationalSlopeErdos

end

end _Consolidated_005
