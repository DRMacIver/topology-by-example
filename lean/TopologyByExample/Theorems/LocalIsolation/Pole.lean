/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalIsolation.Support
public import TopologyByExample.Theorems.FixedPointCancellation.Pole
public import TopologyByExample.Theorems.FixedPointCancellation.Coordinates
import TopologyByExample.Theorems.BrownMonotoneEngulfing
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Moving both neighbours of a pole with prescribed support

Inside a cube with a collar free of fixed points, choose coordinates which
send the images of the upper pole under the map and its inverse beyond the
inner cube while leaving the local fixed points in their original positions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
open Cancellation BrownMonotone

variable {m : ℕ} {R : ℝ}

private theorem bend (hR : 1 < R) {x y : E m} (hx : x.1 ≠ 0) (hy : y.1 ≠ 0) :
    ∃ W : E m ≃ₜ E m, Inside W (ball 0 R) ∧
      (∀ z, z.1 = 0 → W z = z) ∧ 1 < ‖W x‖ ∧ 1 < ‖W y‖ := by
  obtain ⟨b, hb, h⟩ := exists_between
    (lt_min zero_lt_one (lt_min (norm_pos_iff.mpr hx) (norm_pos_iff.mpr hy)))
  obtain ⟨hb1, h'⟩ := lt_min_iff.mp h
  obtain ⟨s, hs, hsR⟩ := exists_between hR
  let A : V m ≃ₜ V m := radialBend 0 b 1 s le_rfl hb (hb1.trans hs) zero_lt_one hs
  have ha (z : V m) (hz : s ≤ ‖z‖) : A z = z :=
    radialBend_eq_of_le_norm _ _ _ _ _ _ _ _ _ hz
  have hA (z : V m) : ‖A z‖ ≤ s ↔ ‖z‖ ≤ s := by
    constructor
    · intro hz
      by_contra! hn
      rw [ha z hn.le] at hz
      exact hn.not_ge hz
    · intro hz
      by_contra! hn
      exact hn.not_ge ((A.injective (ha (A z) hn.le)).symm ▸ hz)
  let B := A.prodCongr (Homeomorph.refl ℝ)
  have hB (z : E m) : B z = (A z.1, z.2) := rfl
  have he (z : E m) : ‖B z‖ ≤ s ↔ ‖z‖ ≤ s := by
    rw [hB, Prod.norm_def, Prod.norm_def, max_le_iff, max_le_iff, hA]
  have hs' := zero_lt_one.trans hs
  have hd (z : E m) : dist (B z) z ≤ s + s := by
    rw [hB, Prod.dist_eq, dist_self]
    refine max_le ?_ (add_nonneg hs'.le hs'.le)
    rcases le_total s ‖z.1‖ with h | h
    · rw [ha _ h, dist_self]
      exact add_nonneg hs'.le hs'.le
    exact (dist_le_norm_add_norm _ _).trans (add_le_add ((hA _).mpr h) h)
  obtain ⟨W, hw, hw', he', hf⟩ := cut hs' hsR B hd he
  have hmul (z : E m) (hz : b < ‖z.1‖) : 1 < ‖W z‖ := by
    by_cases h : ‖z‖ ≤ s
    · rw [he' _ h, hB, Prod.norm_def]
      refine lt_of_lt_of_le (lt_of_not_ge ?_) (le_max_left _ _)
      exact fun h ↦ hz.not_ge ((norm_radialBend_le_iff _ _ _ _ le_rfl hb (hb1.trans hs)
        zero_lt_one hs _).mp h)
    exact hs.trans (lt_of_not_ge (mt (hw' z).mp h))
  refine ⟨W, hw, fun z hz ↦ hf z (fun t _ ↦ ?_), hmul x (lt_min_iff.mp h').1,
    hmul y (lt_min_iff.mp h').2⟩
  have h₀ : A 0 = 0 :=
    radialBend_eq_of_norm_le _ _ _ _ _ _ _ _ _ norm_zero.le
  exact Prod.ext (show A (t • z.1) = t • z.1 by rw [hz, smul_zero, h₀]) rfl

/-- The inverse coordinate change, followed by the original map, then
the new coordinate change. -/
def change (W H : E m ≃ₜ E m) : E m ≃ₜ E m := W.symm.trans (H.trans W)

theorem change_apply (W H : E m ≃ₜ E m) (x : E m) :
    change W H (W x) = W (H x) := by
  simp only [change, Homeomorph.trans_apply, Homeomorph.symm_apply_apply]

theorem pole [NeZero m] (hR : 1 < R) (H : E m ≃ₜ E m)
    (hF : ∀ x, ‖x‖ ≤ R → H x = x → ‖x‖ < 1 ∧ x.1 = 0) :
    ∃ W : E m ≃ₜ E m, Inside W (ball 0 R) ∧
      (∀ x, ‖x‖ ≤ R → change W H x = x → ‖x‖ < 1) ∧
      1 < ‖change W H (0, 1)‖ ∧ 1 < ‖(change W H).symm (0, 1)‖ := by
  let z : E m := (0, 1)
  have hz : ‖z‖ = 1 := by rw [Prod.norm_def, norm_zero, norm_one, max_eq_right zero_le_one]
  have hz' : z ∈ ball 0 R := mem_ball_zero_iff.mpr (hz.trans_lt hR)
  have hne : H z ≠ z := fun h ↦ (hF z (hz.trans_le hR.le) h).1.ne hz
  have hd : Dense {x : E m | x.1 ≠ 0} :=
    (dense_compl_singleton (0 : V m)).preimage isOpenMap_fst
  obtain ⟨A, hA, hA', hx, hy⟩ := generic_neighbours H hne
    (isOpen_ball.mem_nhds hz') hd (isOpen_ne_fun continuous_fst continuous_const)
  obtain ⟨B, hB, hB', h₁, h₂⟩ := bend hR hx hy
  let W := A.trans B
  have hw : Inside W (ball 0 R) := hA.trans hB
  have hfix : B.symm z = z := B.symm_apply_eq.mpr (hB' z rfl).symm
  refine ⟨W, hw, ?_, ?_, ?_⟩
  · intro x hx h
    obtain ⟨y, rfl⟩ := W.surjective x
    rw [change_apply] at h
    have he := W.injective h
    have hy : ‖y‖ ≤ R := by
      simpa only [W.symm_apply_apply] using maps_closedBall hw.symm hx
    obtain ⟨hle, haxis⟩ := hF y hy he
    rwa [show W y = y by rw [show W y = B (A y) from rfl, hA' y he, hB' y haxis]]
  · change 1 < ‖B (A (H (A.symm (B.symm z))))‖
    rwa [hfix]
  · change 1 < ‖B (A (H.symm (A.symm (B.symm z))))‖
    rwa [hfix]

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
