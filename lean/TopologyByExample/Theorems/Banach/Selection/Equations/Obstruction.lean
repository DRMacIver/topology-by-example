/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Equations.Extension
public import TopologyByExample.Theorems.Banach.Selection.Equations.Sphere

/-!
# A compact obstruction to nonzero selections from linear kernels

Suppose a normed space has a sequence of odd-dimensional quotients
with decreasing kernels whose intersection is zero. Compactify the
spherical tests for these quotients by their relative coordinates.
Every continuous selection into the resulting kernels must vanish.
Indeed, a nonvanishing selection on a compact parameter space would
already stay nonzero after some fixed finite projection, contradicting
the corresponding spherical test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.Banach.EquationField

variable {E ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {P : ∀ n, E →L[ℝ] Block n}

/-- Pull back the spherical equations to the product of all spheres. -/
def equations (P : ∀ n, E →L[ℝ] Block n) (n : ℕ) (t : Tests) : StrongDual ℝ E :=
  sphericalEquation (P n) (t n)

/-- Compactness detects nonvanishing at a common finite stage. -/
theorem exists_uniform_quotient
    (hm : ∀ i j, i ≤ j → ∀ y, P j y = 0 → P i y = 0)
    (ht : ∀ y, (∀ i, P i y = 0) → y = 0)
    {X : Type*} [TopologicalSpace X] [CompactSpace X] {f : X → E}
    (hf : Continuous f) (hne : ∀ x, f x ≠ 0) :
    ∃ n, ∀ x, P n (f x) ≠ 0 := by
  let U (i : ℕ) := {x | P i (f x) ≠ 0}
  have ho (i) : IsOpen (U i) := isOpen_ne_fun ((P i).continuous.comp hf) continuous_const
  have hc : univ ⊆ ⋃ i, U i :=
    fun x _ ↦ mem_iUnion.mpr (not_forall.mp (mt (ht (f x)) (hne x)))
  have hd : Directed (· ⊆ ·) U := fun i j ↦
    ⟨max i j, fun x h ↦ mt (hm i _ (le_max_left _ _) (f x)) h,
      fun x h ↦ mt (hm j _ (le_max_right _ _) (f x)) h⟩
  obtain ⟨n, hn⟩ := isCompact_univ.elim_directed_cover U ho hc hd
  exact ⟨n, fun _ ↦ hn (mem_univ _)⟩

/-- Every continuous selection on the compactified parameter space
vanishes somewhere. -/
theorem exists_zero_of_selection (S : ι → E)
    (hs : ∀ n, Function.Surjective (P n))
    (hm : ∀ i j, i ≤ j → ∀ y, P j y = 0 → P i y = 0)
    (ht : ∀ y, (∀ i, P i y = 0) → y = 0)
    {f : Parameter Tests ι → E} (hf : Continuous f)
    (hmem : ∀ x, f x ∈ kernel (extension S (equations P)) x) :
    ∃ x, f x = 0 := by
  by_contra! hne
  obtain ⟨n, hn⟩ := exists_uniform_quotient hm ht hf hne
  obtain ⟨s, hc, he⟩ := exists_test_section n
  have heq (i) : Continuous (equations P i) :=
    (continuous_sphericalEquation (hs i)).comp (continuous_apply i)
  let u := liftLevel S (equations P) n ∘ s
  have hu : Continuous u := (continuous_liftLevel S heq n).comp hc
  obtain ⟨x, hx⟩ := exists_zero_projection (hs n) (hf.comp hu) fun x ↦ by
    have h := hmem (u x)
    change f (u x) ∈ kernel (extension S (equations P)) (liftLevel S (equations P) n (s x)) at h
    rw [kernel_liftLevel, mem_ofPred_eq, equations, he] at h
    exact h
  exact hn (u x) hx

/-- A lower hemicontinuous compact-domain family of single-equation
kernels without a nonvanishing continuous selection. The zero
equation is allowed. -/
theorem exists_kernel_obstruction {S : ι → E}
    (hS : ∀ f : WeakDual ℝ E, (∀ i, f (S i) = 0) → f = 0)
    (hs : ∀ n, Function.Surjective (P n))
    (hm : ∀ i j, i ≤ j → ∀ y, P j y = 0 → P i y = 0)
    (ht : ∀ y, (∀ i, P i y = 0) → y = 0) :
    ∃ F : Parameter Tests ι → Set E, LowerHemicontinuous F ∧
      (∀ x, ∃ L : StrongDual ℝ E, F x = {y | L y = 0}) ∧
      ∀ f : Parameter Tests ι → E, Continuous f → (∀ x, f x ∈ F x) → ∃ x, f x = 0 := by
  have heq (i) : Continuous (equations P i) :=
    (continuous_sphericalEquation (hs i)).comp (continuous_apply i)
  have hn (i t) : ‖equations P i t‖ = 1 := norm_sphericalEquation (hs i) _
  refine ⟨_, lowerHemicontinuous_extension hS heq hn, fun x ↦ ?_,
    fun _ ↦ exists_zero_of_selection S hs hm ht⟩
  obtain ⟨L, _, hL⟩ := hasUnitEquation_extension hS hn x
  exact ⟨L, hL⟩

end TopologyByExample.Banach.EquationField
