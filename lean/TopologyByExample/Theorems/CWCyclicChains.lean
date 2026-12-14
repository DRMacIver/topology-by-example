/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Module.Submodule.Range
public import Mathlib.Algebra.Module.Submodule.LinearMap
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.LinearAlgebra.Finsupp.Defs

/-!
# Cyclic periodicity on free permutation modules

On a free cyclic set the generator difference and the sum of the translates form
an exact periodic complex. We retain the orbit projection for use on singular chains.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.CyclicChains

variable {G A B : Type*} [Group G] [MulAction G A]

/-- Translate a chain by a group element. -/
def translate (g : G) : (A →₀ ℤ) →ₗ[ℤ] (A →₀ ℤ) :=
  Finsupp.lmapDomain ℤ ℤ (g • ·)

/-- The generator difference. -/
def diff (g : G) : (A →₀ ℤ) →ₗ[ℤ] (A →₀ ℤ) := translate g - LinearMap.id

theorem translate_mul (g h : G) (x : A →₀ ℤ) :
    translate (g * h) x = translate g (translate h x) := by
  simp only [translate, Finsupp.lmapDomain_apply, ← Finsupp.mapDomain_comp, Function.comp_def,
    mul_smul]

theorem translate_one (x : A →₀ ℤ) : translate (1 : G) x = x := by
  simp [translate, Finsupp.lmapDomain_apply]

theorem translate_apply (g : G) (x : A →₀ ℤ) (a : A) :
    translate g x a = x (g⁻¹ • a) := by
  have he := Finsupp.mapDomain_apply_of_injective (MulAction.injective g) x (g⁻¹ • a)
  rw [smul_inv_smul] at he
  exact he

variable {g : G} (hg : ∀ h : G, h ∈ Submonoid.powers g)
include hg in
theorem invariant {x : A →₀ ℤ} (hx : diff g x = 0) (h : G) : translate h x = x := by
  obtain ⟨n, rfl⟩ := hg h
  dsimp only
  induction n with
  | zero => rw [pow_zero, translate_one]
  | succ n ih =>
    rw [pow_succ', translate_mul, ih]
    exact sub_eq_zero.mp hx

include hg in
theorem diff_mem (x : A →₀ ℤ) (h : G) :
    translate h x - x ∈ LinearMap.range (diff g) := by
  obtain ⟨n, rfl⟩ := hg h
  dsimp only
  induction n with
  | zero => rw [pow_zero, translate_one, sub_self]; exact Submodule.zero_mem _
  | succ n ih =>
    rw [pow_succ', translate_mul, ← sub_add_sub_cancel _ (translate (g ^ n) x) x]
    exact Submodule.add_mem _ ⟨_, rfl⟩ ih

variable (π : A → B)

/-- Map a chain to its orbit space. -/
def project : (A →₀ ℤ) →ₗ[ℤ] (B →₀ ℤ) := Finsupp.lmapDomain ℤ ℤ π

theorem project_surjective (hs : Function.Surjective π) : Function.Surjective (project π) := by
  obtain ⟨s, h⟩ := hs.hasRightInverse
  intro x
  refine ⟨project s x, ?_⟩
  simp only [project, Finsupp.lmapDomain_apply, ← Finsupp.mapDomain_comp,
    h.comp_eq_id, Finsupp.mapDomain_id]

variable (horb : ∀ a b, π a = π b ↔ ∃ h : G, h • b = a)

include horb in
theorem project_translate (h : G) (x : A →₀ ℤ) :
    project π (translate h x) = project π x := by
  have he : π ∘ (h • ·) = π := funext fun a ↦ (horb _ _).mpr ⟨h, rfl⟩
  simp only [project, translate, Finsupp.lmapDomain_apply, ← Finsupp.mapDomain_comp, he]

include hg horb in
theorem ker_project (hs : Function.Surjective π) {x : A →₀ ℤ} (hx : project π x = 0) :
    x ∈ LinearMap.range (diff g) := by
  obtain ⟨s, h⟩ := hs.hasRightInverse
  suffices ∀ y, y - project s (project π y) ∈ LinearMap.range (diff g) by
    simpa [hx] using this x
  intro y
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb =>
    rw [map_add, map_add, add_sub_add_comm]
    exact Submodule.add_mem _ ha hb
  | single a c =>
    obtain ⟨t, ht⟩ := (horb a (s (π a))).mp (h (π a)).symm
    simpa [translate, project, Finsupp.lmapDomain_apply, ht] using
      diff_mem hg (Finsupp.single (s (π a)) c) t

variable (G) [Fintype G]

/-- Norm for a finite group action. -/
def norm : (A →₀ ℤ) →ₗ[ℤ] (A →₀ ℤ) :=
  ∑ h : G, translate h

variable {G}

theorem diff_norm (g : G) (x : A →₀ ℤ) : diff g (norm G x) = 0 := by
  simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, norm, LinearMap.sum_apply, map_sum,
    ← translate_mul, Finset.sum_sub_distrib, sub_eq_zero]
  exact Equiv.sum_comp (Equiv.mulLeft g) (fun h ↦ translate h x)

theorem norm_diff (g : G) (x : A →₀ ℤ) : norm G (diff g x) = 0 := by
  simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, map_sub, norm, LinearMap.sum_apply,
    ← translate_mul, sub_eq_zero]
  exact Equiv.sum_comp (Equiv.mulRight g) (fun h ↦ translate h x)

include horb in
theorem project_norm (x : A →₀ ℤ) :
    project π (norm G x) = Fintype.card G • project π x := by
  simp [norm, LinearMap.sum_apply, project_translate π horb]

include hg horb in
theorem ker_diff [IsCancelSMul G A] (hs : Function.Surjective π)
    {x : A →₀ ℤ} (hx : diff g x = 0) : x ∈ LinearMap.range (norm G) := by
  classical
  obtain ⟨s, h⟩ := hs.hasRightInverse
  let P := fun a ↦ a = s (π a)
  refine ⟨x.filter P, ?_⟩
  ext a
  obtain ⟨t, ht⟩ := (horb a (s (π a))).mp (h (π a)).symm
  have hπ (k : G) : π (k⁻¹ • a) = π a := (horb _ _).mpr ⟨_, rfl⟩
  simp only [norm, LinearMap.sum_apply, Finset.sum_apply', translate_apply]
  rw [Finset.sum_eq_single t]
  · rw [Finsupp.filter_apply_pos]
    · rw [← translate_apply, invariant hg hx]
    · unfold P
      rw [hπ, inv_smul_eq_iff, ht]
  · intro k _ hk
    apply Finsupp.filter_apply_neg
    unfold P
    rw [hπ, inv_smul_eq_iff]
    exact fun he ↦ hk (IsCancelSMul.right_cancel _ _ _ (he.symm.trans ht.symm))
  · simp

end TopologyByExample.CWComplexes.CyclicChains
