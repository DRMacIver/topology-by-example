/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Expanded.Ambient

/-!
# Two local criteria for convergent strong Choquet play

The first criterion works on any locally compact quasi-sober space.
The second is for locally compact sober spaces. It is important that
the neighbourhood bases be in the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ConvergentlyStronglyChoquetSpace

variable {X : Type*} [TopologicalSpace X] {K A : Set X}

/-- The minimal points of a set for the specialization preorder. -/
@[expose] def minima (K : Set X) : Set X :=
  {x ∈ K | ∀ y ∈ K, SpecLE y x → y = x}

/-- The ambient family can be chosen even when the points are only
minimal in the given compact Gδ. -/
theorem bases_minima (h : ConvergentlyStronglyChoquetSpace X)
    (hk : IsCompact K) (hg : IsGδ K) : BasesAlong (minima K) := by
  obtain ⟨Y, hy, -, hs, B, hb, ho, hu⟩ := h.compact_predecessors hk hg Subset.rfl
  refine ⟨B, hb, ho, fun x hx ↦ hu x ?_⟩
  obtain ⟨y, hm, he⟩ := mem_saturation_iff.mp (hs hx.1)
  exact hx.2 y (hy hm) he ▸ hm

theorem iff_compact_predecessors [QuasiSober X] [LocallyCompactSpace X] :
    ConvergentlyStronglyChoquetSpace X ↔
      ∀ K U : Set X, IsCompact K → IsOpen U → K ⊆ U →
        ∃ Y ⊆ U, IsCompact Y ∧ K ⊆ saturation Y ∧ BasesAlong Y := by
  refine ⟨fun h K U hk hu hs ↦ h.compact_predecessors hk hu.isGδ hs, fun h ↦ ?_⟩
  apply of_countable_tests
  intro U hu x hx
  obtain ⟨K, hk, hm, hs⟩ := exists_compact_subset hu hx
  obtain ⟨Y, hy, -, he, B, hb, ho, hbase⟩ := h K U hk hu hs
  obtain ⟨t, ht⟩ := (hb.insert univ).exists_eq_range (insert_nonempty _ _)
  refine ⟨K, mem_interior_iff_mem_nhds.mp hm, hk, t, fun y hK ↦ ?_⟩
  obtain ⟨f, hf, hfy⟩ := mem_saturation_iff.mp (he hK)
  refine ⟨f, hy hf, fun W hw ↦ ?_⟩
  obtain ⟨V, hv, hm, hs⟩ := hbase f hf W hw
  obtain ⟨n, rfl⟩ := (show V ∈ range t from ht ▸ mem_insert_of_mem _ hv)
  exact ⟨n, (specLE_iff_specializes.mp hfy) ((ho _ hv).mem_nhds hm), hs⟩

/-- With sobriety, compact Gδ neighbourhoods suffice for the converse. -/
theorem iff_minima [SoberSpace X] [LocallyCompactSpace X] :
    ConvergentlyStronglyChoquetSpace X ↔
      ∀ K : Set X, IsCompact K → IsGδ K → BasesAlong (minima K) := by
  refine ⟨fun h _ hk hg ↦ h.bases_minima hk hg, fun h ↦ ?_⟩
  have : WellFilteredSpace X := wellFilteredSpace_of_soberSpace
  apply of_countable_tests
  intro U hu x hx
  obtain ⟨K, hxk, hk, hs, V, hv, hb⟩ := QuasiMartin.compact_neighbourhood hu hx
  have hg : IsGδ (saturation K) := by
    have he : saturation K = ⋂ n, V n := by
      refine subset_antisymm (subset_iInter fun n _ h ↦ h _ (hv n)) ?_
      intro y hy W hw
      obtain ⟨n, hsub⟩ := hb W hw.1 hw.2
      exact hsub (mem_iInter.mp hy n)
    rw [he]
    exact IsGδ.iInter fun n ↦ (hv n).1.isGδ
  have hk' := IsCompact.saturation hk
  obtain ⟨B, hc, ho, ht⟩ := h (saturation K) hk' hg
  obtain ⟨t, he⟩ := (hc.insert univ).exists_eq_range (insert_nonempty _ _)
  refine ⟨K, hxk, hk, t, fun y hy ↦ ?_⟩
  obtain ⟨f, hf, hfy, hm⟩ := SecondScott.exists_minimal_below hk' (subset_saturation _ hy)
  refine ⟨f, hf U ⟨hu, hs⟩, fun W hw ↦ ?_⟩
  obtain ⟨A, ha, hx, hh⟩ := ht f ⟨hf, hm⟩ W hw
  obtain ⟨n, rfl⟩ := (show A ∈ range t from he ▸ mem_insert_of_mem _ ha)
  exact ⟨n, (specLE_iff_specializes.mp hfy) ((ho _ ha).mem_nhds hx), hh⟩

end TopologyByExample.ConvergentlyStronglyChoquetSpace
