/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.PsiDerived

/-!
# Classifying homeomorphisms of Ψ-spaces

For families of infinite sets a homeomorphism is a permutation of the
natural points and a bijection of the branches carrying each branch
to the corresponding one up to finite error. This criterion already
applies before imposing almost disjointness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set

namespace TopologyByExample.PsiSpace

variable {A B : Set (Set ℕ)}

/-- All but finitely many members of each branch are sent to the designated branch. -/
def RespectsBranches (σ : ℕ → ℕ) (τ : A → B) : Prop :=
  ∀ a : A, (a.val \ σ ⁻¹' (τ a).val).Finite

/-- Agreement of two families under a permutation, modulo finite changes on each branch. -/
def PermutationEquivalent (A B : Set (Set ℕ)) : Prop :=
  ∃ (σ : Equiv.Perm ℕ) (τ : A ≃ B), RespectsBranches σ τ ∧ RespectsBranches σ.symm τ.symm

/-- Send natural points by σ and branch points by τ. -/
def branchMap (σ : ℕ → ℕ) (τ : A → B) : PsiSpace A → PsiSpace B
  | nat n => nat (σ n)
  | point a => point (τ a)

/-- A map injective on the natural points is continuous exactly when it carries
each branch to its designated branch up to finitely many exceptions. -/
theorem continuous_branchMap_iff {σ : ℕ → ℕ} (hσ : Injective σ) (τ : A → B) :
    Continuous (branchMap σ τ) ↔ RespectsBranches σ τ := by
  constructor
  · intro h a
    have ho := (isOpen_basic (τ a) ∅).preimage h
    apply (isOpen_iff.mp ho a (mem_basic (τ a) ∅)).subset
    exact fun n hn ↦ ⟨hn.1, fun he ↦ hn.2 (inl_mem_basic_iff.mp he).1⟩
  intro h
  refine continuous_def.mpr fun U hU ↦ isOpen_iff.mpr fun a ha ↦ ?_
  have hf := (isOpen_iff.mp hU (τ a) ha).preimage hσ.injOn
  apply ((h a).union hf).subset
  intro n hn
  by_cases he : σ n ∈ (τ a).val
  · exact Or.inr ⟨he, hn.2⟩
  exact Or.inl ⟨hn.1, he⟩

/-- The homeomorphism induced by a permutation respecting branches in both directions. -/
def homeomorphOfPermutation (σ : Equiv.Perm ℕ) (τ : A ≃ B)
    (h : RespectsBranches σ τ) (h' : RespectsBranches σ.symm τ.symm) :
    PsiSpace A ≃ₜ PsiSpace B where
  toFun := branchMap σ τ
  invFun := branchMap σ.symm τ.symm
  left_inv x := by cases x <;> simp [branchMap]
  right_inv x := by cases x <;> simp [branchMap]
  continuous_toFun := (continuous_branchMap_iff σ.injective τ).mpr h
  continuous_invFun := (continuous_branchMap_iff σ.symm.injective τ.symm).mpr h'

variable (ha : ∀ a ∈ A, a.Infinite) (hb : ∀ b ∈ B, b.Infinite)

include ha hb

/-- A homeomorphism preserves the distinction between branch and natural points. -/
theorem exists_point_image (e : PsiSpace A ≃ₜ PsiSpace B) (a : A) :
    ∃ b : B, e (point a) = point b := by
  have h := mapsTo_cbDerivedSetIter e.continuous e.injective (mapsTo_univ e univ) 1
  rw [first_derived ha, first_derived hb] at h
  obtain ⟨b, he⟩ := h (show point a ∈ addedPoints from mem_range_self a)
  exact ⟨b, he.symm⟩

/-- A homeomorphism sends natural points to natural points. -/
theorem exists_nat_image (e : PsiSpace A ≃ₜ PsiSpace B) (n : ℕ) :
    ∃ m : ℕ, e (nat n) = nat m := by
  cases he : e (nat n) with
  | nat m => exact ⟨m, rfl⟩
  | point b =>
    obtain ⟨a, ha'⟩ := exists_point_image hb ha e.symm b
    rw [← he, e.symm_apply_apply] at ha'
    cases ha'

/-- Extract a permutation and a bijection of the branches from any homeomorphism. -/
theorem exists_permutation_of_homeomorph (e : PsiSpace A ≃ₜ PsiSpace B) :
    ∃ (σ : Equiv.Perm ℕ) (τ : A ≃ B), (∀ n, e (nat n) = nat (σ n)) ∧
      (∀ a, e (point a) = point (τ a)) ∧ RespectsBranches σ τ ∧
        RespectsBranches σ.symm τ.symm := by
  choose f hf using exists_nat_image ha hb e
  choose g hg using exists_nat_image hb ha e.symm
  choose u hu using exists_point_image ha hb e
  choose v hv using exists_point_image hb ha e.symm
  let σ : Equiv.Perm ℕ := ⟨f, g, fun n ↦ nat.inj (by rw [← hg, ← hf, e.symm_apply_apply]),
    fun n ↦ nat.inj (by rw [← hf, ← hg, e.apply_symm_apply])⟩
  let τ : A ≃ B := ⟨u, v, fun a ↦ point.inj (by rw [← hv, ← hu, e.symm_apply_apply]),
    fun b ↦ point.inj (by rw [← hu, ← hv, e.apply_symm_apply])⟩
  refine ⟨σ, τ, hf, hu, (continuous_branchMap_iff σ.injective τ).mp ?_,
    (continuous_branchMap_iff σ.symm.injective τ.symm).mp ?_⟩
  · have he : branchMap σ τ = e := by
      funext x
      cases x with
      | nat n => exact (hf n).symm
      | point a => exact (hu a).symm
    rw [he]
    exact e.continuous
  · have he : branchMap σ.symm τ.symm = e.symm := by
      funext x
      cases x with
      | nat n => exact (hg n).symm
      | point b => exact (hv b).symm
    rw [he]
    exact e.symm.continuous

/-- The homeomorphism classification in terms of the two families alone. -/
theorem nonempty_homeomorph_iff_permutation :
    Nonempty (PsiSpace A ≃ₜ PsiSpace B) ↔ PermutationEquivalent A B := by
  constructor
  · rintro ⟨e⟩
    obtain ⟨σ, τ, -, -, h, h'⟩ := exists_permutation_of_homeomorph ha hb e
    exact ⟨σ, τ, h, h'⟩
  rintro ⟨σ, τ, h, h'⟩
  exact ⟨homeomorphOfPermutation σ τ h h'⟩

end TopologyByExample.PsiSpace
