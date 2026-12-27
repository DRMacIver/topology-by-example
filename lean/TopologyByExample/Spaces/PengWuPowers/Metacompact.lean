/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.ScaledDensity
public import TopologyByExample.Spaces.PengWuPowers.Closed
public import TopologyByExample.Spaces.PengWuPowers.PointFinite
public import TopologyByExample.Theorems.Metacompactness

/-!
# The next power is not metacompact

A point-finite refinement would be countable on each scaled image of the column family.
Density leaves only countably many nonempty members, contradicting the row tests.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

namespace Blocks

variable {n : ℕ} (B : Blocks n)

theorem hereditary_of_power (hn : 0 < n) (h : HereditarilyLindelofSpace (Fin n → B.group)) :
    HereditarilyLindelofSpace B.group := by
  let i : Fin n := ⟨0, hn⟩
  have hs : Function.Surjective (fun x : Fin n → B.group ↦ x i) := fun x ↦ ⟨fun _ ↦ x, rfl⟩
  refine ⟨fun U _ ↦ ?_⟩
  rw [← image_preimage_eq U hs]
  exact (HereditarilyLindelofSpace.isLindelof _).image (continuous_apply i)

theorem not_metacompact_of_hereditary (hh : HereditarilyLindelofSpace B.group) :
    ¬MetacompactSpace (Fin (n + 1) → B.group) := by
  intro h
  have hc : ⋃₀ range B.test = univ := by
    rw [sUnion_range]
    exact eq_univ_of_univ_subset B.cover_test
  obtain ⟨V, ho, hu, hf, hr⟩ := h.pointFinite_refinement _ (forall_mem_range.mpr B.open_test) hc
  have hj : {v : V | v.val.Nonempty}.Countable :=
    countable_pointFinite_of_dense (B.scale (k := n + 1)) B.continuous_scale B.scale_hits
      Subtype.val (fun v ↦ ho _ v.property) hf
  have href (v : V) : ∃ ξ, v.val ⊆ B.test ξ := by
    obtain ⟨_, ⟨ξ, rfl⟩, hs⟩ := hr _ v.property
    exact ⟨ξ, hs⟩
  choose f he using href
  obtain ⟨ξ, hξ⟩ := OmegaOne.bddAbove_of_countable (hj.image f)
  obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (hu.symm ▸ mem_univ (B.point ξ))
  let w : V := ⟨v, hv⟩
  have hw : f w ≤ ξ := hξ (mem_image_of_mem f (show w.val.Nonempty from ⟨_, hx⟩))
  exact B.point_notMem_test hw (he w hx)

end Blocks

end TopologyByExample.PengWuPowers
