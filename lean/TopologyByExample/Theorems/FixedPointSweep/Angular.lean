/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Launch
public import TopologyByExample.Theorems.FixedPointSweep.Extension
import Mathlib.Tactic.Linarith

/-!
# Compression on both sides of an angular path

As the launch begins, turn on compression of the source and
decompression of the target. Once time reaches zero, both
compression weights stay fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Route.Launch

variable {m : ℕ} {δ : ℝ} {R : Route m δ} (J : R.Launch) (P Q : Tiling m) (t : Weight)

/-- The angular motion before the change from sweep time to height. -/
def angular (s : ℝ) : V m ≃ₜ V m :=
  ((P.extended (blend t (s + 1))).trans (J.f s)).trans (Q.extended (blend t (s + 1))).symm

theorem angular_apply (s : ℝ) (x : V m) :
    J.angular P Q t s x =
      Q.extend (flipWeight (blend t (s + 1))) (J.f s (P.extend (blend t (s + 1)) x)) := rfl

theorem angular_symm (s : ℝ) (x : V m) :
    (J.angular P Q t s).symm x =
      P.extend (flipWeight (blend t (s + 1))) ((J.f s).symm (Q.extend (blend t (s + 1)) x)) := rfl

theorem angular_continuous : Continuous fun z : E m ↦ J.angular P Q t z.2 z.1 := by
  simp only [angular_apply]
  exact Tiling.continuous_extend (continuous_flipWeight.comp (by fun_prop))
    (J.continuous.comp (show Continuous fun z : E m ↦
      (P.extend (blend t (z.2 + 1)) z.1, z.2) by fun_prop))

theorem angular_inverse : Continuous fun z : E m ↦ (J.angular P Q t z.2).symm z.1 := by
  simp only [angular_symm]
  exact Tiling.continuous_extend (continuous_flipWeight.comp (by fun_prop))
    (J.inverse.comp (show Continuous fun z : E m ↦
      (Q.extend (blend t (z.2 + 1)) z.1, z.2) by fun_prop))

theorem angular_out (s : ℝ) (x : V m) (hx : 1 / 2 ≤ ‖x‖) : J.angular P Q t s x = x := by
  rw [angular_apply, P.extend_out _ hx, J.outside _ _ hx, Q.extend_out _ hx]

theorem angular_initial {s : ℝ} (hs : s ≤ -1) (x : V m) : J.angular P Q t s x = x := by
  rw [angular_apply, blend_start _ (by linarith), Tiling.extend_half, J.initial _ hs]
  rw [flipWeight_half, Q.extend_half]

theorem angular_follow {s : ℝ} (hs : 0 ≤ s) (x : V m) :
    J.angular P Q t s x = Q.extend (flipWeight t) (R.e (P.extend t x, s)).1 := by
  rw [angular_apply, blend_end _ (by linarith), J.follow _ hs]

theorem angular_small {P Q : Tiling m} (hd : 0 < δ) (hp : P.Fine δ)
    (hq : Q.Fine δ) {s : ℝ} (hs : s ≤ 0) (x : V m) :
    dist (J.angular P Q t s x) x < 5 * δ := by
  let u := blend t (s + 1)
  let y := P.extend u x
  let z := J.f s y
  have h := Tiling.extend_dist hd hq (flipWeight u) z
  refine (dist_triangle _ z x).trans_lt ?_
  have h₁ : dist (J.angular P Q t s x) z < 2 * δ := h
  have h₂ : dist z y < δ := J.small _ hs y
  have h₃ : dist y x < 2 * δ := Tiling.extend_dist hd hp u x
  linarith [dist_triangle z y x]

end Route.Launch

end TopologyByExample.FixedPointIndex.Sweep
