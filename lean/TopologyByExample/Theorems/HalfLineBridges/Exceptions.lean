/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.OpenGaps
import Mathlib.Tactic.Linarith

/-!
# The countably many exceptional coordinates

After removing the poles, the ends of the blocks and the cuts
and their limit coordinates, every remaining point on either circle
has a basis of closed neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

open Circles

variable {X : Type} (T : Layout X) [Countable T.leaf]

/-- Coordinates which need to be excluded from a single half block. -/
def exceptionalTimes (D : Type) [Countable D] : Set ℝ :=
  {0, 2, 4} ∪ range (lower (D := D)) ∪ range (cut (D := D))

/-- Exceptional coordinates on the two circles. -/
def exceptions : Set (Space T) :=
  {p T, q T} ∪ (⋃ e : T.leaf × Bool,
    (blocks T ∘ block e) '' exceptionalTimes T.leaf) ∪
    ⋃ ij : T.leaf × T.leaf, (bridges T ∘ block ij) '' {-1, 0, 1}

theorem exceptions_countable : (exceptions T).Countable := by
  have h : (exceptionalTimes T.leaf).Countable :=
    (((countable_singleton _).insert _).insert _ |>.union (countable_range _)).union
      (countable_range _)
  exact (((countable_singleton _).insert _).union (countable_iUnion fun _ ↦ h.image _)).union
    (countable_iUnion fun _ ↦ (((countable_singleton _).insert _).insert _).image _)

variable [TopologicalSpace X] [T1Space X]

theorem regular_inner (h : Realizes T) (e : T.leaf × Bool) {t : ℝ}
    (ht : t ∈ Icc (0 : ℝ) 4) (he : t ∉ exceptionalTimes T.leaf) :
    RegularPoint (blocks T (block e t)) := by
  have h0 : t ≠ 0 := fun h ↦ he (Or.inl (Or.inl (Or.inl h)))
  have h2 : t ≠ 2 := fun h ↦ he (Or.inl (Or.inl (Or.inr (Or.inl h))))
  have h4 : t ≠ 4 := fun h ↦ he (Or.inl (Or.inl (Or.inr (Or.inr h))))
  have ht' : t ∈ Ioo (0 : ℝ) 4 :=
    ⟨lt_of_le_of_ne ht.1 h0.symm, lt_of_le_of_ne ht.2 h4⟩
  apply regular_ray T h e ht'
  by_cases hh : blocks T (block e t) ∈ range (bridges T)
  · exact Or.inl hh
  have hv (j : T.leaf) : t ∉ Icc (lower j) (cut j) := by
    rintro ⟨hl, hr⟩
    rcases hl.eq_or_lt with h' | hl
    · exact he (.inl (.inr ⟨_, h'⟩))
    rcases hr.eq_or_lt with h' | hr
    · exact he (.inr ⟨_, h'.symm⟩)
    exact hh ((shared_from_first T).mpr ⟨e, j, t, ⟨hl, hr⟩, rfl⟩)
  right
  intro hc
  let U := {u : ℝ | ∀ j : T.leaf, u ∉ Icc (lower j) (cut j)}
  have hu : U ∈ 𝓝 t := cut_gaps h2 hv
  have hm : (blocks T ∘ block e) '' (Ioo 0 4 ∩ U) ∈ 𝓝 (blocks T (block e t)) :=
    ((open_blocks T).comp (block_embedding e)).image_mem_nhds.mpr
      (inter_mem (isOpen_Ioo.mem_nhds ht') hu)
  obtain ⟨_, ⟨s, ⟨hs, hs'⟩, rfl⟩, hb⟩ := mem_closure_iff_nhds.mp hc _ hm
  obtain ⟨j, hj⟩ := in_half T e hs hb
  exact hs' j (Ioo_subset_Icc_self hj)

end Bands

end TopologyByExample.HalfLineBridges
