/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.CompactMin
public import TopologyByExample.Theorems.Banach.Frechet.Control
public import Mathlib.Topology.UnitInterval

/-!
# Safe displacement along a direction

For a prescribed neighbourhood of the diagonal choose a continuous
positive bound on the scalar movement along any direction. At zero
direction allow more than a unit step. No norm is needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach.Shrinking

open scoped NNReal unitInterval

universe u v w z

variable {X : Type*} [MetricSpace X] [AddCommGroup X] [Module ℝ X]
  [IsTopologicalAddGroup X] [ContinuousSMul ℝ X]

/-- There is a continuous safety margin for a displacement in direction d.
Each step of size at most one that respects the margin lies in U. -/
theorem exists_step_size {U : Set (X × X)} (ho : IsOpen U) (hd : ∀ x, (x, x) ∈ U) :
    ∃ m : X × X → ℝ, Continuous m ∧ (∀ p, 0 < m p) ∧ (∀ x, 1 < m (x, 0)) ∧
      ∀ x d (s : I), (s : ℝ) ≤ m (x, d) → (x, x + (s : ℝ) • d) ∈ U := by
  obtain ⟨r, hr, hn, he⟩ := Frechet.exists_positive_test ho
  have hp (x : X) := (he _).mpr (hd x)
  let f (p : (X × X) × I) : ℝ :=
    (p.2 : ℝ) / 2 + 2 * r (p.1.1, p.1.1 + (p.2 : ℝ) • p.1.2) / r (p.1.1, p.1.1)
  have hf : Continuous f := by
    unfold f
    refine Continuous.add (by fun_prop) (Continuous.div (by fun_prop) (by fun_prop) ?_)
    exact fun _ ↦ (hp _).ne'
  obtain ⟨m, hm, h⟩ := exists_continuous_min hf
  have hpos (p) : 0 < m p := by
    obtain ⟨s, hs⟩ := (h p).1
    rw [hs]
    have h0 : 0 ≤ 2 * r (p.1, p.1 + (s : ℝ) • p.2) / r (p.1, p.1) :=
      div_nonneg (mul_nonneg (by norm_num) (hn _)) (hn _)
    rcases s.property.1.eq_or_lt with heq | ht
    · simp only [f, ← heq, zero_smul, add_zero, zero_div, zero_add]
      exact div_pos (mul_pos (by norm_num) (hp _)) (hp _)
    exact add_pos_of_pos_of_nonneg (half_pos ht) h0
  refine ⟨m, hm, hpos, fun x ↦ ?_, fun x d s hs ↦ ?_⟩
  · obtain ⟨s, hs⟩ := (h (x, 0)).1
    rw [hs]
    simp only [f, smul_zero, add_zero, mul_div_cancel_right₀ _ (hp x).ne']
    linarith [s.property.1]
  by_contra hbad
  have hz := le_antisymm (not_lt.mp ((he _).not.mpr hbad)) (hn _)
  have hb := (h (x, d)).2 s
  simp only [f, hz, mul_zero, zero_div, add_zero] at hb
  linarith [hpos (x, d)]

end TopologyByExample.Banach.Shrinking
