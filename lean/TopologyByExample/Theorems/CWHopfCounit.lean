/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfProducts

/-!
# Tensor projections and naturality of augmentation

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

variable {I J : Type*}

/-- Evaluate a linear functional on the first tensor factor. -/
def cap (f : V I →ₗ[𝕜] 𝕜) : V (I × J) →ₗ[𝕜] V J :=
  lift (f.smulRight LinearMap.id)

/-- Evaluate a linear functional on the second tensor factor. -/
def capR (f : V J →ₗ[𝕜] 𝕜) : V (I × J) →ₗ[𝕜] V I :=
  lift (f.smulRight LinearMap.id).flip

@[simp]
theorem cap_tens (f : V I →ₗ[𝕜] 𝕜) (x : V I) (y : V J) :
    cap f (tens x y) = f x • y := by simp [cap]

@[simp]
theorem capR_tens (f : V J →ₗ[𝕜] 𝕜) (x : V I) (y : V J) :
    capR f (tens x y) = f y • x := by simp [capR]

private theorem aug_sign (A : Chains.{u}) (x : V A.B) : aug A.g (sign A x) = aug A.g x := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis i =>
    rw [sign_e, map_smul, aug_e]
    split <;> simp_all

universe v
variable {E : Type v} [CategoryTheory.Category.{u} E]

/-- Tensor projection to the first factor. -/
def fst (A B : Chains.{u}) : Morphism (tensor A B) A where
  app := capR (aug B.g)
  d x := by
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, d_tens, map_add, capR_tens, capR_tens, capR_tens, B.ad]
      simp only [zero_smul, add_zero, map_smul]
  g := by
    intro n x hx
    refine glin hx (by simp) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) (fun z hz ↦ ?_)
    · rw [map_add]
      exact Submodule.add_mem _ ha hb
    · rw [map_smul]
      exact Submodule.smul_mem _ _ ha
    · obtain ⟨i, j⟩ := z
      change A.g i + B.g j = n at hz
      rw [← tens_e, capR_tens, aug_e]
      split
      · rename_i h
        simp only [h, add_zero] at hz
        rw [one_smul, ← hz]
        exact e_mem _ _
      · simp
  a x := by
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, aug_tens, capR_tens, map_smul, smul_eq_mul, mul_comm]

theorem fst_map {A B C D : Chains.{u}} (f : Morphism A C) (g : Morphism B D) (x) :
    capR (aug D.g) ((tmap f g).app x) = f.app (capR (aug B.g) x) := by
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, tmap_tens, capR_tens, capR_tens, g.a, map_smul]

/-- Natural projection to factor one. -/
def projOne (F T : Diagram E) : Transform (pair F T) F :=
  mkTransform (fun X ↦ fst (F.obj X) (T.obj X))
    (fun a x ↦ fst_map (F.act a) (T.act a) x)

/-- Tensor projection to the second factor. -/
def snd (A B : Chains.{u}) : Morphism (tensor A B) B where
  app := cap (aug A.g)
  d x := by
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, d_tens, map_add, cap_tens, cap_tens, cap_tens, A.ad, aug_sign]
      simp only [zero_smul, zero_add, map_smul]
  g := by
    intro n x hx
    refine glin hx (by simp) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) (fun z hz ↦ ?_)
    · rw [map_add]
      exact Submodule.add_mem _ ha hb
    · rw [map_smul]
      exact Submodule.smul_mem _ _ ha
    · obtain ⟨i, j⟩ := z
      change A.g i + B.g j = n at hz
      rw [← tens_e, cap_tens, aug_e]
      split
      · rename_i h
        simp only [h, zero_add] at hz
        rw [one_smul, ← hz]
        exact e_mem _ _
      · simp
  a x := by
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, aug_tens, cap_tens, map_smul, smul_eq_mul]

theorem snd_map {A B C D : Chains.{u}} (f : Morphism A C) (g : Morphism B D) (x) :
    cap (aug C.g) ((tmap f g).app x) = g.app (cap (aug A.g) x) := by
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, tmap_tens, cap_tens, cap_tens, f.a, map_smul]

/-- Natural projection to factor two. -/
def projTwo (F T : Diagram E) : Transform (pair F T) T :=
  mkTransform (fun X ↦ snd (F.obj X) (T.obj X))
    (fun a x ↦ snd_map (F.act a) (T.act a) x)

end TopologyByExample.CWComplexes.Hopf
