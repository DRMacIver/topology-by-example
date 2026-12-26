/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Colour
import all TopologyByExample.Theorems.CompactHausdorffBatch12GruenhageKoszmider

/-!
# Locally countable incidence in a first countable compactum

Combine finite incidence with the partition principle. A stationary family of
distinct points locally countable on a union of open σ-compact sets has a
stationary subfamily with a discrete open expansion there.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.CompactHausdorff

open Set Topology Forcing.TreeSplit Order

variable {X ι : Type*} [TopologicalSpace X] [T1Space X] {B : Set ι}
  {y : ι → X} {Z : Set X}

/-- Local finiteness of a family of points implies relative closedness of any
subfamily on the indicated part of the ambient space. -/
theorem closure_marks_subset
    (hl : ∀ x ∈ Z, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ {a | a ∈ B ∧ y a ∈ V}.Finite)
    {A : Set ι} (ha : A ⊆ B) : Z ∩ closure (y '' A) ⊆ y '' A := by
  rintro x ⟨hx, hc⟩
  obtain ⟨V, ho, hv, hf⟩ := hl x hx
  have h : (V ∩ y '' A).Finite := by
    refine (hf.image y).subset ?_
    rintro _ ⟨hz, a, h, rfl⟩
    exact ⟨a, ⟨ha h, hz⟩, rfl⟩
  exact (h.isClosed.closure_subset (ho.inter_closure ⟨hv, hc⟩)).2

/-- Distinct locally finite points admit individual isolating open neighbourhoods. -/
theorem isolatedMarks_of_finite
    (hl : ∀ x ∈ Z, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ {a | a ∈ B ∧ y a ∈ V}.Finite)
    (hz : ∀ a ∈ B, y a ∈ Z) (hi : InjOn y B) : IsolatedMarks B y := by
  intro a ha
  let C := closure (y '' (B \ {a}))
  refine ⟨Cᶜ, isClosed_closure.isOpen_compl, fun h ↦ ?_, fun b hb hne ↦ ?_⟩
  · obtain ⟨b, hb, he⟩ := closure_marks_subset hl (A := B \ {a}) sdiff_subset ⟨hz a ha, h⟩
    exact hb.2 (hi hb.1 ha he)
  by_contra hba
  exact hne (subset_closure ⟨b, ⟨hb, hba⟩, rfl⟩)

omit [T1Space X] in
/-- In a locally compact hereditarily normal Hausdorff space every neighbourhood
contains an open σ-compact neighbourhood. -/
theorem sigma_neighbourhood [LocallyCompactSpace X] [T2Space X] [CompletelyNormalSpace X]
    {U : Set X} (ho : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ V, IsOpen V ∧ IsSigmaCompact V ∧ x ∈ V ∧ V ⊆ U := by
  have : LocallyCompactSpace U := ho.locallyCompactSpace
  have : NormalSpace U := completelyNormalSpace_iff_forall_normalSpace.mp inferInstance U
  obtain ⟨V, hv, hxv, hs⟩ := exists_open_sigmaCompact_nhds (⟨x, hx⟩ : U)
  exact ⟨Subtype.val '' V, ho.isOpenMap_subtypeVal _ hv,
    IsSigmaCompact.image continuous_subtypeVal (show IsSigmaCompact V from hs),
    ⟨⟨x, hx⟩, hxv, rfl⟩, by rintro _ ⟨z, -, rfl⟩; exact z.property⟩

local notation "I" => OrdinalCombinatorics.OmegaOne

omit [T1Space X] in
/-- The expansion can be used on any σ-compact subset of the union, or on a
σ-compact set disjoint from the closure of the marked points. -/
theorem stationary_expansion [CompactSpace X] [T2Space X] [FirstCountableTopology X]
    [CompletelyNormalSpace X] (hc : FiniteIncidence) (hp : ClubSeparation)
    {B : Set I} {y : I → X} {U : I → Set X}
    (hb : IsStationary B) (ho : ∀ b, IsOpen (U b)) (hs : ∀ b, IsSigmaCompact (U b))
    (ht : ∀ b, {a | a ∈ B ∧ y a ∈ U b}.Countable)
    (hz : ∀ a ∈ B, y a ∈ ⋃ b, U b) (hi : InjOn y B) :
    ∃ A ⊆ B, IsStationary A ∧ ∃ V : I → Set X, (∀ a, IsOpen (V a)) ∧ (∀ a ∈ A, y a ∈ V a) ∧
      ∀ K : Set X, IsSigmaCompact K → (K ⊆ ⋃ b, U b ∨ Disjoint K (closure (y '' B))) →
        {a | a ∈ A ∧ (K ∩ V a).Nonempty}.Countable := by
  obtain ⟨C, hcb, hC, hl⟩ := stationary_locally_finite_marks hc hb ho hs ht
  have hm := isolatedMarks_of_finite hl (fun a ha ↦ hz a (hcb ha)) (hi.mono hcb)
  obtain ⟨A, hac, hA, O, hO, hy, hd⟩ := stationary_separation hp hC hm
  obtain ⟨V, hv, hyv, hk⟩ := shrink_marks_sigma hO (fun a _ ↦ hy a) hd
  refine ⟨A, hac.trans hcb, hA, V, hv, hyv, fun K hK h ↦ hk K hK ?_⟩
  rcases h with h | h
  · exact (inter_subset_inter_left _ h).trans (closure_marks_subset hl hac)
  exact fun _ hx ↦ (disjoint_left.mp h hx.1
    (closure_mono (image_mono (hac.trans hcb)) hx.2)).elim

end TopologyByExample.CompactHausdorff
