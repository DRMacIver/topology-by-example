/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.EndpointForest

/-!
# The obstruction with finitely many graph components

It suffices to count components which contain an edge. The other points
of the endpoint space may be numerous. No topology on the set of graph
components is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

variable {X I : Type*}

namespace Network

variable (d : Network X I)

/-- The components containing at least one labelled edge. -/
def edgeComponents : Set (Quotient (Relation.EqvGen.setoid d.step)) :=
  range fun i ↦ Quotient.mk (Relation.EqvGen.setoid d.step) (d.p i)

/-- One root selected from each component containing an edge. -/
def edgeRoots : Set X := Quotient.out '' d.edgeComponents

theorem endpoints_selected : range d.p ∪ range d.q ⊆ d.selected d.edgeRoots := by
  have h (i : I) : d.root (d.p i) ∈ d.edgeRoots :=
    ⟨_, mem_range_self i, rfl⟩
  rintro _ (⟨i, rfl⟩ | ⟨i, rfl⟩)
  · exact mem_iUnion₂.mpr ⟨_, h i, d.root_linked _⟩
  · exact mem_iUnion₂.mpr ⟨_, h i, show d.Linked _ _ from
      .trans _ _ _ (d.root_linked _) (d.linked_edge _)⟩

variable {d} [TopologicalSpace X] [FrechetUrysohnSpace X] [Infinite I]

theorem Carries.finite_components_cut (h : d.Carries) (hk : d.Kernel)
    (hf : d.edgeComponents.Finite) (hd : Dense (range d.p ∪ range d.q)) :
    d.SmallCut d.edgeRoots :=
  h.selected_cut hk (hf.image Quotient.out) (hd.mono d.endpoints_selected)

end Network

variable [TopologicalSpace X] [FrechetUrysohnSpace X]

theorem finite_components_cut {p q : Coordinate → X}
    (hh : (subgroup : Set Bits) ⊆ cutSet p q)
    (hk : ConstantKernel p q)
    (hf : (endpointNetwork p q).edgeComponents.Finite)
    (hd : Dense (range p ∪ range q)) :
    ∃ g ∈ cutSet p q, g ≠ 0 ∧ (support g).encard ≤ 2 := by
  obtain ⟨g, h, hn, hs, _⟩ := endpoint_small_cut
    ((carries_iff.mpr hh).finite_components_cut (kernel_iff.mpr hk) hf hd)
  exact ⟨g, h, hn, hs⟩

end TopologyByExample.ConnectedCuts.Boolean
