/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.LeafBundle028
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import Mathlib.Topology.DiscreteSubset

/-!
# Transfer across a finer Polish topology

A continuous bijection that lifts preconnected Gδ sets preserves
biconnectedness and reflects dispersion points. The inverse image of a
dispersion set is closed and discrete when the inverse image of each of
its subsets is closed.

This file was written by Codex (OpenAI's AI model) working under the direction
of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Spikes

/-- A refinement preserving preconnected Gδ sets preserves biconnectedness,
absence of dispersion points, and total disconnection off the dispersion set. -/
theorem discrete_transfer {X Y : Type*} [TopologicalSpace X] [PolishSpace X]
    [BiconnectedSpace X] [Nontrivial X] [TopologicalSpace Y]
    {T : Set X} (hnd : ¬HasDispersionPoint X) (ht : IsTotallyDisconnected Tᶜ)
    (f : Y → X) (hf : Continuous f) (hb : Function.Bijective f)
    (hlift : ∀ M : Set X, IsGδ M → IsPreconnected M → IsPreconnected (f ⁻¹' M))
    (hclosed : ∀ A ⊆ T, IsClosed (f ⁻¹' A)) :
    Nontrivial Y ∧ BiconnectedSpace Y ∧ ¬HasDispersionPoint Y ∧
      IsTotallyDisconnected (f ⁻¹' T)ᶜ ∧ IsClosed (f ⁻¹' T) ∧ IsDiscrete (f ⁻¹' T) := by
  have hbc : BiconnectedSpace Y := by
    refine { isPreconnected_univ := ?_, partition_subsingleton := ?_ }
    · simpa only [preimage_univ] using hlift univ isOpen_univ.isGδ isPreconnected_univ
    · intro s t hs htc hst _
      have h := BiconnectedSpace.subsingleton_or_subsingleton
        (hs.image f hf.continuousOn) (htc.image f hf.continuousOn)
        (disjoint_image_of_injective hb.injective hst)
      simpa only [hb.injective.subsingleton_image_iff] using h
  have hnd' : ¬HasDispersionPoint Y := by
    intro hd
    apply hnd
    obtain ⟨y, hy⟩ := hd.exists_point
    refine { isPreconnected_univ := isPreconnected_univ, exists_point := ⟨f y, ?_⟩ }
    intro M hM hMc u hu v hv
    let C := connectedComponentIn ({f y}ᶜ : Set X) u
    have hCs : C ⊆ ({f y}ᶜ : Set X) := connectedComponentIn_subset _ _
    have hMC : M ⊆ C := hMc.subset_connectedComponentIn hu hM
    have hCg : IsGδ C := by
      obtain ⟨F, hF, hFeq⟩ := IsInducing.subtypeVal.image_eq_isClosed_inter_range
        (s := connectedComponent (⟨u, hM hu⟩ : ({f y}ᶜ : Set X))) isClosed_connectedComponent
      dsimp [C]
      rw [connectedComponentIn_eq_image (hM hu), hFeq, Subtype.range_coe]
      exact hF.isGδ.inter isClosed_singleton.isOpen_compl.isGδ
    have hpre : f ⁻¹' C ⊆ ({y}ᶜ : Set Y) := by
      intro z hz
      simp only [mem_compl_iff, mem_singleton_iff]
      rintro rfl
      exact (hCs hz) rfl
    obtain ⟨z, rfl⟩ := hb.surjective u
    obtain ⟨w, rfl⟩ := hb.surjective v
    exact congrArg f (hy _ hpre (hlift C hCg isPreconnected_connectedComponentIn) (hMC hu) (hMC hv))
  have htd : IsTotallyDisconnected (f ⁻¹' T)ᶜ := by
    apply isTotallyDisconnected_of_image hf.continuousOn hb.injective
    intro S hS hSc
    refine ht S (hS.trans ?_) hSc
    rintro _ ⟨y, hy, rfl⟩
    exact hy
  have hc (B : Set Y) (hB : B ⊆ f ⁻¹' T) : IsClosed B := by
    rw [← preimage_image_eq B hb.injective]
    exact hclosed (f '' B) (image_subset_iff.mpr hB)
  refine ⟨hb.surjective.nontrivial, hbc, hnd', htd, hc _ subset_rfl, ?_⟩
  exact isDiscrete_iff_forall_mem_exists_isClosed.mpr
    (fun B hB ↦ ⟨B, hc B hB, inter_eq_left.mpr hB⟩)

/-- A nontrivial Polish biconnected space admits a nonempty countable set
with totally disconnected complement. -/
theorem exists_nonempty_countable_dispersion_set {X : Type*} [TopologicalSpace X] [PolishSpace X]
    [BiconnectedSpace X] [Nontrivial X] :
    ∃ T : Set X, T.Nonempty ∧ T.Countable ∧ IsTotallyDisconnected Tᶜ := by
  obtain ⟨T, hTc, hTd⟩ := exists_countable_dispersion_set_of_polishSpace_biconnected (X := X)
  refine ⟨T, ?_, hTc, hTd⟩
  by_contra h
  rw [not_nonempty_iff_eq_empty.mp h, compl_empty] at hTd
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  exact hxy (hTd univ subset_rfl isPreconnected_univ (mem_univ x) (mem_univ y))

end TopologyByExample.Conj5Spikes
