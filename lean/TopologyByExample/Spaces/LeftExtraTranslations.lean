/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionHomogeneity
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures

/-!
# Translations and the real coordinate on deletion lines

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

open Theorems.DispersionSetOnlyMainClosures

variable (I : Rule)

/-- Translation by an arbitrary real number preserves the deletion rule. -/
def shift (t : ℝ) : Line I ≃ₜ Line I :=
  homeo I (h := Homeomorph.addRight t) (fun _ _ h ↦ add_lt_add_left h t)
    ((show Isometry (Homeomorph.addRight t) from
      Isometry.of_dist_eq fun _ _ ↦ dist_add_right _ _ _).lipschitzWith.weaken (by norm_num))
    ((show Isometry (Homeomorph.addRight t).symm from
      Isometry.of_dist_eq fun _ _ ↦ dist_sub_right _ _ _).lipschitzWith.weaken (by norm_num))

theorem shift_val (t : ℝ) (x : Line I) : (shift I t x).val = x.val + t := rfl

theorem shift_symm_val (t : ℝ) (x : Line I) : ((shift I t).symm x).val = x.val - t := rfl

theorem no_fixed (I : Rule) : ¬HomeomorphismFixedPointProperty (Line I) := by
  intro h
  obtain ⟨x, hx⟩ := h.out (shift I 1)
  have := congrArg val hx
  rw [shift_val] at this
  linarith

theorem infinite_order (I : Rule) : ¬TorsionHomeomorphismGroup (Line I) := by
  have hit (n : ℕ) (x : Line I) : ((shift I 1)^[n] x).val = x.val + n := by
    induction n with
    | zero => simp
    | succ n ih => rw [iterate_succ_apply', shift_val, ih, Nat.cast_succ, add_assoc]
  intro h
  obtain ⟨n, hn, he⟩ := h.out (shift I 1)
  have h0 := hit n ⟨0⟩
  rw [he] at h0
  simp at h0
  exact (Nat.cast_ne_zero.mpr hn.ne') h0.symm

theorem unbounded (I : Rule) : ¬PseudocompactSpace (Line I) := by
  intro h
  obtain ⟨b, hb⟩ := (h.bddAbove_and_bddBelow_range ⟨val, continuous_val⟩).1
  exact (lt_add_one b).not_ge (hb ⟨⟨b + 1⟩, rfl⟩)

theorem dispersion (I : Rule) : HasCountableDispersionSet (Line I) :=
  hasCountableDispersionSet_of_continuous_injective continuous_val (coord I).injective
    hasCountableDispersionSet_real

end TopologyByExample.LeftDeletion.Line
