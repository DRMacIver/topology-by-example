/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.Diamond
public import TopologyByExample.Axioms.Independence.PFA
public import TopologyByExample.Axioms.Independence.SigmaCentred
public import TopologyByExample.Axioms.PFAConsequences
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.Conditional.UnderDiamond
public import TopologyByExample.OpenProblems.Conditional.UnderMartinsAxiom
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups1Part02
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedOtherPropertiesPart02
public import TopologyByExample.OpenProblems.Resolved.Helpers.OcaTrivial
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer035
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer049
public import TopologyByExample.OpenProblems.Resolved.SelectionAndRealsPart02
public import TopologyByExample.OpenProblems.Resolved.SpmAndArxivSurveys
import all TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN
public import TopologyByExample.Spaces.CompactHausdorffBatch7GruenhageNyikos
public import TopologyByExample.Spaces.NiemytzkiOver
public import TopologyByExample.Theorems.BetaNatPermutations
public import TopologyByExample.Theorems.CompactHausdorffBatch14PFA
import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactSequenceClosure
public import TopologyByExample.Theorems.CompactSequentiality
public import TopologyByExample.Theorems.Consolidated.GeneralLayer011
public import TopologyByExample.Theorems.Consolidated.GeneralLayer012
public import TopologyByExample.Theorems.Consolidated.GeneralLayer013
public import TopologyByExample.Theorems.SparseTwin003

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer036`

DAG-level domain-clustered bundle of 9 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CompactSequenceClosure.lean
section _Consolidated_001

/-!
# Sequential compactness by bounding the closure of a sequence

The Nyikos–Soukup–Veličković coloring only uses ℵ₁ codes. Thus the restricted
coloring axiom available in Model 12 suffices to give countable tightness on
each separable completely normal compactum. Apply Dow–Juhász on the closure
of a sequence, then the tower bound there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Function Cardinal
open scoped TopologyByExample

namespace TopologyByExample.OpenProblems.Conditional.OtherProperties

open FrontierMined CompactHausdorff Forcing

/-- The same two hypotheses give opposite answers to each of 1342, 1343 and 4870.
The model certificate concerns the hypotheses, with the negative side relative to a
ground model carrying a supercompact cardinal. -/
theorem sequenceClosureSplit :
    (OrdinalCombinatorics.Diamond →
      ChZfcBoundary04CountTightAndNotSeqCompact ∧ ChZfcBoundary05NotSeqCompactAndT5 ∧
      OtherPropsFrontier17T5AndCompactAndNotSeqCompact) ∧
    ((SetTheory.PFA ∧ towerNumber = 𝔠 ∧ SetTheory.OCAAleph1) →
      ¬ ChZfcBoundary04CountTightAndNotSeqCompact ∧ ¬ ChZfcBoundary05NotSeqCompactAndT5 ∧
      ¬ OtherPropsFrontier17T5AndCompactAndNotSeqCompact) := by
  constructor
  · intro h
    exact ⟨⟨Fedorchuk.Space h, inferInstance, inferInstance, inferInstance,
      Fedorchuk.countablyTightSpace h, Fedorchuk.not_seqCompactSpace h⟩,
      op1343_of_diamond h, op4870_iff_1343.mpr (op1343_of_diamond h)⟩
  · rintro ⟨hp, ht, ho⟩
    have hn : ¬ ChZfcBoundary05NotSeqCompactAndT5 := by
      rintro ⟨X, _, _, _, hs, _⟩
      exact hs (seqCompact_of_pfa_tower_coloring hp ht ho)
    refine ⟨?_, hn, mt op4870_iff_1343.mp hn⟩
    rintro ⟨X, _, _, _, _, hs⟩
    exact hs (seqCompact_of_pfa_tower_tight hp ht)

end TopologyByExample.OpenProblems.Conditional.OtherProperties

end

end _Consolidated_001

-- Source: NiemytzkiQSet.lean
section _Consolidated_002

/-!
# The Niemytzki plane over a `Q`-set of size `ℵ₁`

Under `MA(σ-centred) + ¬CH` every set of reals of size `ℵ₁` is a `Q`-set (Silver), so the
Niemytzki plane over such a set is a perfectly normal (hence normal and countably paracompact),
separable, first-countable Hausdorff space whose `x`-axis is a closed discrete set of size `ℵ₁`.
By separability no uncountable family of disjoint open sets exists, so the axis cannot be
separated, and the extent `ℵ₁` exceeds the cellularity `ℵ₀`.

This refutes, in a model of `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂` (certified by
`TopologyByExample.Forcing.model7aConsistentWithZFC`), the statements of TBE-OP-1257, 1700,
3688, 3689 and 4256, so their negations are consistent.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.NiemytzkiQSet

open TopologyByExample.SetTheory TopologyByExample.SuslinLine
open EncyclopediaAndHandbook
  (JonesInequalityCountablyParacompactSeparableNoUncountableClosedDiscrete)

/-- Under `MA(σ-centred) + ¬CH` there is a `Q`-set of reals of size `ℵ₁`. -/
theorem exists_isRealQSet_mk_eq_aleph_one (hMA : MartinsAxiomSigmaCentredFull)
    (hCH : ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1)) :
    ∃ A : Set ℝ, IsRealQSet A ∧ #A = Cardinal.aleph 1 := by
  obtain ⟨A, hA⟩ := Cardinal.le_mk_iff_exists_set.1
    (Cardinal.mk_real ▸ Cardinal.aleph_one_le_continuum : Cardinal.aleph 1 ≤ #ℝ)
  exact ⟨A, fun S hS ↦ GruenhageNyikos.exists_fSigma_of_maSigmaCentred_not_ch hMA hCH hA.le hS,
    hA⟩

variable {A : Set ℝ}

/-- In a separable space, a closed discrete set separated by disjoint open sets is countable. -/
theorem countable_of_separated {X : Type} [TopologicalSpace X] [SeparableSpace X] {D : Set X}
    (U : D → Set X) (hU : ∀ x : D, IsOpen (U x) ∧ (x : X) ∈ U x)
    (hdisj : Pairwise fun x y ↦ Disjoint (U x) (U y)) : #D ≤ Cardinal.aleph0 := by
  have : Countable D := Pairwise.countable_of_isOpen_disjoint hdisj (fun x ↦ (hU x).1)
    fun x ↦ ⟨x, (hU x).2⟩
  exact Cardinal.mk_le_aleph0

/-- The axis of the Niemytzki plane over a set of size `ℵ₁` cannot be separated by disjoint open
sets. -/
theorem not_separated_axisOver (hA : #A = Cardinal.aleph 1) :
    ¬ ∃ U : NiemytzkiOver.axisOver A → Set (NiemytzkiOver A),
      (∀ x : NiemytzkiOver.axisOver A, IsOpen (U x) ∧ (x : NiemytzkiOver A) ∈ U x) ∧
        Pairwise (fun x y ↦ Disjoint (U x) (U y)) := by
  rintro ⟨U, hU, hdisj⟩
  have h := countable_of_separated U hU hdisj
  rw [NiemytzkiOver.mk_axisOver, hA] at h
  exact absurd h (not_le.2 Cardinal.aleph0_lt_aleph_one)

/-- The Model 7a hypotheses give the Niemytzki plane over a `Q`-set of size `ℵ₁`. -/
theorem exists_qSet (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ∃ A : Set ℝ, IsRealQSet A ∧ #A = Cardinal.aleph 1 :=
  exists_isRealQSet_mk_eq_aleph_one h.2.1 h.2.2.1

/-- TBE-OP-1257: in a model of `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂` there is a regular separable
countably paracompact space with an uncountable closed discrete set. -/
theorem not_op1257 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ JonesInequalityCountablyParacompactSeparableNoUncountableClosedDiscrete := by
  intro hP
  obtain ⟨A, hQ, hA⟩ := exists_qSet h
  have hc := hP (NiemytzkiOver A) inferInstance inferInstance inferInstance
    (NiemytzkiOver.countablyParacompactSpace hQ) _ NiemytzkiOver.isClosed_axisOver
    NiemytzkiOver.isDiscrete_axisOver
  have h1 : #(NiemytzkiOver.axisOver A) ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.2 hc.to_subtype
  rw [NiemytzkiOver.mk_axisOver, hA] at h1
  exact absurd h1 (not_le.2 Cardinal.aleph0_lt_aleph_one)

/-- TBE-OP-1700: in a model of `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂` there is a separable
first-countable countably paracompact Hausdorff space that is not collectionwise Hausdorff. -/
theorem not_op1700 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ Opit1SetTheoretic.TallSeparableCountablyParacompactCwn := by
  intro hP
  obtain ⟨A, hQ, hA⟩ := exists_qSet h
  exact not_separated_axisOver hA (hP (NiemytzkiOver A) inferInstance inferInstance inferInstance
    (NiemytzkiOver.countablyParacompactSpace hQ) _ NiemytzkiOver.isClosed_axisOver
    NiemytzkiOver.isDiscrete_axisOver)

/-- TBE-OP-3688: in a model of `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂` there is a normal
first-countable `T₁` space with a closed discrete set of size `ℵ₁` that cannot be separated. -/
theorem not_op3688 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ Opit1SetTheoretic.WatsonDiamondAllStationaryNormalFcAlephOneCwh := by
  intro hP
  obtain ⟨A, hQ, hA⟩ := exists_qSet h
  exact not_separated_axisOver hA (hP (NiemytzkiOver A) (NiemytzkiOver.normalSpace hQ)
    inferInstance inferInstance _ NiemytzkiOver.isClosed_axisOver
    NiemytzkiOver.isDiscrete_axisOver (by rw [NiemytzkiOver.mk_axisOver, hA]))

/-- TBE-OP-3689: in a model of `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂` there is a countably
paracompact first-countable Hausdorff space with a closed discrete set of size `ℵ₁` that cannot be
separated. -/
theorem not_op3689 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ Opit1SetTheoretic.WatsonDiamondStarCountablyParacompactFcAlephOneCwh := by
  intro hP
  obtain ⟨A, hQ, hA⟩ := exists_qSet h
  exact not_separated_axisOver hA (hP (NiemytzkiOver A) inferInstance inferInstance
    (NiemytzkiOver.countablyParacompactSpace hQ) _ NiemytzkiOver.isClosed_axisOver
    NiemytzkiOver.isDiscrete_axisOver (by rw [NiemytzkiOver.mk_axisOver, hA]))

/-- TBE-OP-4256: in a model of `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂` there is a countably
paracompact first-countable Hausdorff space whose extent exceeds its cellularity. -/
theorem not_op4256 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ Opit1SetTheoretic.WatsonInjectiveContinuumCountablyParacompactFcExtentLeCellularity := by
  intro hP
  obtain ⟨A, hQ, hA⟩ := exists_qSet h
  have hle := hP (NiemytzkiOver A) inferInstance inferInstance
    (NiemytzkiOver.countablyParacompactSpace hQ)
  have hc : topCellularity (NiemytzkiOver A) ≤ Cardinal.aleph0 :=
    TbeOp1917.topCellularity_le_aleph0 _
  have he : Cardinal.aleph 1 ≤ topExtent (NiemytzkiOver A) := by
    refine le_csSup ⟨#(NiemytzkiOver A), ?_⟩ ⟨_, NiemytzkiOver.isClosed_axisOver,
      NiemytzkiOver.isDiscrete_axisOver, by rw [NiemytzkiOver.mk_axisOver, hA]⟩
    rintro κ ⟨D, -, -, rfl⟩
    exact Cardinal.mk_set_le D
  have := (le_max_right _ _ |>.trans' he).trans (hle.trans (max_le le_rfl hc))
  exact absurd this (not_le.2 Cardinal.aleph0_lt_aleph_one)

end TopologyByExample.OpenProblems.Solutions.NiemytzkiQSet

end

end _Consolidated_002

-- Source: PerfectNormal/Reductions.lean
section _Consolidated_003

/-!
# Fourteen perfectly normal space questions reduce to three sentences

The noncompactness questions TBE-OP-4862–4867 and 4871–4872 are equivalent.
TBE-OP-4826, 4829, 4945 and 5001 reduce to the compact nonseparability question.
TBE-OP-4827 and 4828 ask for nonseparability under countable or sequential compactness.

The equivalences are in the ambient universe. The last section makes each faithfulness
proof explicit. The companion modules `Independence` and `Nonseparable` use
`IndependentOfZFC.congr` to transfer the three certificates to the other eleven questions.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open Set Topology TopologicalSpace

open FrontierMined TopologyByExample.Forcing

variable {X : Type} [TopologicalSpace X]

private theorem seq_of_countablyCompact [PerfectlyNormalSpace X] [CountablyCompactSpace X] :
    SeqCompactSpace X := by
  have : FirstCountableTopology X :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  infer_instance

private theorem not_lindelof [CountablyCompactSpace X] (hn : ¬ CompactSpace X) :
    ¬ LindelofSpace X :=
  fun _ ↦ hn ⟨IsLindelof.isCompact CountablyCompactSpace.isCountablyCompact_univ isLindelof_univ⟩

/-- The three covering properties agree in the countably compact setting. -/
theorem op4862 :
    OtherPropsFrontier08T6AndNotLindelofAndCountCompact ↔
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  constructor
  · rintro ⟨Y, _, h, hn, hc⟩
    exact ⟨Y, inferInstance, h, fun _ ↦ hn inferInstance, hc⟩
  · rintro ⟨Y, _, h, hn, hc⟩
    exact ⟨Y, inferInstance, h, not_lindelof hn, hc⟩

/-- First countability supplies the stronger compactness condition. -/
theorem op4863 :
    OtherPropsFrontier09T6AndNotLindelofAndSeqCompact ↔
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  rw [← op4862]
  constructor
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, inferInstance⟩
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, seq_of_countablyCompact⟩

/-- A perfectly normal countably compact space is sequentially compact. -/
theorem op4865 :
    OtherPropsFrontier11T6AndNotCompactAndSeqCompact ↔
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  constructor
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, inferInstance⟩
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, seq_of_countablyCompact⟩

/-- Noncompactness suffices to rule out σ-compactness. -/
theorem op4866 :
    OtherPropsFrontier12T6AndNotSigmaCompactAndCountCompact ↔
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  constructor
  · rintro ⟨Y, _, h, hn, hc⟩
    exact ⟨Y, inferInstance, h, fun _ ↦ hn inferInstance, hc⟩
  · rintro ⟨Y, _, h, hn, hc⟩
    exact ⟨Y, inferInstance, h, fun _ ↦ not_lindelof hn inferInstance, hc⟩

/-- The sequential version of the σ-compactness question. -/
theorem op4867 :
    OtherPropsFrontier13T6AndNotSigmaCompactAndSeqCompact ↔
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  rw [← op4866]
  constructor
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, inferInstance⟩
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, seq_of_countablyCompact⟩

/-- A cone converts failure of compactness into failure of weak local compactness. -/
theorem op4871 :
    OtherPropsFrontier20T6AndCountCompactAndNotWlc ↔
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  constructor
  · rintro ⟨Y, _, h, hc, hn⟩
    exact ⟨Y, inferInstance, h, fun _ ↦ hn inferInstance, hc⟩
  · rintro ⟨Y, _, h, hn, hc⟩
    have : Nonempty Y := by
      by_contra! he
      exact hn inferInstance
    exact ⟨UniformCone Y, inferInstance, UniformCone.perfectlyNormalSpace_iff.2 h,
      UniformCone.countablyCompactSpace_iff.2 hc,
      fun hw ↦ hn (UniformCone.weaklyLocallyCompactSpace_iff.1 hw)⟩

/-- The cone reduction also yields sequential compactness. -/
theorem op4872 :
    OtherPropsFrontier21T6AndSeqCompactAndNotWlc ↔
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  rw [← op4871]
  constructor
  · rintro ⟨Y, _, h, _, hn⟩
    exact ⟨Y, inferInstance, h, inferInstance, hn⟩
  · rintro ⟨Y, _, h, _, hn⟩
    exact ⟨Y, inferInstance, h, seq_of_countablyCompact, hn⟩

/-- A σ-compact nonseparable space has a compact nonseparable subspace. -/
theorem op4826 :
    OtherPropsFrontier14T6AndNotSeparableAndSigmaCompact ↔
    OtherPropsFrontier23T6AndNotSeparableAndCompact := by
  constructor
  · rintro ⟨Y, _, h, hn, hc⟩
    by_contra he
    apply hn
    apply separableSpace_of_sigmaCompactSpace
    intro K hK
    by_contra hk
    exact he ⟨K, inferInstance, inferInstance, hk, isCompact_iff_compactSpace.mp hK⟩
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, inferInstance⟩

/-- Taking the separation quotient preserves nonseparability and perfect normality. -/
theorem op4945 :
    CompactHausdorffFrontierNotSeparablePerfectlyNormal ↔
    OtherPropsFrontier23T6AndNotSeparableAndCompact := by
  constructor
  · rintro ⟨Y, _, hc, _, h, hn⟩
    exact ⟨Y, inferInstance, h, hn, hc⟩
  · rintro ⟨Y, _, h, hn, hc⟩
    exact ⟨SeparationQuotient Y, inferInstance, inferInstance, inferInstance, inferInstance,
      fun _ ↦ hn SeparationQuotient.separableSpace_of_separableSpace⟩

/-- The countable and sequential variants of nonseparability coincide. -/
theorem op4828 :
    OtherPropsFrontier19T6AndNotSeparableAndSeqCompact ↔
    OtherPropsFrontier18T6AndNotSeparableAndCountCompact := by
  constructor
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, inferInstance⟩
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, seq_of_countablyCompact⟩

/-- A compact nonseparable example also settles the countably compact case. -/
theorem op4827_of_op4829 :
    OtherPropsFrontier23T6AndNotSeparableAndCompact →
    OtherPropsFrontier18T6AndNotSeparableAndCountCompact := by
  rintro ⟨Y, _, h, hn, _⟩
  exact ⟨Y, inferInstance, h, hn, inferInstance⟩

/-- The only possible discrepancy between the separability questions forces 4864. -/
theorem op4829_or_op4864_of_op4827 :
    OtherPropsFrontier18T6AndNotSeparableAndCountCompact →
    OtherPropsFrontier23T6AndNotSeparableAndCompact ∨
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  rintro ⟨Y, _, h, hn, hc⟩
  by_cases hK : CompactSpace Y
  · exact Or.inl ⟨Y, inferInstance, h, hn, hK⟩
  · exact Or.inr ⟨Y, inferInstance, h, hK, hc⟩

/-- Countable tightness lets a countable dense set in the closure be approximated from within. -/
theorem separable_of_closure [CountablyTightSpace X] (A : Set X)
    [SeparableSpace (closure A)] : SeparableSpace A := by
  obtain ⟨D, hDc, hDA, hD⟩ := exists_countable_dense_subset (closure A)
  choose C hCA hCc hmem using fun d : D ↦ CountablyTightSpace.out A d.val (hDA d.property)
  let : Countable D := hDc.to_subtype
  let T := ⋃ d : D, C d
  have hT : T.Countable := countable_iUnion hCc
  have hTA : T ⊆ A := iUnion_subset hCA
  have hDT : D ⊆ closure T := fun d hd ↦
    closure_mono (subset_iUnion C ⟨d, hd⟩) (hmem ⟨d, hd⟩)
  have hAT : A ⊆ closure T := subset_closure.trans (hD.trans
    (closure_minimal hDT isClosed_closure))
  refine ⟨⟨Subtype.val ⁻¹' T, hT.preimage Subtype.val_injective, fun x ↦ ?_⟩⟩
  rw [closure_subtype, Subtype.image_preimage_val, inter_eq_right.mpr hTA]
  exact hAT x.property

/-- The closure of a nonseparable subspace of a perfectly normal compactum is a witness. -/
theorem op5001 :
    CompactHausdorffRowMUA2x006PerfectlyNormalAndNotHereditarilySeparable ↔
    OtherPropsFrontier23T6AndNotSeparableAndCompact := by
  rw [← op4945]
  constructor
  · rintro ⟨Y, _, hc, hn, h, ht⟩
    have : FirstCountableTopology Y :=
      firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
    have : CountablyTightSpace Y := CompactHausdorff.sequential_countablyTight
    by_contra he
    refine hn ⟨fun A ↦ ?_⟩
    have : SeparableSpace (closure A) := by
      by_contra ha
      exact he ⟨closure A, inferInstance, isCompact_iff_compactSpace.mp isClosed_closure.isCompact,
        inferInstance, inferInstance, ha⟩
    exact separable_of_closure A
  · rintro ⟨Y, _, hc, ht, h, hn⟩
    exact ⟨Y, inferInstance, hc, fun _ ↦ hn CompactHausdorff.hereditarilySeparable_separable, h, ht⟩

/-- A countably compact perfectly normal noncompact space has a noncompact separable
closed subspace. As in the proof of Weiss’s theorem, extract a countable set whose
closure contains uncountably many terms of a right-separated sequence. -/
theorem exists_countable_noncompact_closure [PerfectlyNormalSpace X] [CountablyCompactSpace X]
    (h : ¬ CompactSpace X) : ∃ D : Set X, D.Countable ∧ ¬ IsCompact (closure D) := by
  obtain ⟨y, V, hopen, hmem, hsep⟩ := exists_closure_rightSeparated (not_lindelof h)
  obtain ⟨G, hG, he⟩ := isGδ_iff_eq_iInter_nat.mp (isOpen_iUnion hopen).isClosed_compl.isGδ
  have hU : (⋃ α, V α) = ⋃ n, (G n)ᶜ := by rw [← compl_iInter, ← he, compl_compl]
  have hcov : (univ : Set OmegaOne) = ⋃ n, {α | y α ∈ (G n)ᶜ} := by
    refine (eq_univ_of_forall fun α ↦ ?_).symm
    have hy : y α ∈ ⋃ n, (G n)ᶜ := hU ▸ mem_iUnion.mpr ⟨α, hmem α⟩
    simpa using hy
  obtain ⟨m, hm⟩ : ∃ m, ¬{α | y α ∈ (G m)ᶜ}.Countable := by
    by_contra! hall
    exact not_countable_univ (hcov ▸ countable_iUnion hall)
  obtain ⟨C, hC, hc, hunc⟩ := exists_countable_closure_uncountable
    (fun _ hs ↦ hs.isGδ) y V hopen hmem hsep hm
  refine ⟨y '' C, hc.image _, fun hK ↦ ?_⟩
  have hsubset : y '' C ⊆ (G m)ᶜ := image_subset_iff.mpr hC
  have hcover : closure (y '' C) ⊆ ⋃ α, V α := by
    rw [hU]
    exact (closure_minimal hsubset (hG m).isClosed_compl).trans (subset_iUnion (fun n ↦ (G n)ᶜ) m)
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover V hopen hcover
  obtain ⟨b, hb⟩ := s.finite_toSet.bddAbove
  refine hunc ((OmegaOne.countable_Iic b).mono fun α ha ↦ ?_)
  obtain ⟨β, hβ, ht⟩ := mem_iUnion₂.mp (hs ha.2)
  exact le_trans (le_of_not_gt fun hlt ↦ hsep β α hlt (subset_closure ht)) (hb hβ)

/-- In the noncompactness question it suffices to consider separable Hausdorff witnesses. -/
theorem small_witness :
    OtherPropsFrontier10T6AndNotCompactAndCountCompact ↔
      ∃ (Y : Type) (_ : TopologicalSpace Y), T2Space Y ∧ PerfectlyNormalSpace Y ∧
        SeparableSpace Y ∧ CountablyCompactSpace Y ∧ ¬ CompactSpace Y := by
  constructor
  · rintro ⟨Y, _, _, hn, _⟩
    obtain ⟨D, hD, hnc⟩ := exists_countable_noncompact_closure hn
    have : CountablyCompactSpace (closure D) :=
      isCountablyCompact_iff_countablyCompactSpace.mp isClosed_closure.isCountablyCompact
    have : SeparableSpace (closure D) := by
      refine ⟨⟨Subtype.val ⁻¹' D, hD.preimage Subtype.val_injective, fun x ↦ ?_⟩⟩
      rw [closure_subtype, Subtype.image_preimage_val, inter_eq_right.mpr subset_closure]
      exact x.property
    exact ⟨SeparationQuotient (closure D), inferInstance, inferInstance, inferInstance,
      inferInstance, inferInstance, fun hk ↦ hnc (isCompact_iff_compactSpace.mpr
        (SeparationQuotient.compactSpace_iff.mp hk))⟩
  · rintro ⟨Y, _, _, h, _, hc, hn⟩
    exact ⟨Y, inferInstance, h, hn, hc⟩

/-- Three further existence questions follow from the same separable closed subspace. -/
theorem consequences_of_op4864 (h : OtherPropsFrontier10T6AndNotCompactAndCountCompact) :
    OtherPropsFrontier06T6AndSeparableAndNotLindelof ∧
    OtherPropertiesRowMUA5x074RegularAndFirstCountableAndSeparableAndNotLindeH463865 ∧
    OtherPropertiesRowMUA5x077CompletelyRegularAndFirstCountableAndSeparableAH2084BB := by
  obtain ⟨Y, _, _, hp, hs, hc, hn⟩ := small_witness.mp h
  have hf : FirstCountableTopology Y :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  exact ⟨⟨Y, inferInstance, hp, hs, not_lindelof hn⟩,
    ⟨Y, inferInstance, hc, hf, not_lindelof hn, inferInstance, hs⟩,
    ⟨Y, inferInstance, hn, inferInstance, hf, hs, seq_of_countablyCompact⟩⟩

/-! ## Faithfulness for the other eleven catalogue propositions -/

/-- The sentence for TBE-OP-4864 also expresses TBE-OP-4862 in the ambient universe. -/
theorem faithful4862 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4864 ↔
      OtherPropsFrontier08T6AndNotLindelofAndCountCompact :=
  faithful4864.trans op4862.symm

/-- The sentence for TBE-OP-4864 also expresses TBE-OP-4863 in the ambient universe. -/
theorem faithful4863 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4864 ↔
      OtherPropsFrontier09T6AndNotLindelofAndSeqCompact :=
  faithful4864.trans op4863.symm

/-- The sentence for TBE-OP-4864 also expresses TBE-OP-4865 in the ambient universe. -/
theorem faithful4865 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4864 ↔
      OtherPropsFrontier11T6AndNotCompactAndSeqCompact :=
  faithful4864.trans op4865.symm

/-- The sentence for TBE-OP-4864 also expresses TBE-OP-4866 in the ambient universe. -/
theorem faithful4866 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4864 ↔
      OtherPropsFrontier12T6AndNotSigmaCompactAndCountCompact :=
  faithful4864.trans op4866.symm

/-- The sentence for TBE-OP-4864 also expresses TBE-OP-4867 in the ambient universe. -/
theorem faithful4867 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4864 ↔
      OtherPropsFrontier13T6AndNotSigmaCompactAndSeqCompact :=
  faithful4864.trans op4867.symm

/-- The sentence for TBE-OP-4864 also expresses TBE-OP-4871 in the ambient universe. -/
theorem faithful4871 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4864 ↔
      OtherPropsFrontier20T6AndCountCompactAndNotWlc :=
  faithful4864.trans op4871.symm

/-- The sentence for TBE-OP-4864 also expresses TBE-OP-4872 in the ambient universe. -/
theorem faithful4872 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4864 ↔
      OtherPropsFrontier21T6AndSeqCompactAndNotWlc :=
  faithful4864.trans op4872.symm

/-- The sentence for TBE-OP-4829 also expresses TBE-OP-4826 in the ambient universe. -/
theorem faithful4826 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4829 ↔
      OtherPropsFrontier14T6AndNotSeparableAndSigmaCompact :=
  faithful4829.trans op4826.symm

/-- The sentence for TBE-OP-4829 also expresses TBE-OP-4945 in the ambient universe. -/
theorem faithful4945 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4829 ↔
      CompactHausdorffFrontierNotSeparablePerfectlyNormal :=
  faithful4829.trans op4945.symm

/-- The sentence for TBE-OP-4829 also expresses TBE-OP-5001 in the ambient universe. -/
theorem faithful5001 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4829 ↔
      CompactHausdorffRowMUA2x006PerfectlyNormalAndNotHereditarilySeparable :=
  faithful4829.trans op5001.symm

/-- The sentence for TBE-OP-4827 also expresses TBE-OP-4828 in the ambient universe. -/
theorem faithful4828 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4827 ↔
      OtherPropsFrontier19T6AndNotSeparableAndSeqCompact :=
  faithful4827.trans op4828.symm

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end

end _Consolidated_003

-- Source: PfaOca/AutConjugacy.lean
section _Consolidated_004

/-!
# Conjugacy classes of induced autohomeomorphisms of `ℕ*` under `PFA`

If every autohomeomorphism of `ℕ*` is trivial (induced by a bijection between cofinite sets of
`ℕ`), then conjugation by such a map respects the cycle structure of a permutation of `ℕ` off a
finite set (`exists_finite_orbit_transport`). Two questions of K. P. Hart and J. van Mill about
conjugacy in `Aut(ℕ*)` then have negative answers:

* `not_op1745_of_trivial`: the autohomeomorphisms induced by a permutation with one cycle of each
  length `2n` and by one with one cycle of each length `3n` are not conjugate;
* `not_op0989_of_trivial`: two autohomeomorphisms of order `6` with the same (empty) fixed point
  set need not be conjugate: one is induced by a permutation with all cycles of length `6`, the
  other by a permutation with cycles of length `2` and `3`.

Under `PFA` the Open Coloring Axiom holds (`SetTheory.oca_of_pfa`), hence every autohomeomorphism
of `ℕ*` is trivial (`OcaTrivial.trivial_of_ocat`, De Bondt–Farah–Vignati), which gives
`not_op1745_of_pfa` and `not_op0989_of_pfa`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.PfaOca.AutConjugacy

open TopologyByExample.BlockPerm TopologyByExample.BetaNatPerm
open scoped Fin.NatCast

/-! ### Transport of orbits along a trivial conjugacy -/

open scoped Classical in
/-- The map `ℕ → ℕ` extending a bijection `e : A ≃ B` by `0`. -/
noncomputable def extend {A B : Set ℕ} (e : A ≃ B) : ℕ → ℕ :=
  fun n => if h : n ∈ A then (e ⟨n, h⟩ : ℕ) else 0

theorem extend_of_mem {A B : Set ℕ} (e : A ≃ B) {n : ℕ} (h : n ∈ A) :
    extend e n = (e ⟨n, h⟩ : ℕ) := by
  simp [extend, h]

theorem injOn_extend {A B : Set ℕ} (e : A ≃ B) : InjOn (extend e) A := by
  intro a ha b hb hab
  rw [extend_of_mem e ha, extend_of_mem e hb] at hab
  have := e.injective (Subtype.ext hab)
  exact congrArg Subtype.val this

/-- A trivial autohomeomorphism acts on free ultrafilters by the map `extend e`. -/
theorem val_apply_eq_map {A B : Set ℕ} (e : A ≃ B) (hA : Aᶜ.Finite)
    {g : BetaNatRemainder ≃ₜ BetaNatRemainder}
    (hg : ∀ (U : BetaNatRemainder) (S : Set ℕ), S ∈ (g U).val ↔
      (Subtype.val : A → ℕ) '' (e ⁻¹' ((Subtype.val : B → ℕ) ⁻¹' S)) ∈ U.val)
    (U : BetaNatRemainder) : (g U).val = U.val.map (extend e) := by
  have hAU : A ∈ U.val := U.property (Filter.mem_cofinite.2 hA)
  apply Ultrafilter.coe_injective
  ext S
  have key : (Subtype.val : A → ℕ) '' (e ⁻¹' ((Subtype.val : B → ℕ) ⁻¹' S)) =
      A ∩ extend e ⁻¹' S := by
    ext n
    constructor
    · rintro ⟨a, ha, rfl⟩
      refine ⟨a.property, ?_⟩
      simpa [extend_of_mem e a.property] using ha
    · rintro ⟨hn, hS⟩
      refine ⟨⟨n, hn⟩, ?_, rfl⟩
      simpa [extend_of_mem e hn] using hS
  have h1 := hg U S
  rw [key] at h1
  rw [Ultrafilter.mem_coe, h1, Ultrafilter.coe_map, Filter.mem_map]
  exact ⟨fun h => (Filter.inter_mem_iff.1 h).2, fun h => Filter.inter_mem hAU h⟩

/-- **Transport of orbits.** If a trivial autohomeomorphism `g` conjugates the autohomeomorphism
induced by `π₁` to the one induced by `π₂`, then outside a finite set of exceptional points every
`π₁`-orbit has the size of some `π₂`-orbit. -/
theorem exists_finite_orbit_transport {π₁ π₂ : Equiv.Perm ℕ}
    {g h₁ h₂ : BetaNatRemainder ≃ₜ BetaNatRemainder} (hg : IsTrivialBetaNatAutohomeo g)
    (hh₁ : ∀ U, (h₁ U).val = U.val.map π₁) (hh₂ : ∀ U, (h₂ U).val = U.val.map π₂)
    (hc : ∀ U, h₂ (g U) = g (h₁ U)) :
    ∃ F : Set ℕ, F.Finite ∧ ∀ x, (∀ j, (⇑π₁)^[j] x ∉ F) →
      ∃ y, (orb π₂ y).ncard = (orb π₁ x).ncard := by
  obtain ⟨A, B, e, hA, -, hge⟩ := hg
  have hgU := val_apply_eq_map e hA hge
  have hmap : ∀ U : BetaNatRemainder,
      U.val.map (π₂ ∘ extend e) = U.val.map (extend e ∘ π₁) := by
    intro U
    have := congrArg Subtype.val (hc U)
    rw [hh₂, hgU, hgU, hh₁] at this
    rw [← Ultrafilter.map_map, ← Ultrafilter.map_map]
    exact this
  have hfin := finite_ne_of_map_eq hmap
  refine ⟨{n | (π₂ ∘ extend e) n ≠ (extend e ∘ π₁) n} ∪ Aᶜ, hfin.union hA, fun x hx => ?_⟩
  have hxA : ∀ j, (⇑π₁)^[j] x ∈ A := fun j => by
    by_contra h
    exact hx j (Or.inr h)
  have hxe : ∀ j, extend e (π₁ ((⇑π₁)^[j] x)) = π₂ (extend e ((⇑π₁)^[j] x)) := fun j => by
    by_contra h
    exact hx j (Or.inl (Ne.symm h))
  have hit : ∀ j, extend e ((⇑π₁)^[j] x) = (⇑π₂)^[j] (extend e x) := by
    intro j
    induction j with
    | zero => rfl
    | succ j ih =>
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', hxe, ih]
  refine ⟨extend e x, ?_⟩
  have himg : orb π₂ (extend e x) = extend e '' orb π₁ x := by
    ext z
    constructor
    · rintro ⟨k, rfl⟩
      exact ⟨(⇑π₁)^[k] x, ⟨k, rfl⟩, hit k⟩
    · rintro ⟨_, ⟨k, rfl⟩, rfl⟩
      exact ⟨k, (hit k).symm⟩
  rw [himg]
  refine Set.InjOn.ncard_image (injOn_extend e |>.mono ?_)
  rintro _ ⟨k, rfl⟩
  exact hxA k

/-! ### Permutations with prescribed cycles -/

/-- The block permutation with one cycle of each length `c * n` (`n ≥ 1`). -/
noncomputable abbrev cyc (c : ℕ) : Equiv.Perm ℕ := blockPerm fun m => c * (m + 1) - 1

theorem cyc_spectrum {c : ℕ} (hc : 0 < c) :
    QagtPartQ3.HasExactCycleSpectrum (cyc c) {k : ℕ | ∃ n : ℕ, 0 < n ∧ k = c * n} := by
  have hinj : Function.Injective (fun m : ℕ => c * (m + 1) - 1) := by
    intro a b h
    have : c * (a + 1) = c * (b + 1) := by
      have ha : 1 ≤ c * (a + 1) := Nat.mul_pos hc (Nat.succ_pos a)
      have hb : 1 ≤ c * (b + 1) := Nat.mul_pos hc (Nat.succ_pos b)
      simp only at h
      omega
    have := Nat.eq_of_mul_eq_mul_left hc this
    omega
  obtain ⟨h1, h2, h3⟩ := blockPerm_spectrum hinj
  have hpos : ∀ m, c * (m + 1) - 1 + 1 = c * (m + 1) := fun m => by
    have : 1 ≤ c * (m + 1) := Nat.mul_pos hc (Nat.succ_pos m)
    omega
  refine ⟨h1, fun x => ?_, fun n hn => ?_⟩
  · obtain ⟨m, hm⟩ := h2 x
    exact ⟨m + 1, Nat.succ_pos _, hm.trans (hpos m)⟩
  · obtain ⟨n', hn', rfl⟩ := hn
    obtain ⟨x, hx, hz⟩ := h3 (n' - 1)
    have hlen : c * (n' - 1 + 1) - 1 + 1 = c * n' := by
      rw [hpos, Nat.sub_add_cancel hn']
    exact ⟨x, hx.trans hlen, fun z hz' => hz z (hz'.trans hlen.symm)⟩

/-! ### The answer to TBE-OP-1745 -/

/-- If all autohomeomorphisms of `ℕ*` are trivial, the autohomeomorphisms induced by a permutation
with one cycle of each length `2n` and one with one cycle of each length `3n` are not conjugate. -/
theorem not_op1745_of_trivial
    (hT : ∀ h : BetaNatRemainder ≃ₜ BetaNatRemainder, IsTrivialBetaNatAutohomeo h) :
    ¬ QagtPartQ3.HartVanMillEvenAndTripleCyclePermsConjugateCh := by
  intro H
  obtain ⟨k, hk⟩ := H (cyc 2) (cyc 3) (permHomeo (cyc 2)) (permHomeo (cyc 3))
    (cyc_spectrum (by norm_num)) (cyc_spectrum (by norm_num)) (fun U => rfl) (fun U => rfl)
  have hc : ∀ U, permHomeo (cyc 3) (k U) = k (permHomeo (cyc 2) U) := fun U => by
    rw [← hk]
    simp
  obtain ⟨F, hF, hx⟩ := exists_finite_orbit_transport (hT k) (fun U => rfl) (fun U => rfl) hc
  have hM : (range fun t : ℕ => 3 * t).Infinite :=
    Set.infinite_range_of_injective fun a b h => by simpa using h
  obtain ⟨m, ⟨t, rfl⟩, hm⟩ := exists_block_avoiding (l := fun m => 2 * (m + 1) - 1) hF hM
  obtain ⟨y, hy⟩ := hx (enc _ ⟨3 * t, 0⟩) (fun j => by
    rw [blockPerm_iter]
    exact hm _)
  rw [ncard_orb_blockPerm] at hy
  obtain ⟨n, hn, hn'⟩ := (cyc_spectrum (c := 3) (by norm_num)).2.1 y
  have hn'' : (orb (cyc 3) y).ncard = 3 * n := hn'
  rw [hn''] at hy
  omega

/-- Under `PFA`, the autohomeomorphisms of `ℕ*` induced by a permutation with one cycle of each
length `2n` and one with one cycle of each length `3n` are not conjugate. -/
theorem not_op1745_of_pfa (h : SetTheory.PFA) :
    ¬ QagtPartQ3.HartVanMillEvenAndTripleCyclePermsConjugateCh :=
  not_op1745_of_trivial fun g =>
    OcaTrivial.trivial_of_ocat (SetTheory.ocat_of_oca (SetTheory.oca_of_pfa h)) g

/-! ### The answer to TBE-OP-0989 -/

/-- The block lengths `6` (all cycles of length six). -/
noncomputable abbrev six : Equiv.Perm ℕ := blockPerm fun _ => 5

/-- The block lengths `2, 3, 2, 3, …`. -/
noncomputable abbrev twoThree : Equiv.Perm ℕ := blockPerm fun m => if m % 2 = 0 then 1 else 2

private theorem colour_step (n : ℕ) (hn : n = 5 ∨ n = 1 ∨ n = 2) (i : Fin (n + 1)) :
    (i + 1 : Fin (n + 1)).val % 3 ≠ i.val % 3 := by
  rcases hn with rfl | rfl | rfl <;> revert i <;> decide

/-- The colouring of `ℕ` by the position in the block, modulo `3`. -/
noncomputable def colourN (l : ℕ → ℕ) (x : ℕ) : ℕ :=
  ((enc l).symm x).2.val % 3

/-- The colouring as a map to `Fin 3`. -/
noncomputable def colour (l : ℕ → ℕ) (x : ℕ) : Fin 3 :=
  ⟨colourN l x, Nat.mod_lt _ (by norm_num)⟩

private theorem colour_val (l : ℕ → ℕ) (m : ℕ) (i : Fin (l m + 1)) :
    (colour l (enc l ⟨m, i⟩)).val = i.val % 3 := by
  have : colourN l (enc l ⟨m, i⟩) = i.val % 3 := by
    unfold colourN
    rw [Equiv.symm_apply_apply]
  exact this

private theorem colour_ne (l : ℕ → ℕ) (hl : ∀ m, l m = 5 ∨ l m = 1 ∨ l m = 2) (n : ℕ) :
    colour l (blockPerm l n) ≠ colour l n := by
  obtain ⟨m, i, rfl⟩ := exists_enc (l := l) n
  rw [blockPerm_enc]
  intro h
  have := congrArg Fin.val h
  rw [colour_val, colour_val] at this
  exact colour_step (l m) (hl m) i this

private theorem not_fixed (l : ℕ → ℕ) (hl : ∀ m, l m = 5 ∨ l m = 1 ∨ l m = 2)
    (p : BetaNatRemainder) : permHomeo (blockPerm l) p ≠ p := by
  intro hp
  exact map_ne_self_of_coloring (colour l) (colour_ne l hl) p.val
    (congrArg Subtype.val hp)

private theorem order_six (l : ℕ → ℕ) (hl : ∀ m, (l m + 1) ∣ 6)
    (hmoved : ∀ k, 0 < k → k < 6 → ∃ M : Set ℕ, M.Infinite ∧ ∀ m ∈ M, ¬ (l m + 1) ∣ k) :
    QagtPartQ3.HasExactOrderHomeo 6 (permHomeo (blockPerm l)) := by
  refine ⟨by norm_num, fun U => ?_, fun k hk0 hk6 => ?_⟩
  · apply Subtype.ext
    rw [permHomeo_iterate_val]
    have : (⇑(blockPerm l))^[6] = id := by
      funext x
      obtain ⟨m, i, rfl⟩ := exists_enc (l := l) x
      rw [blockPerm_iter]
      have : ((6 : ℕ) : Fin (l m + 1)) = 0 := Fin.natCast_eq_zero.2 (hl m)
      rw [this, add_zero, id]
    rw [this, Ultrafilter.map_id]
  · by_contra hcon
    push Not at hcon
    obtain ⟨M, hM, hnd⟩ := hmoved k hk0 hk6
    refine infinite_moved (l := l) hM hnd (finite_ne_of_map_eq (f := (⇑(blockPerm l))^[k])
      (f' := id) fun U => ?_)
    have := congrArg Subtype.val (hcon U)
    rw [permHomeo_iterate_val] at this
    rw [Ultrafilter.map_id]
    exact this

/-- If all autohomeomorphisms of `ℕ*` are trivial, two autohomeomorphisms of order `6` with the
same fixed point set need not be conjugate. -/
theorem not_op0989_of_trivial
    (hT : ∀ h : BetaNatRemainder ≃ₜ BetaNatRemainder, IsTrivialBetaNatAutohomeo h) :
    ¬ QagtPartQ3.HartVanMillSameFixedSetFiniteOrderConjugateCh := by
  intro H
  have hl₁ : ∀ m, ((fun _ : ℕ => 5) m) = 5 ∨ (fun _ : ℕ => 5) m = 1 ∨ (fun _ : ℕ => 5) m = 2 :=
    fun _ => Or.inl rfl
  have hl₂ : ∀ m, ((fun m : ℕ => if m % 2 = 0 then 1 else 2) m) = 5 ∨
      (fun m : ℕ => if m % 2 = 0 then 1 else 2) m = 1 ∨
      (fun m : ℕ => if m % 2 = 0 then 1 else 2) m = 2 := fun m => by
    by_cases h : m % 2 = 0 <;> simp [h]
  have o₁ : QagtPartQ3.HasExactOrderHomeo 6 (permHomeo six) :=
    order_six _ (fun _ => dvd_refl _) fun k hk0 hk6 =>
      ⟨univ, Set.infinite_univ, fun m _ h => by
        have := Nat.le_of_dvd hk0 h
        omega⟩
  have o₂ : QagtPartQ3.HasExactOrderHomeo 6 (permHomeo twoThree) := by
    refine order_six _ (fun m => ?_) fun k hk0 hk6 => ?_
    · by_cases h : m % 2 = 0 <;> simp [h]
    · have hr : ∀ r : ℕ, (range fun t : ℕ => 2 * t + r).Infinite := fun r =>
        Set.infinite_range_of_injective fun a b h => by simpa using h
      interval_cases k
      · exact ⟨_, hr 0, by
          rintro _ ⟨t, rfl⟩ h
          simp at h⟩
      · exact ⟨_, hr 1, by
          rintro _ ⟨t, rfl⟩ h
          simp at h⟩
      · exact ⟨_, hr 0, by
          rintro _ ⟨t, rfl⟩ h
          simp at h⟩
      · exact ⟨_, hr 1, by
          rintro _ ⟨t, rfl⟩ h
          simp at h⟩
      · exact ⟨_, hr 0, by
          rintro _ ⟨t, rfl⟩ h
          simp at h⟩
  obtain ⟨k, hk⟩ := H 6 (permHomeo six) (permHomeo twoThree) o₁ o₂ (by
    ext p
    exact ⟨fun h => absurd h (not_fixed _ hl₁ p), fun h => absurd h (not_fixed _ hl₂ p)⟩)
  have hc : ∀ U, permHomeo twoThree (k U) = k (permHomeo six U) := fun U => by
    rw [← hk]
    simp
  obtain ⟨F, hF, hx⟩ := exists_finite_orbit_transport (hT k) (fun U => rfl) (fun U => rfl) hc
  obtain ⟨m, -, hm⟩ := exists_block_avoiding (l := fun _ => 5) hF Set.infinite_univ
  obtain ⟨y, hy⟩ := hx (enc _ ⟨m, 0⟩) (fun j => by
    rw [blockPerm_iter]
    exact hm _)
  rw [ncard_orb_blockPerm] at hy
  obtain ⟨m', i, rfl⟩ := exists_enc (l := fun m : ℕ => if m % 2 = 0 then 1 else 2) y
  rw [ncard_orb_blockPerm] at hy
  by_cases h : m' % 2 = 0 <;> simp [h] at hy

/-- Under `PFA`, two autohomeomorphisms of `ℕ*` of order `6` with the same fixed point set need
not be conjugate. -/
theorem not_op0989_of_pfa (h : SetTheory.PFA) :
    ¬ QagtPartQ3.HartVanMillSameFixedSetFiniteOrderConjugateCh :=
  not_op0989_of_trivial fun g =>
    OcaTrivial.trivial_of_ocat (SetTheory.ocat_of_oca (SetTheory.oca_of_pfa h)) g

end TopologyByExample.OpenProblems.Solutions.PfaOca.AutConjugacy

end

end _Consolidated_004

-- Source: PfaOca/Consequences.lean
section _Consolidated_005

/-!
# Further consequences of `PFA`

Under `PFA` the Open Coloring Axiom holds (`SetTheory.oca_of_pfa`), so every autohomeomorphism of
`ℕ*` is trivial (`OcaTrivial.trivial_of_ocat`, De Bondt–Farah–Vignati). This settles one side of
several questions on `Aut(ℕ*)`:

* `Opit1SetTheoretic.StepransSomewhereTrivialImpliesAllTrivial` (TBE-OP-1261) holds;
* `BetaNatAndUltrafilters.TrivProperNormalSubgroupAut` (TBE-OP-0104) and
  `BetaNatAndUltrafilters.TrivIndexStrictlyBetweenOneAndTwoPowC` (TBE-OP-1305) fail.

Also, `PFA` with `𝔱 = 𝔠` gives `OCA` and the Moore–Mrówka property, which excludes a completely
normal compact space that is not sequentially compact (TBE-OP-4870).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PfaOca.Consequences

open TopologyByExample.OpenProblems TopologyByExample.SetTheory

/-- Under `PFA` every autohomeomorphism of `ℕ*` is trivial. -/
theorem trivial_of_pfa (h : PFA) (g : BetaNatRemainder ≃ₜ BetaNatRemainder) :
    IsTrivialBetaNatAutohomeo g :=
  OcaTrivial.trivial_of_ocat (ocat_of_oca (oca_of_pfa h)) g

/-- TBE-OP-1261 holds under `PFA`, since its conclusion does. -/
theorem op1261_of_pfa (h : PFA) : Opit1SetTheoretic.StepransSomewhereTrivialImpliesAllTrivial :=
  fun _ g => trivial_of_pfa h g

/-- Under `PFA`, `Triv` is not a proper normal subgroup of `Aut(ℕ*)`. -/
theorem not_op0104_of_pfa (h : PFA) : ¬ BetaNatAndUltrafilters.TrivProperNormalSubgroupAut :=
  fun ⟨⟨g, hg⟩, _⟩ => hg (trivial_of_pfa h g)

/-- Under `PFA`, the index of `Triv` in `Aut(ℕ*)` is `1`. -/
theorem not_op1305_of_pfa (h : PFA) :
    ¬ BetaNatAndUltrafilters.TrivIndexStrictlyBetweenOneAndTwoPowC := by
  rintro ⟨T, hT, -, h1, -⟩
  obtain ⟨f, g, hne⟩ := Cardinal.one_lt_iff_nontrivial.1 h1 |>.exists_pair_ne
  exact hne (Subtype.ext (hT f f.property g g.property (trivial_of_pfa h _)))

/-- Under `PFA` and `𝔱 = 𝔠`, there is no completely normal compact space that is not
sequentially compact (TBE-OP-4870). -/
theorem not_op4870_of_pfa_tower (h : PFA ∧ towerNumber = Cardinal.continuum) :
    ¬ FrontierMined.OtherPropsFrontier17T5AndCompactAndNotSeqCompact := by
  refine Conditional.OtherProperties.not_op4870_of_oca_and_mooreMrowka (oca_of_pfa h.1) ?_
  intro Y _ hc h2 hct
  exact CompactHausdorff.sequential_of_pfa_tower h.1 h.2

end TopologyByExample.OpenProblems.Solutions.PfaOca.Consequences

end

end _Consolidated_005

-- Source: TbeOp0297.lean
section _Consolidated_006

/-!
# A subparacompact non-D-space under CH

The existence of a regular `T₁` subparacompact space that is not a D-space
(`EisworthSubparacompactNonDSpace`) is the negation of the statement that every regular `T₁`
subparacompact space is a D-space (`GruenhageSubparacompactDSpace`). Under CH the hereditarily
Lindelöf non-D-space of `TsabanDSpace` is regular, `T₁` and subparacompact, so such a space
exists.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0297

open GeneralAndOrdered SetTheoreticFlagship

/-- A regular `T₁` subparacompact non-D-space exists exactly when not every regular `T₁`
subparacompact space is a D-space. -/
theorem eisworthSubparacompactNonDSpace_iff_not_gruenhageSubparacompactDSpace :
    EisworthSubparacompactNonDSpace ↔ ¬ GruenhageSubparacompactDSpace := by
  constructor
  · rintro ⟨X, _, hR, hT, hS, hD⟩ h
    exact hD (h X hR hT hS)
  · intro h
    by_contra h'
    refine h fun X _ hR hT hS ↦ ?_
    by_contra hD
    exact h' ⟨X, inferInstance, hR, hT, hS, hD⟩

/-- Under CH there is a regular `T₁` subparacompact space that is not a D-space. -/
theorem eisworthSubparacompactNonDSpace_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    EisworthSubparacompactNonDSpace :=
  eisworthSubparacompactNonDSpace_iff_not_gruenhageSubparacompactDSpace.2
    (TsabanDSpace.not_gruenhageSubparacompact_of_ch hCH)

end TopologyByExample.OpenProblems.Solutions.TbeOp0297

end

end _Consolidated_006

-- Source: TbeOp0891.lean
section _Consolidated_007

/-!
# A first-countable regular space excluded from sequential groups

Question 20(c) of Hrušák and Shibakov, *Convergent sequences in groups and ideals*,
QAGT 41 (2023), p. 41, includes the variant asking for regularity and first countability.
Under the Hausdorff convention on p. 30, this variant follows from the example used in
TBE-OP-4868. The right uniformity makes any topological group completely regular,
and complete regularity passes to subspaces.

The normal first-countable variant in the same question remains separate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0891

open TopologyByExample.S2MillerRefinements

/-- The deleted rational Bernstein–Niemytzki corkscrew has no embedding into any
topological group, so in particular none into a sequential Hausdorff group. -/
theorem solution : QagtPartQ3.HrusakShibakovFirstCountableRegularNotEmbedInSeqGroupZfc := by
  refine ⟨DeletedRatNiemytzkiCorkscrew, inferInstance, TbeOp4868.firstCountableTopology,
    inferInstance, inferInstance, ?_⟩
  rintro ⟨G, _, _, e, hG, -, -, he⟩
  let : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  exact DeletedRatNiemytzkiCorkscrew.not_completelyRegularSpace
    he.isInducing.completelyRegularSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp0891

end

end _Consolidated_007

-- Source: TbeOp1757/CantorCovers.lean
section _Consolidated_008

/-!
# Covers of subsets of the Cantor space by cylinders

Bookkeeping for the Haar null sets `IsCantorNull` of `{0, 1}^ℕ` used in the catalogue statement
`TopologyByExample.OpenProblems.Opit2Ch01To17.TsabanNullAdditiveRealToCantor` (TBE-OP-1757).
A cylinder `cyl s v` is the set of sequences agreeing with `v` on the finite set `s`; it has
measure `2⁻ᶜᵃʳᵈ ˢ`. `CylCover N r` says that `N` is covered by a sequence of cylinders all of
whose partial sums of measures are at most `r`. We prove

* `cylCover_iUnion` and `isCantorNull_iUnion`: countable unions;
* `IsCantorNull.exists_frequently`: a null set is covered by one sequence of cylinders with
  summable measures, each of its points lying in cylinders of arbitrarily large index;
* `isCantorNull_of_frequently`: a set lying in infinitely many of the sets `W n`, where `W n` is
  covered by finitely many cylinders of total measure at most `2⁻ⁿ`, is null.

This is the standard elementary measure theory of cylinders, proved directly, in parallel with
the file `Boxes` of the TBE-OP-1003 machinery (whose two generic summation lemmas we reuse).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Finset
open TopologyByExample.OpenProblems.Opit2Ch01To17
open TopologyByExample.OpenProblems.Solutions.TbeOp1003 (sum_range_unpair_le
  sum_finset_le_of_rows)

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1757

/-- The cylinder of sequences agreeing with `v` on the finite set `s`. -/
def cyl (s : Finset ℕ) (v : ℕ → Bool) : Set (ℕ → Bool) := {x | ∀ i ∈ s, x i = v i}

/-- `CylCover N r`: `N` is covered by cylinders `cyl (s n) (v n)` all of whose partial sums of
measures `2⁻ᶜᵃʳᵈ ˢ ⁿ` are at most `r`. -/
def CylCover (N : Set (ℕ → Bool)) (r : ℝ) : Prop :=
  ∃ (s : ℕ → Finset ℕ) (v : ℕ → ℕ → Bool), N ⊆ ⋃ n, cyl (s n) (v n) ∧
    ∀ k : ℕ, ∑ n ∈ range k, (1 / 2 : ℝ) ^ (s n).card ≤ r

/-- Covers pass to subsets and to larger bounds. -/
theorem CylCover.mono {N N' : Set (ℕ → Bool)} {r r' : ℝ} (H : CylCover N r) (hN : N' ⊆ N)
    (hr : r ≤ r') : CylCover N' r' := by
  obtain ⟨s, v, hcov, hsum⟩ := H
  exact ⟨s, v, hN.trans hcov, fun k => (hsum k).trans hr⟩

/-- `IsCantorNull` in terms of `CylCover`. -/
theorem isCantorNull_iff_cylCover {N : Set (ℕ → Bool)} :
    IsCantorNull N ↔ ∀ ε : ℝ, 0 < ε → CylCover N ε := by
  constructor
  · intro H ε hε
    obtain ⟨s, v, hcov, hsum⟩ := H ε hε
    exact ⟨s, v, hcov, fun k => (hsum k).le⟩
  · intro H ε hε
    obtain ⟨s, v, hcov, hsum⟩ := H (ε / 2) (by positivity)
    exact ⟨s, v, hcov, fun k => (hsum k).trans_lt (by linarith)⟩

/-- Null sets pass to subsets. -/
theorem IsCantorNull.mono {N N' : Set (ℕ → Bool)} (H : IsCantorNull N) (hN : N' ⊆ N) :
    IsCantorNull N' :=
  isCantorNull_iff_cylCover.2 fun ε hε => (isCantorNull_iff_cylCover.1 H ε hε).mono hN le_rfl

/-- Covers of countably many sets with summable bounds `r m` combine into a cover of the union
with bound `∑' m, r m`. -/
theorem cylCover_iUnion {N : ℕ → Set (ℕ → Bool)} {r : ℕ → ℝ} (H : ∀ m, CylCover (N m) (r m))
    (hr : Summable r) (hr0 : ∀ m, 0 ≤ r m) : CylCover (⋃ m, N m) (∑' m, r m) := by
  choose s v hcov hsum using H
  refine ⟨fun j => s (Nat.unpair j).1 (Nat.unpair j).2, fun j => v (Nat.unpair j).1
    (Nat.unpair j).2, ?_, fun k => ?_⟩
  · intro z hz
    obtain ⟨m, hm⟩ := mem_iUnion.1 hz
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov m hm)
    exact mem_iUnion.2 ⟨Nat.pair m i, by simpa [Nat.unpair_pair] using hi⟩
  · exact sum_range_unpair_le (fun x => (1 / 2 : ℝ) ^ (s x.1 x.2).card)
      (sum_finset_le_of_rows _ (fun x => by positivity) r hr hr0 (fun m k => hsum m k)) k

/-- A countable union of null subsets of the Cantor space is null. -/
theorem isCantorNull_iUnion {S : ℕ → Set (ℕ → Bool)} (H : ∀ m, IsCantorNull (S m)) :
    IsCantorNull (⋃ m, S m) := by
  refine isCantorNull_iff_cylCover.2 fun ε hε => ?_
  have hsum : Summable fun m : ℕ => ε / 4 * (1 / 2 : ℝ) ^ m :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  have htsum : ∑' m : ℕ, ε / 4 * (1 / 2 : ℝ) ^ m = ε / 2 := by
    rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]; ring
  have := cylCover_iUnion (r := fun m : ℕ => ε / 4 * (1 / 2 : ℝ) ^ m)
    (fun m => isCantorNull_iff_cylCover.1 (H m) _ (by positivity)) hsum (fun m => by positivity)
  exact this.mono subset_rfl (by rw [htsum]; linarith)

/-- A null subset of the Cantor space is covered by a single sequence of cylinders with summable
measures such that every point of the set lies in cylinders of arbitrarily large index. -/
theorem IsCantorNull.exists_frequently {N : Set (ℕ → Bool)} (H : IsCantorNull N) :
    ∃ (s : ℕ → Finset ℕ) (v : ℕ → ℕ → Bool), Summable (fun n => (1 / 2 : ℝ) ^ (s n).card) ∧
      ∀ t ∈ N, ∀ J : ℕ, ∃ j ≥ J, t ∈ cyl (s j) (v j) := by
  have H' := fun m : ℕ => isCantorNull_iff_cylCover.1 H ((1 / 2 : ℝ) ^ m) (by positivity)
  choose s v hcov hsum using H'
  have hgeo : Summable fun m : ℕ => (1 / 2 : ℝ) ^ m :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  refine ⟨fun j => s (Nat.unpair j).1 (Nat.unpair j).2, fun j => v (Nat.unpair j).1
    (Nat.unpair j).2, ?_, fun t ht J => ?_⟩
  · refine summable_of_sum_range_le (c := ∑' m : ℕ, (1 / 2 : ℝ) ^ m)
      (fun j => by positivity) fun k => ?_
    exact sum_range_unpair_le (fun x => (1 / 2 : ℝ) ^ (s x.1 x.2).card)
      (sum_finset_le_of_rows _ (fun x => by positivity) _ hgeo (fun m => by positivity)
        (fun m k => hsum m k)) k
  · obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov J ht)
    exact ⟨Nat.pair J i, Nat.left_le_pair J i, by simpa [Nat.unpair_pair] using hi⟩

/-- Splitting a sum of an `if` at a threshold `M`. -/
theorem sum_range_ite_le (a b : ℕ → ℝ) (ha : ∀ i, 0 ≤ a i) (hb : ∀ i, 0 ≤ b i) (M k : ℕ) :
    ∑ i ∈ range k, (if i < M then a i else b i) ≤
      ∑ i ∈ range M, a i + ∑ i ∈ range k, b i := by
  rw [Finset.sum_ite]
  gcongr ?_ + ?_
  · refine Finset.sum_le_sum_of_subset_of_nonneg (fun i hi => ?_) fun i _ _ => ha i
    simp only [Finset.mem_filter, Finset.mem_range] at hi ⊢
    exact hi.2
  · exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
      fun i _ _ => hb i

/-- The padding sum `∑_{i<k} 2^-(n+i+1) ≤ 2⁻ⁿ`. -/
theorem sum_range_pow_succ_le (n k : ℕ) :
    ∑ i ∈ range k, (1 / 2 : ℝ) ^ (n + i + 1) ≤ (1 / 2 : ℝ) ^ n := by
  have h : ∑ i ∈ range k, (1 / 2 : ℝ) ^ (n + i + 1) =
      (1 / 2 : ℝ) ^ (n + 1) * ∑ i ∈ range k, (1 / 2 : ℝ) ^ i := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← pow_add]; congr 1; omega
  rw [h]
  calc (1 / 2 : ℝ) ^ (n + 1) * ∑ i ∈ range k, (1 / 2 : ℝ) ^ i ≤ (1 / 2 : ℝ) ^ (n + 1) * 2 :=
        by gcongr; exact sum_geometric_two_le k
    _ = (1 / 2 : ℝ) ^ n := by rw [pow_succ]; ring

/-- **Borel–Cantelli for cylinders.** If each `W n` is covered by the finitely many cylinders
`cyl (s n i) (v n i)`, `i < M n`, of total measure at most `2⁻ⁿ`, then every set lying, for every
`n₀`, in some `W n` with `n ≥ n₀` is null. -/
theorem isCantorNull_of_frequently {S : Set (ℕ → Bool)} {W : ℕ → Set (ℕ → Bool)} (M : ℕ → ℕ)
    (s : ℕ → ℕ → Finset ℕ) (v : ℕ → ℕ → ℕ → Bool)
    (hW : ∀ n, W n ⊆ ⋃ i ∈ range (M n), cyl (s n i) (v n i))
    (hM : ∀ n, ∑ i ∈ range (M n), (1 / 2 : ℝ) ^ (s n i).card ≤ (1 / 2 : ℝ) ^ n)
    (hS : ∀ z ∈ S, ∀ n₀, ∃ n ≥ n₀, z ∈ W n) : IsCantorNull S := by
  classical
  refine isCantorNull_iff_cylCover.2 fun δ hδ => ?_
  obtain ⟨n₀, hn₀⟩ := exists_pow_lt_of_lt_one (by positivity : 0 < δ / 4)
    (by norm_num : (1 / 2 : ℝ) < 1)
  -- row `m` lists the cylinders of `W (n₀ + m)`, padded by small cylinders
  let s' : ℕ → ℕ → Finset ℕ := fun m i =>
    if i < M (n₀ + m) then s (n₀ + m) i else range (n₀ + m + i + 1)
  let v' : ℕ → ℕ → ℕ → Bool := fun m i => if i < M (n₀ + m) then v (n₀ + m) i else fun _ => false
  have hrow : ∀ m, CylCover (W (n₀ + m)) (2 * (1 / 2 : ℝ) ^ (n₀ + m)) := by
    intro m
    refine ⟨s' m, v' m, fun z hz => ?_, fun k => ?_⟩
    · obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.1 (hW _ hz)
      have hi' : i < M (n₀ + m) := Finset.mem_range.1 hi
      exact mem_iUnion.2 ⟨i, by simpa [s', v', hi'] using hzi⟩
    · have hk : ∑ i ∈ range k, (1 / 2 : ℝ) ^ (s' m i).card = ∑ i ∈ range k,
          (if i < M (n₀ + m) then (1 / 2 : ℝ) ^ (s (n₀ + m) i).card
            else (1 / 2 : ℝ) ^ (n₀ + m + i + 1)) := by
        refine Finset.sum_congr rfl fun i _ => ?_
        by_cases hi : i < M (n₀ + m) <;> simp [s', hi]
      rw [hk]
      refine (sum_range_ite_le _ _ (fun _ => by positivity) (fun _ => by positivity) _ _).trans ?_
      have := sum_range_pow_succ_le (n₀ + m) k
      linarith [hM (n₀ + m)]
  have hsum : Summable fun m : ℕ => 2 * (1 / 2 : ℝ) ^ (n₀ + m) := by
    simp_rw [pow_add]
    exact ((summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _).mul_left _
  have htsum : ∑' m : ℕ, 2 * (1 / 2 : ℝ) ^ (n₀ + m) = 4 * (1 / 2 : ℝ) ^ n₀ := by
    simp_rw [pow_add]
    rw [tsum_mul_left, tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
    ring
  refine (cylCover_iUnion hrow hsum (fun m => by positivity)).mono (fun z hz => ?_)
    (by rw [htsum]; linarith)
  obtain ⟨n, hn, hzn⟩ := hS z hz n₀
  exact mem_iUnion.2 ⟨n - n₀, by rwa [Nat.add_sub_cancel' hn]⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1757

end

end _Consolidated_008

-- Source: TbeOp4897.lean
section _Consolidated_009

/-!
# TBE-OP-4897: a well-filtered non-sober Scott space

We prove `FrontierMined.NonHausdorffFrontierWellFilteredNonSoberScott`: there is a `T₀`,
well-filtered space carrying the Scott topology of its specialisation order that is not sober.

Well-filtered dcpos whose Scott topology is not sober were first given by Kou (2001; not read);
a countable one is X. Jia, *Meet-continuity and locally compact sober dcpos*, PhD thesis,
University of Birmingham, 2018, Example 2.6.1 with Claims 2.6.2 and 2.6.4 (read). Here we use
instead the witness of `TbeOp0427`, the `ω₁` variant of Johnstone's dcpo with its Scott topology,
and transfer its properties to the catalogue's class-based formulation: the Scott topology of a
poset is a `T₀` Scott space of its specialisation order (`ScottBridge.t0Space`,
`ScottBridge.scottTopologySpace`), and the catalogue's well-filteredness and sobriety predicates
agree with the library classes (`TbeOp1852.isWellFilteredSpace_iff_wellFilteredSpace`,
`ScottBool.isSoberSpace_iff_soberSpace`).

Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4897

open TbeOp0427 TbeOp0427.UncountableJohnstone

attribute [local instance] scottTopology

/-- **TBE-OP-4897** holds: the `ω₁` variant of Johnstone's dcpo with its Scott topology is a
`T₀`, well-filtered, non-sober Scott space. -/
theorem proved : FrontierMined.NonHausdorffFrontierWellFilteredNonSoberScott :=
  ⟨UncountableJohnstone, scottTopology,
    ScottBridge.scottTopologySpace isScottTopology_scottTopology,
    fun hs ↦ not_isSoberSpace (ScottBool.isSoberSpace_iff_soberSpace.2 hs),
    ScottBridge.t0Space isScottTopology_scottTopology,
    TbeOp1852.isWellFilteredSpace_iff_wellFilteredSpace.1 isWellFilteredSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4897

end

end _Consolidated_009
