/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScatterQuotients
import Mathlib.Tactic.TypeStar

/-!
# Prescribing a quasicomponent by attaching scattered spaces

For each ordered pair of points of a space, attach a copy of the scattered rank
space with its two distinguished fibres collapsed onto that pair. The original
space embeds as a closed subspace, and every point outside it has a clopen
neighbourhood basis disjoint from it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.Scatter

/-- The original points and the points outside the two distinguished fibres
in each attached copy of the rank space. -/
inductive Extension (S : Type*) where
  /-- An original point. -/
  | core (x : S)
  /-- A point in the copy attached at the ordered pair (a,b). -/
  | side (a b : S) (z : {z : Space // z ∉ fibre 0 ∪ fibre 1})

namespace Extension

variable {S : Type*}

open Classical in
/-- Map from the copy of the rank space attached at a given ordered pair. -/
def attach (a b : S) (z : Space) : Extension S :=
  if hu : z ∈ fibre 0 ∪ fibre 1 then
    if z ∈ fibre 0 then .core a else .core b
  else .side a b ⟨z, hu⟩

theorem attach_left (a b : S) {z : Space} (hz : z ∈ fibre 0) :
    attach a b z = core a := by
  simp only [attach, mem_union, hz, true_or, ↓reduceDIte, ↓reduceIte]

theorem attach_right (a b : S) {z : Space} (hz : z ∈ fibre 1) :
    attach a b z = core b := by
  have hn : z ∉ fibre 0 := disjoint_right.mp disjoint_fibres hz
  simp only [attach, mem_union, hz, hn, or_true, ↓reduceDIte, ↓reduceIte]

theorem attach_side (a b : S) {z : Space} (hz : z ∉ fibre 0 ∪ fibre 1) :
    attach a b z = side a b ⟨z, hz⟩ := by
  rw [attach, dite_eq_right hz]

variable [TopologicalSpace S]

/-- The final topology for the core and the maps from all the attached copies. -/
instance : TopologicalSpace (Extension S) where
  IsOpen U := IsOpen (core ⁻¹' U) ∧ ∀ a b : S, IsOpen (attach a b ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ isOpen_univ⟩
  isOpen_inter _ _ h k := ⟨h.1.inter k.1, fun a b ↦ (h.2 a b).inter (k.2 a b)⟩
  isOpen_sUnion T ht := by
    refine ⟨?_, fun a b ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (ht U hU).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (ht U hU).2 a b

theorem isOpen_iff {U : Set (Extension S)} :
    IsOpen U ↔ IsOpen (core ⁻¹' U) ∧ ∀ a b : S, IsOpen (attach a b ⁻¹' U) := Iff.rfl

theorem isClosed_iff {U : Set (Extension S)} :
    IsClosed U ↔ IsClosed (core ⁻¹' U) ∧ ∀ a b : S, IsClosed (attach a b ⁻¹' U) := by
  simp only [← isOpen_compl_iff, isOpen_iff, preimage_compl]

theorem continuous_core : Continuous (core : S → Extension S) :=
  continuous_def.mpr fun _ hU ↦ (isOpen_iff.mp hU).1

theorem continuous_attach (a b : S) : Continuous (attach a b) :=
  continuous_def.mpr fun _ hU ↦ (isOpen_iff.mp hU).2 a b

omit [TopologicalSpace S] in
theorem core_injective : Function.Injective (core : S → Extension S) :=
  fun _ _ h ↦ core.inj h

/-- Attaching all the copies preserves the topology on the original space. -/
theorem isClosedEmbedding_core : IsClosedEmbedding (core : S → Extension S) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_core core_injective
  intro F hF
  refine isClosed_iff.mpr ⟨by rwa [preimage_image_eq _ core_injective], fun a b ↦ ?_⟩
  have he : attach a b ⁻¹' (core '' F) = {z ∈ fibre 0 | a ∈ F} ∪ {z ∈ fibre 1 | b ∈ F} := by
    ext z
    by_cases h0 : z ∈ fibre 0
    · have h1 := disjoint_left.mp disjoint_fibres h0
      simp only [mem_preimage, attach_left _ _ h0, core_injective.mem_set_image, mem_union,
        mem_ofPred_eq, h0, h1, true_and, false_and, or_false]
    by_cases h1 : z ∈ fibre 1
    · simp only [mem_preimage, attach_right _ _ h1, core_injective.mem_set_image, mem_union,
        mem_ofPred_eq, h0, h1, false_and, true_and, false_or]
    have h : z ∉ fibre 0 ∪ fibre 1 := fun hz ↦ hz.elim h0 h1
    simp only [mem_preimage, attach_side _ _ h, mem_image,
      reduceCtorEq, and_false, exists_false, mem_union, mem_ofPred_eq, h0, h1, false_and, or_false]
  rw [he]
  exact ((isClosed_fibre 0).inter (isClosed_const (p := a ∈ F))).union
    ((isClosed_fibre 1).inter (isClosed_const (p := b ∈ F)))

omit [TopologicalSpace S] in
private theorem preimage_core_attach_image (a b : S) {C : Set Space}
    (hd : Disjoint C (fibre 0 ∪ fibre 1)) : core ⁻¹' (attach a b '' C) = ∅ := by
  apply eq_empty_of_forall_notMem
  rintro x ⟨z, hz, he⟩
  rw [attach_side _ _ (disjoint_left.mp hd hz)] at he
  cases he

omit [TopologicalSpace S] in
private theorem preimage_attach_image (a b c d : S) {C : Set Space}
    (hd : Disjoint C (fibre 0 ∪ fibre 1)) :
    attach c d ⁻¹' (attach a b '' C) = {z ∈ C | a = c ∧ b = d} := by
  ext z
  constructor
  · rintro ⟨w, hw, he⟩
    rw [attach_side _ _ (disjoint_left.mp hd hw)] at he
    by_cases hz : z ∈ fibre 0 ∪ fibre 1
    · rcases hz with hz | hz
      · rw [attach_left _ _ hz] at he
        cases he
      · rw [attach_right _ _ hz] at he
        cases he
    rw [attach_side _ _ hz] at he
    obtain ⟨rfl, rfl, h⟩ := side.inj he
    have heq : w = z := congrArg Subtype.val h
    exact ⟨heq ▸ hw, rfl, rfl⟩
  · rintro ⟨hz, rfl, rfl⟩
    exact mem_image_of_mem _ hz

theorem isOpen_attach_image (a b : S) {C : Set Space} (hC : IsOpen C)
    (hd : Disjoint C (fibre 0 ∪ fibre 1)) : IsOpen (attach a b '' C) := by
  refine isOpen_iff.mpr ⟨?_, fun c d ↦ ?_⟩
  · rw [preimage_core_attach_image a b hd]
    exact isOpen_empty
  · rw [preimage_attach_image _ _ _ _ hd]
    exact hC.inter (isOpen_const (p := a = c ∧ b = d))

theorem isClosed_attach_image (a b : S) {C : Set Space} (hC : IsClosed C)
    (hd : Disjoint C (fibre 0 ∪ fibre 1)) : IsClosed (attach a b '' C) := by
  refine isClosed_iff.mpr ⟨?_, fun c d ↦ ?_⟩
  · rw [preimage_core_attach_image a b hd]
    exact isClosed_empty
  · rw [preimage_attach_image _ _ _ _ hd]
    exact hC.inter (isClosed_const (p := a = c ∧ b = d))

instance [T1Space S] : T1Space (Extension S) where
  t1 x := by
    cases x with
    | core x =>
      rw [← image_singleton]
      exact isClosedEmbedding_core.isClosedMap _ isClosed_singleton
    | side a b z =>
      rw [← attach_side a b z.property, ← image_singleton]
      exact isClosed_attach_image a b isClosed_singleton (disjoint_singleton_left.mpr z.property)

/-- Away from the original space there is a clopen basis missing the whole core. -/
theorem exists_clopen_off_core {x : Extension S} (hx : x ∉ range core)
    {U : Set (Extension S)} (hu : IsOpen U) (h : x ∈ U) :
    ∃ C : Set (Extension S), IsClopen C ∧ x ∈ C ∧ C ⊆ U ∧ Disjoint C (range core) := by
  cases x with
  | core z => exact (hx (mem_range_self z)).elim
  | side a b z =>
    have hm : z.val ∈ attach a b ⁻¹' U := by
      rw [mem_preimage, attach_side _ _ z.property]
      exact h
    have ho := (hu.preimage (continuous_attach a b)).sdiff
      ((isClosed_fibre 0).union (isClosed_fibre 1))
    obtain ⟨C, ⟨hC, hz⟩, hs⟩ := (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp
      (inferInstance : ZeroDimensionalSpace Space) z.val).mem_iff.mp (ho.mem_nhds ⟨hm, z.property⟩)
    have hd : Disjoint C (fibre 0 ∪ fibre 1) := disjoint_left.mpr fun _ he ↦ (hs he).2
    refine ⟨attach a b '' C, ⟨isClosed_attach_image _ _ hC.isClosed hd,
      isOpen_attach_image _ _ hC.isOpen hd⟩, ⟨z.val, hz, attach_side _ _ z.property⟩,
      image_subset_iff.mpr (hs.trans sdiff_subset), ?_⟩
    apply disjoint_left.mpr
    rintro _ h1 ⟨y, rfl⟩
    have hm' : y ∈ core ⁻¹' (attach a b '' C) := h1
    rw [preimage_core_attach_image a b hd] at hm'
    exact hm'

end Extension
end TopologyByExample.Scatter
