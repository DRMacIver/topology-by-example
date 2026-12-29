/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# A Hausdorff extension with one distinguished point

Take countably many copies of a space and a limit copy. For each point, the
sequence of copies of that point converges to the corresponding point of the
limit copy. A neighborhood of the new point contains these sequences eventually
outside countably many members of a prescribed cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LimitSlices

open QagtPartQ2

variable {Y : Type} (C : Set (Set Y))

/-- A sequence of copies of a space with its limit copy and an extra point. -/
inductive Space (C : Set (Set Y)) where
  | apex
  | row (k : Option ℕ) (y : Y)

open Space

variable [TopologicalSpace Y]

instance : TopologicalSpace (Space C) where
  IsOpen U :=
    (∀ k, IsOpen (row k ⁻¹' U)) ∧
    (∀ y, row none y ∈ U → ∀ᶠ n in atTop, row (some n) y ∈ U) ∧
    (apex ∈ U → ∃ D ⊆ C, D.Countable ∧
      ∀ y ∉ ⋃₀ D, ∀ᶠ n in atTop, row (some n) y ∈ U)
  isOpen_univ := by
    exact ⟨fun _ ↦ isOpen_univ, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial,
      fun _ ↦ ⟨∅, empty_subset _, countable_empty, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun k ↦ (hu.1 k).inter (hv.1 k),
      fun y h ↦ (hu.2.1 y h.1).and (hv.2.1 y h.2), ?_⟩
    intro h
    obtain ⟨D, hd, cd, td⟩ := hu.2.2 h.1
    obtain ⟨E, he, ce, te⟩ := hv.2.2 h.2
    refine ⟨D ∪ E, union_subset hd he, cd.union ce, fun y hy ↦ ?_⟩
    rw [sUnion_union] at hy
    exact (td y (fun h ↦ hy (.inl h))).and (te y (fun h ↦ hy (.inr h)))
  isOpen_sUnion S hs := by
    refine ⟨fun k ↦ ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1 k
    · rintro y ⟨U, hu, hy⟩
      exact ((hs U hu).2.1 y hy).mono fun _ h ↦ mem_sUnion_of_mem h hu
    · rintro ⟨U, hu, ha⟩
      obtain ⟨D, hd, cd, td⟩ := (hs U hu).2.2 ha
      exact ⟨D, hd, cd, fun y hy ↦ (td y hy).mono fun _ h ↦ mem_sUnion_of_mem h hu⟩

/-- Open columns through every level of the sequence, omitting the apex. -/
def column (U : Set Y) : Set (Space C) := {x | ∃ k y, y ∈ U ∧ row k y = x}

omit [TopologicalSpace Y] in
@[simp] theorem row_mem_column {k : Option ℕ} {y : Y} {U : Set Y} :
    row k y ∈ column C U ↔ y ∈ U := by
  simp [column]

theorem open_column {U : Set Y} (h : IsOpen U) : IsOpen (column C U) := by
  refine ⟨?_, ?_, by simp [column]⟩
  · intro k
    rwa [show row k ⁻¹' column C U = U by ext; simp]
  intro y hy
  exact Eventually.of_forall fun _ ↦ (row_mem_column C).mpr ((row_mem_column C).mp hy)

/-- Slices over a fixed finite level are clopen. -/
def level (n : ℕ) : Set (Space C) := range (row (some n))

theorem clopen_level (m : ℕ) : IsClopen (level C m) := by
  have hp (k : Option ℕ) : row k ⁻¹' level C m = { _y : Y | some m = k } := by
    ext y
    simp [level]
  constructor
  · apply isOpen_compl_iff.mp
    refine ⟨fun k ↦ ?_, fun y _ ↦ ?_,
      fun _ ↦ ⟨∅, empty_subset _, countable_empty, fun y _ ↦ ?_⟩⟩
    · rw [preimage_compl, hp]
      by_cases h : some m = k <;> simp [h]
    all_goals
      exact (eventually_gt_atTop m).mono fun n hn ↦ by simp [level, hn.ne]
  refine ⟨fun k ↦ ?_, by simp [level], by simp [level]⟩
  rw [hp]
  by_cases h : some m = k <;> simp [h]

theorem closed_column {F U : Set Y} (hf : IsClosed F) (hu : U ∈ C) (hs : F ⊆ U) :
    IsClosed (column C F) := by
  apply isOpen_compl_iff.mp
  refine ⟨fun k ↦ ?_, fun y hy ↦ Eventually.of_forall fun _ ↦ ?_,
    fun _ ↦ ⟨{U}, singleton_subset_iff.mpr hu, countable_singleton _,
      fun y hy ↦ Eventually.of_forall fun _ ↦ ?_⟩⟩
  · rw [preimage_compl, show row k ⁻¹' column C F = F by ext; simp]
    exact hf.isOpen_compl
  · simpa using hy
  · simp only [sUnion_singleton] at hy
    simpa using mt (@hs y) hy

private theorem disjoint_rows {i j : Option ℕ} (h : i ≠ j) (x y : Y) :
    Disjoint (𝓝 (row i x : Space C)) (𝓝 (row j y : Space C)) := by
  have aux (n : ℕ) (k : Option ℕ) (hk : some n ≠ k) (a b : Y) :
      Disjoint (𝓝 (row (some n) a : Space C)) (𝓝 (row k b : Space C)) := by
    refine disjoint_of_disjoint_of_mem disjoint_compl_right
      ((clopen_level C n).isOpen.mem_nhds (mem_range_self _))
      ((clopen_level C n).isClosed.isOpen_compl.mem_nhds ?_)
    simp [level, hk]
  cases i with
  | some n => exact aux n j h x y
  | none =>
    obtain _ | m := j
    · exact (h rfl).elim
    exact (aux m none h.symm y x).symm

theorem hausdorff [T3Space Y] (ho : ∀ U ∈ C, IsOpen U) (hc : ⋃₀ C = univ) :
    T2Space (Space C) := by
  have apex_disjoint (k : Option ℕ) (y : Y) :
      Disjoint (𝓝 (row k y : Space C)) (𝓝 apex) := by
    obtain ⟨U, hu, hy⟩ := mem_sUnion.mp (show y ∈ ⋃₀ C from hc.symm ▸ mem_univ _)
    obtain ⟨F, hf, hf', hs⟩ := exists_mem_nhds_isClosed_subset ((ho U hu).mem_nhds hy)
    refine disjoint_of_disjoint_of_mem (disjoint_compl_right.mono_left ?_)
      ((open_column C (U := interior F) isOpen_interior).mem_nhds
        ((row_mem_column C).mpr (mem_interior_iff_mem_nhds.mpr hf)))
      ((closed_column C hf' hu hs).isOpen_compl.mem_nhds (by simp [column]))
    rintro _ ⟨k, z, hz, rfl⟩
    exact (row_mem_column C).mpr (interior_subset hz)
  apply t2Space_iff_disjoint_nhds.mpr
  rintro (_ | ⟨i, x⟩) (_ | ⟨j, y⟩) h
  · exact (h rfl).elim
  · exact (apex_disjoint j y).symm
  · exact apex_disjoint i x
  by_cases hij : i = j
  · subst j
    obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation
      (show x ≠ y from fun e ↦ h (congrArg _ e))
    refine disjoint_of_disjoint_of_mem (Set.disjoint_left.mpr ?_)
      ((open_column C hu).mem_nhds ((row_mem_column C).mpr hx))
      ((open_column C hv).mem_nhds ((row_mem_column C).mpr hy))
    rintro _ ⟨k, z, hz, rfl⟩ hz'
    exact Set.disjoint_left.mp hd hz ((row_mem_column C).mp hz')
  exact disjoint_rows C hij x y

private theorem gdelta_tail : IsGδ (⋂ n, (level C n)ᶜ) :=
  IsGδ.iInter_of_isOpen fun n ↦ (clopen_level C n).isClosed.isOpen_compl

private theorem gdelta_apex : IsGδ ({apex} : Set (Space C)) := by
  let U : Set (Space C) := (range (row none))ᶜ
  have ho : IsOpen U := by
    refine ⟨fun k ↦ ?_, by simp [U], fun _ ↦
      ⟨∅, empty_subset _, countable_empty, fun y _ ↦ Eventually.of_forall fun _ ↦ ?_⟩⟩
    · cases k with
      | none => simp [U]
      | some n =>
        rw [show row (some n) ⁻¹' U = univ by ext; simp [U]]
        exact isOpen_univ
    simp [U]
  convert (gdelta_tail C).inter ho.isGδ using 1
  ext x
  rcases x with _ | ⟨_ | m, y⟩ <;> simp [U, level]

private theorem gdelta_column [T1Space Y] (h : topPseudocharacter Y ≤ ℵ₀) (y : Y) :
    IsGδ (column C {y}) := by
  have hy := (le_ciSup Cardinal.bddAbove_of_small y).trans h
  have pos : ∃ F : Set (Set Y), (∀ U ∈ F, IsOpen U) ∧ ⋂₀ F = {y} := by
    refine ⟨{U | IsOpen U ∧ y ∈ U}, fun _ hU ↦ hU.1, ?_⟩
    ext z
    constructor
    · intro hz
      by_contra hne
      exact mem_sInter.mp hz {z}ᶜ ⟨isOpen_compl_singleton, Ne.symm hne⟩ rfl
    · rintro rfl
      exact mem_sInter.mpr fun _ hU ↦ hU.2
  obtain ⟨F, hf, he⟩ := pos
  have hne : Set.Nonempty {κ : Cardinal.{0} | ∃ V : Set (Set Y),
      (∀ U ∈ V, IsOpen U) ∧ ⋂₀ V = {y} ∧ #V = κ} :=
    ⟨#F, F, hf, he, rfl⟩
  obtain ⟨V, hv, heq, hcard⟩ := csInf_mem hne
  obtain ⟨W, hw, hw'⟩ := (show IsGδ ({y} : Set Y) from
    ⟨V, hv, le_aleph0_iff_set_countable.mp (hcard.trans_le hy), heq.symm⟩).eq_iInter_nat
  convert IsGδ.iInter_of_isOpen (fun n ↦ open_column C (hw n)) using 1
  ext x
  cases x with
  | apex => simp [column]
  | row k z => simp [hw']

theorem pseudo [T1Space Y] (h : topPseudocharacter Y ≤ ℵ₀) :
    topPseudocharacter (Space C) ≤ ℵ₀ := by
  have hg : ∀ x : Space C, IsGδ ({x} : Set (Space C)) := by
    rintro (_ | ⟨_ | n, y⟩)
    · exact gdelta_apex C
    · convert (gdelta_column C h y).inter (gdelta_tail C) using 1
      ext x
      rcases x with _ | ⟨_ | m, z⟩ <;> simp [column, level, eq_comm]
    · convert (gdelta_column C h y).inter (clopen_level C n).isOpen.isGδ using 1
      ext x
      rcases x with _ | ⟨_ | m, z⟩ <;> simp [column, level, eq_comm, and_comm]
  apply ciSup_le'
  intro x
  obtain ⟨V, hv, hc, he⟩ := hg x
  exact le_trans (b := #V) (csInf_le' ⟨V, hv, he.symm, rfl⟩)
    (le_aleph0_iff_set_countable.mpr hc)

theorem linear (h : LinearlyLindelofSpace Y) : topLinearLindelofDegree (Space C) ≤ ℵ₀ := by
  apply csInf_le'
  intro ι _ _ U hm ho hu
  have cov (x : Space C) : ∃ i, x ∈ U i := mem_iUnion.mp (hu.symm ▸ mem_univ x)
  have aux (k : Option ℕ) : ∃ J : Set ι, J.Countable ∧ ∀ y, ∃ i ∈ J, row k y ∈ U i := by
    let V (i : ι) := row k ⁻¹' U i
    have vo : ∀ W ∈ range V, IsOpen W := by
      rintro _ ⟨i, rfl⟩
      exact (ho i).1 k
    have vc : ⋃₀ range V = univ := by
      rw [sUnion_range]
      exact eq_univ_of_forall fun y ↦ mem_iUnion.mpr (cov (row k y))
    have vl : ∀ W ∈ range V, ∀ Z ∈ range V, W ⊆ Z ∨ Z ⊆ W := by
      rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
      exact (le_total i j).imp (fun e ↦ preimage_mono (hm e)) (fun e ↦ preimage_mono (hm e))
    obtain ⟨A, ha, ca, hA⟩ := h _ vo vc vl
    have ex (a : A) : ∃ i, V i = a.val := ha a.prop
    choose f hf using ex
    let : Countable A := ca.to_subtype
    refine ⟨range f, countable_range _, fun y ↦ ?_⟩
    obtain ⟨W, hw, hy⟩ := mem_sUnion.mp (show y ∈ ⋃₀ A from hA.symm ▸ mem_univ y)
    exact ⟨_, mem_range_self (⟨W, hw⟩ : A), show y ∈ V (f ⟨W, hw⟩) by rw [hf]; exact hy⟩
  choose J cj hj using aux
  obtain ⟨i, hi⟩ := cov apex
  refine ⟨insert i (⋃ k, J k), le_aleph0_iff_set_countable.mpr
    ((countable_iUnion cj).insert _), eq_univ_of_forall ?_⟩
  rintro (_ | ⟨k, y⟩)
  · exact mem_iUnion₂.mpr ⟨i, mem_insert _ _, hi⟩
  obtain ⟨j, hj', hy⟩ := hj k y
  exact mem_iUnion₂.mpr ⟨j, mem_insert_of_mem _ (mem_iUnion.mpr ⟨k, hj'⟩), hy⟩

end TopologyByExample.OpenProblems.Resolved.LimitSlices
