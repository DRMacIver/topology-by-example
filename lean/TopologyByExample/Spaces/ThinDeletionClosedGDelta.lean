/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin044
public import Mathlib.Topology.GDelta.Basic

/-!
# Countable closed discrete sets in countably metacompact spaces

Open expansions of decreasing tails reduce the Gδ condition
on a countable set to the Gδ condition at its points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

variable {X : Type} [TopologicalSpace X]

theorem countable_gdelta [CountablyMetacompactSpace X] {D : Set X} (hc : D.Countable)
    (hd : ∀ A ⊆ D, IsClosed A) (hp : ∀ x ∈ D, IsGδ ({x} : Set X)) :
    IsGδ D := by
  rcases D.eq_empty_or_nonempty with rfl | hn
  · exact isOpen_empty.isGδ
  obtain ⟨q, hq⟩ := hc.exists_eq_range hn
  let B (n : ℕ) := q '' Iic n
  let F (n : ℕ) := D \ B n
  have hb (n : ℕ) : B n ⊆ D := (image_subset_range _ _).trans hq.ge
  have hf : Antitone F := fun _ _ h ↦ sdiff_subset_sdiff_right (image_mono (Iic_subset_Iic.mpr h))
  have he : ⋂ n, F n = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
    obtain ⟨n, rfl⟩ := hq.le (mem_iInter.mp hx 0).1
    exact (mem_iInter.mp hx n).2 (mem_image_of_mem q self_mem_Iic)
  obtain ⟨G, hg, hs, hG⟩ := exists_open_supersets_of_countablyMetacompactSpace F
    (fun _ ↦ hd _ sdiff_subset) hf he
  have h : D = ⋂ n, B n ∪ G n := by
    refine subset_antisymm (fun x hx ↦ mem_iInter.mpr fun n ↦ or_iff_not_imp_left.mpr
      fun hn ↦ hs n ⟨hx, hn⟩) fun x hx ↦ by_contra fun hn ↦ ?_
    have : x ∈ ⋂ n, G n := mem_iInter.mpr fun n ↦
      (mem_iInter.mp hx n).resolve_left fun h ↦ hn (hb n h)
    exact Set.notMem_empty x (hG.le this)
  have hbg (n : ℕ) : IsGδ (B n) := by
    have ht : (B n).Finite := (finite_Iic n).image q
    simpa using IsGδ.biUnion ht (f := fun x ↦ {x}) (fun x hx ↦ hp x (hb n hx))
  exact h.symm ▸ IsGδ.iInter fun n ↦ (hbg n).union (hg n).isGδ

end TopologyByExample.ThinDeletion
