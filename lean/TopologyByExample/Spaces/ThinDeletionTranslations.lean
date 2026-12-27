/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionLift
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# Translations of the original space act without fixed points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

/-- A fixed-point-free homeomorphism survives any of the bounded refinements. -/
theorem carries_symmetry (h : ¬HomeomorphismFixedPointProperty X) :
    ¬HomeomorphismFixedPointProperty (Space X κ) :=
  fun hh ↦ h ⟨fun e ↦ by
    obtain ⟨x, hx⟩ := hh.out (lift κ e)
    exact ⟨IdealRefinement.toBase x, congrArg IdealRefinement.toBase hx⟩⟩

theorem no_fixed [Nontrivial X] [AdmitsTopologicalGroupStructure X] :
    ¬HomeomorphismFixedPointProperty (Space X κ) := by
  apply carries_symmetry
  intro h
  have : Subsingleton X := HomeoGroups.admitsGroup_hfpp_subsingleton
  obtain ⟨x, y, he⟩ := exists_pair_ne X
  exact he (Subsingleton.elim _ _)

theorem plane_group : AdmitsTopologicalGroupStructure (ℝ × ℝ) :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

theorem torus_group : AdmitsTopologicalGroupStructure (Circle × Circle) :=
  ⟨inferInstance, inferInstance⟩

end TopologyByExample.ThinDeletion
