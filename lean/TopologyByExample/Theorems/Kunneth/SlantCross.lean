/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Kunneth.Slant

/-!
# Slanting a cross product against a linear form

With projective homology in the second factor, evaluation on any
class there with a dual functional splits crossing with that class.
The first factor needs no projectivity assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.Kunneth

open CWComplexes.Hopf CWComplexes.Hopf.Splitting

universe u

set_option linter.concreteInstances false

variable [ChainCoefficients]

variable (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
  [∀ n, Module.Projective 𝕜 (SingularHomology 𝕜 Y n)]

/-- Extend a functional on homology to all chains via a splitting. -/
def evaluate (j : ℕ) (l : SingularHomology 𝕜 Y j →ₗ[𝕜] 𝕜) :
    V (SX Y) →ₗ[𝕜] 𝕜 :=
  l.comp (((splitting Y).p j).comp (proj Y j))

theorem evaluate_d (j : ℕ) (l : SingularHomology 𝕜 Y j →ₗ[𝕜] 𝕜) (y : V (SX Y)) :
    evaluate Y j l ((sing Y).d y) = 0 := by
  rw [evaluate, LinearMap.comp_apply, LinearMap.comp_apply, proj_d, Split.pd, map_zero]

theorem evaluate_include (j : ℕ) (l : SingularHomology 𝕜 Y j →ₗ[𝕜] 𝕜) (y : Z Y j) :
    evaluate Y j l (includeCycle Y j y).val = l (q Y j y) := by
  change l ((splitting Y).p j (proj Y j (incl Y j y.val))) = _
  rw [proj_incl, splitting_apply]

theorem slant_cross (i j : ℕ) (l : SingularHomology 𝕜 Y j →ₗ[𝕜] 𝕜)
    (x : SingularHomology 𝕜 X i) (y : SingularHomology 𝕜 Y j) :
    slant X Y (evaluate Y j l) (evaluate_d Y j l) (i + j) i
      (gradedCross X Y i j x y) = l y • x := by
  obtain ⟨a, rfl⟩ := onto X i x
  obtain ⟨b, rfl⟩ := onto Y j y
  let z := tensorCycle (includeCycle X i a) (includeCycle Y j b)
  have hz : z.val ∈ G (tensor (sing X) (sing Y)).g (i + j) :=
    tens_mem _ _ (incl_mem _ _ a.val) (incl_mem _ _ b.val)
  rw [gradedCross_apply]
  change slant X Y _ _ _ _ (readClass _ _ (cyclesMap (forward X Y) z)) = _
  rw [slant_read _ _ _ _ _ _ _ ((forward X Y).g hz), slantCycles_forward]
  dsimp only [z]
  rw [contractCycle_tens, map_smul, readClass_include, evaluate_include]

end TopologyByExample.Kunneth
