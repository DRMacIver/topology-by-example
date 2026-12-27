/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Coloring
import Mathlib.Topology.Compactness.Lindelof

/-!
# Local compactness forces all cuts on matchings containing the generators

Realization of the indicator cuts makes the endpoint pairs closed
discrete. The compact-exhaustion argument then realizes every target,
including the indicator of any single edge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

variable {X : Type*} [TopologicalSpace X] [ZeroDimensionalSpace X] [T2Space X]
  [LocallyCompactSpace X] [SecondCountableTopology X] {p q : Coordinate → X}

theorem Matching.all_cuts_of_subgroup (h : Matching p q)
    (hs : (subgroup : Set Bits) ⊆ cutSet p q) : cutSet p q = univ := by
  obtain ⟨hc, hd⟩ := closed_discrete_pairs hs
  exact h.all_cuts hc hd

theorem Matching.singleton_cut (h : Matching p q)
    (hs : (subgroup : Set Bits) ⊆ cutSet p q) (i : Coordinate) :
    ∃ f : X → Scalar, Continuous f ∧ support (delta p q f) = {i} := by
  classical
  obtain ⟨f, hf, he⟩ := (show mark {i} ∈ cutSet p q from
    (h.all_cuts_of_subgroup hs).symm ▸ mem_univ _)
  refine ⟨f, hf, ?_⟩
  rw [he]
  ext j
  by_cases h : j = i <;> simp [mark_apply, h]

end TopologyByExample.ConnectedCuts.Boolean
