/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CountableCompactSubsets
import Mathlib.Analysis.Real.Cardinality

/-!
# Injective paths and countable compact sets

An injective path would give a compact set of cardinality continuum.
Applying the obstruction on open neighbourhoods gives discreteness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CompactSetsCountable

variable {X : Type*} [TopologicalSpace X]

/-- An injectively path connected space with only countable compact sets
has at most one point. -/
theorem subsingleton [InjectivelyPathConnectedSpace X] (h : CompactSetsCountable X) :
    Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra hne
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hne
  have hc : Countable unitInterval :=
    countable_univ_iff.mp (h.of_injective p.continuous hp _ isCompact_univ)
  exact Cardinal.aleph0_lt_continuum.not_ge
    (Cardinal.mk_unitInterval ▸ Cardinal.mk_le_aleph0_iff.mpr hc)

/-- The local version forces each point to have an open singleton. -/
theorem discrete [LocallyInjectivelyPathConnectedSpace X] (h : CompactSetsCountable X) :
    DiscreteTopology X := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  obtain ⟨U, ho, hx, _, ha⟩ :=
    LocallyInjectivelyPathConnectedSpace.exists_open x univ isOpen_univ (mem_univ x)
  have hs : Subsingleton U :=
    (h.of_injective continuous_subtypeVal (Subtype.val_injective (p := (· ∈ U)))).subsingleton
  have he : U = {x} := eq_singleton_iff_unique_mem.mpr
    ⟨hx, fun y hy ↦ congrArg Subtype.val (hs.elim ⟨y, hy⟩ ⟨x, hx⟩)⟩
  exact he ▸ ho

end TopologyByExample.CompactSetsCountable

end
