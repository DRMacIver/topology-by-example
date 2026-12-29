/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitTime.Cutoff
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Finite weighted sums along an orbit

Add a term at each visited point and multiply by the weight there.
A zero cuts off all following terms, so a uniform bound for reaching
a zero gives an exact recurrence for a continuous finite sum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.FixedPointIndex.OrbitTime

variable {X : Type*} [TopologicalSpace X] {b h : X → ℝ} {n : ℕ} {f : X ≃ₜ X}

theorem Breaks.symm (hb : Breaks f b n) : Breaks f.symm b n := by
  intro x
  obtain ⟨i, hi, hz⟩ := hb ((f⁻¹ ^ n) x)
  refine ⟨n - i, Nat.sub_le .., ?_⟩
  have hp : f ^ i * (f⁻¹ ^ n) = f⁻¹ ^ (n - i) := by
    conv => lhs; rhs; rw [← Nat.add_sub_of_le hi, pow_add]
    rw [← mul_assoc, inv_pow, mul_inv_cancel, one_mul]
  rw [← Homeomorph.mul_apply, hp] at hz
  exact hz

/-- A sum of values of `h` weighted by products of the successive
values of `b`, including the weight at the point being counted. -/
def along (f : X ≃ₜ X) (b h : X → ℝ) : ℕ → X → ℝ
  | 0 => fun _ ↦ 0
  | m + 1 => fun x ↦ b x * (h x + along f b h m (f x))

theorem continuous_along (f : X ≃ₜ X) (hb : Continuous b) (hh : Continuous h) (n : ℕ) :
    Continuous (along f b h n) := by
  induction n with
  | zero => exact continuous_const
  | succ n ih => exact hb.mul (hh.add (ih.comp f.continuous))

private theorem along_stops {x : X} (hz : ∃ i ≤ n, b ((f ^ i) x) = 0) :
    along f b h (n + 1) x = along f b h n x := by
  induction n generalizing x with
  | zero =>
    obtain ⟨i, hi, hz⟩ := hz
    have : b x = 0 := by simpa [Nat.eq_zero_of_le_zero hi] using hz
    simp [along, this]
  | succ n ih =>
    obtain ⟨i, hi, hz⟩ := hz
    cases i with
    | zero =>
      have : b x = 0 := by simpa using hz
      simp [along, this]
    | succ i =>
      rw [pow_succ, Homeomorph.mul_apply] at hz
      have he := ih (x := f x) ⟨i, Nat.le_of_succ_le_succ hi, hz⟩
      exact congrArg (fun z ↦ b x * (h x + z)) he

theorem Breaks.sum (hb : Breaks f b n) (h : X → ℝ) (x : X) :
    along f b h n x = b x * (h x + along f b h n (f x)) :=
  (along_stops (h := h) (hb x)).symm

assert_standard_axioms Breaks.sum

end TopologyByExample.FixedPointIndex.OrbitTime
