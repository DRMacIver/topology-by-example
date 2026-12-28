/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubmaximalFiltered
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Separation.Connected

/-!
# Compact connected sets in submaximal spaces

A nontrivial connected subset of a T₁ space consists of nonisolated
points, of which there are only finitely many in each compact subset
of a submaximal space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

/-- Every T₁ submaximal space is punctiform. -/
theorem SubmaximalSpace.punctiform {X : Type*} [TopologicalSpace X] [T1Space X]
    (h : SubmaximalSpace X) : PunctiformSpace X := by
  refine ⟨fun K hk hc ↦ Set.not_nontrivial_iff.mp fun hn ↦ ?_⟩
  refine hc.infinite_of_nontrivial hn (h.finite_nonisolated hk Subset.rfl ?_)
  intro x hx ho
  have hs : K ⊆ {x} := hc.subset_isClopen ⟨isClosed_singleton, ho⟩ ⟨x, hx, rfl⟩
  exact hn.not_subsingleton (subsingleton_singleton.anti hs)

end TopologyByExample
