/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.TilePaths
import Mathlib.Tactic.NormNum

/-!
# Travelling out to a junction

An increasing segment of a half block ending at its designated cut
can be taken to end at the junction. The route from the mark stays
inside the outer port up to this last point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Paths

open Circles Bands

variable {X : Type} (T : Layout X) [Countable T.leaf]

/-- A portion of a half block. -/
def span (e : T.leaf × Bool) (a b : ℝ) : Set (Space T) :=
  (blocks T ∘ block e) '' Ioo a b

theorem angle_restrict (e : T.leaf × Bool) (a b : ℝ) :
    lift (blocks T) '' Ioo (angle e a) (angle e b) ⊆ span T e a b := by
  rintro _ ⟨s, hs, rfl⟩
  obtain ⟨t, ht, rfl⟩ := angle_between e hs
  exact ⟨_, ht, rfl⟩

theorem at_leaf (ij : T.leaf × T.leaf) (b : Bool) :
    Passage (embed T (side ij b).1.val) (knot T ij)
      (insert (embed T (side ij b).1.val)
        (insert (knot T ij) (span T (side ij b) 0 (cut (other ij b))))) := by
  let e := side ij b
  let d := cut (other ij b)
  have hd : 0 < d := zero_lt_one.trans (cut_gt _)
  have hu : Ioo (angle e 0) (angle e d) ⊆ Ico (-1 : ℝ) 1 :=
    fun _ ht ↦ ⟨(angle_inside e _).1.le.trans ht.1.le, ht.2.trans (angle_inside e _).2⟩
  have hn : embed T e.1.val ≠ knot T ij := fun h ↦ joint_hub _ _ h.symm
  have hf := open_blocks T
  refine (ends (angle_mono e hd) (lift_continuous hf) ((lift_base hf).mono hu)
    (from_leaf T e.1 e.2) (to_knot T ij b)
    (fun _ _ he ↦ leaf_out T _ ⟨_, he⟩) (fun _ _ he ↦ knot_out T ij ⟨_, he⟩) hn).mono ?_
  exact insert_subset_insert (insert_subset_insert (angle_restrict T e 0 d))

theorem at_mark (ij : T.leaf × T.leaf) (b : Bool) :
    Passage (blocks T (block (side ij b) 1)) (knot T ij)
      (insert (knot T ij) ((ports T.leaf).port (side ij b).1 (side ij b).2)) := by
  let e := side ij b
  let d := cut (other ij b)
  have hd : 1 < d := cut_gt _
  have hu : Ioo (angle e 1) (angle e d) ⊆ Ico (-1 : ℝ) 1 :=
    fun _ ht ↦ ⟨(angle_inside e _).1.le.trans ht.1.le, ht.2.trans (angle_inside e _).2⟩
  have hf := open_blocks T
  have hl : Tendsto (lift (blocks T)) (𝓝[>] (angle e 1)) (𝓝 (blocks T (block e 1))) :=
    ((lift_continuous hf).tendsto _).mono_left nhdsWithin_le_nhds
  have hm := Ioo_subset_Ico_self (angle_inside e 1)
  refine (ends (angle_mono e hd) (lift_continuous hf) ((lift_base hf).mono hu)
    hl (to_knot T ij b) (fun _ ht he ↦ ht.1.ne ((lift_base hf) hm (hu ht) he.symm))
    (fun _ _ he ↦ knot_out T ij ⟨_, he⟩) (fun he ↦ knot_out T ij ⟨_, he⟩)).mono ?_
  rintro y (rfl | rfl | hy)
  · exact .inr ((ports T.leaf).marked e.1 e.2)
  · exact .inl rfl
  obtain ⟨t, ht, rfl⟩ := angle_restrict T e 1 d hy
  have h4 : d ≤ 3 := cut_le _
  exact .inr (.inl ⟨_, ⟨ht.1.le, ht.2.trans_le (h4.trans (by norm_num))⟩, rfl⟩)

end Paths

end TopologyByExample.HalfLineBridges
