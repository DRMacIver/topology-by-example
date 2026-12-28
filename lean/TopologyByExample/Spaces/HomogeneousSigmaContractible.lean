/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaLines
public import TopologyByExample.Spaces.HomogeneousSigmaSupports
public import TopologyByExample.Spaces.HomogeneousSigmaPointed
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Semilocal contractions and the base tuple

A nullhomotopy defined near the base traces a path supported on a
countable set of coordinates. Projecting onto a line outside that set
produces a contraction fixing any prescribed point of the factor.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

open ContinuousMap LocalHomotopy

variable {X I : Type*} [TopologicalSpace X] [Uncountable I] [T1Space X]

/-- A semilocal contraction at the base yields pointed contractions in the factor. -/
theorem pointed_of_semi (h : SemiContractible (Space X I)) : Pointed X := by
  let x : Space X I := base Prod.fst
  obtain ⟨V, hv, z, ⟨H⟩⟩ := h x
  let x' : V := ⟨x, mem_of_mem_nhds hv⟩
  obtain ⟨C, hc, hs⟩ :=
    separable_support (H.continuous.comp (continuous_id.prodMk (continuous_const (y := x'))))
  intro a
  obtain ⟨i, hi, hl⟩ := exists_line x hv a hc
  let j := (a, i)
  let u : X → V := fun y ↦ ⟨line x j y, hl y⟩
  have hu : Continuous u := (continuous_line x j).subtype_mk _
  have ha : u a = x' := Subtype.ext (line_project x j)
  have ht (t : unitInterval) : project j (H (t, x')) = a := hs t j hi
  have hz : project j z = a :=
    (congrArg (project j) (H.map_one_left x')).symm.trans (ht 1)
  refine ⟨{
    toFun := fun p ↦ project j (H (p.1, u p.2))
    continuous_toFun := (continuous_project j).comp
      (H.continuous.comp (continuous_fst.prodMk (hu.comp continuous_snd)))
    map_zero_left := fun y ↦ (congrArg (project j) (H.map_zero_left (u y))).trans
      (project_line x j y)
    map_one_left := fun y ↦ (congrArg (project j) (H.map_one_left (u y))).trans hz
    prop' := ?_
  }⟩
  rintro t y (rfl : y = a)
  change project j (H (t, u y)) = y
  rw [ha]
  exact ht t

theorem semi_iff : SemiContractible (Space X I) ↔ Pointed X := by
  refine ⟨pointed_of_semi, fun h ↦ ?_⟩
  have : ContractibleSpace (Space X I) := PointedContractions.contractible (pointed h)
  exact semi_of_weak weak_of_contractible

theorem contractible_iff : ContractibleSpace (Space X I) ↔ Pointed X :=
  ⟨fun _ ↦ pointed_of_semi (I := I) (semi_of_weak weak_of_contractible),
    fun h ↦ PointedContractions.contractible (pointed h)⟩

theorem pointed_iff : Pointed (Space X I) ↔ Pointed X :=
  ⟨fun h ↦ contractible_iff.mp (PointedContractions.contractible h), pointed⟩

end TopologyByExample.HomogeneousSigma
