/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointGraphSequence
import TopologyByExample.Theorems.FixedPointAffineApprox
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith

/-!
# Approximating a map on a graph by an ambient isotopy

A map on a compact subset of finitely many lines can be approximated by
an ambient homeomorphism in dimension at least four. For maps supported
in a small cube, the homeomorphism is the last map of an isotopy
supported in the unit cube. The displacement throughout the isotopy is
at most twice the original displacement bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ}
local notation "V" => (Fin m → ℝ)

private theorem change_bounds {η : ℝ} (hη : η ≤ 1 / 16) {e : V ≃L[ℝ] V}
    (he : ∀ x, ‖e x - x‖ ≤ η * ‖x‖) {x y v : V}
    (hx : ‖x‖ ≤ 1 / 8) (hy : ‖y‖ ≤ 1 / 8) (hv : dist v (y - x) < η) :
    ‖e x‖ ≤ 1 / 6 ∧ ‖e x + v‖ ≤ 1 / 4 := by
  have h : ‖e x - x‖ ≤ 1 / 16 * (1 / 8) :=
    (he x).trans (mul_le_mul hη hx (norm_nonneg _) (by norm_num))
  constructor
  · have ht := norm_add_le (e x - x) x
    rw [sub_add_cancel] at ht
    linarith
  rw [dist_eq_norm] at hv
  have ht := norm_add_le (e x - x) (v - (y - x) + y)
  rw [show e x - x + (v - (y - x) + y) = e x + v by abel] at ht
  linarith [norm_add_le (v - (y - x)) y]

private theorem change_error {η ε : ℝ} (hε : 0 < ε) (hη : η ≤ ε / 4)
    {e : V ≃L[ℝ] V} (he : ∀ x, ‖e x - x‖ ≤ η * ‖x‖)
    {x y v : V} (hb : ‖y - x‖ ≤ 1 / 4) (hv : dist v (y - x) < η) :
    2 * dist (e x + v) (e y) < ε := by
  have h : ‖e (y - x) - (y - x)‖ ≤ ε / 4 * (1 / 4) :=
    (he _).trans (mul_le_mul hη hb (norm_nonneg _) (by positivity))
  have ht := dist_triangle v (y - x) (e (y - x))
  rw [dist_comm (y - x), dist_eq_norm (e (y - x))] at ht
  have heq : dist (e x + v) (e y) = dist v (e (y - x)) := by
    rw [map_sub, dist_eq_norm, dist_eq_norm, show e x + v - e y = v - (e y - e x) by abel]
  rw [heq]
  linarith

/-- In dimension at least four, on a compact subset of finitely many lines
approximate a continuous map by the endpoint of an isotopy. Whenever the
map changes a point, both source and target must be in the closed cube of
radius 1/8. All points outside the open unit cube stay fixed. -/
theorem OnLines.approximate_by_isotopy (hm : 4 ≤ m) {G : Set V} (hG : OnLines G)
    (hk : IsCompact G) {f : V → V} (hf : ContinuousOn f G)
    (hs : ∀ x ∈ G, f x ≠ x → ‖x‖ ≤ 1 / 8 ∧ ‖f x‖ ≤ 1 / 8)
    {A : ℝ} (hA : 0 ≤ A) (hd : ∀ x ∈ G, dist (f x) x ≤ A) {ε : ℝ} (hε : 0 < ε) :
    ∃ H : Isotopy V, (∀ t y, dist (H.map t y) y ≤ 2 * A) ∧
      (∀ t y, 1 ≤ ‖y‖ → H.map t y = y) ∧ ∀ x ∈ G, dist (H.map 1 x) (f x) < ε := by
  have : NeZero m := ⟨by omega⟩
  let η := min (1 / 16) (ε / 4)
  have hη : 0 < η := by unfold η; positivity
  have hη' : η ≤ 1 / 16 := min_le_left _ _
  have ha (x) (hx : x ∈ G) : ‖f x - x‖ ≤ min A (1 / 4) := by
    refine le_min (by rw [← dist_eq_norm]; exact hd x hx) ?_
    by_cases he : f x = x
    · rw [he, sub_self, norm_zero]; norm_num
    obtain ⟨h₁, h₂⟩ := hs x hx he
    linarith [norm_sub_le (f x) x]
  obtain ⟨b, hb, hb', hb''⟩ := approximate_affine hk (hf.sub continuousOn_id) hη
  obtain ⟨e, he, hl, hi⟩ := hG.choose_coordinates hm hb' hη (by linarith)
  let := isCompact_iff_compactSpace.mp hk
  have hB (x : G) : ‖b x‖ ≤ min A (1 / 4) :=
    (hb'' x x.property).1.trans (ha x x.property)
  have hM (x : G) (hx : b x ≠ 0) : ‖e x‖ ≤ 1 / 6 ∧ ‖e x + b x‖ ≤ 1 / 4 := by
    have hn : f x ≠ (x : V) := fun h ↦ by
      have hz : ‖b x‖ ≤ ‖f x - x‖ := (hb'' x x.property).1
      rw [h, sub_self, norm_zero] at hz
      exact hx (norm_eq_zero.mp (le_antisymm hz (norm_nonneg _)))
    obtain ⟨h₁, h₂⟩ := hs x x.property hn
    exact change_bounds hη' he h₁ h₂ (hb'' x x.property).2
  obtain ⟨H, hH, hfix, hmap⟩ := graph_sequence (e.continuous.comp continuous_subtypeVal)
    (hb.comp continuous_subtypeVal)
    (fun i x y h ↦ Subtype.ext (hi i x x.property y y.property h)) hA hB hM
  let F := H.conjugate e.toHomeomorph.symm
  have heq (t y) : e (F.map t y) = H.map t (e y) := e.apply_symm_apply _
  have hdist (t x y) : dist (F.map t x) y ≤ 2 * dist (H.map t (e x)) (e y) := by
    rw [dist_eq_norm, dist_eq_norm, ← heq, ← map_sub]
    exact hl _
  refine ⟨F, fun t y ↦ (hdist _ _ _).trans (by gcongr; exact hH _ _), fun t y hy ↦ ?_,
    fun x hx ↦ ?_⟩
  · apply e.injective
    rw [heq, hfix t (e y) (by linarith [hl y])]
  · refine (hdist _ _ _).trans_lt ?_
    have h : H.map 1 (e x) = e x + b x := hmap ⟨x, hx⟩
    rw [h]
    exact change_error hε (min_le_right _ _) he ((ha x hx).trans (min_le_right _ _))
      (hb'' x hx).2

assert_standard_axioms OnLines.approximate_by_isotopy

end TopologyByExample.FixedPointIndex
