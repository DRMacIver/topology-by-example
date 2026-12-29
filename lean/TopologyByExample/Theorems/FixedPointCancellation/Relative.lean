/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Sequence
public import TopologyByExample.Theorems.FixedPointAffineApprox
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith

/-!
# Relative approximation of a graph on finitely many lines

A small target displacement can be realized to arbitrary accuracy
while keeping the prescribed stationary germs fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {m : ℕ}
local notation "V" => (Fin m → ℝ)

/-- Realize an approximate displacement and fix an ambient neighbourhood
of the protected points where the graph assignment is stationary. -/
theorem relative (hm : 4 ≤ m) {K : Set V} (hK : OnLines K)
    (hk : IsCompact K) {f : V → V} (hf : ContinuousOn f K)
    {S : Set V} (hS : S.Finite) (hs : S ⊆ K)
    (hp : ∀ x ∈ S, ∀ᶠ y in 𝓝[K] x, f y = y)
    {A : ℝ} (hA : 0 < A) (hd : ∀ x ∈ K, dist (f x) x ≤ A) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : V ≃ₜ V, (∀ y, dist (g y) y ≤ 2 * (m * A)) ∧
      (∀ y, (∀ x ∈ K, 8 * A ≤ dist y x) → g y = y) ∧
      (∀ x ∈ S, ∀ᶠ y in 𝓝 x, g y = y) ∧
      (∀ x ∈ K, f x = x → g x = x) ∧ ∀ x ∈ K, dist (g x) (f x) < ε := by
  have : NeZero m := ⟨by omega⟩
  let η := min (1 / 2) (ε / 4 / A)
  have hη : 0 < η := by unfold η; positivity
  have hη' : η * A ≤ ε / 4 := (le_div_iff₀ hA).mp (min_le_right _ _)
  obtain ⟨b, hb, hb', hab⟩ := approximate_affine hk (hf.sub continuousOn_id)
    (show 0 < ε / 4 by positivity)
  obtain ⟨e, he, hl, hi⟩ := hK.choose_coordinates hm hb' hη (min_le_left _ _)
  have hdist (x y : V) : dist x y ≤ 2 * dist (e x) (e y) := by
    rw [dist_eq_norm, dist_eq_norm, ← map_sub]
    exact hl _
  have ha (x) (hx : x ∈ K) : ‖f x - x‖ ≤ A := by rw [← dist_eq_norm]; exact hd x hx
  have hB (x : K) : ‖b x‖ ≤ A := (hab x x.property).1.trans (ha x x.property)
  have hzero (x) (hx : x ∈ K) (h : f x = x) : b x = 0 := by
    have := (hab x hx).1
    simpa [h] using this
  let := isCompact_iff_compactSpace.mp hk
  let T := (Subtype.val : K → V) ⁻¹' S
  have ht : IsCompact T := (hS.isClosed.preimage continuous_subtypeVal).isCompact
  have hzt (x) (hx : x ∈ T) : ∀ᶠ y in 𝓝 x, b y.val = 0 := by
    have hn : Tendsto Subtype.val (𝓝 x) (𝓝[K] x.val) := by
      rw [nhds_subtype_eq_comap_nhdsWithin K x]
      exact tendsto_comap
    filter_upwards [hn.eventually (hp x hx)] with y hy
    exact hzero y y.property hy
  obtain ⟨H, hH, hfix, hstat, hmap⟩ := sequence (e.continuous.comp continuous_subtypeVal)
    (hb.comp continuous_subtypeVal)
    (fun i x y h ↦ Subtype.ext (hi i x x.property y y.property h)) hA hB ht hzt
  let g := (e.toHomeomorph.trans H).trans e.toHomeomorph.symm
  have heq (y) : e (g y) = H (e y) := e.apply_symm_apply _
  refine ⟨g, fun y ↦ (hdist _ _).trans ?_, fun y hy ↦ ?_, fun x hx ↦ ?_,
    fun x hx h ↦ ?_, fun x hx ↦ (hdist _ _).trans_lt ?_⟩
  · rw [heq]
    exact mul_le_mul_of_nonneg_left (hH _) (by norm_num)
  · apply e.injective
    rw [heq]
    apply hfix
    intro x
    change 4 * A ≤ dist (e y) (e x)
    linarith only [hy x x.property, hdist y x]
  · filter_upwards [e.continuous.continuousAt.eventually
      (hstat ⟨x, hs hx⟩ hx)] with y hy
    exact e.injective ((heq y).trans hy)
  · apply e.injective
    have h₁ : H (e x) = e x + b x := hmap ⟨x, hx⟩
    rw [heq, h₁, hzero x hx h, add_zero]
  have h : H (e x) = e x + b x := hmap ⟨x, hx⟩
  have h₁ : dist (b x) (f x - x) < ε / 4 := (hab x hx).2
  have h₂ : dist (e (f x - x)) (f x - x) ≤ ε / 4 := by
    rw [dist_eq_norm]
    exact (he _).trans ((mul_le_mul_of_nonneg_left (ha x hx) hη.le).trans hη')
  have h₃ : dist (e x + b x) (e (f x)) = dist (b x) (e (f x - x)) := by
    rw [map_sub, dist_eq_norm, dist_eq_norm,
      show e x + b x - e (f x) = b x - (e (f x) - e x) by abel]
  rw [heq, h, h₃]
  rw [dist_comm] at h₂
  linarith only [dist_triangle (b x) (f x - x) (e (f x - x)), h₁, h₂]

end TopologyByExample.FixedPointIndex.Cancellation
