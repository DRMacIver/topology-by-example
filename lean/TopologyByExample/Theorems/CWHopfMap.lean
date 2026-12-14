/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfTotal
public import TopologyByExample.Theorems.CWHopfMorphism

/-!
# Continuous maps on total singular chains

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

open Lefschetz (Simplex)

variable {X Y Z : Type u} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- Postcomposition on all singular simplices. -/
def post (f : C(X, Y)) : V (SX X) →ₗ[𝕜] V (SX Y) :=
  extend fun s ↦ e ⟨s.1, f.comp s.2⟩

private theorem post_incl (f : C(X, Y)) (n : ℕ) (c : ConcreteChain 𝕜 X n) :
    post f (incl X n c) = incl Y n (concreteMapChain 𝕜 f n c) := by
  induction c using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis i =>
    rw [incl_e, post, extend_e]
    change _ = incl Y n (concreteMapChain 𝕜 f n (Finsupp.single i 1))
    rw [concreteMapChain_single]
    exact (incl_e Y n _).symm

/-- Induced map on total chains. -/
def singMap (f : C(X, Y)) : Morphism (sing X) (sing Y) where
  app := post f
  d x := by
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis b =>
      obtain ⟨_ | n, s⟩ := b
      · rw [post, extend_e, (sing X).dz _ rfl, (sing Y).dz _ rfl, map_zero]
      · rw [← incl_e, post_incl, d_incl, d_incl, post_incl,
          ← LinearMap.comp_apply (concreteBoundary 𝕜 Y n), concreteBoundary_comp_mapChain]
        rfl
  g := by
    intro n x hx
    rw [← incl_proj X n hx, post_incl]
    exact incl_mem _ _ _
  a x := by
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis b => rw [post, extend_e, aug_e, aug_e]

@[simp]
theorem singMap_e (f : C(X, Y)) (n : ℕ) (s : Simplex X n) :
    (singMap f).app (e ⟨n, s⟩) = e ⟨n, f.comp s⟩ := by
  exact extend_e _ _

theorem singMap_incl (f : C(X, Y)) (n : ℕ) (c : ConcreteChain 𝕜 X n) :
    (singMap f).app (incl X n c) = incl Y n (concreteMapChain 𝕜 f n c) :=
  post_incl _ _ _

theorem singMap_comp (g : C(Y, Z)) (f : C(X, Y)) (x : V (SX X)) :
    (singMap (g.comp f)).app x = (singMap g).app ((singMap f).app x) := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis b => obtain ⟨n, s⟩ := b; rw [singMap_e, singMap_e, singMap_e]; rfl

@[simp]
theorem singMap_id (x : V (SX X)) : (singMap (ContinuousMap.id X)).app x = x := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis b => obtain ⟨n, s⟩ := b; rw [singMap_e]; rfl

end TopologyByExample.CWComplexes.Hopf
