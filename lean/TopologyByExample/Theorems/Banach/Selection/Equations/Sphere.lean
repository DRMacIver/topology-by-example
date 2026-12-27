/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.HairyBall.Main
public import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# Spherical tests for continuous selections of kernels

An odd-dimensional quotient gives a family of normalized linear
equations parameterized by its unit sphere. A continuous solution
must be sent to zero by the quotient map somewhere on that sphere.
The obstruction is the hairy-ball theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric

namespace TopologyByExample.Banach.EquationField

/-- The Euclidean target of the nth odd-dimensional quotient. -/
abbrev Block (n : ℕ) := EuclideanSpace ℝ (Fin (2 * n + 1))

/-- The unit sphere for the nth test. -/
abbrev TestSphere (n : ℕ) := sphere (0 : Block n) 1

/-- Simultaneous choices on all the finite-dimensional spheres. -/
abbrev Tests := ∀ n : ℕ, ↥(TestSphere n)

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {n : ℕ} {P : E →L[ℝ] Block n}

/-- The normalized linear equation associated with a normal on a
quotient sphere. -/
def sphericalEquation (P : E →L[ℝ] Block n) (x : TestSphere n) : StrongDual ℝ E :=
  NormedSpace.normalize ((innerSL ℝ x.val).comp P)

private theorem raw_ne_zero (hs : Function.Surjective P) (x : TestSphere n) :
    (innerSL ℝ x.val).comp P ≠ 0 := by
  obtain ⟨y, hy⟩ := hs x.val
  intro he
  have h := congrArg (fun L : E →L[ℝ] ℝ ↦ L y) he
  change inner ℝ x.val (P y) = 0 at h
  rw [hy, real_inner_self_eq_norm_sq, norm_eq_of_mem_sphere x, one_pow] at h
  exact one_ne_zero h

/-- Normalization gives norm one on each sphere of normals. -/
theorem norm_sphericalEquation (hs : Function.Surjective P) (x : TestSphere n) :
    ‖sphericalEquation P x‖ = 1 :=
  NormedSpace.norm_normalize_eq_one_iff.mpr (raw_ne_zero hs x)

/-- Dependence on the normal is continuous in operator norm. -/
theorem continuous_sphericalEquation (hs : Function.Surjective P) :
    Continuous (sphericalEquation P) := by
  have h : Continuous (fun x : TestSphere n ↦ (innerSL ℝ x.val).comp P) :=
    ((innerSL ℝ).continuous.comp continuous_subtypeVal).clm_comp_const P
  exact (h.norm.inv₀ fun x ↦ norm_ne_zero_iff.mpr (raw_ne_zero hs x)).smul h

/-- Every continuous solution to the equations on a sphere has a
point whose projection onto the corresponding block is zero. -/
theorem exists_zero_projection (hs : Function.Surjective P) {f : TestSphere n → E}
    (hf : Continuous f) (h : ∀ x, sphericalEquation P x (f x) = 0) :
    ∃ x, P (f x) = 0 := by
  have hd : Odd (Module.finrank ℝ (Block n)) := by
    rw [finrank_euclideanSpace_fin]
    exact ⟨n, rfl⟩
  refine hairy_ball hd _ (P.continuous.comp hf) fun x ↦ ?_
  have hx := h x
  change ‖(innerSL ℝ x.val).comp P‖⁻¹ * inner ℝ x.val (P (f x)) = 0 at hx
  rw [real_inner_comm]
  exact (mul_eq_zero.mp hx).resolve_left (inv_ne_zero (norm_ne_zero_iff.mpr (raw_ne_zero hs x)))

/-- Hold all but one coordinate fixed in the product of spheres. -/
theorem exists_test_section (n : ℕ) :
    ∃ s : TestSphere n → Tests, Continuous s ∧ ∀ x, s x n = x := by
  have hn (i) : (TestSphere i).Nonempty := NormedSpace.sphere_nonempty.mpr zero_le_one
  let a (i) : TestSphere i := ⟨(hn i).choose, (hn i).choose_spec⟩
  exact ⟨Function.update a n, continuous_const.update n continuous_id, fun _ ↦
    Function.update_self _ _ _⟩

end TopologyByExample.Banach.EquationField
