/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointNodes

/-!
# An omitted initial segment on every infinite branch

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked.Tree

open RankedSupports Copies

namespace Grid

variable (G : Grid)

theorem node_limit (n f) : family.Orthogonal (range (G.node n f)) := by
  obtain ⟨b, hr, hs⟩ := G.branch_limit n f
  refine orthogonal_limit b ?_ fun j ↦ ?_
  · rintro _ ⟨k, rfl⟩
    rw [G.node_rank, hr]
    exact le_succ _
  by_cases h : j ∈ supp b.val
  · have hb := h
    rw [hs] at hb
    obtain ⟨p, hp, rfl⟩ := hb
    refine ((finite_Iic p.1).image (G.node n f)).subset ?_
    rintro _ ⟨⟨k, rfl⟩, hn⟩
    refine ⟨k, mem_Iic.mpr (le_of_not_gt fun hl ↦ hn ?_), rfl⟩
    rw [(code_true _ _).mpr h, code_true, G.node_supp]
    apply mem_image_of_mem
    exact hp.imp_right fun h ↦ ⟨hl, h.2⟩
  apply (finite_empty (α := Index)).subset
  rintro _ ⟨⟨k, rfl⟩, hn⟩
  apply (hn _).elim
  have hj : j ∉ supp (G.node n f k).val := by
    rw [G.node_supp]
    rintro ⟨p, hp, he⟩
    rw [hs] at h
    exact h ⟨p, hp.imp_right fun ht ↦ ⟨mem_univ _, ht.2⟩, he⟩
  simp [RankedSupports.code, hj, h]

/-- No label can contain all the nodes of an infinite branch. -/
theorem missing (n f) (b : Index) : ∃ k, (G.node n f k).val ∉ supp b.val := by
  by_contra! h
  have hs : family.Small (range (G.node n f)) :=
    ⟨b.val, b.property, by rintro _ ⟨k, rfl⟩; exact h k⟩
  exact infinite_range_of_injective (G.node_inj n f)
    (by simpa using G.node_limit n f _ hs)

end Grid

end Ranked.Tree

end TopologyByExample.IdealPoint
