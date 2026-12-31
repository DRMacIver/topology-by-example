/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecUniqueLimits
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Punctiformity from compact sets with few nonisolated points

In a T₁ space a nontrivial connected set contains no isolated point of the
ambient space. Apply the compact set bound for nodec spaces with unique limits.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- If a compact set contains only finitely many points nonisolated in the
ambient T₁ space, it cannot be a nontrivial connected set. -/
theorem punctiform_of_finite_nonisolated [T1Space X]
    (h : ∀ K : Set X, IsCompact K → {x ∈ K | ¬IsOpen ({x} : Set X)}.Finite) :
    PunctiformSpace X := by
  refine ⟨fun K hk hc ↦ ?_⟩
  by_cases hi : ∃ x ∈ K, IsOpen ({x} : Set X)
  · obtain ⟨x, hx, ho⟩ := hi
    have hs := hc.subset_isClopen (show IsClopen {x} from ⟨isClosed_singleton, ho⟩)
      ⟨x, hx, rfl⟩
    exact fun a ha b hb ↦ (show a = x from hs ha).trans (show b = x from hs hb).symm
  exact hc.isDiscrete_iff_subsingleton.mp ((h K hk).subset
    (fun x hx ↦ ⟨hx, fun ho ↦ hi ⟨x, hx, ho⟩⟩)).isDiscrete

/-- The compact nonisolated point theorem applies to connected sets of any kind. -/
theorem NodecSpace.punctiform_of_unique [UniqueSequentialLimitsSpace X]
    (h : NodecSpace X) : PunctiformSpace X := by
  have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
  exact punctiform_of_finite_nonisolated fun _ hk ↦
    h.finite_nonisolated_of_unique hk (fun _ hx ↦ hx.1) (fun _ hx ↦ hx.2)

end TopologyByExample
