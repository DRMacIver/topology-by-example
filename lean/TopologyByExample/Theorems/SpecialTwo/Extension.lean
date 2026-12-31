/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecialTwo.Split
public import TopologyByExample.Theorems.SpecialTwo.General

/-!
# Extension to a general linear group

A split embedding induces a continuous map of general linear groups
by extending the given operator by the identity on the kernel of the
retraction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SpecialTwo

namespace Split

variable {V A : Type} [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V]
  [NormedAddCommGroup A] [NormedSpace ℂ A] [FiniteDimensional ℂ A]
  (s : Split V A)

/-- The linear change of a single coordinate. -/
def block (f : V →ₗ[ℂ] V) : A →ₗ[ℂ] A :=
  LinearMap.id + s.i.comp ((f - LinearMap.id).comp s.p)

omit [FiniteDimensional ℂ V] [FiniteDimensional ℂ A] in
theorem block_apply (f : V →ₗ[ℂ] V) (x : A) : s.block f x = s.replace f x := rfl

omit [FiniteDimensional ℂ V] [FiniteDimensional ℂ A] in
theorem block_injective {f : V →ₗ[ℂ] V} (hf : Function.Injective f) :
    Function.Injective (s.block f) := by
  intro x y h
  rw [block_apply, block_apply] at h
  have e := congrArg s.p h
  rw [p_replace, p_replace] at e
  rw [replace, replace, hf e] at h
  exact add_right_cancel h

/-- Extension by the identity on the complement. -/
def extend (g : General V) : General A :=
  General.ofLinear (s.block g.val.toLinearMap) (s.block_injective (General.injective g))

omit [FiniteDimensional ℂ V] in
theorem extend_apply (g : General V) (x : A) :
    (s.extend g).val x = s.replace g.val x := rfl

omit [FiniteDimensional ℂ V] in
theorem extend_one : s.extend 1 = 1 := General.ext fun x ↦ s.replace_id x

theorem continuous_extend : Continuous s.extend := by
  refine General.continuous_iff.mpr fun x ↦ ?_
  simp only [extend_apply, replace]
  exact continuous_const.add (s.i.continuous_of_finiteDimensional.comp
    ((General.continuous_apply (s.p x)).sub continuous_const))

/-- The extension as a continuous map. -/
def extension : C(General V, General A) := ⟨s.extend, s.continuous_extend⟩

omit [FiniteDimensional ℂ V] in
theorem extend_mul (g h : General V) : s.extend (g * h) = s.extend g * s.extend h := by
  apply General.ext
  intro x
  rw [General.mul_apply, extend_apply, extend_apply, extend_apply, replace_comp]
  rfl

variable {B : Type} [NormedAddCommGroup B] [NormedSpace ℂ B] [FiniteDimensional ℂ B]

theorem extension_trans (t : Split A B) :
    (s.trans t).extension = t.extension.comp s.extension := by
  refine ContinuousMap.ext fun g ↦ General.ext fun x ↦ ?_
  exact (s.replace_trans t g.val x).symm

end Split

end TopologyByExample.SpecialTwo
