/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinTests
public import TopologyByExample.Spaces.VerticalBernsteinComplete

/-!
# Tasks supported by finite matches

Requirements on a motion need hold nearby only on motions preserving the enlarged table.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

/-- Every recorded pair is allowed. -/
def Legal (A : Set (V × V)) (T : Table) : Prop := ∀ p ∈ T, p ∈ A

/-- Densely attainable requirements that then persist near the chosen motion
as long as it keeps its new matches. -/
def Task (m : Mode) (A : Set (V × V)) (E : Set Motion) : Prop :=
  ∀ ⦃T U f⦄, Room m T U f → Legal A T →
    ∃ W ⊇ T, ∃ g, Room m W U g ∧ Legal A W ∧ ∀ᶠ h in 𝓝 g, Fits h W → h ∈ E

variable {m : Mode} {A : Set (V × V)} {E : Set Motion}

theorem task_open (he : IsOpen E) (h : ∀ {T U f}, Room m T U f → Legal A T →
    ∃ g ∈ E, Room m T U g) : Task m A E := by
  intro T U f hr hl
  obtain ⟨g, hg, hh⟩ := h hr hl
  exact ⟨T, Finset.Subset.refl _, g, hh, hl, mem_of_superset (he.mem_nhds hg) fun _ he' _ ↦ he'⟩

theorem task_univ (m : Mode) (A : Set (V × V)) : Task m A univ :=
  task_open isOpen_univ fun hr _ ↦ ⟨_, trivial, hr⟩

/-- Data retained between two consecutive tasks. -/
structure Stage (m : Mode) (A : Set (V × V)) where
  /-- The table. -/
  T : Table
  /-- A motion meeting its requirements. -/
  f : Motion
  /-- An open neighbourhood. -/
  U : Set Motion
  room : Room m T U f
  legal : Legal A T

/-- Nest the neighbourhoods and preserve each previous table. -/
def Advance (s t : Stage m A) : Prop := s.T ⊆ t.T ∧ t.U ⊆ s.U

/-- The task persists up to the boundary among motions satisfying the matches. -/
def Secures (s : Stage m A) (E : Set Motion) : Prop :=
  ∀ h ∈ closure s.U, Fits h s.T → h ∈ E

theorem advance_task (s : Stage m A) (he : Task m A E)
    (N : Motion → Set Motion) (hn : ∀ f, N f ∈ 𝓝 f) :
    ∃ t, Advance s t ∧ Secures t E ∧ t.U ⊆ N t.f := by
  obtain ⟨W, hw, g, hr, hl, hk⟩ := he s.room s.legal
  have h : {u | Fits u W → u ∈ E} ∩ (s.U ∩ N g) ∈ 𝓝 g :=
    inter_mem hk (inter_mem (hr.openU.mem_nhds hr.mem) (hn g))
  obtain ⟨V, ⟨hv, hc⟩, hs⟩ := (closed_nhds_basis g).mem_iff.mp h
  have hi := mem_interior_iff_mem_nhds.mpr hv
  have ht : Room m W (interior V) g := ⟨hr.ok, hr.fits, isOpen_interior, hi⟩
  refine ⟨⟨W, g, interior V, ht, hl⟩, ⟨hw, ?_⟩, ?_, ?_⟩
  · exact fun _ hh ↦ (hs (interior_subset hh)).2.1
  · exact fun _ hh ↦ (hs (closure_minimal interior_subset hc hh)).1
  · exact fun _ hh ↦ (hs (interior_subset hh)).2.2

end TopologyByExample.VerticalBernstein
