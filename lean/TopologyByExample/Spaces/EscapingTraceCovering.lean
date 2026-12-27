/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTracePseudocompact
public import TopologyByExample.Spaces.EscapingTraceCompact
public import TopologyByExample.Spaces.EscapingTraceSeparation
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Paracompactness

/-!
# Countable paracompactness forces countable compactness

A locally finite open refinement has only finitely many nonempty
members. For normal spaces the pseudocompactness argument via
continuous separation gives the same conclusion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Topology

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem countably_compact_iff_countably_paracompact :
    CountablyCompactSpace M.Space ↔ CountablyParacompactSpace M.Space := by
  classical
  refine ⟨fun _ ↦ inferInstance, fun h ↦ ⟨?_⟩⟩
  apply isCountablyCompact_iff_countable_open_cover.mpr
  intro U ho hcov
  have hu : ⋃₀ range U = univ := by
    rw [sUnion_range]
    exact univ_subset_iff.mp hcov
  obtain ⟨V, hv, hV, hl, hr⟩ := h.locallyFinite_refinement (range U)
    (countable_range U) (by simpa using ho) hu
  let I := {v : V // v.val.Nonempty}
  have hf : Finite I := M.locally_finite (fun v : I ↦ v.val.val)
    (fun v ↦ ⟨hv _ v.val.property, v.property⟩) (hl.comp_injective Subtype.val_injective)
  let := Fintype.ofFinite I
  have aux (v : I) : ∃ n, v.val.val ⊆ U n := by
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hr _ v.val.property
    exact ⟨n, hn⟩
  choose n hn using aux
  refine ⟨Finset.univ.image n, fun x _ ↦ ?_⟩
  obtain ⟨W, hw, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ V by rw [hV]; exact mem_univ _)
  let v : I := ⟨⟨W, hw⟩, x, hx⟩
  exact mem_iUnion₂.mpr ⟨n v, Finset.mem_image.mpr ⟨v, Finset.mem_univ _, rfl⟩, hn v hx⟩

theorem countably_compact_of_normal [T1Space X] [NormalSpace M.Space] :
    CountablyCompactSpace M.Space :=
  countablyCompactSpace_of_limitPointCompact limitPointCompact_of_normalSpace_of_pseudocompactSpace

theorem countably_compact_iff [LindelofSpace X] :
    CountablyCompactSpace M.Space ↔ CompactSpace X := by
  refine ⟨fun _ ↦ ?_, fun _ ↦ inferInstance⟩
  exact ⟨isLindelof_univ.isCompact (isCountablyCompact_univ_iff.mpr
    M.embedding.countablyCompactSpace)⟩

theorem normal_iff [T2Space X] [LindelofSpace X] :
    NormalSpace M.Space ↔ CompactSpace X :=
  ⟨fun _ ↦ M.countably_compact_iff.mp M.countably_compact_of_normal, fun _ ↦ inferInstance⟩

end TopologyByExample.EscapingTraces.Data
