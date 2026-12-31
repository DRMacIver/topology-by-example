/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecialTwo.Unitary
public import TopologyByExample.Theorems.SpecialTwo.Extension
public import Mathlib.Analysis.Normed.Module.Normalize

/-!
# First-column retraction onto the special unitary group

The defining representation sends a special unitary matrix to its
action on columns. Normalizing the image of the first basis vector
and completing the resulting column gives a continuous left inverse.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SpecialTwo

open Matrix Metric WithLp NormedSpace CWGBundle

theorem defining_injective (g : SU) : Function.Injective (Matrix.mulVecLin g.val) := by
  have h : Function.LeftInverse (Matrix.mulVecLin g.valᴴ) (Matrix.mulVecLin g.val) := by
    intro x
    rw [mulVecLin_apply, mulVecLin_apply, mulVec_mulVec,
      show g.valᴴ * g.val = 1 from g.property.1.1, one_mulVec]
  exact h.injective

/-- The defining representation. -/
def defining : C(SU, General Col) where
  toFun g := General.ofLinear _ (defining_injective g)
  continuous_toFun := General.continuous_iff.mpr fun _ ↦
    continuous_subtypeVal.matrix_mulVec continuous_const

theorem defining_apply (g : SU) (x : Col) : (defining g).val x = g.val *ᵥ x := rfl

theorem defining_one : defining 1 = 1 := by
  apply General.ext
  intro x
  change (1 : Mat₂) *ᵥ x = x
  rw [one_mulVec]

/-- The first column of a general linear transformation in Euclidean coordinates. -/
def initial (g : General Col) : Plane := toLp 2 (g.val ![1, 0])

theorem initial_ne (g : General Col) : initial g ≠ 0 := by
  intro he
  have hn : (![1, 0] : Col) ≠ 0 := fun h ↦ one_ne_zero (congrFun h 0)
  exact General.nonzero g hn (congrArg ofLp he)

theorem continuous_initial : Continuous initial :=
  (PiLp.continuous_toLp _ _).comp (General.continuous_apply _)

/-- The unit vector in the direction of the first column. -/
def unitInitial : C(General Col, S Plane) where
  toFun g := ⟨normalize (initial g), mem_sphere_zero_iff_norm.mpr (norm_normalize (initial_ne g))⟩
  continuous_toFun := ((continuous_initial.norm.inv₀ (fun g ↦ norm_ne_zero_iff.mpr
    (initial_ne g))).smul continuous_initial).subtype_mk _

theorem initial_defining (g : SU) : initial (defining g) = (unitSphere g).val := by
  apply ofLp_injective
  funext i
  change (g.val *ᵥ ![1, 0]) i = g.val i 0
  simp [mulVec, dotProduct, Fin.sum_univ_two]

/-- Retraction to the defining subgroup by normalized first column. -/
def recover : C(General Col, SU) := unitSphere.symm.toContinuousMap.comp unitInitial

theorem recover_defining : recover.comp defining = ContinuousMap.id _ := by
  apply ContinuousMap.ext
  intro g
  have he : unitInitial (defining g) = unitSphere g := by
    apply Subtype.ext
    change normalize (initial (defining g)) = _
    rw [initial_defining,
      normalize_eq_self_of_norm_eq_one (mem_sphere_zero_iff_norm.mp (unitSphere g).property)]
  change unitSphere.symm (unitInitial (defining g)) = g
  rw [he, unitSphere.symm_apply_apply]

namespace Split

variable {A : Type} [NormedAddCommGroup A] [NormedSpace ℂ A] [FiniteDimensional ℂ A]

/-- A standard two-dimensional block in a larger general linear group. -/
def standard (s : Split Col A) : C(SU, General A) := s.extension.comp defining

theorem standard_apply (s : Split Col A) (g : SU) (x : A) :
    (s.standard g).val x = s.replace (g.val *ᵥ ·) x := rfl

theorem standard_one (s : Split Col A) : s.standard 1 = 1 := by
  change s.extend (defining 1) = _
  rw [defining_one, extend_one]

end Split

end TopologyByExample.SpecialTwo
