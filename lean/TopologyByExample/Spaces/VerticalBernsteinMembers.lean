/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinOpenPart
public import TopologyByExample.Spaces.VerticalBernsteinSigma
public import TopologyByExample.Spaces.VerticalBernsteinSections
public import TopologyByExample.Spaces.CDHBernsteinInstances

/-!
# A homogeneous open section

The complement of zero is stable under multiplication by any nonzero scalar.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open CDHBernstein Cardinal

/-- Delete zero from the base. -/
def nonzero : Set ℂ := {z | z ≠ 0}

/-- The colour is the first set of a completed construction. -/
def Managed (X : Set V) : Prop := ∃ p : Position, Complete p ∧ p.P = X

/-- Choose a managed colour under the continuum hypothesis. -/
noncomputable def chosen (ch : continuum.{0} = ℵ₁) : Color V :=
  ⟨(complete_exists ch).choose.P, (complete_exists ch).choose_spec.bernstein⟩

theorem chosen_managed (ch : continuum.{0} = ℵ₁) : Managed (chosen ch).val :=
  ⟨_, (complete_exists ch).choose_spec, rfl⟩

theorem nonzero_stable : ScaleStable nonzero :=
  ⟨fun h ↦ h rfl, fun c _ _ _ _ ↦ mul_ne_zero_iff_left c.ne_zero⟩

theorem nonzero_sigma : RadialMore.SigmaConnected nonzero :=
  (section_sigma (fixed V).property).mp (off_sigma (fixed V).property)

theorem nonzero_connected : PreconnectedSpace nonzero := by
  have := nonzero_sigma
  exact RadialMore.connected

theorem nonzero_open : IsOpen nonzero := isOpen_ne_fun continuous_id continuous_const

theorem nonzero_local : LocallyConnectedSpace nonzero := nonzero_open.locallyConnectedSpace

theorem nonzero_baire : BaireSpace nonzero := nonzero_open.baireSpace

variable {X : Set V} {S : Set ℂ}

theorem Managed.homogeneous (h : Managed X) (hs : ScaleStable S) :
    HomogeneousSpace (sectionSet X S) := by
  obtain ⟨p, hp, rfl⟩ := h
  exact hp.homogeneous_section hs

theorem Managed.not_cdh (h : Managed X) (hs : S = nonzero) :
    ¬CountableDenseHomogeneousSpace (sectionSet X S) := by
  obtain ⟨p, hp, rfl⟩ := h
  subst S
  exact hp.not_cdh

end TopologyByExample.VerticalBernstein
