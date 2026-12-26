/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionHomotopy
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Topology.Homotopy.Path
import TopologyByExample.Theorems.HomologyPairs

/-!
# Contractions of spaces of repeated orbits

An arbitrary neighbourhood still sees every point of the factor through
some projection. Even semilocal contractibility therefore forces the whole
factor to be contractible.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

open ContinuousMap LocalHomotopy

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Contract all coordinate maps to the entries of one fixed tuple. -/
theorem null_of_coordinates [Nonempty (Space X)] [PathConnectedSpace X] (f : C(Y, Space X))
    (h : ∀ i, ((⟨project i, continuous_project i⟩ : C(Space X, X)).comp f).Nullhomotopic) :
    f.Nullhomotopic := by
  obtain ⟨z⟩ := ‹Nonempty (Space X)›
  refine ⟨z, (homotopic_iff _ _).mpr fun i ↦ ?_⟩
  obtain ⟨p, hp⟩ := h i
  obtain ⟨γ⟩ := PathConnectedSpace.joined p (z.val i)
  exact hp.trans ⟨γ.toHomotopyConst⟩

variable [Nonempty (Space X)]

/-- A nonempty repetition space of a contractible factor contracts. -/
theorem contractible (h : ContractibleSpace X) : ContractibleSpace (Space X) := by
  apply (contractible_iff_id_nullhomotopic _).mpr
  apply null_of_coordinates
  intro i
  exact (id_nullhomotopic X).comp_left ⟨project i, continuous_project i⟩

/-- Even one neighbourhood with nullhomotopic inclusion contracts the factor. -/
theorem contractible_of_semi (h : SemiContractible (Space X)) : ContractibleSpace X := by
  obtain ⟨x⟩ := ‹Nonempty (Space X)›
  obtain ⟨V, hv, hn⟩ := h x
  obtain ⟨i, hi⟩ := exists_line x hv
  let u : C(X, V) := ⟨fun p ↦ ⟨line x i p, hi p⟩, (continuous_line x i).subtype_mk _⟩
  let v : C(Space X, X) := ⟨project i, continuous_project i⟩
  apply (contractible_iff_id_nullhomotopic X).mpr
  convert! (hn.comp_left u).comp_right v using 1
  ext p
  exact (project_line x i p).symm

/-- Semilocal contractibility is equivalent to contractibility of the factor. -/
theorem semi_iff : SemiContractible (Space X) ↔ ContractibleSpace X := by
  refine ⟨contractible_of_semi, fun h ↦ ?_⟩
  have := contractible h
  exact semi_of_weak weak_of_contractible

/-- Contractibility is equivalent to contractibility of the factor. -/
theorem contractible_iff : ContractibleSpace (Space X) ↔ ContractibleSpace X :=
  ⟨fun _ ↦ contractible_of_semi (semi_of_weak weak_of_contractible), contractible⟩

/-- Weak contractibility is also detected on the factor. -/
theorem weakContractible_iff : WeakContractible (Space X) ↔ WeakContractible X := by
  obtain ⟨x⟩ := ‹Nonempty (Space X)›
  constructor
  · intro h
    refine ⟨⟨x.val 0⟩, fun n f ↦ ?_⟩
    let u : C(X, Space X) := ⟨line x 0, continuous_line x 0⟩
    let v : C(Space X, X) := ⟨project 0, continuous_project 0⟩
    exact (h.2 n (u.comp f)).comp_right v
  intro h
  have := simplyConnected_of_weak h
  exact ⟨⟨x⟩, fun n f ↦ null_of_coordinates f fun _ ↦ h.2 n _⟩

end TopologyByExample.OrbitRepetition
