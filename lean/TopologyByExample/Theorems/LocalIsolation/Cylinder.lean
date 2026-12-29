/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalIsolation.Affine
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A local comparison in cylinder coordinates

Separate the dimension-dependent preparation of a grid from the use
of the resulting comparison in a cube. A positive displacement gap
on the lower face follows from the absence of boundary fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
open Cancellation

/-- The comparison needed in a cylinder of dimension m + 1. -/
def Available (m : ℕ) : Prop :=
  ∀ H : E m ≃ₜ E m, (∃ C, IsCompact C ∧ ∀ x ∉ C, H x = x) →
    (∀ x ∈ cylinder m, H x ∈ cylinder m → ‖x.1‖ < 1 / 100 ∧ x.2 < 1 / 100 ∧
      ‖(H x).1‖ < 1 / 100 ∧ (H x).2 < 1 / 100) →
    ∀ {δ : ℝ}, 0 < δ → (∀ x y : V m, ‖x‖ ≤ 1 → H (x, 0) = (y, 0) → δ < dist x y) →
    ∀ {ε : ℝ}, 0 < ε → ∃ K L : E m ≃ₜ E m, (∀ x ∉ cylinder m, K x = x) ∧
      (∀ y, dist (L y) y < ε) ∧ (∀ y, 2 ≤ ‖y‖ → L y = y) ∧
      {x ∈ cylinder m | ((K.symm.trans H).trans L) x = x}.Finite ∧
      ∀ x ∈ cylinder m, ((K.symm.trans H).trans L) x = x →
        AffineAt ((K.symm.trans H).trans L) x

variable {m : ℕ} {H : E m ≃ₜ E m}

theorem compact_change (W : E m ≃ₜ E m) (h : Inside H univ) :
    Inside (change W H) univ :=
  Inside.conjugate W (h.mono (fun _ _ ↦ mem_univ _))

private theorem bottom_gap (hF : ∀ x, ‖x‖ ≤ 1 → H x = x → ‖x‖ < 1) :
    ∃ δ > 0, ∀ x y : V m, ‖x‖ ≤ 1 → change (resize m) H (x, 0) = (y, 0) →
      δ < dist x y := by
  let J := change (resize m) H
  let d (x : V m) := dist (x, 0) (J (x, 0))
  have hd : Continuous d := by unfold d; fun_prop
  obtain ⟨x, hx, hmin⟩ := (isCompact_closedBall (0 : V m) 1).exists_isMinOn
    ⟨0, mem_closedBall_self zero_le_one⟩ hd.continuousOn
  have hp : 0 < d x := by
    refine dist_pos.mpr fun h ↦ ?_
    let z : E m := (x, -1)
    have hz : ‖z‖ = 1 := by
      rw [Prod.norm_def, norm_neg, norm_one, max_eq_right (mem_closedBall_zero_iff.mp hx)]
    have he : resize m z = (x, 0) :=
      Prod.ext rfl (by change ((-1 : ℝ) + 1) / 2 = 0; norm_num)
    have hfix : H z = z := (resize m).injective <| by
      rw [← change_apply, he]
      exact h.symm
    exact (hF z hz.le hfix).ne hz
  refine ⟨_, half_pos hp, fun u v hu he ↦ ?_⟩
  have h' := (half_lt_self hp).trans_le (hmin (mem_closedBall_zero_iff.mpr hu))
  simpa [d, J, he, Prod.dist_eq] using h'

theorem compare (hw : Available m) (hH : Inside H univ)
    (hF : ∀ x, ‖x‖ ≤ 1 → H x = x → ‖x‖ < 1)
    (hs : ∀ x, ‖x‖ ≤ 1 → ‖H x‖ ≤ 1 → ‖x.1‖ < 1 / 100 ∧ x.2 < -(99 / 100) ∧
      ‖(H x).1‖ < 1 / 100 ∧ (H x).2 < -(99 / 100))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ P Q : E m ≃ₜ E m, (∀ x, 1 < ‖x‖ → P x = x) ∧ (∀ x, dist (Q x) x < ε) ∧
      {x | ‖x‖ ≤ 1 ∧ ((P.trans H).trans Q) x = x}.Finite ∧
      ∀ x, ‖x‖ ≤ 1 → ((P.trans H).trans Q) x = x → AffineAt ((P.trans H).trans Q) x := by
  let J := change (resize m) H
  have hs' : ∀ x ∈ cylinder m, J x ∈ cylinder m → ‖x.1‖ < 1 / 100 ∧ x.2 < 1 / 100 ∧
      ‖(J x).1‖ < 1 / 100 ∧ (J x).2 < 1 / 100 := by
    intro x hx hy
    obtain ⟨z, rfl⟩ := (resize m).surjective x
    rw [show J (resize m z) = resize m (H z) from change_apply _ _ _, mem_resize] at hy
    obtain ⟨h₁, h₂, h₃, h₄⟩ := hs z ((mem_resize z).mp hx) hy
    rw [show J (resize m z) = resize m (H z) from change_apply _ _ _]
    exact ⟨h₁, show (z.2 + 1) / 2 < 1 / 100 by linarith, h₃,
      show ((H z).2 + 1) / 2 < 1 / 100 by linarith⟩
  obtain ⟨δ, hδ, hg⟩ := bottom_gap hF
  obtain ⟨C, -, hc, hC⟩ := compact_change (resize m) hH
  obtain ⟨K, L, hk, hl, -, hf, ha⟩ := hw J ⟨C, hc, hC⟩ hs' hδ hg (half_pos hε)
  let T := (K.symm.trans J).trans L
  let P := change (resize m).symm K.symm
  let Q := change (resize m).symm L
  let G := (P.trans H).trans Q
  have he : G = change (resize m).symm T := by
    ext x : 1
    simp only [G, P, Q, change, Homeomorph.trans_apply, Homeomorph.symm_symm, T, J]
  have hfix (x) (hx : G x = x) : T (resize m x) = resize m x := by
    rw [he] at hx
    exact (resize m).symm_apply_eq.mp hx
  refine ⟨P, Q, fun x hx ↦ ?_, fun x ↦ ?_, ?_, fun x hx hx' ↦ ?_⟩
  · have hn : resize m x ∉ cylinder m := mt (mem_resize x).mp hx.not_ge
    have hi := K.symm_apply_eq.mpr (hk _ hn).symm
    change (resize m).symm (K.symm (resize m x)) = x
    rw [hi, Homeomorph.symm_apply_apply]
  · change dist ((resize m).symm (L (resize m x))) x < ε
    simpa only [two_mul, add_halves, Homeomorph.symm_apply_apply] using
      close_resize (hl (resize m x))
  · exact (hf.image (resize m).symm).subset fun x hx ↦
      ⟨resize m x, ⟨(mem_resize x).mpr hx.1, hfix x hx.2⟩, (resize m).symm_apply_apply x⟩
  · have hh := hfix x hx'
    have hg := affine_change (ha _ ((mem_resize x).mpr hx) hh) hh
      ((affine_resize x).inverse rfl)
    rw [Homeomorph.symm_apply_apply, ← he] at hg
    exact hg

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
