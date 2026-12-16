/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiCollectionMore
public import Mathlib.Topology.DiscreteSubset

/-!
# Existence and absence of closed points

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a nonempty locally relatively compact T₀ space, specialise any point to a closed one. -/
theorem hasClosedPoint_of_locallyRelativelyCompact [LocallyRelativelyCompactSpace X] [T0Space X]
    (hne : ¬ IsEmpty X) : HasClosedPoint X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  obtain ⟨p, hp, -⟩ := closed_specialization x
  exact ⟨p, hp⟩

/-- With no closed points, there are no nonempty closed discrete subsets. -/
theorem limitPointCompact_of_no_closed_point (hn : ¬ HasClosedPoint X) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro s hs
  by_contra! h
  obtain ⟨hc, hd⟩ := isClosed_and_isDiscrete_iff_forall_not_accPt.mpr h
  obtain ⟨x, hx⟩ := hs.nonempty
  exact hn ⟨x, isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr hx) hd hc⟩

end TopologyByExample
