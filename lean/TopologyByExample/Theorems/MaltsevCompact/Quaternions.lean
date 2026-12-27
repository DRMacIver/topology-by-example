/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Extension
public import Mathlib.Analysis.Quaternion
public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Analysis.Normed.Module.Normalize
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Unit quaternions and their complex circle

The unit quaternions form a compact group and a neighbourhood extensor.
In coordinates a + b j, left multiplication by a complex unit multiplies
both complex coordinates by the same scalar.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

open Metric Quaternion NormedSpace

/-- The unit quaternion group. -/
abbrev Q := ↥(sphere (0 : ℍ) 1)

/-- The closed complex unit disk. -/
abbrev Disk := ↥(closedBall (0 : ℂ) 1)

theorem norm_Q (x : Q) : ‖(x : ℍ)‖ = 1 := mem_sphere_zero_iff_norm.mp x.property

theorem ne_zero_Q (x : Q) : (x : ℍ) ≠ 0 := ne_zero_of_mem_unit_sphere x

theorem compact_Q : CompactSpace Q := by
  have : ProperSpace ℍ := FiniteDimensional.proper ℝ _
  infer_instance

/-- The ambient real coordinate chart. -/
def quaternionChart : ℍ ≃ₜ (Fin 4 → ℝ) :=
  linearIsometryEquivTuple.toHomeomorph.trans (PiLp.homeomorph 2 _)

/-- Radial projection gives neighbourhood extension into the three-sphere. -/
theorem compactANE_Q : CompactANE Q := by
  let U := {v : Fin 4 → ℝ | quaternionChart.symm v ≠ 0}
  have hu : IsOpen U := isOpen_ne.preimage quaternionChart.symm.continuous
  let e : Q → Fin 4 → ℝ := fun x ↦ quaternionChart x
  have he : Continuous e := quaternionChart.continuous.comp continuous_subtypeVal
  have h (x : Q) : e x ∈ U := by
    simpa only [U, e, mem_ofPred_eq, quaternionChart.symm_apply_apply] using ne_zero_Q x
  let p : U → ℍ := fun z ↦ quaternionChart.symm z
  have hp : Continuous p := quaternionChart.symm.continuous.comp continuous_subtypeVal
  have hne (z : U) : p z ≠ 0 := z.property
  let r : U → Q := fun z ↦ ⟨normalize (p z), mem_sphere_zero_iff_norm.mpr (norm_normalize (hne z))⟩
  have hr : Continuous r :=
    ((hp.norm.inv₀ (fun z ↦ norm_ne_zero_iff.mpr (hne z))).smul hp).subtype_mk _
  refine compactANE_of_real_retract he hu h hr fun x ↦ Subtype.ext ?_
  change normalize (quaternionChart.symm (quaternionChart x.val)) = x.val
  rw [Homeomorph.symm_apply_apply, normalize_eq_self_of_norm_eq_one (norm_Q x)]

/-- The first complex coordinate. -/
def first (x : Q) : ℂ := ⟨x.val.re, x.val.imI⟩

/-- The second complex coordinate. -/
def second (x : Q) : ℂ := ⟨x.val.imJ, x.val.imK⟩

private theorem complex_mk {Y : Type} [TopologicalSpace Y] {f : Y → ℂ}
    (ha : Continuous (fun y ↦ (f y).re)) (hb : Continuous (fun y ↦ (f y).im)) : Continuous f :=
  ((Complex.continuous_ofReal.comp ha).add
    ((Complex.continuous_ofReal.comp hb).mul continuous_const)).congr
      fun y ↦ Complex.re_add_im (f y)

theorem continuous_first : Continuous first := complex_mk
  (Quaternion.continuous_re.comp continuous_subtypeVal)
    (Quaternion.continuous_imI.comp continuous_subtypeVal)

theorem continuous_second : Continuous second := complex_mk
  (Quaternion.continuous_imJ.comp continuous_subtypeVal)
    (Quaternion.continuous_imK.comp continuous_subtypeVal)

theorem second_ne_zero_of_first_eq_zero {x : Q} (h : first x = 0) : second x ≠ 0 := by
  intro hs
  apply ne_zero_Q x
  exact Quaternion.ext _ _ (congrArg Complex.re h) (congrArg Complex.im h)
    (congrArg Complex.re hs) (congrArg Complex.im hs)

theorem norm_complex (z : ℂ) : ‖(z : ℍ)‖ = ‖z‖ := by
  rw [norm_eq_sqrt_real_inner, inner_self, normSq_def', Complex.norm_def]
  simp [Complex.normSq_apply, sq]

theorem continuous_complex : Continuous ((↑) : ℂ → ℍ) :=
  Quaternion.ofComplex.toLinearMap.continuous_of_finiteDimensional

/-- Embed the complex circle in the unit quaternions. -/
def scalar : Circle →* Q where
  toFun a := ⟨((a : ℂ) : ℍ),
    mem_sphere_zero_iff_norm.mpr ((norm_complex a).trans a.norm_coe)⟩
  map_one' := Subtype.ext Quaternion.coeComplex_one
  map_mul' a b := Subtype.ext (Quaternion.coeComplex_mul a b)

theorem continuous_scalar : Continuous scalar :=
  (continuous_complex.comp continuous_subtypeVal).subtype_mk _

theorem first_scalar (a : Circle) (x : Q) : first (scalar a * x) = a * first x := by
  change Complex.mk (((a : ℂ) : ℍ) * x.val).re (((a : ℂ) : ℍ) * x.val).imI = _
  apply Complex.ext <;> simp [first]

theorem second_scalar (a : Circle) (x : Q) : second (scalar a * x) = a * second x := by
  change Complex.mk (((a : ℂ) : ℍ) * x.val).imJ (((a : ℂ) : ℍ) * x.val).imK = _
  apply Complex.ext <;> simp [second]

theorem scalar_injective : Injective scalar := by
  intro a b h
  apply Circle.ext
  exact congrArg first h

end TopologyByExample.MaltsevCompact
