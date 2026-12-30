/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Stubs

/-!
# Traversing the two sides of a junction

The approach to each junction is a change of parameter in the second circle.
The filters from the two directions give exactly its ordinary neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Circles

variable {X D : Type} [Countable D] (q : D × D) (b : Bool)

/-- The portion from a mark outwards to a junction. -/
def outward (X : Type) (q : D × D) (b : Bool) : Route (Carrier X D) :=
  stub (side q b) (travel (other q b)).toHomeomorph (joint q) (fun _ ↦ ray_joint _ _ _)

@[simp] theorem outward_first : (outward X q b).first = ray (side q b) 1 := by
  rw [outward, stub_first]
  exact congrArg _ (travel_zero _)

@[simp] theorem outward_last : (outward X q b).last = (joint q : Carrier X D) := stub_last

theorem outward_from : (outward X q b).fromFirst = map (ray (side q b)) (𝓝[≥] 1) := by
  rw [outward, stub_from]
  change map (ray (side q b)) (map (travel (other q b)) _) = _
  rw [map_right, travel_zero]

theorem outward_trace {y : Carrier X D} (hy : y ∈ (outward X q b).track) :
    y = joint q ∨ ∃ s ∈ Ico (1 : ℝ) 4, y = ray (side q b) s := by
  rcases stub_track.mp hy with he | ⟨t, ht, rfl⟩
  · exact Or.inl he
  exact Or.inr ⟨_, travel_range _ ht, rfl⟩

theorem outward_to : (outward X q b).toLast =
    map (south ∘ block q ∘ orient b) (𝓝[≤] 0) := by
  let i := other q b
  have ho : IsOpen (change i ⁻¹' Ioi (-1 : ℝ)) :=
    isOpen_Ioi.preimage (change i).toHomeomorph.continuous
  have hu : change i ⁻¹' Ioi (-1 : ℝ) ∈ 𝓝[≤] (1 : ℝ) :=
    mem_nhdsWithin_of_mem_nhds (ho.mem_nhds (by rw [mem_preimage, mem_Ioi, change_one]; simp))
  have he : (outward X q b).run =ᶠ[𝓝[≤] 1]
      (south ∘ block q ∘ orient b) ∘ change i := by
    filter_upwards [hu, self_mem_nhdsWithin] with t ht ht'
    rcases (show t ≤ 1 from ht').eq_or_lt with rfl | h
    · change (outward X q b).last = south (block q (orient b (change i 1)))
      rw [outward_last, change_one, orient_zero]
      rfl
    have hs : change i t ∈ Ioo (-1 : ℝ) 0 :=
      ⟨ht, ((change i).strictMono h).trans_eq (change_one _)⟩
    rw [outward, stub_run h]
    simp only [Function.comp_apply, overlap q b hs, i, switch_change]
    rfl
  rw [Route.toLast, map_congr he, ← map_map, map_left, change_one]

theorem outward_join : (outward X q false).Joins (outward X q true).back where
  eq := by simp
  common y hy hv := by
    rw [Route.back_track] at hv
    rw [outward_last]
    rcases outward_trace q false hy with h | ⟨s, hs, h⟩
    · exact h
    rcases outward_trace q true hv with k | ⟨t, ht, k⟩
    · exact k
    have he := (ray_eq ⟨zero_lt_one.trans_le hs.1, hs.2⟩
      ⟨zero_lt_one.trans_le ht.1, ht.2⟩ (h.symm.trans k)).1
    exact Bool.noConfusion (show true = false from congrArg Prod.snd he)

theorem junction_filter (G : X → Filter (Carrier X D)) :
    (outward X q false).toLast ⊔ (outward X q true).toLast = atlas G (joint q) := by
  have hl : map (orient false) (𝓝[≤] 0) = 𝓝[≤] (0 : ℝ) := map_id
  have hr : map (orient true) (𝓝[≤] 0) = 𝓝[≥] (0 : ℝ) := by
    change map (fun t : ℝ ↦ -t) _ = _
    simpa only [zero_sub, neg_zero] using flip_left (0 : ℝ) 0
  rw [outward_to, outward_to]
  simp only [← map_map, hl, hr, ← map_sup, nhdsLE_sup_nhdsGE, (block_embedding q).map_nhds_eq]
  exact south_chart G _

end Circles

end TopologyByExample.HalfLineBridges
