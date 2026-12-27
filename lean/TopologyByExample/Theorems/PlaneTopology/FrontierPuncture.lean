/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierCover
public import TopologyByExample.Theorems.PlaneTopology.FrontierHole

/-!
# Removing one point from a set and its frontier

The frontier of a compact set with preconnected complement stays
preconnected on deletion of a point precisely when the same holds for
the set itself. Inversion at the point turns this into unicoherence of
the ambient space. No local connectedness is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Set TauCeti

namespace TopologyByExample

variable {𝕜 : Type*} [NormedDivisionRing 𝕜] {K U : Set 𝕜} {p : 𝕜}

/-- Away from the centre, inversion preserves and reflects preconnectedness. -/
theorem isPreconnected_image_inv_sub_iff (hp : p ∉ K) :
    IsPreconnected ((fun z : 𝕜 ↦ (z - p)⁻¹) '' K) ↔ IsPreconnected K := by
  constructor
  · intro h
    have hi := h.image (fun w : 𝕜 ↦ p + w⁻¹)
      (continuousOn_const.add (continuousOn_id.inv₀ (by
        rintro _ ⟨z, hz, rfl⟩
        exact inv_ne_zero (sub_ne_zero.mpr (ne_of_mem_of_not_mem hz hp)))))
    rwa [(bijOn_add_inv_image_inv_sub K).image_eq] at hi
  · exact fun h ↦ h.image _ ((continuousOn_id.sub continuousOn_const).inv₀
      fun _ hz ↦ sub_ne_zero.mpr (ne_of_mem_of_not_mem hz hp))

/-- Inversion of an open set with bounded complement, with infinity
included. The centre may lie on the frontier and then disappears from it. -/
theorem frontier_insert_zero_image_inv_sub_eq_image_sdiff (ho : IsOpen U)
    (hb : IsBounded Uᶜ) :
    frontier (insert 0 ((fun z : 𝕜 ↦ (z - p)⁻¹) '' U)) =
      (fun z : 𝕜 ↦ (z - p)⁻¹) '' (frontier U \ {p}) := by
  rw [(isOpen_insert_zero_image_inv_sub ho hb).frontier_eq,
    closure_insert_zero_image_inv_sub, ho.frontier_eq]
  ext z
  simp only [image_inv_sub_eq_preimage_add_inv, mem_insert_iff, mem_preimage, mem_sdiff,
    mem_singleton_iff, add_eq_left, inv_eq_zero]
  tauto

/-- The cut points of a compact set with preconnected complement are
detected by its frontier, including for continua that are not locally
connected. -/
theorem isPreconnected_frontier_sdiff_singleton_iff_of_isPreconnected_compl
    [NormedSpace ℝ 𝕜] (hK : IsCompact K) (hu : IsPreconnected Kᶜ) (p : 𝕜) :
    IsPreconnected (frontier K \ {p}) ↔ IsPreconnected (K \ {p}) := by
  by_cases hp : p ∈ K
  · have hb : IsBounded Kᶜᶜ := by rw [compl_compl]; exact hK.isBounded
    have hu' : ¬ IsBounded Kᶜ := fun h ↦
      NormedSpace.unbounded_univ ℝ 𝕜 (by rw [← union_compl_self K]; exact hK.isBounded.union h)
    let V := insert 0 ((fun z : 𝕜 ↦ (z - p)⁻¹) '' Kᶜ)
    have ho : IsOpen V := isOpen_insert_zero_image_inv_sub hK.isClosed.isOpen_compl hb
    have hc : IsConnected V := isConnected_insert_zero_image_inv_sub hu hu' (not_not.mpr hp)
    have he : IsPreconnected (frontier V) ↔ IsPreconnected Vᶜ := by
      rw [isPreconnected_frontier_iff_closures, ho.isClosed_compl.closure_eq]
      exact and_iff_right hc.isPreconnected.closure
    unfold V at he
    rwa [frontier_insert_zero_image_inv_sub_eq_image_sdiff hK.isClosed.isOpen_compl hb,
      frontier_compl, compl_insert_zero_image_inv_sub, compl_compl,
      isPreconnected_image_inv_sub_iff (show p ∉ frontier K \ {p} from fun h ↦ h.2 rfl),
      isPreconnected_image_inv_sub_iff (show p ∉ K \ {p} from fun h ↦ h.2 rfl)] at he
  · rw [sdiff_singleton_eq_self (fun h ↦ hp (hK.isClosed.frontier_subset h)),
      sdiff_singleton_eq_self hp, isPreconnected_frontier_iff_closures, hK.isClosed.closure_eq]
    exact and_iff_left hu.closure

end TopologyByExample
