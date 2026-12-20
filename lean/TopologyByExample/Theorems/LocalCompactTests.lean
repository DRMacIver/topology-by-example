/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Testing closedness inside open subspaces

In a compactly generated space and in a compactly coherent KC space one can test
closedness in an open subspace on its compact subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CompactTests

/-- Compact subsets of each open set detect relatively closed subsets. -/
@[expose] def OnOpens (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (U A : Set X), IsOpen U →
    (∀ L ⊆ U, IsCompact L → ∃ C : Set X, IsClosed C ∧ L ∩ A = L ∩ C) →
      IsClosed (Uᶜ ∪ A)

variable {X : Type*} [TopologicalSpace X]

/-- Shrink inside the compact Hausdorff source before applying the test. -/
theorem onOpens_of_compactlyGenerated [CompactlyGeneratedSpace X] : OnOpens X := by
  intro U A hu h
  refine CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦
    isClosed_of_closure_subset fun t ht ↦ ?_
  by_cases htu : f t ∈ U
  · obtain ⟨L, hn, hc, hl⟩ := exists_mem_nhds_isClosed_subset
      ((hu.preimage hf).mem_nhds htu)
    obtain ⟨C, hC, he⟩ := h (f '' L) (image_subset_iff.mpr hl) (hc.isCompact.image hf)
    have hm : t ∈ closure (f ⁻¹' (Uᶜ ∪ A) ∩ L) :=
      ((mem_closure_iff_frequently.mp ht).and_eventually
        (show ∀ᶠ z in 𝓝 t, z ∈ L from hn)).mem_closure
    have hft : f t ∈ C := by
      refine closure_minimal ?_ (hC.preimage hf) hm
      rintro z ⟨hz, hzl⟩
      have hz' : f z ∈ f '' L ∩ A :=
        ⟨mem_image_of_mem f hzl, Or.resolve_left hz (not_not.mpr (hl hzl))⟩
      rw [he] at hz'
      exact hz'.2
    have hmem : f t ∈ f '' L ∩ C := ⟨mem_image_of_mem f (mem_of_mem_nhds hn), hft⟩
    rw [← he] at hmem
    exact Or.inr hmem.2
  exact Or.inl htu

/-- In a KC space it suffices to show compactness of the traces.
Cover the part outside the open set first, then test the compact remainder. -/
theorem onOpens_of_compactlyCoherent [CompactlyCoherentSpace X] [KCSpace X] :
    OnOpens X := by
  classical
  intro U A hu h
  refine (CompactlyCoherentSpace.isClosed_iff _).mpr fun K hk ↦ ?_
  have hcomp : IsCompact (K ∩ (Uᶜ ∪ A)) := by
    refine isCompact_of_finite_subcover fun V hv hcov ↦ ?_
    obtain ⟨F, hF⟩ := (hk.inter_right hu.isClosed_compl).elim_finite_subcover V hv
      (fun _ hx ↦ hcov ⟨hx.1, Or.inl hx.2⟩)
    let L := K ∩ (⋃ i ∈ F, V i)ᶜ
    have hl : IsCompact L :=
      hk.inter_right (isOpen_biUnion fun i _ ↦ hv i).isClosed_compl
    have hlu : L ⊆ U := fun _ hx ↦ by_contra fun hn ↦ hx.2 (hF ⟨hx.1, hn⟩)
    obtain ⟨C, hc, he⟩ := h L hlu hl
    have ha : IsCompact (L ∩ A) := he.symm ▸ hl.inter_right hc
    obtain ⟨G, hG⟩ := ha.elim_finite_subcover V hv
      (fun _ hx ↦ hcov ⟨hx.1.1, Or.inr hx.2⟩)
    refine ⟨F ∪ G, fun x hx ↦ ?_⟩
    by_cases hm : x ∈ ⋃ i ∈ F, V i
    · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hm
      exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hi, hxi⟩
    have hxl : x ∈ L := ⟨hx.1, hm⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp
      (hG ⟨hxl, hx.2.resolve_left (not_not.mpr (hlu hxl))⟩)
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ hi, hxi⟩
  simpa using (KCSpace.isClosed_of_isCompact _ hcomp).preimage
    (continuous_subtypeVal (p := (· ∈ K)))

end TopologyByExample.CompactTests
