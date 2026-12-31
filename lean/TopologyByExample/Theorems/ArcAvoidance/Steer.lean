/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcAvoidance.Direction
public import TopologyByExample.Theorems.ArcAvoidance.Selection
import Mathlib.Topology.UrysohnsLemma
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Steering a line around a closed obstacle

Select a small continuous displacement in the transverse disks.
A scalar cutoff preserves the choice over the required parameters
and makes its support compact.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.ArcAvoidance

private theorem path_disk {r : ℝ} (hr : 0 < r) {K : Set ℂ} (hk : IsClosed K)
    (ht : IsTotallyDisconnected K) : IsPathConnected (ball (0 : ℂ) r \ K) := by
  suffices h : (ball (0 : ℂ) r \ K).Nonempty from
    isPathConnected_iff.mpr ⟨h,fun _ ha _ hb ↦ joinedIn_disk hk ht ha hb⟩
  by_contra h
  have hs : ball (0 : ℂ) r ⊆ K := fun x hx ↦ by
    by_contra hk'
    exact h ⟨x,hx,hk'⟩
  have h₀ := half_pos hr
  have he : (0 : ℂ) = ((r / 2 : ℝ) : ℂ) :=
    ht _ hs (convex_ball (0 : ℂ) r).isPreconnected (mem_ball_self hr)
      (mem_ball_zero_iff.mpr (by rw [Complex.norm_real, Real.norm_of_nonneg h₀.le]
                                 exact half_lt_self hr))
  exact (Complex.ofReal_ne_zero.mpr h₀.ne') he.symm

variable {X : Type} [MetricSpace X] {e : ℝ × ℂ → X} {B : Set X}
  {D W : Set ℝ} {r : ℝ}

/-- Steer around the closed obstacle in a prescribed open patch. -/
theorem steer (he : Continuous e) (hb : IsClosed B)
    (ht : ∀ t, IsTotallyDisconnected {z | e (t,z) ∈ B})
    (hd : IsCompact D) (hw : IsCompact W) (hs : D ⊆ interior W) (hr : 0 < r) :
    ∃ f : ℝ → ℂ, Continuous f ∧ (∀ t, ‖f t‖ < r) ∧ (∀ t ∉ W, f t = 0) ∧
      ∀ t ∈ D, e (t,f t) ∉ B := by
  let R := Prod.snd ⁻¹' ball (0 : ℂ) r ∩ (e ⁻¹' B)ᶜ
  have ho : IsOpen R :=
    (isOpen_ball.preimage continuous_snd).inter (hb.preimage he).isOpen_compl
  have hp (t : ℝ) : IsPathConnected {z | (t,z) ∈ R} :=
    path_disk hr (K := {z | e (t,z) ∈ B})
      (hb.preimage (he.comp (continuous_const.prodMk continuous_id))) (ht t)
  obtain ⟨a,ha⟩ := hw.bddBelow
  obtain ⟨b,hb⟩ := hw.bddAbove
  have hab (t : ℝ) (h : t ∈ W) : t ∈ Icc a b := ⟨ha h,hb h⟩
  obtain ⟨f,hf,hf'⟩ := selection ho hp a b
  obtain ⟨u,hu₀,hu₁,hu⟩ := exists_continuous_zero_one_of_isClosed
    isOpen_interior.isClosed_compl hd.isClosed (disjoint_left.mpr fun _ h ht ↦ h (hs ht))
  have hz (t : ℝ) (h : t ∉ W) : u t = 0 :=
    hu₀ (show t ∈ (interior W)ᶜ from fun ht ↦ h (interior_subset ht))
  refine ⟨fun t ↦ u t • f t, u.continuous.smul hf, fun t ↦ ?_, fun t h ↦ ?_, fun t h ↦ ?_⟩
  · by_cases ht : t ∈ W
    · rw [norm_smul, Real.norm_of_nonneg (hu t).1]
      exact (mul_le_of_le_one_left (norm_nonneg _) (hu t).2).trans_lt
        (mem_ball_zero_iff.mp (hf' t (hab t ht)).1)
    · simpa only [hz t ht, zero_smul, norm_zero] using hr
  · simp only [hz t h, zero_smul]
  · simp only [show u t = 1 from hu₁ h, one_smul]
    exact (hf' t (hab t (interior_subset (hs h)))).2

assert_standard_axioms steer

end TopologyByExample.FixedPointIndex.ArcAvoidance
