/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.BellamyPower.Rules
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# Finite prefixes admit countably many differentiable parametrizations

At the last free coordinate one can use a real angle as parameter.
All subsequent coordinates up to the given level are obtained by the
spiral rule away from zero. We require differentiability only at the
chosen parameter, since two different points can have different last
free coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.BellamyPower

/-- Complex coordinate functions of one real parameter. -/
abbrev Curve := ℕ → ℝ → ℂ

/-- A curve realizes the coordinates of a point differentiably through
a given finite level. -/
def Realizes (n : ℕ) (γ : Curve) (t : ℝ) (z : Tower) : Prop :=
  ∀ i ≤ n, γ i t = values z.val i ∧ DifferentiableAt ℝ (γ i) t

theorem Realizes.mono {m n : ℕ} {γ : Curve} {t : ℝ} {z : Tower}
    (h : Realizes n γ t z) (hm : m ≤ n) : Realizes m γ t z :=
  fun i hi ↦ h i (hi.trans hm)

private theorem diff_angle {g : ℝ → ℝ} {t : ℝ} (h : DifferentiableAt ℝ g t) :
    DifferentiableAt ℝ (fun s ↦ (Circle.exp (g s)).val) t :=
  ((Complex.ofRealCLM.differentiableAt.comp t h).mul (differentiableAt_const Complex.I)).cexp

private theorem diff_sq {g : ℝ → ℂ} {t : ℝ} (h : DifferentiableAt ℝ g t) :
    DifferentiableAt ℝ (fun s ↦ Complex.normSq (g s)) t := by
  have hre := Complex.reCLM.differentiableAt.comp t h
  have him := Complex.imCLM.differentiableAt.comp t h
  exact (hre.mul hre).add (him.mul him)

private def curveGap (n : ℕ) (γ : Curve) (t : ℝ) :=
  energy n (fun i ↦ γ i t) (target n)

private theorem diff_curveGap {γ : Curve} {t : ℝ} {z : Tower} {n : ℕ}
    (h : Realizes n γ t z) : DifferentiableAt ℝ (curveGap n γ) t := by
  let g (i : ℕ) (u : ℝ) := Complex.normSq (γ i u - (target n i).val)
  have hd : ∀ i ∈ Finset.range (n + 1), DifferentiableAt ℝ (g i) t := by
    intro i hi
    exact diff_sq ((h i (Nat.le_of_lt_succ (Finset.mem_range.mp hi))).2.sub
      (differentiableAt_const (target n i).val))
  have he : curveGap n γ = ∑ i ∈ Finset.range (n + 1), g i := by
    funext u
    simp only [curveGap, energy, Finset.sum_apply, g]
  rw [he]
  exact DifferentiableAt.sum hd

private def extend (n : ℕ) (γ : Curve) : Curve :=
  update γ (n + 1) (fun u ↦ (Circle.exp (curveGap n γ u)⁻¹).val)

private theorem realizes_extend {γ : Curve} {t : ℝ} {z : Tower} {n : ℕ}
    (h : Realizes n γ t z) (hn : gap n z.val ≠ 0) :
    Realizes (n + 1) (extend n γ) t z := by
  have he : curveGap n γ t = gap n z.val := energy_congr (fun i hi ↦ (h i hi).1) _
  intro i hi
  rcases hi.eq_or_lt with rfl | hi
  · rw [extend, update_self]
    exact ⟨by rw [values, z.property n hn, he], diff_angle ((diff_curveGap h).inv (he ▸ hn))⟩
  rw [extend, update_of_ne hi.ne]
  exact h _ (Nat.le_of_lt_succ hi)

private def free (n : ℕ) : Curve :=
  update (fun i _ ↦ values (target n) i) (n + 1) (fun s ↦ (Circle.exp s).val)

private theorem realizes_free {z : Tower} {n : ℕ} (hn : gap n z.val = 0) :
    ∃ t, Realizes (n + 1) (free n) t z := by
  obtain ⟨t, ht⟩ := Circle.exp_surjective (z.val (n + 1))
  refine ⟨t, fun i hi ↦ ?_⟩
  rcases hi.eq_or_lt with rfl | hi
  · rw [free, update_self]
    exact ⟨congrArg Subtype.val ht, diff_angle differentiableAt_id⟩
  rw [free, update_of_ne hi.ne]
  exact ⟨congrArg Subtype.val (gap_zero.mp hn i (Nat.le_of_lt_succ hi)).symm,
    differentiableAt_const _⟩

/-- All prefixes at level `n` are covered by countably many curves,
differentiable at the parameter witnessing each point. -/
theorem exists_curves (n : ℕ) : ∃ Γ : ℕ → Curve, ∀ z : Tower, ∃ j t, Realizes n (Γ j) t z := by
  induction n with
  | zero =>
    refine ⟨fun _ _ u ↦ (Circle.exp u).val, fun z ↦ ?_⟩
    obtain ⟨t, ht⟩ := Circle.exp_surjective (z.val 0)
    refine ⟨0, t, fun i hi ↦ ?_⟩
    obtain rfl := Nat.eq_zero_of_le_zero hi
    exact ⟨congrArg Subtype.val ht, diff_angle differentiableAt_id⟩
  | succ n ih =>
    obtain ⟨Γ, hΓ⟩ := ih
    refine ⟨fun j ↦ Nat.casesOn (motive := fun _ ↦ Curve) j (free n) (fun j ↦ extend n (Γ j)),
      fun z ↦ ?_⟩
    by_cases hn : gap n z.val = 0
    · exact ⟨0, realizes_free hn⟩
    obtain ⟨j, t, h⟩ := hΓ z
    exact ⟨j + 1, t, realizes_extend h hn⟩

end TopologyByExample.BellamyPower
