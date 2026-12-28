/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Match
public import TopologyByExample.Theorems.DendriteC2.Reassembly

/-!
# Dendrites determined by their two-component hyperspace

For dendrites with closed endpoint sets this result is due to
Herrera-Carrasco, Illanes, López and Macías-Romero, *Dendrites with
unique hyperspace C₂(X)*, Topology Appl. 156 (2009), 549–557. See also
Illanes, *Dendrites with unique hyperspace C₂(X), II*, Topology Proc.
34 (2009), 77–96, Theorem 3.1. We recognize the regular part by a
five-cube test, detect the singleton branch points and their incident
edges, and extend over the resulting null family of arcs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory

namespace TopologyByExample.DendriteC2

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem trivial_member [Subsingleton X] (K L : Member X) : K = L := by
  have h (M : Member X) : M.val = univ := by
    obtain ⟨x, hx⟩ := M.nonempty
    exact eq_univ_of_forall fun y ↦ Subsingleton.elim x y ▸ hx
  exact Member.ext ((h K).trans (h L).symm)

private theorem trivial_case [Subsingleton X] [Nonempty X] [Tree Y]
    (e : Member X ≃ₜ Member Y) : Nonempty (X ≃ₜ Y) := by
  have : Subsingleton Y :=
    ⟨fun y z ↦ Member.injective_single (e.symm.injective (trivial_member _ _))⟩
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  exact ⟨{ toFun := fun _ ↦ y
           invFun := fun _ ↦ x
           left_inv := fun _ ↦ Subsingleton.elim _ _
           right_inv := fun _ ↦ Subsingleton.elim _ _
           continuous_toFun := continuous_const
           continuous_invFun := continuous_const }⟩

/-- A homeomorphism of two-component hyperspaces implies a homeomorphism
of the underlying trees when both leaf sets are closed. -/
theorem uniqueness [ClosedEnds X] [ClosedEnds Y] (e : Member X ≃ₜ Member Y) :
    Nonempty (X ≃ₜ Y) := by
  rcases subsingleton_or_nontrivial X with hx | hx
  · exact trivial_case e
  rcases subsingleton_or_nontrivial Y with hy | hy
  · exact (trivial_case e.symm).map Homeomorph.symm
  by_cases h : (branches X).Nonempty
  · obtain ⟨a, σ, hm⟩ := match_incidence e h
    exact reassemble h a σ hm
  obtain ⟨s⟩ := branchless_arc h
  obtain ⟨t⟩ := branchless_arc (X := Y) (fun h' ↦ h (has_branch e.symm h'))
  exact ⟨s.symm.trans t⟩

end TopologyByExample.DendriteC2
