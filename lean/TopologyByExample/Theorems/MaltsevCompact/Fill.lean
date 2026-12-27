/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Quaternions
public import Mathlib.Topology.Homotopy.Basic
public import Mathlib.Topology.ContinuousMap.Algebra
import Mathlib.Analysis.Normed.Module.Convex

/-!
# Filling the complex unit circle inside the unit quaternions

Lift the complex unit disk off the origin in the quaternion j-direction
and normalize. Contracting the disk to its boundary point 1 gives the
nullhomotopy of this filling used for both variables of the bidisk.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

open Metric Quaternion NormedSpace
open scoped unitInterval

/-- Inclusion of the circle into the disk. -/
def rim : Circle →* Disk where
  toFun z := ⟨z, mem_closedBall_zero_iff.mpr z.norm_coe.le⟩
  map_one' := rfl
  map_mul' _ _ := rfl

theorem continuous_rim : Continuous rim := continuous_subtypeVal.subtype_mk _

@[simp]
theorem coe_rim (w : Circle) : (rim w : ℂ) = w := rfl

theorem isClosed_rim : IsClosed (range rim) := (isCompact_range continuous_rim).isClosed

theorem mem_range_rim (z : Disk) : z ∈ range rim ↔ ‖(z : ℂ)‖ = 1 := by
  constructor
  · rintro ⟨w, rfl⟩
    exact w.norm_coe
  · intro h
    exact ⟨⟨z, mem_sphere_zero_iff_norm.mpr h⟩, rfl⟩

/-- A lift of the disk adding height in the j-direction. -/
def liftDisk (z : Disk) : ℍ :=
  ((z.val : ℂ) : ℍ) + (1 - ‖z.val‖) • (⟨0, 0, 1, 0⟩ : ℍ)

theorem liftDisk_ne (z : Disk) : liftDisk z ≠ 0 := by
  intro h
  have hz : (z : ℂ) = 0 := by
    apply Complex.ext
    · simpa [liftDisk] using congrArg (fun q : ℍ ↦ q.re) h
    · simpa [liftDisk] using congrArg (fun q : ℍ ↦ q.imI) h
  have := congrArg (fun q : ℍ ↦ q.imJ) h
  simp [liftDisk, hz] at this

theorem continuous_liftDisk : Continuous liftDisk :=
  (continuous_complex.comp continuous_subtypeVal).add
    ((continuous_const.sub continuous_subtypeVal.norm).smul continuous_const)

/-- The radial filling, given by an extra quaternionic coordinate. -/
def fill : C(Disk, Q) where
  toFun z := ⟨NormedSpace.normalize (liftDisk z), mem_sphere_zero_iff_norm.mpr
    (norm_normalize (liftDisk_ne z))⟩
  continuous_toFun := ((continuous_liftDisk.norm.inv₀
    (fun z ↦ norm_ne_zero_iff.mpr (liftDisk_ne z))).smul continuous_liftDisk).subtype_mk _

@[simp]
theorem fill_rim (w : Circle) : fill (rim w) = scalar w := by
  apply Subtype.ext
  change NormedSpace.normalize (liftDisk (rim w)) = ((w : ℂ) : ℍ)
  have hl : liftDisk (rim w) = ((w : ℂ) : ℍ) := by simp [liftDisk]
  rw [hl, normalize_eq_self_of_norm_eq_one ((norm_complex w).trans w.norm_coe)]

@[simp]
theorem fill_one : fill 1 = 1 := by simpa using fill_rim 1

private def moveDisk (t : I) (z : Disk) : Disk :=
  ⟨(1 - (t : ℝ)) • z.val + (t : ℝ) • (1 : ℂ),
    convex_closedBall (0 : ℂ) 1 z.property (mem_closedBall_zero_iff.mpr norm_one.le)
      (sub_nonneg.mpr t.property.2) t.property.1 (sub_add_cancel _ _)⟩

private theorem continuous_moveDisk : Continuous (uncurry moveDisk) :=
  (((continuous_const.sub continuous_fst.subtypeVal).smul continuous_snd.subtypeVal).add
    (continuous_fst.subtypeVal.smul continuous_const)).subtype_mk _

/-- Contract any disk-valued map after filling. -/
theorem fill_null {Z : Type} [TopologicalSpace Z] (g : C(Z, Disk)) :
    (fill.comp g).Homotopic 1 := by
  have h0 (z : Disk) : moveDisk 0 z = z := by
    apply Subtype.ext
    simp [moveDisk]
  have h1 (z : Disk) : moveDisk 1 z = 1 := by
    apply Subtype.ext
    simp [moveDisk]
  refine ⟨⟨⟨fun p ↦ fill (moveDisk p.1 (g p.2)), fill.continuous.comp
    (continuous_moveDisk.comp (continuous_fst.prodMk (g.continuous.comp continuous_snd)))⟩,
      fun z ↦ ?_, fun z ↦ ?_⟩⟩
  · exact congrArg fill (h0 _)
  · exact (congrArg fill (h1 _)).trans fill_one

end TopologyByExample.MaltsevCompact
