/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorUltrafilter.Compact
public import TopologyByExample.Theorems.Networks

/-!
# Countable k-networks across a countable remainder

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CantorUltrafilter

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A countable remainder meeting every compact set finitely can be
accounted for by adding its singletons to a k-network. -/
theorem countable_k {f : Y → X} (hf : IsClosedEmbedding f)
    (hc : (range f)ᶜ.Countable) (ht : ∀ K : Set X, IsCompact K → (K \ range f).Finite) :
    CountableKNetwork X ↔ CountableKNetwork Y := by
  refine ⟨fun _ ↦ CountableKNetwork.of_isInducing hf.isInducing, ?_⟩
  rintro ⟨N, hn, hk⟩
  let P := Set.image f
  let Q := fun x : X ↦ ({x} : Set X)
  refine ⟨P '' N ∪ Q '' (range f)ᶜ, (hn.image P).union (hc.image Q), ?_⟩
  intro K hK U ho hs
  obtain ⟨F, hF, hfin, h₁, h₂⟩ := hk _ (hf.isCompact_preimage hK)
    _ (ho.preimage hf.continuous) (preimage_mono hs)
  refine ⟨P '' F ∪ Q '' (K \ range f), union_subset_union (image_mono hF)
    (image_mono (fun _ h ↦ h.2)), (hfin.image P).union ((ht K hK).image Q), ?_, ?_⟩
  · intro x hx
    apply mem_sUnion.mpr
    by_cases hr : x ∈ range f
    · obtain ⟨y, rfl⟩ := hr
      obtain ⟨V, hv, hy⟩ := mem_sUnion.mp (h₁ hx)
      exact ⟨P V, .inl (mem_image_of_mem _ hv), mem_image_of_mem _ hy⟩
    exact ⟨Q x, .inr (mem_image_of_mem Q ⟨hx, hr⟩), rfl⟩
  apply sUnion_subset
  rintro _ (⟨V, hv, rfl⟩ | ⟨x, hx, rfl⟩)
  · exact image_subset_iff.mpr (Subset.trans (subset_sUnion_of_mem hv) h₂)
  exact singleton_subset_iff.mpr (hs hx.1)

open UltrafilterClosedExtension

/-- A countable k-network passes between a space and its extension. -/
theorem network_iff {R : Type*} [TopologicalSpace R] {u : Ultrafilter ℕ} :
    CountableKNetwork (UltrafilterClosedExtension R u) ↔ CountableKNetwork R := by
  refine countable_k isClosedEmbedding_inl ?_ fun K hk ↦ ?_
  · rw [UltrafilterClosedExtension.compl_range_inl]
    exact countable_range _
  refine ((finite_trace hk).image inr).subset ?_
  rintro (r | n) h
  · exact (h.2 (mem_range_self r)).elim
  exact ⟨n, h.1, rfl⟩

end TopologyByExample.CantorUltrafilter
