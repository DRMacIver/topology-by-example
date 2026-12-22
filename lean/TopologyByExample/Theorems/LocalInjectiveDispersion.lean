/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionOpenCovers
public import TopologyByExample.Theorems.IsolatedInjectivePaths
import Mathlib.Tactic.TypeStar

/-!
# Dispersion sets in locally injectively path connected spaces

The isolated points are open components. Under either weak Lindelöfness
or countable extent, there are at most countably many of them. Adjoining
them to a countable dispersion set gives a countable dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.LocallyInjectivelyPathConnectedSpace

variable {X : Type*} [TopologicalSpace X] [LocallyInjectivelyPathConnectedSpace X]

private theorem component_eq {x y : X} (hy : IsOpen ({y} : Set X))
    (h : y ∈ connectedComponent x) : x = y := by
  have hc : IsClopen ({y} : Set X) :=
    ⟨isClosed_singleton_of_locallyInjectivelyPathConnected hy, hy⟩
  exact hc.connectedComponent_subset rfl (connectedComponent_eq h ▸ mem_connectedComponent)

variable [HasCountableDispersionSet X]

private theorem separable_of_countable_isolated (hi : {x : X | IsOpen ({x} : Set X)}.Countable) :
    SeparableSpace X := by
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  refine ⟨⟨_, hc.union hi, dense_iff_inter_open.mpr ?_⟩⟩
  rintro U ho ⟨x, hx⟩
  by_cases hm : (U ∩ D).Nonempty
  · exact hm.mono (inter_subset_inter_right _ subset_union_left)
  exact ⟨x, hx, Or.inr (DispersionOpenCovers.isolated hd ho hx hm)⟩

/-- With a countable dispersion set, weak Lindelöfness yields separability. -/
theorem separable_of_weaklyLindelof [WeaklyLindelofSpace X] : SeparableSpace X := by
  obtain ⟨s, hs, hd⟩ := WeaklyLindelofSpace.elim (connectedComponent : X → Set X)
    (fun _ ↦ isOpen_connectedComponent) fun x ↦ ⟨x, mem_connectedComponent⟩
  apply separable_of_countable_isolated
  refine hs.mono fun x hx ↦ ?_
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hd.mem_of_isOpen_singleton hx)
  exact component_eq hx hxy ▸ hy

/-- With a countable dispersion set, countable extent yields separability. -/
theorem separable_of_countableExtent (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    SeparableSpace X := by
  apply separable_of_countable_isolated
  by_contra hn
  obtain ⟨x, hx⟩ := he _ hn
  obtain ⟨y, ⟨hy, hi⟩, hne⟩ := accPt_iff_nhds.mp hx (connectedComponent x)
    (isOpen_connectedComponent.mem_nhds mem_connectedComponent)
  exact hne (component_eq hi hy).symm

end TopologyByExample.LocallyInjectivelyPathConnectedSpace
