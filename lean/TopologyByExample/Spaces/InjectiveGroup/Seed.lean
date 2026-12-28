/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Grid
import Mathlib.Tactic.Linarith

/-!
# An independent bit and a uniform threshold

Each vertical coordinate will carry a bit for the group action and a
uniform variable for rounding.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section

/-- The bit and the real coordinate. -/
abbrev Seed := Bool × ℝ

/-- Uniform threshold variable, chosen nonnegative everywhere. -/
def draw (s : Seed) : ℝ := max 0 s.2

theorem draw_nonneg (s : Seed) : 0 ≤ draw s := le_max_left _ _

/-- Flip just the bit. -/
def flipBit (s : Seed) : Seed := (!s.1, s.2)

theorem flipBit_flipBit (s : Seed) : flipBit (flipBit s) = s := by simp [flipBit]

/-- A fair bit. -/
def bitMean : Mean Bool where
  form := {
    toFun := fun f ↦ (f false + f true) / 2
    map_add' := by
      intro f g
      simp only [Pi.add_apply]
      ring
    map_smul' := by
      intro c f
      simp only [Pi.smul_apply, RingHom.id_apply, smul_eq_mul]
      ring }
  bounds f a b h := by
    change (f false + f true) / 2 ∈ Icc a b
    constructor <;> linarith [(h false).1, (h false).2, (h true).1, (h true).2]

/-- Averaging a seed. -/
def seedMean : Mean Seed := bitMean.prod Mean.uniform

theorem seed_flip (f : Seed → ℝ) : seedMean (fun s ↦ f (flipBit s)) = seedMean f := by
  change (Mean.uniform (fun x ↦ f (true, x)) + Mean.uniform (fun x ↦ f (false, x))) / 2 =
    (Mean.uniform (fun x ↦ f (false, x)) + Mean.uniform (fun x ↦ f (true, x))) / 2
  rw [add_comm]

theorem seed_cut {t : ℝ} (ht : t ∈ Icc 0 1) :
    seedMean (fun s ↦ cut (draw s) t) = t := by
  rcases ht.1.eq_or_lt with h | h
  · subst t
    simp only [cut, not_lt_of_ge (draw_nonneg _), ite_false, Mean.const]
  · have he (s : Seed) : cut (draw s) t = cut s.2 t := by simp [cut, draw, max_lt_iff, h]
    rw [seedMean, Mean.prod_eval]
    simp only [he, Mean.uniform_cut ht, Mean.const]

theorem seed_abs {t p : ℝ} (ht : t ∈ Icc 0 1) (hp : p ∈ Icc 0 1) :
    seedMean (fun s ↦ |cut (draw s) t - cut (draw s) p|) = |t - p| := by
  rcases le_total p t with h | h
  · simp only [abs_of_nonneg (sub_nonneg.mpr (cut_mono h)), seedMean.sub,
      seed_cut ht, seed_cut hp, abs_of_nonneg (sub_nonneg.mpr h)]
  · simp only [abs_of_nonpos (sub_nonpos.mpr (cut_mono h)), abs_of_nonpos (sub_nonpos.mpr h),
      neg_sub, seedMean.sub, seed_cut ht, seed_cut hp]

end
end TopologyByExample.InjectiveGroup
