/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnnularExtension.Simultaneous
import TopologyByExample.Theorems.AnnularExtension.Compression
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Linarith

/-!
# Filling separated holes with arbitrary displacement control

Compress every omitted ball to a sufficiently small scale before filling.
The compression fixes the region where the original map has to be retained,
together with a neighbourhood of uniform width.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric

namespace TopologyByExample.FixedPointIndex

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]

/-- For prescribed displacement and a separated family of holes, a sufficiently
small open embedding of their exterior extends to a homeomorphism after a
change in the collars. The extension fixes the centres of all the holes. -/
theorem fill_holes (C : Set E) {a b : ℝ} (ha : 0 < a) (hab : a < b)
    (hC : C.Pairwise fun c d ↦ 2 * b ≤ dist c d) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ h : OpenPartialHomeomorph E E,
      (∀ x, (∀ c ∈ C, a < dist x c) → x ∈ h.source ∧ dist (h x) x < δ) →
      ∃ H : E ≃ₜ E, (∀ c ∈ C, H c = c) ∧
        (∀ x, (∀ c ∈ C, b ≤ dist x c) → H x = h x) ∧
        ∀ x, dist (H x) x < ε := by
  let R := (a + b) / 2
  let r := min b ε / 20
  have ha' : a < R := by dsimp [R]; linarith
  have hR : R < b := by dsimp [R]; linarith
  have hr : 0 < r := div_pos (lt_min (ha.trans hab) hε) (by norm_num)
  have hb : 10 * r < b := by dsimp [r]; linarith [min_le_left b ε]
  have he : 15 * r < ε := by dsimp [r]; linarith [min_le_right b ε]
  have hr' : r < R := by dsimp [R]; linarith
  obtain ⟨P, hu, _, _, hfix, hm⟩ := CollarFill.compress C ha ha' hr hr' hR hC
  obtain ⟨η, hη, hd⟩ := Metric.uniformContinuous_iff.mp hu (r / 10) (by linarith)
  refine ⟨min η (b - R), lt_min hη (sub_pos.mpr hR), ?_⟩
  intro h hh
  let f := (P.symm.transOpenPartialHomeomorph h).transHomeomorph P
  have hf (x : E) (hx : ∀ c ∈ C, r < dist x c) :
      x ∈ f.source ∧ dist (f x) x < r / 10 := by
    have hx' (c : E) (hc : c ∈ C) : a < dist (P.symm x) c := by
      by_contra! hn
      have ht := hm c hc (mem_closedBall.mpr hn)
      rw [P.apply_symm_apply] at ht
      exact (hx c hc).not_ge (mem_closedBall.mp ht)
    obtain ⟨hs, hs'⟩ := hh _ hx'
    have hh' := hd (lt_min_iff.mp hs').1
    rw [P.apply_symm_apply] at hh'
    exact ⟨hs, hh'⟩
  have hC' : C.Pairwise fun c d ↦ 20 * r ≤ dist c d :=
    fun _ hc _ hd hne ↦ le_trans (by linarith) (hC hc hd hne)
  obtain ⟨H, hz, hg, hbound⟩ := fill_annuli C hr hC' f hf
  refine ⟨H, hz, ?_, fun x ↦ (hbound x).trans he⟩
  intro x hx
  have h₁ : P.symm x = x := P.symm_apply_eq.mpr (hfix x (fun c hc ↦ hR.le.trans (hx c hc))).symm
  have h₂ : dist (h x) x < b - R :=
    (lt_min_iff.mp (hh x (fun c hc ↦ hab.trans_le (hx c hc))).2).2
  have h₃ : P (h x) = h x := hfix _ (fun c hc ↦ by
    linarith [hx c hc, dist_triangle_left x c (h x)])
  rw [hg x (fun c hc ↦ by linarith [hx c hc])]
  change P (h (P.symm x)) = h x
  rw [h₁, h₃]

assert_standard_axioms fill_holes

end TopologyByExample.FixedPointIndex
