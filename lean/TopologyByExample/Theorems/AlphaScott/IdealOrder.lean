/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScott.IdealBasis
public import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Directed completeness in the ideal model

A directed set containing only ideals has its union as supremum.
A directed set meeting a leaf has a greatest element.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Order Topology

namespace TopologyByExample.Alpha.ScottLadder

open Point

variable {X : Type*} {V : OmegaOne → Set X} {D : Set (Point V)}

/-- The union of a directed family of ideals is another ideal of stages. -/
theorem isIdeal_union (hne : D.Nonempty) (hd : DirectedOn SpecLE D)
    (hn : ∀ p ∈ D, ∃ I, p = node I) :
    Order.IsIdeal (⋃ p ∈ D, active p) := by
  constructor
  · intro a b hab hb
    obtain ⟨p, hp, h⟩ := mem_iUnion₂.mp hb
    exact mem_iUnion₂.mpr ⟨p, hp, active_lower p hab h⟩
  · obtain ⟨p, hp⟩ := hne
    obtain ⟨I, rfl⟩ := hn _ hp
    obtain ⟨a, ha⟩ := I.nonempty
    exact ⟨a, mem_iUnion₂.mpr ⟨_, hp, ha⟩⟩
  intro a ha b hb
  obtain ⟨p, hp, hp'⟩ := mem_iUnion₂.mp ha
  obtain ⟨q, hq, hq'⟩ := mem_iUnion₂.mp hb
  obtain ⟨r, hr, hpr, hqr⟩ := hd p hp q hq
  obtain ⟨I, rfl⟩ := hn r hr
  obtain ⟨c, hc, hac, hbc⟩ := I.directed _ (active_mono hpr hp') _ (active_mono hqr hq')
  exact ⟨c, mem_iUnion₂.mpr ⟨_, hr, hc⟩, hac, hbc⟩

/-- A nonempty directed family of points has a supremum in its closure. -/
theorem directed_lub (hne : D.Nonempty) (hd : DirectedOn SpecLE D) :
    ∃ p, IsSpecLUB D p ∧ p ∈ closure D := by
  by_cases he : ∃ y, leaf y ∈ D
  · obtain ⟨y, hy⟩ := he
    refine ⟨leaf y, ⟨fun p hp ↦ ?_, fun _ h ↦ h _ hy⟩, subset_closure hy⟩
    obtain ⟨q, -, hpq, hyq⟩ := hd p hp _ hy
    exact eq_of_leaf hyq ▸ hpq
  have hn : ∀ p ∈ D, ∃ I, p = node I := by
    rintro (I | y) hp
    · exact ⟨I, rfl⟩
    exact (he ⟨y, hp⟩).elim
  let I := (isIdeal_union hne hd hn).toIdeal
  refine ⟨node I, ⟨fun q hq ↦ ?_, fun q hq ↦ ?_⟩, ?_⟩
  · obtain ⟨J, rfl⟩ := hn _ hq
    exact node_le.mpr fun a ha ↦ mem_iUnion₂.mpr ⟨_, hq, ha⟩
  · apply node_le.mpr
    intro a ha
    obtain ⟨r, hr, hr'⟩ := mem_iUnion₂.mp (show a ∈ ⋃ p ∈ D, active p from ha)
    exact active_mono (hq r hr) hr'
  refine mem_closure_iff.mpr fun U ho hp ↦ ?_
  obtain ⟨a, ha, hs⟩ := ho I hp
  obtain ⟨r, hr, hr'⟩ := mem_iUnion₂.mp (show a ∈ ⋃ p ∈ D, active p from ha)
  exact ⟨r, hs hr', hr⟩

instance : DSpace (Point V) where
  t0 := inferInstance
  exists_lub_and_mem_closure _ := directed_lub

instance : ScottTopologySpace (Point V) := by
  have : CSpace (Point V) := cSpace_of_bSpace
  exact scottTopologySpace_of_cSpace_of_dSpace

instance : SoberSpace (Point V) := by
  have : CSpace (Point V) := cSpace_of_bSpace
  exact soberSpace_of_cSpace_of_dSpace

instance : WellFilteredSpace (Point V) := wellFilteredSpace_of_soberSpace

end TopologyByExample.Alpha.ScottLadder
