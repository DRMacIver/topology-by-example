/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.MiddleContraction
import Mathlib.Tactic.Linarith

/-!
# Approach to a prescribed midpoint

In a parabolic region above a basepoint, displacement in
the transverse directions is at most twice the square of
the height. This restores continuity at the tip.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Midpoint

namespace Pointed

open scoped unitInterval

variable {E : Set ℝ}

/-- The region in which we carry out a pointed contraction. -/
def Near (q p : Space E) : Prop := v q ≤ v p ∧
  |t p - t q| ≤ 2 * v p ^ 2 ∧ |u p - u q| ≤ 2 * v p ^ 2

private theorem base_eq {p q : Space E} (hp : Near q p) (hv : v p = 0) :
    base p = base q := by
  have ht := hp.2.1
  have hu := hp.2.2
  rw [hv] at ht hu
  simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, mul_zero,
    abs_nonpos_iff, sub_eq_zero] at ht hu
  exact Prod.ext ht (Prod.ext hu (le_antisymm (hv.le.trans (nonneg_v q)) hp.1))

private theorem bound {q : Space E} {x : E} (hx : Over q x)
    (p : Section E) (hp : Near q p.val) :
    |z x p.val| ≤ 4 * v p.val := by
  rcases (nonneg_v p.val).eq_or_lt with hv | hv
  · have he := base_eq hp hv.symm
    rw [p.property x ⟨(congrArg Prod.fst he).trans hx.1, hv.symm⟩, abs_zero, ← hv]
    simp
  have ht : |t p.val - x| ≤ 2 * v p.val ^ 2 := by rw [← hx.1]; exact hp.2.1
  have hu := hp.2.2
  rw [hx.u_zero, sub_zero] at hu
  have he := congrArg abs (law x p.val)
  rw [abs_mul, abs_of_pos (add_pos_of_pos_of_nonneg hv (abs_nonneg _))] at he
  apply le_of_mul_le_mul_left _ hv
  calc
    _ ≤ (v p.val + |t p.val - x|) * |z x p.val| :=
      mul_le_mul_of_nonneg_right (le_add_of_nonneg_right (abs_nonneg _)) (abs_nonneg _)
    _ = _ := he
    _ ≤ |u p.val| + |signal x (t p.val)| := abs_add_le _ _
    _ ≤ _ := by nlinarith [abs_signal x (t p.val)]

/-- In this region convergence of the base coordinates suffices. -/
theorem continuous_near {M : Type*} [TopologicalSpace M] {q : Space E}
    {f : M → Section E} (h : ∀ m, Near q (f m).val)
    (hc : Continuous fun m ↦ base (f m).val) : Continuous f := by
  rw [IsEmbedding.subtypeVal.isInducing.continuous_iff]
  refine continuous_iff_continuousAt.mpr fun m ↦ tendsto_of_coordinates (hc.tendsto m) ?_
  intro x hx
  change Over (f m).val x at hx
  have he := base_eq (h m) hx.2
  have hx' : Over q x :=
    ⟨(congrArg Prod.fst he).symm.trans hx.1, (le_antisymm
      ((h m).1.trans_eq hx.2) (nonneg_v q))⟩
  have hv : Tendsto (fun u ↦ 4 * v (f u).val) (𝓝 m) (𝓝 0) := by
    have ht : Tendsto (fun u ↦ v (f u).val) (𝓝 m) (𝓝 (v (f m).val)) :=
      hc.snd.snd.tendsto m
    simpa [hx.2] using (tendsto_const_nhds (x := (4 : ℝ))).mul ht
  change Tendsto (fun u ↦ z x (f u).val) (𝓝 m) (𝓝 (z x (f m).val))
  rw [(f m).property x hx, tendsto_zero_iff_abs_tendsto_zero]
  exact squeeze_zero (fun _ ↦ abs_nonneg _) (fun u ↦ bound hx' _ (h u)) hv

end Pointed

end Midpoint

end TopologyByExample.LuzinResolution
