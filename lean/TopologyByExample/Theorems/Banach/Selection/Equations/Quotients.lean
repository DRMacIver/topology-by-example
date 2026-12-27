/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Equations.Obstruction
public import TopologyByExample.Theorems.Banach.Reflexivity.MarkushevichSeparable
public import Mathlib.Basic.Denumerable

/-!
# Odd-dimensional quotients of a separable normed space

A Markushevich basis of an infinite-dimensional separable space
is countably infinite. Its successive odd initial segments give
surjective Euclidean quotient maps separating the points. This
applies the spherical obstruction on the same compact parameter
space to every such normed space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Every biorthogonal family in a separable space is countable. -/
theorem countable_of_biorthogonal [SeparableSpace E] {ι : Type*}
    {x : ι → E} {f : ι → StrongDual ℝ E}
    (hd : ∀ i, f i (x i) = 1) (ho : ∀ i j, i ≠ j → f i (x j) = 0) :
    Countable ι := by
  obtain ⟨B, hb⟩ := exists_seq_basis E
  have h (i) : ∃ n, x i ∈ B n ∧ B n ⊆ {y | f i y ≠ 0} := by
    obtain ⟨_, ⟨n, rfl⟩, hi, hs⟩ := hb.exists_subset_of_mem_open
      (show f i (x i) ≠ 0 by rw [hd]; exact one_ne_zero)
      (isOpen_ne_fun (f i).continuous continuous_const)
    exact ⟨n, hi, hs⟩
  choose n hn hs using h
  apply Function.Injective.countable (f := n)
  intro i j hij
  by_contra hne
  exact hs i (hij.symm ▸ hn j) (ho i j hne)

/-- A sequential form of the Markushevich basis theorem. -/
theorem exists_markushevich_sequence [SeparableSpace E] (hi : ¬ FiniteDimensional ℝ E) :
    ∃ (x : ℕ → E) (f : ℕ → StrongDual ℝ E),
      (∀ i, f i (x i) = 1) ∧ (∀ i j, i ≠ j → f i (x j) = 0) ∧
      Dense (Submodule.span ℝ (range x) : Set E) ∧
      ∀ y : E, (∀ i, f i y = 0) → y = 0 := by
  obtain ⟨ι, x, f, hd, ho, hden, ht⟩ := hasMarkushevichBasis_of_separable E
  have : Countable ι := countable_of_biorthogonal hd ho
  have : Infinite ι := by
    refine not_finite_iff_infinite.mp fun h ↦ ?_
    let T : E →ₗ[ℝ] (ι → ℝ) := LinearMap.pi fun i ↦ (f i).toLinearMap
    have hinj : Function.Injective T := by
      intro y z hyz
      exact sub_eq_zero.mp (ht _ fun i ↦ by rw [map_sub]; exact sub_eq_zero.mpr (congrFun hyz i))
    exact hi (FiniteDimensional.of_injective T hinj)
  obtain ⟨e⟩ : Nonempty (ℕ ≃ ι) := nonempty_equiv_of_countable
  refine ⟨x ∘ e, f ∘ e, fun _ ↦ hd _, fun i j hij ↦ ho _ _ (fun h ↦ hij (e.injective h)),
    ?_, fun y hy ↦ ht _ (e.surjective.forall.mpr hy)⟩
  rwa [e.surjective.range_comp]

namespace EquationField

/-- Use the first 2n+1 functionals as Euclidean coordinates. -/
def quotientMap (f : ℕ → StrongDual ℝ E) (n : ℕ) : E →L[ℝ] Block n :=
  (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin (2 * n + 1) ↦ ℝ)).symm.toContinuousLinearMap.comp
    (ContinuousLinearMap.pi fun i ↦ f i.val)

/-- Evaluation at a single coordinate. -/
theorem quotientMap_apply (f : ℕ → StrongDual ℝ E) (n) (y : E) (i : Fin (2 * n + 1)) :
    quotientMap f n y i = f i.val y := rfl

variable {x : ℕ → E} {f : ℕ → StrongDual ℝ E}

/-- The quotient maps of a biorthogonal sequence are onto. -/
theorem quotientMap_surjective (hd : ∀ i, f i (x i) = 1)
    (ho : ∀ i j, i ≠ j → f i (x j) = 0) (n) :
    Function.Surjective (quotientMap f n) := by
  intro v
  refine ⟨∑ i : Fin (2 * n + 1), v i • x i.val, ?_⟩
  apply PiLp.ext
  intro i
  rw [quotientMap_apply, map_sum, Finset.sum_eq_single_of_mem i (Finset.mem_univ i)]
  · rw [map_smul, hd, smul_eq_mul, mul_one]
  · intro j _ hj
    rw [map_smul, ho _ _ (fun h ↦ hj (Fin.ext h.symm)), smul_zero]

/-- The kernels of the quotient maps decrease. -/
theorem quotientMap_antitone (f : ℕ → StrongDual ℝ E)
    (i j : ℕ) (h : i ≤ j) (y : E) (hy : quotientMap f j y = 0) :
    quotientMap f i y = 0 := by
  apply PiLp.ext
  intro k
  let l : Fin (2 * j + 1) := ⟨k.val, by omega⟩
  exact congrArg (fun v : Block j ↦ v l) hy

/-- The common kernel is zero if the sequence of functionals is total. -/
theorem quotientMap_total (ht : ∀ y, (∀ i, f i y = 0) → y = 0)
    (y : E) (hy : ∀ i, quotientMap f i y = 0) : y = 0 := by
  apply ht
  intro i
  exact congrArg (fun v : Block i ↦ v ⟨i, by omega⟩) (hy i)

end EquationField

open EquationField

/-- The common compact domain of these kernel fields is metrizable. -/
theorem kernel_obstruction_metrizable : MetrizableSpace (Parameter Tests ℕ) := by
  have hi : Function.Injective cutoff := by
    intro x y h
    cases x with
    | infty =>
      cases y with
      | infty => rfl
      | coe n => exact ((cutoff_pos n).ne h).elim
    | coe n =>
      cases y with
      | infty => exact ((cutoff_pos n).ne' h).elim
      | coe m =>
        change 1 / ((n : ℝ) + 1) = 1 / ((m : ℝ) + 1) at h
        simpa using h
  have : MetrizableSpace (OnePoint ℕ) := (cutoff.continuous.isClosedEmbedding hi).metrizableSpace
  infer_instance

/-- A fixed compact metrizable domain carries, for every separable
infinite-dimensional real normed target, a lower hemicontinuous field
of kernels of single linear equations with no nowhere-zero selection. -/
theorem exists_kernel_obstruction_separable [SeparableSpace E] (hi : ¬ FiniteDimensional ℝ E) :
    ∃ F : Parameter Tests ℕ → Set E, LowerHemicontinuous F ∧
      (∀ x, ∃ L : StrongDual ℝ E, F x = {y | L y = 0}) ∧
      ∀ f : Parameter Tests ℕ → E, Continuous f → (∀ x, f x ∈ F x) → ∃ x, f x = 0 := by
  obtain ⟨x, f, hd, ho, _, ht⟩ := exists_markushevich_sequence hi
  obtain ⟨S, hs⟩ := exists_dense_seq E
  have hS (L : WeakDual ℝ E) (h : ∀ i, L (S i) = 0) : L = 0 := by
    apply WeakDual.toStrongDual.injective
    rw [map_zero]
    exact ContinuousLinearMap.ext fun y ↦ congrFun
      (hs.equalizer L.toStrongDual.continuous continuous_const (funext h)) y
  exact exists_kernel_obstruction hS (quotientMap_surjective hd ho)
    (quotientMap_antitone f) (quotientMap_total ht)

end TopologyByExample.Banach
