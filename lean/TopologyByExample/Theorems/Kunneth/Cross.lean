/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Kunneth.TensorCycles
import Mathlib.LinearAlgebra.Isomorphisms

/-!
# The cross product on singular homology

Descend the natural map on total tensor chains through the two
quotients by boundaries. Neither factor requires any freeness
hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.Kunneth

open CWComplexes.Hopf

universe u

set_option linter.concreteInstances false

variable [ChainCoefficients]

open CWComplexes.Hopf.Splitting

variable {M N P Q : Type*} [AddCommGroup M] [AddCommGroup N]
  [AddCommGroup P] [AddCommGroup Q] [Module 𝕜 M] [Module 𝕜 N] [Module 𝕜 P] [Module 𝕜 Q]

private theorem descend (p : M →ₗ[𝕜] N) (hp : Surjective p) (f : P →ₗ[𝕜] M →ₗ[𝕜] Q)
    (h : ∀ x y, p y = 0 → f x y = 0) :
    ∃ g : P →ₗ[𝕜] N →ₗ[𝕜] Q, ∀ x y, g x (p y) = f x y := by
  have hk (x) : LinearMap.ker p ≤ LinearMap.ker (f x) := fun y ↦ h x y
  let g (x) := p.liftOfSurjective hp ⟨f x, hk x⟩
  have hg (x y) : g x (p y) = f x y := LinearMap.equivOfSurjective_apply hp (hk x)
  refine ⟨⟨⟨g, ?_⟩, ?_⟩, hg⟩
  · intro a b
    apply LinearMap.ext
    intro z
    obtain ⟨y, rfl⟩ := hp z
    rw [LinearMap.add_apply, hg, hg, hg, map_add, LinearMap.add_apply]
  · intro a b
    apply LinearMap.ext
    intro z
    obtain ⟨y, rfl⟩ := hp z
    change g (a • b) (p y) = a • g b (p y)
    rw [hg, hg, map_smul, LinearMap.smul_apply]

variable (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]

/-- Homology class of a product of two total cycles. -/
def tensorClass (n : ℕ) : Cycles (sing X) →ₗ[𝕜] Cycles (sing Y) →ₗ[𝕜]
    SingularHomology 𝕜 (X × Y) n :=
  tensorCycle.compr₂ ((readClass (X × Y) n).comp (cyclesMap (forward X Y)))

theorem tensorClass_zero (n : ℕ) (x : Cycles (sing X)) (y : Cycles (sing Y))
    (h : ∃ z, (tensor (sing X) (sing Y)).d z = (tensorCycle x y).val) :
    tensorClass X Y n x y = 0 := by
  obtain ⟨z, hz⟩ := h
  exact readClass_zero (X × Y) n (cyclesMap (forward X Y) (tensorCycle x y))
    (((forward X Y).d z).trans (congrArg (forward X Y).app hz))

theorem exists_cross (i j : ℕ) :
    ∃ f : SingularHomology 𝕜 X i →ₗ[𝕜] SingularHomology 𝕜 Y j →ₗ[𝕜]
        SingularHomology 𝕜 (X × Y) (i + j),
      ∀ x y, f (q X i x) (q Y j y) =
        tensorClass X Y (i + j) (includeCycle X i x) (includeCycle Y j y) := by
  let F := ((tensorClass X Y (i + j)).comp (includeCycle X i)).compl₂ (includeCycle Y j)
  have h (x y) (hy : q Y j y = 0) : F x y = 0 := by
    obtain ⟨w, hw⟩ := include_boundary Y j y hy
    exact tensorClass_zero X Y _ _ _ (tensor_boundary_right _ _ hw)
  obtain ⟨g, hg⟩ := descend _ (onto Y j) F h
  have h' (y x) (hx : q X i x = 0) : g.flip y x = 0 := by
    obtain ⟨w, hw⟩ := include_boundary X i x hx
    obtain ⟨z, rfl⟩ := onto Y j y
    rw [LinearMap.flip_apply, hg]
    exact tensorClass_zero X Y _ _ _ (tensor_boundary_left _ _ hw)
  obtain ⟨f, hf⟩ := descend _ (onto X i) g.flip h'
  exact ⟨f.flip, fun x y ↦ (hf (q Y j y) x).trans (hg x y)⟩

/-- The singular cross product with coefficients in the selected ring. -/
def gradedCross (i j : ℕ) :
    SingularHomology 𝕜 X i →ₗ[𝕜] SingularHomology 𝕜 Y j →ₗ[𝕜]
      SingularHomology 𝕜 (X × Y) (i + j) :=
  (exists_cross X Y i j).choose

theorem gradedCross_apply (i j : ℕ) (x : Z X i) (y : Z Y j) :
    gradedCross X Y i j (q X i x) (q Y j y) =
      tensorClass X Y (i + j) (includeCycle X i x) (includeCycle Y j y) :=
  (exists_cross X Y i j).choose_spec x y

end TopologyByExample.Kunneth
