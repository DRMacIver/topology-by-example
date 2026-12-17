/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.StudyCertificates.CompactLaws
import TopologyByExample.Theorems.Consolidated.GeneralLayer001
import TopologyByExample.Theorems.Consolidated.GeneralLayer002
import TopologyByExample.Theorems.Consolidated.GeneralLayer004
import TopologyByExample.Theorems.Consolidated.GeneralLayer006
import TopologyByExample.Theorems.Consolidated.GeneralLayer011
import TopologyByExample.Theorems.Consolidated.GeneralLayer012
import TopologyByExample.Theorems.Consolidated.GeneralLayer013
import TopologyByExample.Theorems.Consolidated.GeneralLayer025
import TopologyByExample.Theorems.Consolidated.GeneralLayer028
import TopologyByExample.Theorems.Consolidated.GeneralLayer029
import TopologyByExample.Theorems.Consolidated.GeneralLayer030
import TopologyByExample.Theorems.Consolidated.GeneralLayer031
import TopologyByExample.Theorems.Consolidated.GeneralLayer034
import TopologyByExample.Theorems.Consolidated.GeneralLayer036
import TopologyByExample.Theorems.Consolidated.GeneralLayer037
import TopologyByExample.Theorems.Consolidated.GeneralLayer038
import TopologyByExample.Spaces.CompactHausdorffBatch7Track1
import TopologyByExample.OpenProblems.Resolved.FrontierMinedCompactHausdorff
import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Operators.WedgeBlowUpCovering
import TopologyByExample.Theorems.LindelofCharacterBound
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer006
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer011
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer013
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer014
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer015
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer029
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer034
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer035
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer038
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer040
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer060
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer061
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer062
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer064
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer065
import TopologyByExample.Spaces.DoubleArrow
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.TinyBundle019
import TopologyByExample.Operators.Sum
import TopologyByExample.Theorems.Consolidated.Sweep29

/-!
# Ten additional compact Hausdorff profiles

The Higson compactification changes zero-dimensionality in three sums.
The product of the double arrow square and Cantor space gives the fourth profile.
Pointed cones over the ray partners give three connected analogues.
The filled tree and its wedges supply three connected Corson profiles.
The compact Hausdorff implications determine the remaining coordinates in each case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace
open scoped TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions.CompactExtraProfiles

open Slices.CompactHausdorff Slices.CompactHausdorff.Witnesses

-- These premises belong to the calling study. A global instance would assert them unconditionally.
set_option linter.concreteInstances false
variable [StudyInputs]
open CompactHausdorff

/-- The 28 coordinates, with the finite flag in the low bit. -/
def bits (n : Nat) (i : Fin 28) := n.testBit i.val

set_option maxRecDepth 8192 in
set_option maxHeartbeats 3000000 in
-- Propagate the distinguishing properties and check the encoding of the free flags.
omit [StudyInputs] in
private theorem sum_unique (r : Fin 28 → Bool) (hr : Compatible r)
    (h6 : r 6 = true) (h13 : r 13 = false) (h14 : r 14 = true) (h20 : r 20 = false)
      (h22 : r 22 = false) (h27 : r 27 = false) :
    r = bits (if r 5 then 16488 else if r 3 then 16456 else 16448) := by
  obtain ⟨a, laws⟩ := hr
  have admissible : r 5 = true → r 3 = true := by grind only
  have facts : r 0 = false ∧ r 1 = false ∧ r 2 = false ∧ r 4 = false ∧ r 6 = true ∧ r 7 = false ∧
      r 8 = false ∧ r 9 = false ∧ r 10 = false ∧ r 11 = false ∧ r 12 = false ∧
      r 13 = false ∧ r 14 = true ∧ r 15 = false ∧ r 16 = false ∧ r 17 = false ∧
      r 18 = false ∧ r 19 = false ∧ r 20 = false ∧ r 21 = false ∧ r 22 = false ∧
      r 23 = false ∧ r 24 = false ∧ r 25 = false ∧ r 26 = false ∧ r 27 = false := by
    grind only
  obtain ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17,
      h18, h19, h20, h21, h22, h23, h24, h25⟩ := facts
  apply Slices.CompactHausdorff.ext
  simp only [h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17,
      h18, h19, h20, h21, h22, h23, h24, h25]
  generalize r 3 = b3, r 5 = b5 at admissible ⊢
  revert admissible
  revert b3 b5
  decide +kernel

omit [StudyInputs] in
private theorem coord {X : Type} [TopologicalSpace X] {r : Fin 28 → Bool}
    (h : studyRow X = r) (i : Fin 28) : studyProperty X i ↔ r i = true := by
  rw [← h]
  classical
  exact decide_eq_true_iff.symm

private theorem add_ray (i : PartnerSpace) (h6 : witnessRows i 6 = true)
    (h13 : witnessRows i 13 = false) (h14 : witnessRows i 14 = true)
    (h22 : witnessRows i 22 = false) :
    bits (if witnessRows i 5 then 16488 else if witnessRows i 3 then 16456 else 16448)
      ∈ realisedRows := by
  obtain ⟨X, t, ⟨hc, ht⟩, hr⟩ := witnessRows_realised i
  let Y := SlowRay.Space
  have hβ : ContainsBetaNat X := (coord hr 14).mpr h14
  obtain ⟨e, _⟩ := hβ.out
  have : Nonempty X := ⟨e (pure 0)⟩
  have : Nonempty Y := ⟨SlowRay.ray 0⟩
  have hw : WeightAtMostContinuum Y := separable_regular_weightAtMostContinuum
  let r := Witnesses.studyRow (X ⊕ Y)
  have hj : Witnesses.studyRow (X ⊕ Y) = r := rfl
  have laws := compatible (X ⊕ Y)
  have h3 : r 3 = witnessRows i 3 := by
    apply Bool.eq_iff_iff.mpr
    rw [← coord hj, ← coord hr]
    change WeightAtMostContinuum (X ⊕ Y) ↔ WeightAtMostContinuum X
    exact weightAtMostContinuum_sum_iff.trans (and_iff_left hw)
  have h5 : r 5 = witnessRows i 5 := by
    apply Bool.eq_iff_iff.mpr
    rw [← coord hj, ← coord hr]
    change SeparableSpace (X ⊕ Y) ↔ SeparableSpace X
    exact separableSpace_sum_iff.trans (and_iff_left inferInstance)
  have h := sum_unique r laws
    ((coord hj 6).mp (ccc_sum_iff.mpr ⟨(coord hr 6).mpr h6,
      countableChainCondition_of_separableSpace⟩))
    (Bool.eq_false_iff.mpr fun h ↦
      (hasNontrivialConvergentSequence_sum_iff.mp ((coord hj 13).mpr h)).elim
        (fun hx ↦ Bool.eq_false_iff.mp h13 ((coord hr 13).mp hx)) SlowRay.no_sequence)
    ((coord hj 14).mp (containsBetaNat_sum_iff.mpr (.inl hβ)))
    (Bool.eq_false_iff.mpr fun h ↦ SlowRay.not_zeroDimensional
      (zeroDimensionalSpace_sum_iff.mp ((coord hj 20).mpr h)).2)
    (Bool.eq_false_iff.mpr fun h ↦ Bool.eq_false_iff.mp h22 ((coord hr 22).mp
      (fSpace_sum_iff.mp ((coord hj 22).mpr h)).1))
    (Bool.eq_false_iff.mpr fun h ↦ not_preconnectedSpace_sum ((coord hj 27).mpr h))
  refine ⟨X ⊕ Y, inferInstance, ⟨inferInstance, inferInstance⟩, hj.trans ?_⟩
  rw [← h3, ← h5]
  exact h

/-- Three profiles with a copy of βℕ and no nontrivial convergent sequence.
The summands are the zero-dimensional witnesses numbered 45 through 47 (zero based). -/
theorem ray_profiles : bits 16448 ∈ realisedRows ∧ bits 16456 ∈ realisedRows ∧
    bits 16488 ∈ realisedRows :=
  ⟨add_ray .largeMeasurePair rfl rfl rfl rfl, add_ray .measurePair rfl rfl rfl rfl,
    add_ray .identifiedPair rfl rfl rfl rfl⟩

set_option maxRecDepth 8192 in
set_option maxHeartbeats 3000000 in
-- Propagate the distinguishing properties and check the encoding of the free flags.
omit [StudyInputs] in
private theorem cone_unique (r : Fin 28 → Bool) (hr : Compatible r)
    (h6 : r 6 = true) (h13 : r 13 = false) (h14 : r 14 = true) (h27 : r 27 = true) :
    r = bits (if r 5 then 134234216 else if r 3 then 134234184 else 134234176) := by
  obtain ⟨a, laws⟩ := hr
  have admissible : r 5 = true → r 3 = true := by grind only
  have facts : r 0 = false ∧ r 1 = false ∧ r 2 = false ∧ r 4 = false ∧ r 6 = true ∧ r 7 = false ∧
      r 8 = false ∧ r 9 = false ∧ r 10 = false ∧ r 11 = false ∧ r 12 = false ∧
      r 13 = false ∧ r 14 = true ∧ r 15 = false ∧ r 16 = false ∧ r 17 = false ∧
      r 18 = false ∧ r 19 = false ∧ r 20 = false ∧ r 21 = false ∧ r 22 = false ∧
      r 23 = false ∧ r 24 = false ∧ r 25 = false ∧ r 26 = false ∧ r 27 = true := by
    grind only
  obtain ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17,
      h18, h19, h20, h21, h22, h23, h24, h25⟩ := facts
  apply Slices.CompactHausdorff.ext
  simp only [h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17,
      h18, h19, h20, h21, h22, h23, h24, h25]
  generalize r 3 = b3, r 5 = b5 at admissible ⊢
  revert admissible
  revert b3 b5
  decide +kernel

private theorem add_cone (i : PartnerSpace) (h6 : witnessRows i 6 = true)
    (h13 : witnessRows i 13 = false) (h14 : witnessRows i 14 = true) :
    bits (if witnessRows i 5 then 134234216 else if witnessRows i 3 then 134234184
      else 134234176) ∈ realisedRows := by
  obtain ⟨X, t, ⟨hc, ht⟩, hr⟩ := witnessRows_realised i
  have hβ : ContainsBetaNat X := (coord hr 14).mpr h14
  obtain ⟨e, _⟩ := hβ.out
  have : Nonempty X := ⟨e (pure 0)⟩
  have := Oscillation.connected
  have := Oscillation.separable
  have := Oscillation.nontrivial
  obtain ⟨u,v,huv⟩ := exists_pair_ne Oscillation.Limit
  let Z := PointedCone X Oscillation.Limit v
  have : CompactSpace Z := PointedCone.compactSpace
  have : T2Space Z := PointedCone.t2Space
  have : WeightAtMostContinuum Oscillation.Limit := separable_regular_weightAtMostContinuum
  let r := Witnesses.studyRow Z
  have hj : Witnesses.studyRow Z = r := rfl
  have laws := compatible Z
  have h3 : r 3 = witnessRows i 3 := by
    apply Bool.eq_iff_iff.mpr
    rw [← coord hj, ← coord hr]
    change WeightAtMostContinuum Z ↔ WeightAtMostContinuum X
    exact ⟨fun h ↦ Classical.byContradiction fun hn ↦
      PointedCone.not_weightAtMostContinuum hn u huv h, fun _ ↦ PointedCone.weightAtMostContinuum⟩
  have h5 : r 5 = witnessRows i 5 := by
    apply Bool.eq_iff_iff.mpr
    rw [← coord hj, ← coord hr]
    change SeparableSpace Z ↔ SeparableSpace X
    exact ⟨fun h ↦ Classical.byContradiction fun hn ↦
      PointedCone.not_separableSpace hn u huv h, fun _ ↦ PointedCone.separableSpace⟩
  have hns : ¬HasNontrivialConvergentSequence X := fun h ↦
    Bool.eq_false_iff.mp h13 ((coord hr 13).mp h)
  have h := cone_unique r laws ((coord hj 6).mp (PointedCone.ccc ((coord hr 6).mpr h6)))
    (Bool.eq_false_iff.mpr fun h ↦
      PointedCone.not_hasNontrivialConvergentSequence hns Oscillation.no_sequence
        ((coord hj 13).mpr h))
    ((coord hj 14).mp (PointedCone.containsBetaNat u huv))
    ((coord hj 27).mp PointedCone.preconnectedSpace)
  refine ⟨Z, inferInstance, ⟨inferInstance, inferInstance⟩, hj.trans ?_⟩
  rw [← h3, ← h5]
  exact h

/-- Connected analogues of the three disconnected ray profiles. -/
theorem cone_profiles : bits 134234176 ∈ realisedRows ∧ bits 134234184 ∈ realisedRows ∧
    bits 134234216 ∈ realisedRows :=
  ⟨add_cone .largeMeasurePair rfl rfl rfl, add_cone .measurePair rfl rfl rfl,
    add_cone .identifiedPair rfl rfl rfl⟩

open DoubleArrow

private abbrev D := (DoubleArrow × DoubleArrow) × (ℕ → Bool)

omit [StudyInputs] in
private theorem not_hs : ¬ HereditarilySeparableSpace D := by
  intro h
  let I := Ioo (0 : unitInterval) 1
  let f : I → D := fun x ↦ ((lower x x.property.1, upper x x.property.2), fun _ ↦ false)
  have : DiscreteTopology (range f) := by
    apply discreteTopology_iff_isOpen_singleton.mpr
    rintro ⟨_, x, rfl⟩
    apply isOpen_induced_iff.mpr
    refine ⟨((Iio (upper x x.property.2)) ×ˢ (Ioi (lower x x.property.1))) ×ˢ univ,
      (isOpen_Iio.prod isOpen_Ioi).prod isOpen_univ, ?_⟩
    ext ⟨_, y, rfl⟩
    constructor
    · rintro ⟨⟨h₁, h₂⟩, -⟩
      have he : y = x := Subtype.ext (le_antisymm
        ((lower_lt_upper (hx := y.property.1) (hy := x.property.2)).mp h₁)
        ((lower_lt_upper (hx := x.property.1) (hy := y.property.2)).mp h₂))
      subst y
      rfl
    · intro he
      rw [mem_singleton_iff.mp he]
      have hlt := (lower_lt_upper (hx := x.property.1) (hy := x.property.2)).mpr le_rfl
      exact ⟨⟨hlt, hlt⟩, trivial⟩
  have := h.out (range f)
  have hc : (range f).Countable := countable_coe_iff.mp (separableSpace_iff_countable.mp this)
  have hI : I.Countable := by
    apply (hc.image (fun z ↦ proj z.1.1)).mono
    intro x hx
    exact ⟨f ⟨x, hx⟩, mem_range_self _, rfl⟩
  apply not_countable_univ (α := unitInterval)
  apply ((hI.insert 0).insert 1).mono
  intro x _
  rcases (show x ≤ 1 from le_top).eq_or_lt with rfl | h₁
  · exact mem_insert _ _
  rcases (show 0 ≤ x from bot_le).eq_or_lt with he | h₀
  · exact mem_insert_of_mem _ (mem_insert_iff.mpr (.inl he.symm))
  exact mem_insert_of_mem _ (mem_insert_of_mem _ ⟨h₀, h₁⟩)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 3000000 in
-- Propagate the distinguishing properties and check the encoding of the free flags.
omit [StudyInputs] in
private theorem product_unique (r : Fin 28 → Bool) (hr : Compatible r)
    (h5 : r 5 = true) (h7 : r 7 = true) (h17 : r 17 = false) (h18 : r 18 = false)
      (h20 : r 20 = true) :
    r = bits 1064940 := by
  obtain ⟨a, laws⟩ := hr
  have facts : r 0 = false ∧ r 1 = false ∧ r 2 = true ∧ r 3 = true ∧ r 4 = false ∧ r 5 = true ∧
      r 6 = true ∧ r 7 = true ∧ r 8 = true ∧ r 9 = true ∧ r 10 = true ∧
      r 11 = true ∧ r 12 = true ∧ r 13 = true ∧ r 14 = false ∧ r 15 = false ∧
      r 16 = false ∧ r 17 = false ∧ r 18 = false ∧ r 19 = false ∧ r 20 = true ∧
      r 21 = false ∧ r 22 = false ∧ r 23 = false ∧ r 24 = false ∧ r 25 = false ∧
      r 26 = false ∧ r 27 = false := by
    grind only
  obtain ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17,
      h18, h19, h20, h21, h22, h23, h24, h25, h26, h27⟩ := facts
  apply Slices.CompactHausdorff.ext
  simp only [h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17,
      h18, h19, h20, h21, h22, h23, h24, h25, h26, h27]
  decide +kernel

/-- The double arrow square times Cantor space realises the separable first-countable
zero-dimensional profile failing complete normality and hereditary separability. -/
theorem product_profile : bits 1064940 ∈ realisedRows := by
  let r := Witnesses.studyRow D
  have hi : Witnesses.studyRow D = r := rfl
  have laws := compatible D
  have hn : ¬ CompletelyNormalSpace D := not_completelyNormalSpace_prod
    FrontierRemainder.square_not_perfect Sweep29E1.tendsto_indicator_singleton
      Sweep29E1.indicator_singleton_ne
  have h := product_unique r laws ((coord hi 5).mp (inferInstance : SeparableSpace D))
    ((coord hi 7).mp (inferInstance : FirstCountableTopology D))
    (Bool.eq_false_iff.mpr (mt (coord hi 17).mpr hn))
    (Bool.eq_false_iff.mpr (mt (coord hi 18).mpr not_hs))
    ((coord hi 20).mp (inferInstance : ZeroDimensionalSpace D))
  refine ⟨D, inferInstance, ⟨inferInstance, inferInstance⟩, hi.trans ?_⟩
  exact h

open CorsonTree Cardinal

set_option maxRecDepth 8192 in
set_option maxHeartbeats 3000000 in
-- Propagate the distinguishing properties and check the encoding of the free flags.
omit [StudyInputs] in
private theorem tree_unique (r : Fin 28 → Bool) (hr : Compatible r)
    (h16 : r 16 = true) (h25 : r 25 = false) (h26 : r 26 = true) (h27 : r 27 = true)
      (h6 : r 6 = false) :
    r = bits (if r 7 then 201539468 else if r 2 then 201539340 else 201539328) := by
  obtain ⟨a, laws⟩ := hr
  have admissible : r 7 = true → r 2 = true := by grind only
  have facts : r 0 = false ∧ r 1 = false ∧ r 3 = r 2 ∧ r 4 = false ∧ r 5 = false ∧ r 6 = false ∧
      r 8 = true ∧ r 9 = true ∧ r 10 = true ∧ r 11 = true ∧ r 12 = true ∧
      r 13 = true ∧ r 14 = false ∧ r 15 = false ∧ r 16 = true ∧ r 17 = true ∧
      r 18 = false ∧ r 19 = false ∧ r 20 = false ∧ r 21 = false ∧ r 22 = false ∧
      r 23 = false ∧ r 24 = false ∧ r 25 = false ∧ r 26 = true ∧ r 27 = true := by
    by_cases h : r 2 = true <;> grind only
  obtain ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17,
      h18, h19, h20, h21, h22, h23, h24, h25⟩ := facts
  apply Slices.CompactHausdorff.ext
  simp only [h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17,
      h18, h19, h20, h21, h22, h23, h24, h25]
  generalize r 7 = b7, r 2 = b2 at admissible ⊢
  revert admissible
  revert b7 b2
  decide +kernel

private theorem tree_profile (X : Type) [TopologicalSpace X] [h : CorsonCompactSpace X]
    [HereditarilyParacompactSpace X] [PreconnectedSpace X] (hne : ¬ EberleinCompactSpace X)
    (hnc : ¬studyProperty X 6) :
    bits (if studyRow X 7 then 201539468 else
      if studyRow X 2 then 201539340 else 201539328) ∈ realisedRows := by
  have : CompactSpace X := h.out.1
  have : T2Space X := h.out.2.1
  let r := Witnesses.studyRow X
  have hi : Witnesses.studyRow X = r := rfl
  have laws := compatible X
  have he := tree_unique r laws ((coord hi 16).mp (inferInstance : HereditarilyParacompactSpace X))
    (Bool.eq_false_iff.mpr (mt (coord hi 25).mpr hne)) ((coord hi 26).mp h)
    ((coord hi 27).mp (inferInstance : PreconnectedSpace X))
    (Bool.eq_false_iff.mpr (mt (coord hi 6).mpr hnc))
  refine ⟨X, inferInstance, ⟨inferInstance, inferInstance⟩, hi.trans ?_⟩
  exact he

private theorem with_star (Y : Type) [TopologicalSpace Y] [Nonempty Y]
    [PreconnectedSpace Y] [EberleinCompactSpace Y] [HereditarilyParacompactSpace Y]
    (hn : ¬FirstCountableTopology Y) (b : Bool) (hb : #Y ≤ 𝔠 ↔ b = true) :
    bits (if b then 201539340 else 201539328) ∈ realisedRows := by
  have : Nonempty Tree := ⟨edge FirstCountableCorsonNonEberlein.root 0⟩
  have : CorsonCompactSpace Y := eberleinCompact_corsonCompact
  have : T2Space Y := corsonCompact_t2
  have : HasClosedPoint Y := hasClosedPoint_of_t1Space
  have : HasClosedPoint Tree := hasClosedPoint_of_t1Space
  let X := ClosedPointWedge Tree Y
  have : CorsonCompactSpace X := wedge_corsonCompact_iff.mpr ⟨corson, inferInstance⟩
  have : HereditarilyParacompactSpace X :=
    wedge_hereditarilyParacompact_iff.mpr ⟨hereditary, inferInstance⟩
  have : PreconnectedSpace X := ClosedPointWedge.preconnectedSpace_iff.mpr
    ⟨connected, inferInstance⟩
  have hr := tree_profile X (fun h ↦ not_eberlein (wedge_eberleinCompact_iff.mp h).1)
    (fun h ↦ not_chain_condition (wedge_ccc_iff.mp h).1)
  have h7 : studyRow X 7 = false := Bool.eq_false_iff.mpr fun h ↦ hn
    (ClosedPointWedge.firstCountableTopology_iff.mp ((coord (X := X) rfl 7).mpr h)).2
  have := first_countable
  have h2 : studyRow X 2 = b := by
    apply Bool.eq_iff_iff.mpr
    rw [← coord (X := X) rfl]
    exact wedge_cardinalityAtMostContinuum_iff.trans
      ((and_iff_right CardinalFunctions.cardinal_le_continuum_of_firstCountable_lindelof).trans hb)
  rw [h7, h2] at hr
  exact hr

/-- The filled tree and its wedges with two stars realize three connected profiles. -/
theorem tree_profiles : bits 201539468 ∈ realisedRows ∧ bits 201539340 ∈ realisedRows ∧
    bits 201539328 ∈ realisedRows := by
  refine ⟨?_, ?_, ?_⟩
  · have := corson
    have := connected
    have := hereditary
    have hr := tree_profile Tree not_eberlein not_chain_condition
    rw [(coord (X := Tree) rfl 7).mp first_countable, ite_eq_left rfl] at hr
    exact hr
  · have := CompactUncountableStar.nonempty
    have := CompactUncountableStar.injectivelyPathConnectedSpace
    have := compactUncountableStar_eberleinCompact
    have := compactUncountableStar_hereditarilyParacompact
    exact with_star CompactUncountableStar compactUncountableStar_not_firstCountable true
      (iff_of_true compactUncountableStar_cardinalityAtMostContinuum rfl)
  · have := CompactSupercontinuumStar.nonempty
    have := CompactSupercontinuumStar.preconnectedSpace
    have := CompactSupercontinuumStar.eberleinCompactSpace
    have := CompactSupercontinuumStar.hereditarilyParacompactSpace
    exact with_star CompactSupercontinuumStar.Space
      CompactSupercontinuumStar.not_firstCountableTopology
      false (iff_of_false CompactSupercontinuumStar.not_cardinalityAtMostContinuum (by decide))

end TopologyByExample.OpenProblems.Solutions.CompactExtraProfiles
