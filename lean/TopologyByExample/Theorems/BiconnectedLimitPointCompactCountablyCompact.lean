/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import TopologyByExample.Theorems.BiconnectedObstructions
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.LimitPointCompactClosedPoints
import TopologyByExample.Theorems.PreconnectedPairs
import TopologyByExample.Theorems.TinyBundle008

/-!
# Biconnected limit point compact spaces are countably compact

Every biconnected space in which every infinite subset has an accumulation point is countably
compact, with no separation axiom needed.

A point closure disjoint from a dispersion set is a singleton. Thus for a countably
compact dispersion set we can use the closed point criterion with that set of exceptions.
In a non-T₁ biconnected space any two distinct comparable points form a dispersion set.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
The proof via a dispersion set was written by Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every biconnected limit point compact space is countably compact. -/
theorem countablyCompactSpace_of_biconnectedSpace_of_limitPointCompact [BiconnectedSpace X]
    (hacc : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CountablyCompactSpace X := by
  by_cases h : T1Space X
  · exact countablyCompactSpace_of_limitPointCompact hacc
  rw [t1Space_iff_specializes_imp_eq] at h
  push Not at h
  obtain ⟨a, b, hab, hne⟩ := h
  have hp : IsPreconnected ({a, b} : Set X) := isPreconnected_pair_iff.mpr (Or.inl hab)
  have hd := BiconnectedSpace.isTotallyDisconnected_compl hp
    (fun hs ↦ hne (hs (mem_insert _ _) (mem_insert_of_mem _ rfl)))
  exact countablyCompact_of_limitPointCompact_dispersion
    ((finite_singleton b).insert a).isCompact.isCountablyCompact hd hacc

end TopologyByExample
