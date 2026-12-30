/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableCompactSubsets
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import Mathlib.Topology.Sequences
import Mathlib.Topology.Separation.Regular

/-!
# Compact Hausdorff tests with countable image

Only the points of the range that some neighbourhood of the proposed limit omits need to
be excluded. A sequence of finite sets of such points suffices, without separation axioms
on the target.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A continuous map with countable range from a compact Hausdorff space pulls sequentially
closed sets back to closed sets. -/
theorem isClosed_preimage_of_countable_range_of_isSeqClosed
    {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    {f : K → X} (hf : Continuous f) (hc : (range f).Countable)
    {A : Set X} (ha : IsSeqClosed A) : IsClosed (f ⁻¹' A) := by
  classical
  refine isClosed_of_closure_subset fun t ht ↦ ?_
  let B := {y ∈ range f | ∃ U, IsOpen U ∧ f t ∈ U ∧ y ∉ U}
  have hb : Countable B := (hc.mono (show B ⊆ range f from fun _ h ↦ h.1)).to_subtype
  have avoid (y : B) : ∃ C ∈ 𝓝 t, IsClosed C ∧ ∀ z ∈ C, f z ≠ y.val := by
    obtain ⟨U, ho, hu, hy⟩ := y.property.2
    obtain ⟨C, hm, hcl, hs⟩ := exists_mem_nhds_isClosed_subset
      ((ho.preimage hf).mem_nhds (x := t) hu)
    exact ⟨C, hm, hcl, fun z hz he ↦ hy (he ▸ (show f z ∈ U from hs hz))⟩
  choose C hm hcl havoid using avoid
  have meet (F : Finset B) : ∃ z, f z ∈ A ∧ ∀ y ∈ F, z ∈ C y := by
    obtain ⟨z, hz, hza⟩ := mem_closure_iff_nhds.mp ht _
      ((biInter_finset_mem F).mpr fun y _ ↦ hm y)
    exact ⟨z, hza, mem_iInter₂.mp hz⟩
  choose z hza hz using meet
  have htend : Tendsto (fun F ↦ f (z F)) atTop (𝓝 (f t)) := by
    refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    have hcov : (f ⁻¹' U)ᶜ ⊆ ⋃ y, (C y)ᶜ := by
      intro w hw
      let y : B := ⟨f w, mem_range_self w, U, ho, hu, hw⟩
      exact mem_iUnion.mpr ⟨y, fun h ↦ havoid y w h rfl⟩
    obtain ⟨F, hF⟩ := (ho.preimage hf).isClosed_compl.isCompact.elim_finite_subcover
      _ (fun y ↦ (hcl y).isOpen_compl) hcov
    refine (eventually_ge_atTop F).mono fun G hG ↦ ?_
    by_contra h
    obtain ⟨y, hy, hny⟩ := mem_iUnion₂.mp (hF (show z G ∈ (f ⁻¹' U)ᶜ from h))
    exact hny (hz G y (hG hy))
  obtain ⟨s, hs⟩ := exists_seq_tendsto (atTop : Filter (Finset B))
  exact ha (fun n ↦ hza (s n)) (htend.comp hs)

/-- Compactly generated spaces with countable compact subsets are sequential. -/
theorem CompactSetsCountable.sequential_of_compactlyGenerated [CompactlyGeneratedSpace X]
    (h : CompactSetsCountable X) : SequentialSpace X := by
  refine ⟨fun _ ha ↦ CompactlyGeneratedSpace.isClosed' fun _ _ _ _ _ hf ↦ ?_⟩
  exact isClosed_preimage_of_countable_range_of_isSeqClosed hf (h _ (isCompact_range hf)) ha

end TopologyByExample
