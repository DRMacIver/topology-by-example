/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.ForbiddenTriples.Games
import all TopologyByExample.ForbiddenTriples.Games
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.MetaLindelofPoints
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.TinyBundle057
import Mathlib.Tactic.TypeStar

/-!
# Compact neighbourhoods at closed points

In a pseudonormal core-compact space every open neighbourhood of a closed point
contains a compact closed neighbourhood. If each point specialises to a closed point,
this gives local relative compactness throughout the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CoreCompactSpace

variable {X : Type*} [TopologicalSpace X] [CoreCompactSpace X] [PseudonormalSpace X]

/-- Every open neighbourhood of a closed point contains the compact closure of a smaller
open neighbourhood. -/
theorem exists_isOpen_isCompact_closure_of_closedPoint {y : X} (hy : IsClosed ({y} : Set X))
    {U : Set X} (ho : IsOpen U) (hyU : y ∈ U) :
    ∃ W : Set X, IsOpen W ∧ y ∈ W ∧ closure W ⊆ U ∧ IsCompact (closure W) := by
  obtain ⟨V, hv, hyv, hway⟩ := exists_wayBelowOpen U ho y hyU
  obtain ⟨W, Z, hw, hz, hyw, hvz, hd⟩ := PseudonormalSpace.out (countable_singleton y)
    hy hv.isClosed_compl (disjoint_compl_right.mono_left (singleton_subset_iff.mpr hyv))
  have hsub : closure W ⊆ V := by
    simpa only [compl_compl] using ((hd.closure_left hz).mono_right hvz).subset_compl_right
  exact ⟨W, hw, hyw rfl, hsub.trans hway.1,
    SatQ.isCompact_of_wayBelowOpen hway hsub (ho.sdiff isClosed_closure)⟩

/-- A single closed point rules out nowhere local compactness. -/
theorem not_nowhereLocallyCompact_of_hasClosedPoint [HasClosedPoint X] :
    ¬ NowhereLocallyCompactSpace X := by
  obtain ⟨y, hy⟩ := HasClosedPoint.exists_isClosed (X := X)
  obtain ⟨W, hw, hyw, _, hc⟩ :=
    exists_isOpen_isCompact_closure_of_closedPoint hy isOpen_univ (mem_univ y)
  have hn : (interior (closure W)).Nonempty :=
    ⟨y, interior_maximal subset_closure hw hyw⟩
  exact fun h ↦ hn.ne_empty (h.out _ hc)

/-- An open neighbourhood of a closed specialisation is a neighbourhood of the original
point as well. -/
theorem locallyRelativelyCompact_of_closedPoints
    (h : ∀ x : X, ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X)) :
    LocallyRelativelyCompactSpace X := by
  constructor
  intro x
  obtain ⟨y, hxy, hy⟩ := h x
  obtain ⟨W, hw, hyw, _, hc⟩ :=
    exists_isOpen_isCompact_closure_of_closedPoint hy isOpen_univ (mem_univ y)
  exact ⟨W, hw, (specializes_iff_mem_closure.mpr hxy).mem_open hw hyw, hc⟩

/-- Countable metacompactness and the meta-Lindelöf property give compact point closures,
which in a T₀ space contain closed points. -/
theorem locallyRelativelyCompact_of_t0_meta_countablyMetacompact [T0Space X]
    [MetaLindelofSpace X] [CountablyMetacompactSpace X] : LocallyRelativelyCompactSpace X :=
  locallyRelativelyCompact_of_closedPoints fun x ↦ closedPoint_of_compact_closure_singleton x
    (isCompact_closure_singleton_of_meta_countablyMetacompact x)

/-- Submetacompactness also gives compact point closures, hence local relative compactness
in a pseudonormal core-compact T₀ space. -/
theorem locallyRelativelyCompact_of_t0_submetacompact [T0Space X] [SubmetacompactSpace X] :
    LocallyRelativelyCompactSpace X :=
  locallyRelativelyCompact_of_closedPoints fun x ↦ closedPoint_of_compact_closure_singleton x
    (isCompact_closure_singleton_of_submetacompact x)

/-- A D-space supplies a closed point in every point closure, with no separation axiom. -/
theorem locallyRelativelyCompact_of_dSpace (hd : VanDouwenDSpace X) :
    LocallyRelativelyCompactSpace X := by
  apply locallyRelativelyCompact_of_closedPoints
  intro x
  obtain ⟨y, hy, hxy⟩ := ForbiddenTriples.closed_specialization X hd x
  exact ⟨y, hxy, hy⟩

end TopologyByExample.CoreCompactSpace
