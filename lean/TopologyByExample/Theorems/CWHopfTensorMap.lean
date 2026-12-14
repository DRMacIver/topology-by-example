/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfTensor

/-!
# Tensor products of chain maps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

variable {A B C D : Chains.{u}} (f : Morphism A B) (g : Morphism C D)

theorem Morphism.sign_app (x : V A.B) : sign B (f.app x) = f.app (sign A x) := by
  induction x using lin with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | smul r a ha => simp [ha]
  | basis i => rw [sign_mem B (f.g (e_mem _ _)), sign_e, map_smul]

/-- Tensor product of the two underlying linear maps. -/
def tmapLinear : V (A.B × C.B) →ₗ[𝕜] V (B.B × D.B) :=
  extend fun p ↦ tens (f.app (e p.1)) (g.app (e p.2))

private theorem map_tens (x : V A.B) (y : V C.B) :
    tmapLinear f g (tens x y) = tens (f.app x) (g.app y) := by
  induction x using lin with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | smul r a ha => simp [ha]
  | basis i =>
    induction y using lin with
    | zero => simp
    | add a b ha hb => simp [ha, hb]
    | smul r a ha => simp [ha]
    | basis j => simp [tmapLinear]

/-- Tensor product of two augmented chain maps. -/
def tmap : Morphism (tensor A C) (tensor B D) where
  app := tmapLinear f g
  d := by
    intro z
    induction z using lin with
    | zero => simp
    | add a b ha hb => simp [ha, hb]
    | smul r a ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, map_tens, d_tens, d_tens, map_add, map_tens, map_tens,
        f.d, g.d, f.sign_app]
  g := by
    intro n x hx
    refine glin hx (by simp) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) (fun p hp ↦ ?_)
    · rw [map_add]
      exact Submodule.add_mem _ ha hb
    · rw [map_smul]
      exact Submodule.smul_mem _ r ha
    obtain ⟨i, j⟩ := p
    rw [← hp, ← tens_e, map_tens]
    exact tens_mem B D (f.g (e_mem _ _)) (g.g (e_mem _ _))
  a := by
    intro z
    induction z using lin with
    | zero => simp
    | add a b ha hb => simp [ha, hb]
    | smul r a ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, map_tens, aug_tens, aug_tens, f.a, g.a]

@[simp]
theorem tmap_tens (x : V A.B) (y : V C.B) :
    (tmap f g).app (tens x y) = tens (f.app x) (g.app y) :=
  map_tens f g x y

end TopologyByExample.CWComplexes.Hopf
