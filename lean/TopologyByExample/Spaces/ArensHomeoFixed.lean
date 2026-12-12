/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Sqrt
public import TopologyByExample.Spaces.SimplifiedArensSquare
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# A fixed-point-free homeomorphism of the simplified Arens square

Reflection exchanges the two corners. Squaring the height simultaneously moves every point
of the open square. The inverse reflects in the same axis and takes square roots.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.SimplifiedArensSquare

private structure Height where
  f : ℝ → ℝ
  cont : Continuous f
  zero : f 0 = 0
  bounds : ∀ y, 0 < y → y < 1 → 0 < f y ∧ f y < 1

private def Height.move (h : Height) (p : SimplifiedArensSquare) : SimplifiedArensSquare :=
  ⟨(1 - p.toPlane.1, h.f p.toPlane.2), by
    rcases p.cases with rfl | rfl | ⟨hx, hx', hy, hy'⟩
    · exact .inr (.inl (by simp [h.zero]))
    · exact .inl (by simp [h.zero])
    · exact .inr (.inr ⟨sub_pos.mpr hx', sub_lt_self _ hx, h.bounds _ hy hy'⟩)⟩

private theorem Height.move_left (h : Height) : h.move left = right :=
  toPlane_injective (show (1 - (0 : ℝ), h.f 0) = (1, 0) by simp [h.zero])

private theorem Height.move_right (h : Height) : h.move right = left :=
  toPlane_injective (show (1 - (1 : ℝ), h.f 0) = (0, 0) by simp [h.zero])

private theorem Height.pos (h : Height) {p : SimplifiedArensSquare} (hp : p.toPlane.2 ≠ 0) :
    0 < (h.move p).toPlane.2 :=
  (h.bounds _ (bounds_of_ne hp).2.2.1 (bounds_of_ne hp).2.2.2).1

private theorem Height.small (h : Height) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ p : SimplifiedArensSquare, p.toPlane.2 < δ → (h.move p).toPlane.2 < ε := by
  obtain ⟨δ, hδ, hsub⟩ := Metric.isOpen_iff.mp (isOpen_Iio.preimage h.cont) 0
    (show h.f 0 < ε by rwa [h.zero])
  refine ⟨δ, hδ, fun p hp ↦ hsub ?_⟩
  simpa [Metric.mem_ball, Real.dist_eq, abs_of_nonneg p.snd_nonneg] using hp

private theorem Height.continuous_move (h : Height) : Continuous h.move := by
  refine continuous_iff_continuousAt.mpr fun p ↦
    ((hasBasis_nhds p).tendsto_iff (hasBasis_nhds (h.move p))).mpr fun ε hε ↦ ?_
  obtain ⟨δ, hδ, hsmall⟩ := h.small hε
  rcases p.cases with rfl | rfl | hp
  · rw [h.move_left, basic_right]
    refine ⟨δ, hδ, fun q hq ↦ ?_⟩
    rw [basic_left] at hq
    rcases hq with rfl | ⟨hx, hy, hn⟩
    · exact Or.inl h.move_left
    exact Or.inr ⟨show 1 / 2 < 1 - q.toPlane.1 by linarith, hsmall q hy, (h.pos hn).ne'⟩
  · rw [h.move_right, basic_left]
    refine ⟨δ, hδ, fun q hq ↦ ?_⟩
    rw [basic_right] at hq
    rcases hq with rfl | ⟨hx, hy, hn⟩
    · exact Or.inl h.move_right
    exact Or.inr ⟨show 1 - q.toPlane.1 < 1 / 2 by linarith, hsmall q hy, (h.pos hn).ne'⟩
  · let F : ℝ × ℝ → ℝ × ℝ := fun z ↦ (1 - z.1, h.f z.2)
    have hc : Continuous F :=
      (continuous_const.sub continuous_fst).prodMk (h.cont.comp _root_.continuous_snd)
    obtain ⟨r, hr, hdist⟩ := Metric.continuousAt_iff.mp (hc.continuousAt (x := p.toPlane)) ε hε
    refine ⟨r, hr, fun q hq ↦ ?_⟩
    rw [basic_of_ne hp.2.2.1.ne'] at hq
    rw [basic_of_ne (h.pos hp.2.2.1.ne').ne']
    exact ⟨hdist hq.1, (h.pos hq.2).ne'⟩

private def square : Height where
  f y := y ^ 2
  cont := continuous_id.pow 2
  zero := by norm_num
  bounds y hy hy' := ⟨by positivity, by nlinarith⟩

private def root : Height where
  f := Real.sqrt
  cont := Real.continuous_sqrt
  zero := Real.sqrt_zero
  bounds y hy hy' := ⟨Real.sqrt_pos.mpr hy, (Real.sqrt_lt' one_pos).mpr (by simpa)⟩

/-- Reflection in the vertical midline combined with squaring the height. -/
def reflectSquare : SimplifiedArensSquare ≃ₜ SimplifiedArensSquare where
  toFun := square.move
  invFun := root.move
  left_inv p := by
    apply toPlane_injective
    exact Prod.ext (sub_sub_cancel _ _) (Real.sqrt_sq p.snd_nonneg)
  right_inv p := by
    apply toPlane_injective
    exact Prod.ext (sub_sub_cancel _ _) (Real.sq_sqrt p.snd_nonneg)
  continuous_toFun := square.continuous_move
  continuous_invFun := root.continuous_move

/-- The simplified Arens square admits a fixed-point-free homeomorphism. -/
theorem not_homeomorphismFixedPointProperty :
    ¬HomeomorphismFixedPointProperty SimplifiedArensSquare := by
  intro h
  obtain ⟨p, hp⟩ := h.out reflectSquare
  have hx : 1 - p.toPlane.1 = p.toPlane.1 := congrArg (fun x ↦ x.toPlane.1) hp
  have hy : p.toPlane.2 ^ 2 = p.toPlane.2 := congrArg (fun x ↦ x.toPlane.2) hp
  rcases p.cases with rfl | rfl | hb
  · norm_num at hx
  · norm_num at hx
  · nlinarith [hb.2.2.1, hb.2.2.2]

end TopologyByExample.SimplifiedArensSquare
