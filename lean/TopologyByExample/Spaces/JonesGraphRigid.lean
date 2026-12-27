/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphConstruction
public import TopologyByExample.Spaces.JonesGraphSections
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A rigid Jones graph

A moved open set gives continuum many pairs of distinct first
coordinates in the graph of a nonidentity homeomorphism. Thus its
closed relation is among those ruled out in the rigid construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Cardinal CDHBernstein

namespace Example

variable (A : Example)

theorem eligible_of_ne {e : A.graph ≃ₜ A.graph} (hn : e ≠ Homeomorph.refl A.graph) :
    Eligible .rigid (relation e) := by
  intro B hb
  let U := {x : A.graph | x ≠ e x}
  have ho : IsOpen U := isOpen_ne_fun continuous_id e.continuous
  have hu : U.Nonempty := by
    by_contra he
    exact hn (Homeomorph.ext fun x ↦ (not_not.mp fun h ↦ he ⟨x, h⟩).symm)
  let f : Bool → A.graph → ℝ := fun i ↦ if i then A.axis else A.axis ∘ e
  have hf (i) : Injective (f i) := by
    cases i
    · exact A.axis.injective.comp e.injective
    exact A.axis.injective
  obtain ⟨x, hx, hm⟩ := BernsteinGroup.avoid (A.open_card ho hu) f hf hb
  refine ⟨x.val, (e x).val, (graph_pin e x).1, hm true, ?_⟩
  rintro (he | he)
  · exact hx (A.axis.injective he.symm)
  exact hm false he

theorem rigid_of_guarded (h : Guarded .rigid A.graph) : RigidSpace A.graph := by
  constructor
  intro e
  by_contra hn
  exact A.single.not_sealed e (h _ isClosed_closure (A.eligible_of_ne hn))

end Example

/-- There is a rigid Jones graph in ZFC. -/
theorem exists_rigid : ∃ A : Example, RigidSpace A.graph := by
  obtain ⟨A, -, h⟩ := PartialGraph.construct .rigid
  exact ⟨A, A.rigid_of_guarded h⟩

end TopologyByExample.JonesGraph
