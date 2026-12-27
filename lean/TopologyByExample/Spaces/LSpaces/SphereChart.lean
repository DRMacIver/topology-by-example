/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Compactification.OnePoint.Sphere
public import TopologyByExample.Spaces.FilippovDisk
public import TopologyByExample.Spaces.LSpaces.Collapse

/-!
# The open disk chart and its Luzin set

Identify the two-sphere with the one-point compactification of the open unit disk.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology OnePoint Cardinal TopologicalSpace

namespace TopologyByExample.FilippovSphere

open FilippovDiskConstructions

/-- The two-sphere. -/
abbrev S2 := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1

/-- The open disk as a subset of the closed disk. -/
def disk : Set ClosedDisk := {x | x.val ∈ Metric.ball (0 : ℂ) 1}

theorem isOpen_disk : IsOpen disk :=
  Metric.isOpen_ball.preimage continuous_subtypeVal

/-- The identity between two representations of the open disk. -/
def toOpenDisk : disk ≃ₜ OpenDisk where
  toFun x := ⟨x.val.val, x.property⟩
  invFun x := ⟨⟨x.val, Metric.ball_subset_closedBall x.property⟩, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

/-- Send the point at infinity to the missing pole of a stereographic chart. -/
def sphereEquiv : OnePoint disk ≃ₜ S2 :=
  (toOpenDisk.trans Homeomorph.unitBall.symm).onePointCongr.trans
    (onePointEquivSphereOfFinrankEq (V := ℂ) (ι := Fin 3) (by simp))

/-- A parametrization of the sphere minus a point. -/
def chart : OpenDisk → S2 := fun x ↦ sphereEquiv (toOpenDisk.symm x)

theorem isOpenEmbedding_chart : IsOpenEmbedding chart :=
  sphereEquiv.isOpenEmbedding.comp (OnePoint.isOpenEmbedding_coe.comp
    toOpenDisk.symm.isOpenEmbedding)

/-- The Luzin set in the sphere to be resolved. -/
def luzin (h : continuum.{0} = aleph 1) : Set S2 := chart '' luzinOpenDisk h

theorem isLuzinSet_luzin (h : continuum.{0} = aleph 1) : IsLuzinSet (luzin h) := by
  have hL := isLuzinSet_luzinOpenDisk h
  have e := isOpenEmbedding_chart
  refine ⟨fun hc ↦ hL.not_countable
    (countable_of_injective_of_countable_image e.injective.injOn hc), fun M hM ↦ ?_⟩
  have hc := hL.countable_inter _
    (hM.preimage_of_isOpenMap e.continuous e.isOpenMap)
  refine (hc.image chart).mono ?_
  rintro _ ⟨⟨x, hx, rfl⟩, hxM⟩
  exact ⟨x, ⟨hx, hxM⟩, rfl⟩

end TopologyByExample.FilippovSphere
