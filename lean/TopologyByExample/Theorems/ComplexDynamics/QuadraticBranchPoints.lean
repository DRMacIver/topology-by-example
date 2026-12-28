/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticLifts
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticSlopes
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements

/-!
# Lifting through the critical value of a quadratic

When the critical point never returns to itself, no iterate can have
more than one critical step along a single orbit. Precomposing with a
single squaring therefore suffices to lift through a postcritical value.
The domain need only avoid the remaining postcritical values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function TauCeti

namespace TopologyByExample

variable {c a : ℂ} {U : Set ℂ}

/-- One step in the lifting argument. A double zero at the origin is
removed by taking the square root of a nonvanishing factor. -/
theorem exists_sqrt_quadratic_lift (ho : IsOpen U) (hs : IsSimplyConnected U)
    (hc : ∀ n : ℕ, (quadraticMap c)^[n] c ≠ 0)
    (ha : ∀ z ∈ U, ∀ n : ℕ, quadraticMap a z = (quadraticMap c)^[n] c → z = 0)
    {n : ℕ} {g : ℂ → ℂ} (hg : DifferentiableOn ℂ g U)
    (he : ∀ z ∈ U, (quadraticMap c)^[n] (g z) = quadraticMap a z) :
    ∃ h : ℂ → ℂ, DifferentiableOn ℂ h U ∧ ∀ z ∈ U, h z ^ 2 = g z - c := by
  by_cases hz : 0 ∈ (fun z ↦ g z - c) '' U
  · obtain ⟨x, hx, hx'⟩ := hz
    have hxc : g x = c := sub_eq_zero.mp hx'
    have hm : quadraticMap a x = (quadraticMap c)^[n] c := by rw [← he x hx, hxc]
    obtain rfl := ha x hx n hm
    obtain ⟨D, hd, hn, hD⟩ := exists_difference_factor_of_regular (n := n)
      (fun j _ ↦ hc j)
    have hneq (z) (h : z ∈ U) : D (g z) ≠ 0 := by
      intro hz
      have hh := hD (g z)
      rw [he z h, hz, mul_zero] at hh
      have h0 := ha z h n (sub_eq_zero.mp hh)
      rw [h0, hxc] at hz
      exact hn hz
    obtain ⟨k, hk, hs'⟩ := (hs.hasHolomorphicSquareRoots ho).exists_differentiableOn_sq_eq
      (hd.comp_differentiableOn hg) (by
        rintro ⟨z, h, h0⟩
        exact hneq z h h0)
    refine ⟨fun z ↦ z / k z, differentiableOn_id.div hk ?_, fun z h ↦ ?_⟩
    · intro z h h0
      exact hneq z h (by simpa [h0] using (hs' h).symm)
    · have hh := hD (g z)
      rw [he z h, ← hm] at hh
      rw [div_pow, show k z ^ 2 = D (g z) from hs' h]
      apply (div_eq_iff (hneq z h)).mpr
      rw [← hh]
      simp [quadraticMap, MLC.f]
  · exact (hs.hasHolomorphicSquareRoots ho).exists_differentiableOn_sq_eq (hg.sub_const _) hz

/-- Lift a quadratic parametrisation under an arbitrary iterate with a
prescribed value on any one sheet. -/
theorem exists_quadratic_lift (ho : IsOpen U) (hs : IsSimplyConnected U)
    (hc : ∀ n : ℕ, (quadraticMap c)^[n] c ≠ 0)
    (ha : ∀ z ∈ U, ∀ n : ℕ, quadraticMap a z = (quadraticMap c)^[n] c → z = 0)
    {w : ℂ} (hw : w ∈ U) (n : ℕ) {x : ℂ} (hx : (quadraticMap c)^[n] x = quadraticMap a w) :
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g U ∧ g w = x ∧
      ∀ z ∈ U, (quadraticMap c)^[n] (g z) = quadraticMap a z := by
  induction n generalizing x with
  | zero => exact ⟨_, (differentiable_quadraticMap a).differentiableOn, hx.symm, fun _ _ ↦ rfl⟩
  | succ n ih =>
    rw [iterate_succ_apply] at hx
    obtain ⟨g, hg, hw', he⟩ := ih hx
    obtain ⟨h, hh, he'⟩ := exists_sqrt_quadratic_lift ho hs hc ha hg he
    obtain ⟨f, hf, hfw, hf'⟩ := exists_quadratic_lift_of_sqrt hw hw' hh he'
    refine ⟨f, hf, hfw, fun z hz ↦ ?_⟩
    rw [iterate_succ_apply, hf' z hz, he z hz]

end TopologyByExample
