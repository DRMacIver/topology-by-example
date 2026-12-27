/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Test
public import Mathlib.Topology.Algebra.Group.Quotient

/-!
# Subgroup tests modulo a kernel

A test in a quotient pulls back to a neighbourhood detecting subgroups
outside the kernel. A finite kernel may then be separated point by point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

variable {G : Type} [Group G] [TopologicalSpace G]

/-- A quotient with no small subgroups controls all sufficiently small
subgroups of the original group. -/
theorem quotient_controls (M : Subgroup G) [M.Normal] (h : Small (G ⧸ M)) :
    ∃ U ∈ 𝓝 (1 : G), ∀ H : Subgroup G, (H : Set G) ⊆ U → H ≤ M := by
  let q := QuotientGroup.mk' M
  have hc : Continuous q := QuotientGroup.continuous_mk
  obtain ⟨V, hv, hs⟩ := h
  refine ⟨q ⁻¹' V, hc.continuousAt.preimage_mem_nhds (by rwa [map_one]), fun H hh x hx ↦ ?_⟩
  have he : H.map q = ⊥ := hs _ (by rintro _ ⟨y, hy, rfl⟩; exact hh hy)
  exact (QuotientGroup.eq_one_iff x).mp
    (Subgroup.mem_bot.mp (show q x ∈ (⊥ : Subgroup (G ⧸ M)) from he ▸
      Subgroup.mem_map_of_mem q hx))

/-- A finite kernel preserves absence of small subgroups. -/
theorem small_of_finite [T2Space G] (M : Subgroup G) [M.Normal] (h : Small (G ⧸ M))
    (hf : (M : Set G).Finite) : Small G := by
  obtain ⟨U, hu, hs⟩ := quotient_controls M h
  have hv := (hf.sdiff (t := {(1 : G)})).isClosed.isOpen_compl.mem_nhds
    (show (1 : G) ∈ ((M : Set G) \ {1})ᶜ from fun hh ↦ hh.2 rfl)
  refine ⟨_, inter_mem hu hv, fun H hh ↦ bot_unique fun x hx ↦ ?_⟩
  exact Subgroup.mem_bot.mpr (by_contra fun hn ↦
    (hh hx).2 ⟨hs H (hh.trans inter_subset_left) hx, hn⟩)

end TopologyByExample.HereditaryNss
