/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.PathCore
import Mathlib.Tactic.NormNum

/-!
# Passing to the next interval of the second circle

The lower endpoints of numbered intervals are cofinal in the
chosen angular interval. Travel towards the first one ahead until
it is possible to continue in the first circle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Paths

open Circles Bands

variable {X : Type} (T : Layout X) [Countable T.leaf] [Infinite T.leaf]

theorem next_gate {a : ℝ} (ha : a < 1) : ∃ ij : T.leaf × T.leaf,
    a ≤ angle ij (-1) ∧ ∀ kl : T.leaf × T.leaf,
      a ≤ angle kl (-1) → angle ij (-1) ≤ angle kl (-1) := by
  classical
  obtain ⟨N, hn⟩ := late_angles (D := T.leaf × T.leaf) ha
  obtain ⟨i, hi⟩ := (few (D := T.leaf × T.leaf) N).exists_notMem
  have he : ∃ n, ∃ ij : T.leaf × T.leaf, number ij = n ∧ a ≤ angle ij (-1) :=
    ⟨number i, i, rfl, (hn i (le_of_not_gt hi)).le.trans
      ((angle_mono i).monotone (by norm_num))⟩
  obtain ⟨ij, hij, hm⟩ := Nat.find_spec he
  refine ⟨ij, hm, fun kl hk ↦ ?_⟩
  have ht : number ij ≤ number kl :=
    hij.trans_le (Nat.find_min' he ⟨kl, rfl, hk⟩)
  rcases ht.eq_or_lt with hh | hh
  · rw [number_injective hh]
  exact (angle_order hh (by norm_num) (by norm_num)).le

theorem gap {a : ℝ} (ha : a ∈ Ico (-1 : ℝ) 1) (hy : lift (bridges T) a ∉ core T) :
    ∃ ij, lift (bridges T) a = gate T ij ∨
      Passage (lift (bridges T) a) (gate T ij) (core T)ᶜ := by
  obtain ⟨ij, hb, hm⟩ := next_gate T ha.2
  refine ⟨ij, ?_⟩
  rcases hb.eq_or_lt with rfl | hb
  · exact .inl rfl
  have hs : Icc a (angle ij (-1)) ⊆ Ico (-1 : ℝ) 1 :=
    fun _ ht ↦ ⟨ha.1.trans ht.1, ht.2.trans_lt (angle_inside ij _).2⟩
  have hf := open_bridges T
  refine .inr ((interval hb (lift_continuous hf).continuousOn
    ((lift_base hf).mono hs)).mono ?_)
  rintro _ ⟨t, ht, rfl⟩ h
  obtain ⟨kl, s, hs', he⟩ := (in_core T _).mp h
  have he' : angle kl s = t := lift_base hf
    (Ioo_subset_Ico_self (angle_inside kl s)) (hs ht) (congrArg (bridges T) he)
  have hlo := ((angle_mono kl) hs'.1).trans_eq he'
  have hhi := he'.symm.trans_lt ((angle_mono kl) hs'.2)
  rcases le_or_gt a (angle kl (-1)) with h | h
  · exact hlo.not_ge (ht.2.trans (hm kl h))
  obtain ⟨u, hu, hu'⟩ := angle_between kl ⟨h, ht.1.trans_lt hhi⟩
  exact hy ((in_core T _).mpr ⟨kl, u, hu, congrArg ((↑) : ℝ → Loop) hu'⟩)

theorem across_gap {y z : Space T} (hy : y ∉ core T)
    (h : ∀ ij, Passage (gate T ij) z (insert (gate T ij) (core T))) :
    Passage y z univ := by
  obtain ⟨v, rfl⟩ : y ∈ range (bridges T) := by
    rcases cases_cover T y with h | h | h
    · exact (hy (.inl (.inr h))).elim
    · exact (hy (.inl (.inl h))).elim
    exact h
  obtain ⟨a, ha, rfl⟩ := represent v
  obtain ⟨ij, hi | hi⟩ := gap T ha hy
  · change Passage (lift (bridges T) a) z univ
    rw [hi]
    exact (h ij).joined
  exact (hi.append (h ij) fun _ hw ht ↦ ht.resolve_right hw).joined

end Paths

end TopologyByExample.HalfLineBridges
