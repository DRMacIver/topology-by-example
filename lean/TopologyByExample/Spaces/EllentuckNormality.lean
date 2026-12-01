/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Ellentuck
public import Mathlib.Topology.Separation.NotNormal
public import TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
public import TopologyByExample.Theorems.ClosedDiscreteContinuum

/-!
# A closed separable nonnormal subspace of the Ellentuck space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.Ellentuck

/-- The fixed odd part of the reservoirs. -/
def odds : Set ℕ := {k | k % 2 = 1}

/-- The fixed odd part is infinite. -/
theorem infinite_odds : odds.Infinite := by
  apply (Set.infinite_range_of_injective
    (show Function.Injective (fun n : ℕ ↦ 2 * n + 1) from by intro a b h; dsimp at h; omega)).mono
  rintro _ ⟨n, rfl⟩
  change (2 * n + 1) % 2 = 1
  omega

/-- The subspace of all reservoirs containing every odd number. -/
def oddSupersets : Set Ellentuck := {B | odds ⊆ val B}

/-- The supersets subspace is closed. -/
theorem isClosed_oddSupersets : IsClosed oddSupersets := by
  apply isOpen_compl_iff.mp
  intro B hB
  refine ⟨∅, by simp, ?_⟩
  intro C hC hCF
  exact hB (hCF.trans hC.2)

/-- Add a finite set to the fixed odd part. -/
def finiteExtension (s : Finset ℕ) : oddSupersets :=
  ⟨⟨odds ∪ (s : Set ℕ), infinite_odds.mono subset_union_left⟩, subset_union_left⟩

/-- Finite extensions of the odd part are dense in its supersets subspace. -/
theorem dense_finiteExtension : Dense (range finiteExtension) := by
  apply dense_iff_inter_open.mpr
  intro U hU ⟨B, hBU⟩
  obtain ⟨V, hVo, hVU⟩ := isOpen_induced_iff.mp hU
  have hBV : B.val ∈ V := by
    change B ∈ Subtype.val ⁻¹' V
    rw [hVU]
    exact hBU
  obtain ⟨s, hs, hsV⟩ := hVo B.val hBV
  refine ⟨finiteExtension s, ?_, mem_range_self s⟩
  rw [← hVU]
  apply hsV
  exact ⟨subset_union_right, union_subset B.property hs⟩

/-- The supersets subspace is separable. -/
instance : SeparableSpace oddSupersets :=
  ⟨⟨range finiteExtension, countable_range _, dense_finiteExtension⟩⟩

/-- Choose exactly one element of each even pair, retaining all odds. -/
def choiceReservoir (x : ℕ → Bool) : Ellentuck :=
  ⟨odds ∪ range (fun n ↦ 4 * n + if x n then 2 else 0), infinite_odds.mono subset_union_left⟩

/-- The zero choice in a pair belongs exactly when the corresponding bit is false. -/
theorem zero_mem_choice (x : ℕ → Bool) (n : ℕ) :
    4 * n ∈ val (choiceReservoir x) ↔ x n = false := by
  change (4 * n ∈ odds ∪ range (fun m ↦ 4 * m + if x m then 2 else 0)) ↔ _
  constructor
  · rintro (h | ⟨m, hm⟩)
    · change (4 * n) % 2 = 1 at h; omega
    · dsimp at hm
      split_ifs at hm with hx
      · omega
      · have : m = n := by omega
        simpa [this] using hx
  · intro hx
    exact Or.inr ⟨n, by simp [hx]⟩

/-- The other choice in a pair belongs exactly when the bit is true. -/
theorem two_mem_choice (x : ℕ → Bool) (n : ℕ) :
    4 * n + 2 ∈ val (choiceReservoir x) ↔ x n = true := by
  change (4 * n + 2 ∈ odds ∪ range (fun m ↦ 4 * m + if x m then 2 else 0)) ↔ _
  constructor
  · rintro (h | ⟨m, hm⟩)
    · change (4 * n + 2) % 2 = 1 at h; omega
    · dsimp at hm
      split_ifs at hm with hx
      · have : m = n := by omega
        simpa [this] using hx
      · omega
  · intro hx
    exact Or.inr ⟨n, by simp [hx]⟩

/-- The closed family whose even pairs each contain precisely one choice. -/
def choiceFamily : Set Ellentuck :=
  {B | B ∈ oddSupersets ∧ ∀ n, (4 * n ∈ val B ↔ 4 * n + 2 ∉ val B)}

/-- Binary choice reservoirs belong to the family. -/
theorem choiceReservoir_mem (x : ℕ → Bool) : choiceReservoir x ∈ choiceFamily := by
  refine ⟨subset_union_left, fun n ↦ ?_⟩
  rw [zero_mem_choice, two_mem_choice]
  cases x n <;> simp

/-- The family is closed: a finite stem witnesses failure of the choice conditions. -/
theorem isClosed_choiceFamily : IsClosed choiceFamily := by
  classical
  apply isOpen_compl_iff.mp
  intro B hB
  by_cases ho : B ∈ oddSupersets
  · have hn : ∃ n, ¬ (4 * n ∈ val B ↔ 4 * n + 2 ∉ val B) := by
      by_contra! h
      exact hB ⟨ho, h⟩
    obtain ⟨n, hn⟩ := hn
    by_cases hzero : 4 * n ∈ val B
    · have htwo : 4 * n + 2 ∈ val B := by tauto
      refine ⟨{4 * n, 4 * n + 2}, ?_, ?_⟩
      · intro k hk
        simp only [Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton] at hk
        rcases hk with rfl | rfl <;> assumption
      · intro C hC hCD
        exact ((hCD.2 n).mp (hC.1 (by simp))) (hC.1 (by simp))
    · have htwo : 4 * n + 2 ∉ val B := by tauto
      refine ⟨∅, by simp, ?_⟩
      intro C hC hCD
      exact hzero (hC.2 ((hCD.2 n).mpr (fun hk ↦ htwo (hC.2 hk))))
  · refine ⟨∅, by simp, ?_⟩
    intro C hC hCD
    exact ho (hCD.1.trans hC.2)

/-- Two members of the family cannot be properly included in one another. -/
theorem choiceFamily_antichain {B C : Ellentuck} (hB : B ∈ choiceFamily)
    (hC : C ∈ choiceFamily) (hCB : val C ⊆ val B) : C = B := by
  apply val_injective
  apply subset_antisymm hCB
  intro k hk
  have hc : k % 2 = 1 ∨ k = 4 * (k / 4) ∨ k = 4 * (k / 4) + 2 := by omega
  rcases hc with ho | hz | ht
  · exact hC.1 ho
  · rw [hz] at hk ⊢
    apply (hC.2 _).mpr
    intro hn
    exact ((hB.2 _).mp hk) (hCB hn)
  · rw [ht] at hk ⊢
    by_contra hn
    exact ((hB.2 _).mp (hCB ((hC.2 _).mpr hn))) hk

/-- The family is a discrete subspace. -/
instance : DiscreteTopology choiceFamily := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro B
  have he : ({B} : Set choiceFamily) = Subtype.val ⁻¹' basic ∅ (val B.val) := by
    ext C
    constructor
    · rintro rfl
      exact ⟨by simp, subset_rfl⟩
    · intro hC
      exact Subtype.ext (choiceFamily_antichain B.property C.property hC.2)
  rw [he]
  exact (isOpen_basic _ _).preimage continuous_subtypeVal

/-- The binary choices can be recovered from their reservoirs. -/
theorem choiceReservoir_injective : Function.Injective choiceReservoir := by
  intro x y h
  funext n
  have he : (x n = true) ↔ (y n = true) := by
    rw [← two_mem_choice, ← two_mem_choice, h]
  cases hx : x n <;> cases hy : y n <;> simp_all

/-- The choice family, regarded inside the closed separable subspace. -/
def relativeChoices : Set oddSupersets := Subtype.val ⁻¹' choiceFamily

/-- The relative choice family is closed. -/
theorem isClosed_relativeChoices : IsClosed relativeChoices :=
  isClosed_choiceFamily.preimage continuous_subtypeVal

/-- The relative choice family is discrete. -/
instance : DiscreteTopology relativeChoices := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro B
  have he : ({B} : Set relativeChoices) =
      (fun C : relativeChoices ↦ C.val.val) ⁻¹' basic ∅ (val B.val.val) := by
    ext C
    constructor
    · rintro rfl
      exact ⟨by simp, subset_rfl⟩
    · intro hC
      exact Subtype.ext (Subtype.ext
        (choiceFamily_antichain B.property C.property hC.2))
  rw [he]
  exact (isOpen_basic _ _).preimage (continuous_subtypeVal.comp continuous_subtypeVal)

/-- Continuum many binary choices belong to the relative family. -/
theorem continuum_le_relativeChoices : Cardinal.continuum ≤ Cardinal.mk relativeChoices := by
  let f : (ℕ → Bool) → relativeChoices := fun x ↦
    ⟨⟨choiceReservoir x, (choiceReservoir_mem x).1⟩, choiceReservoir_mem x⟩
  have hf : Function.Injective f := by
    intro x y h
    exact choiceReservoir_injective (congrArg (fun z : relativeChoices ↦ z.val.val) h)
  have hc := Cardinal.mk_le_of_injective hf
  rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_aleph0,
    Cardinal.lift_ofNat, Cardinal.two_power_aleph0] at hc
  exact hc

/-- The Ellentuck space is not normal. -/
theorem not_normalSpace : ¬ NormalSpace Ellentuck := by
  intro h
  let := h
  let : NormalSpace oddSupersets := isClosed_oddSupersets.isClosedEmbedding_subtypeVal.normalSpace
  exact isClosed_relativeChoices.not_normal_of_continuum_le_mk continuum_le_relativeChoices
    inferInstance

/-- No sigma-locally finite base exists on the Ellentuck space. -/
theorem not_sigmaLocallyFiniteBase : ¬ SigmaLocallyFiniteBase Ellentuck := by
  intro h
  let := h
  let : SecondCountableTopology oddSupersets :=
    secondCountableTopology_of_sigmaLocallyFiniteBase_of_separableSpace
  have hc : Countable relativeChoices := separableSpace_iff_countable.mp inferInstance
  exact (not_le_of_gt Cardinal.aleph0_lt_continuum)
    (continuum_le_relativeChoices.trans (@Cardinal.mk_le_aleph0 relativeChoices hc))

/-- The same closed separable subspace excludes countable paracompactness. -/
theorem not_countablyParacompactSpace : ¬ CountablyParacompactSpace Ellentuck := by
  intro h
  let := h
  let : CountablyParacompactSpace oddSupersets :=
    isClosed_oddSupersets.isClosedEmbedding_subtypeVal.countablyParacompactSpace
  exact isClosed_relativeChoices.not_countablyParacompactSpace_of_continuum_le_mk
    continuum_le_relativeChoices inferInstance

end TopologyByExample.Ellentuck
