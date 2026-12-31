/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecialTwo.RayRetract
public import TopologyByExample.Spaces.CWGMVFibreLow
import TopologyByExample.Theorems.SpecialTwo.Sections
import TopologyByExample.Theorems.SpecialTwo.RayPath
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Stabilization on third homology

In complex dimension at least three, the orbit sphere has dimension
at least five. Stabilizer inclusion therefore induces an isomorphism
in degree three. The hyperplane group is a retract of the stabilizer,
so extending by one dimension induces an injection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample

open CWGMV

theorem CWGMV.push_injective {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (f : C(X, Y)) (r : C(Y, X)) (h : r.comp f = ContinuousMap.id _) (n : ℕ) :
    Function.Injective (push f n) := by
  have he : Function.LeftInverse (push r n) (push f n) := by
    intro x
    rw [push_comp, h, push_id]
  exact he.injective

namespace SpecialTwo.General

open CWGBundle

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
  [FiniteDimensional ℂ E]

attribute [local instance] rays continuous_rays

theorem stabilized (u : S E) (hd : 3 ≤ Module.finrank ℂ E) :
    Function.Injective (push (planeSplit u).extension 3) := by
  let _ := InnerProductSpace.rclikeToReal ℂ E
  let _ := IsScalarTower.restrictScalars ℝ ℂ E
  let d := rayBundle u
  have : PathConnectedSpace d.H := stabilizer_connected u
  obtain ⟨k, hk, he⟩ : ∃ k : ℕ, 3 < k ∧ Module.finrank ℝ E = k + 1 + 1 := by
    rw [finrank_real_of_complex]
    exact ⟨2 * Module.finrank ℂ E - 2, by omega, by omega⟩
  let s : d.Equator ≃ₜ EuclSphere k := sphereHomeo (d.perp_finrank he)
  have hi := (fibre_bijective_low d s (n := 2) hk).1
  have hp := push_injective _ _ (retract_include u) 3
  have hf : push (planeSplit u).extension 3 =
      (push (fibre d) 3).comp (push (includePlane u) 3) := by
    apply LinearMap.ext
    intro x
    exact (push_comp (fibre d) (includePlane u) 3 x).symm
  rw [hf]
  exact hi.comp hp

end SpecialTwo.General

end TopologyByExample
