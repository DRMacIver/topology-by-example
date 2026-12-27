/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProductiveMichael

/-!
# Compact tests on a productive subspace

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample

open MichaelModification

/-- A subset of a productively Lindelöf subspace of a compactum with
Lindelöf complement is countable if it meets each compact set countably. -/
theorem ProductivelyLindelof.countable_of_thin {K : Type} [TopologicalSpace K]
    [CompactSpace K] [T2Space K] {Y S : Set K} [LindelofSpace (Yᶜ : Set K)]
    (h : ProductivelyLindelof Y) (hs : S ⊆ Y)
    (hc : ∀ F ⊆ Y, IsCompact F → (F ∩ S).Countable) : S.Countable := by
  have hd : Concentrated Yᶜ S := by
    intro V ho hv
    have hm : Vᶜ ⊆ Y := compl_subset_comm.mp (by simpa using hv)
    exact (hc (Vᶜ) hm ho.isClosed_compl.isCompact).mono fun _ h ↦ mem_inter h.2 h.1
  have : LindelofSpace (Space Yᶜ S) := MichaelModification.lindelof hd
  by_contra hu
  have hn : ¬ (Y ∩ S).Countable := by rwa [inter_eq_self_of_subset_right hs]
  exact product_not_lindelof disjoint_compl_right hn h.prod_lindelof

/-- In such a subspace an indexed family with countable preimages of
compacta has countable index set. -/
theorem ProductivelyLindelof.countable_of_preimage {K I : Type} [TopologicalSpace K]
    [CompactSpace K] [T2Space K] {Y : Set K} [LindelofSpace (Yᶜ : Set K)]
    (h : ProductivelyLindelof Y) (f : I → K) (hf : range f ⊆ Y)
    (hc : ∀ F ⊆ Y, IsCompact F → (f ⁻¹' F).Countable) : Countable I := by
  have hr : (range f).Countable := by
    refine h.countable_of_thin hf (fun F hs hk ↦ ?_)
    rw [inter_comm, ← image_preimage_eq_range_inter]
    exact (hc _ hs hk).image f
  have h₁ : (⋃ y ∈ range f, f ⁻¹' {y}).Countable :=
    hr.biUnion fun y hy ↦ hc _ (singleton_subset_iff.mpr (hf hy)) isCompact_singleton
  rw [← countable_univ_iff]
  exact h₁.mono fun i _ ↦ mem_iUnion₂.mpr ⟨f i, mem_range_self i, rfl⟩

end TopologyByExample
