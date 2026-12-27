/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.HahnBanach
public import Mathlib.Analysis.Normed.Operator.Bilinear

/-!
# Finite biorthogonal systems

The residual projection of a finite biorthogonal system allows us to
adjoin a vector to its linear span and to add a prescribed functional
to the span of its coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Banach

universe u

/-- A Markushevich basis is a fundamental total biorthogonal system. -/
def HasMarkushevichBasis (E : Type u) [NormedAddCommGroup E] [NormedSpace ℝ E] : Prop :=
  ∃ (ι : Type u) (x : ι → E) (f : ι → StrongDual ℝ E),
    (∀ i, f i (x i) = 1) ∧ (∀ i j, i ≠ j → f i (x j) = 0) ∧
    Dense (Submodule.span ℝ (range x) : Set E) ∧ ∀ y : E, (∀ i, f i y = 0) → y = 0

variable {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A finite collection of biorthogonal pairs. -/
structure IsBiorthogonal (A : Finset (E × StrongDual ℝ E)) : Prop where
  /-- Each functional takes the value one on its partner. -/
  diag : ∀ a ∈ A, a.2 a.1 = 1
  /-- It annihilates the other vectors. -/
  off : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → a.2 b.1 = 0

namespace IsBiorthogonal

variable {A : Finset (E × StrongDual ℝ E)}

/-- A new orthogonal pair can be adjoined after normalization. -/
theorem insert [DecidableEq (E × StrongDual ℝ E)] (h : IsBiorthogonal A)
    {x : E} {f : StrongDual ℝ E}
    (hx : ∀ a ∈ A, a.2 x = 0) (hf : ∀ a ∈ A, f a.1 = 0) (hne : f x ≠ 0) :
    IsBiorthogonal (Insert.insert (x, (f x)⁻¹ • f) A) where
  diag a ha := by
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact inv_mul_cancel₀ hne
    · exact h.diag _ ha
  off a ha b hb hab := by
    rcases Finset.mem_insert.mp ha with rfl | ha <;>
      rcases Finset.mem_insert.mp hb with rfl | hb
    · exact (hab rfl).elim
    · change (f x)⁻¹ * f b.1 = 0
      rw [hf _ hb, mul_zero]
    · exact hx _ ha
    · exact h.off _ ha _ hb hab

/-- The identity minus the finite sum of rank-one coordinate projections. -/
noncomputable def residual (A : Finset (E × StrongDual ℝ E)) : E →L[ℝ] E :=
  ContinuousLinearMap.id ℝ E - ∑ a ∈ A, a.2.smulRight a.1

/-- Evaluation of the residual projection. -/
theorem residual_apply (A : Finset (E × StrongDual ℝ E)) (x : E) :
    residual A x = x - ∑ a ∈ A, a.2 x • a.1 := by
  simp [residual]

/-- The residual of any vector is killed by all old coordinates. -/
theorem apply_residual (h : IsBiorthogonal A) (x : E) (a) (ha : a ∈ A) :
    a.2 (residual A x) = 0 := by
  rw [residual_apply, map_sub, map_sum, Finset.sum_eq_single_of_mem _ ha]
  · rw [map_smul, h.diag _ ha, smul_eq_mul, mul_one, sub_self]
  · intro b hb hba
    rw [map_smul, h.off _ ha _ hb (Ne.symm hba), smul_zero]

/-- All old vectors have zero residual. -/
theorem residual_eq_zero (h : IsBiorthogonal A) (a) (ha : a ∈ A) :
    residual A a.1 = 0 := by
  rw [residual_apply, Finset.sum_eq_single_of_mem _ ha]
  · rw [h.diag _ ha, one_smul, sub_self]
  · intro b hb hba
    rw [h.off _ hb _ ha hba, zero_smul]

/-- The residual fixes the common kernel of all the functionals. -/
theorem residual_eq_self {x : E} (hx : ∀ a ∈ A, a.2 x = 0) :
    residual A x = x := by
  rw [residual_apply, Finset.sum_eq_zero fun a ha ↦ by rw [hx _ ha, zero_smul], sub_zero]

/-- The discarded part of each vector belongs to the span of the old vectors. -/
theorem sub_residual_mem_span (A : Finset (E × StrongDual ℝ E)) (x : E) :
    x - residual A x ∈ Submodule.span ℝ (Prod.fst '' (A : Set (E × StrongDual ℝ E))) := by
  rw [residual_apply, sub_sub_cancel]
  exact Submodule.sum_mem _ fun a ha ↦ Submodule.smul_mem _ _
    (Submodule.subset_span (mem_image_of_mem _ ha))

/-- Extending the system so its vectors span a given vector. -/
theorem exists_extension_vector (h : IsBiorthogonal A) (x : E) :
    ∃ B : Finset (E × StrongDual ℝ E), IsBiorthogonal B ∧ A ⊆ B ∧
      x ∈ Submodule.span ℝ (Prod.fst '' (B : Set (E × StrongDual ℝ E))) := by
  classical
  have hx := sub_residual_mem_span A x
  by_cases hz : residual A x = 0
  · exact ⟨A, h, Finset.Subset.refl _, by simpa [hz] using hx⟩
  obtain ⟨f, _, hf⟩ := exists_dual_vector'' ℝ (residual A x)
  let g := f.comp (residual A)
  have he : g (residual A x) ≠ 0 := by
    rw [show g = _ from rfl, ContinuousLinearMap.comp_apply,
      residual_eq_self (h.apply_residual x), hf]
    exact norm_ne_zero_iff.mpr hz
  have hb := h.insert (h.apply_residual x) (f := g)
    (fun a ha ↦ by simp [g, h.residual_eq_zero _ ha]) he
  let B := Insert.insert (residual A x, (g (residual A x))⁻¹ • g) A
  refine ⟨B, hb, Finset.subset_insert _ _, ?_⟩
  suffices x - residual A x + residual A x ∈
      Submodule.span ℝ (Prod.fst '' (B : Set (E × StrongDual ℝ E))) by simpa using this
  have hAB : A ⊆ B := Finset.subset_insert _ _
  refine Submodule.add_mem _ (Submodule.span_mono (image_mono (Finset.coe_subset.mpr hAB))
    hx) (Submodule.subset_span ?_)
  exact ⟨_, Finset.mem_insert_self _ _, rfl⟩

/-- Extending the system so its functionals detect a given coordinate. -/
theorem exists_extension_functional (h : IsBiorthogonal A) (f : StrongDual ℝ E) :
    ∃ B : Finset (E × StrongDual ℝ E), IsBiorthogonal B ∧ A ⊆ B ∧
      ∀ y : E, (∀ a ∈ B, a.2 y = 0) → f y = 0 := by
  let g := f.comp (residual A)
  classical
  by_cases hg : ∀ x, g x = 0
  · refine ⟨A, h, Finset.Subset.refl _, fun y hy ↦ ?_⟩
    simpa [g, residual_eq_self hy] using hg y
  obtain ⟨x, hx⟩ := not_forall.mp hg
  have he : g (residual A x) ≠ 0 := by
    change f (residual A (residual A x)) ≠ 0
    rw [residual_eq_self (h.apply_residual x)]
    exact hx
  have hb := h.insert (h.apply_residual x) (f := g)
    (fun a ha ↦ by simp [g, h.residual_eq_zero _ ha]) he
  refine ⟨_, hb, Finset.subset_insert _ _, fun y hy ↦ ?_⟩
  have hy' : ∀ a ∈ A, a.2 y = 0 := fun a ha ↦ hy a (Finset.mem_insert_of_mem ha)
  have he' : (g (residual A x))⁻¹ * g y = 0 := hy _ (Finset.mem_insert_self _ _)
  simpa [g, residual_eq_self hy'] using (mul_eq_zero.mp he').resolve_left (inv_ne_zero he)

end IsBiorthogonal

end TopologyByExample.Banach
