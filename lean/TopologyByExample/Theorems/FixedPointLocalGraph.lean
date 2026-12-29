/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointLocalSequence
import TopologyByExample.Theorems.FixedPointAffineApprox
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith

/-!
# Approximation on lines with support near the prescribed set

The displacement bound now controls the size of a neighbourhood
containing all motion. The original compact set can lie anywhere
in Euclidean space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ}
local notation "V" => (Fin m → ℝ)

/-- Approximate a map on a compact subset of finitely many lines in
dimension ≥ 4 by the endpoint of an isotopy. All points at distance at
least eight times the prescribed displacement bound from the compact
set stay fixed throughout. -/
theorem OnLines.approximate_locally (hm : 4 ≤ m) {G : Set V} (hG : OnLines G)
    (hk : IsCompact G) {f : V → V} (hf : ContinuousOn f G)
    {A : ℝ} (hA : 0 < A) (hd : ∀ x ∈ G, dist (f x) x ≤ A) {ε : ℝ} (hε : 0 < ε) :
    ∃ H : Isotopy V, (∀ t y, dist (H.map t y) y ≤ 2 * A) ∧
      (∀ t y, (∀ x ∈ G, 8 * A ≤ dist y x) → H.map t y = y) ∧
      ∀ x ∈ G, dist (H.map 1 x) (f x) < ε := by
  have : NeZero m := ⟨by omega⟩
  let η := min (1 / 2) (ε / 4 / A)
  have hη : 0 < η := by unfold η; positivity
  have hη' : η * A ≤ ε / 4 := (le_div_iff₀ hA).mp (min_le_right _ _)
  have hδ : 0 < ε / 4 := by positivity
  obtain ⟨b, hb, hb', hb''⟩ := approximate_affine hk (hf.sub continuousOn_id) hδ
  obtain ⟨e, he, hl, hi⟩ := hG.choose_coordinates hm hb' hη (min_le_left _ _)
  have hdist (x y : V) : dist x y ≤ 2 * dist (e x) (e y) := by
    rw [dist_eq_norm, dist_eq_norm, ← map_sub]
    exact hl _
  have ha (x) (hx : x ∈ G) : ‖f x - x‖ ≤ A := by rw [← dist_eq_norm]; exact hd x hx
  have hB (x : G) : ‖b x‖ ≤ A := (hb'' x x.property).1.trans (ha x x.property)
  let := isCompact_iff_compactSpace.mp hk
  obtain ⟨H, hH, hfix, hmap⟩ := local_graph_sequence (e.continuous.comp continuous_subtypeVal)
    (hb.comp continuous_subtypeVal)
    (fun i x y h ↦ Subtype.ext (hi i x x.property y y.property h)) hA hB
  let F := H.conjugate e.toHomeomorph.symm
  have heq (t y) : e (F.map t y) = H.map t (e y) := e.apply_symm_apply _
  refine ⟨F, fun t y ↦ (hdist _ _).trans ?_, fun t y hy ↦ ?_,
    fun x hx ↦ (hdist _ _).trans_lt ?_⟩
  · rw [heq]
    exact mul_le_mul_of_nonneg_left (hH _ _) (by norm_num)
  · apply e.injective
    rw [heq]
    apply hfix
    intro x
    change 4 * A ≤ dist (e y) (e x)
    linarith only [hy x x.property, hdist y x]
  · have h : H.map 1 (e x) = e x + b x := hmap ⟨x, hx⟩
    have h₁ : dist (b x) (f x - x) < ε / 4 := (hb'' x hx).2
    have h₂ : dist (e (f x - x)) (f x - x) ≤ ε / 4 := by
      rw [dist_eq_norm]
      exact (he _).trans ((mul_le_mul_of_nonneg_left (ha x hx) hη.le).trans hη')
    have h₃ : dist (e x + b x) (e (f x)) = dist (b x) (e (f x - x)) := by
      rw [map_sub, dist_eq_norm, dist_eq_norm,
        show e x + b x - e (f x) = b x - (e (f x) - e x) by abel]
    rw [heq, h, h₃]
    rw [dist_comm] at h₂
    linarith only [dist_triangle (b x) (f x - x) (e (f x - x)), h₁, h₂]

assert_standard_axioms OnLines.approximate_locally

end TopologyByExample.FixedPointIndex
