/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Completely normal $d$-spaces are sober

In a completely normal space two points incomparable in the specialisation order have disjoint
neighbourhoods, since their singletons are separated. So every irreducible closed set is a chain
for the specialisation order, in particular directed. In a $d$-space it then has a least upper
bound lying in its closure, that is, in the set itself, and this point is a generic point of the
set. Hence a completely normal $d$-space is sober, and sober spaces are well-filtered.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompletelyNormalDSpaceSober

variable {X : Type*} [TopologicalSpace X]

/-- In a completely normal space, any two points of a preirreducible set are comparable in the
specialisation order. -/
theorem specLE_total_of_isPreirreducible [CompletelyNormalSpace X] {S : Set X}
    (hS : IsPreirreducible S) {x y : X} (hx : x ∈ S) (hy : y ∈ S) :
    SpecLE x y ∨ SpecLE y x := by
  by_contra! h
  obtain ⟨hxy, hyx⟩ := h
  have h1 : Disjoint (closure ({y} : Set X)) {x} := disjoint_singleton_right.2 hxy
  have h2 : Disjoint ({y} : Set X) (closure {x}) := disjoint_singleton_left.2 hyx
  have hd := completely_normal h1 h2
  rw [nhdsSet_singleton, nhdsSet_singleton] at hd
  obtain ⟨U, hU, V, hV, hUV⟩ := (Filter.disjoint_iff).1 hd
  obtain ⟨U', hU'U, hU'o, hyU'⟩ := mem_nhds_iff.1 hU
  obtain ⟨V', hV'V, hV'o, hxV'⟩ := mem_nhds_iff.1 hV
  obtain ⟨z, hzS, hzU, hzV⟩ := hS U' V' hU'o hV'o ⟨y, hy, hyU'⟩ ⟨x, hx, hxV'⟩
  exact hUV.le_bot ⟨hU'U hzU, hV'V hzV⟩

/-- A completely normal $d$-space is sober. -/
theorem soberSpace_of_completelyNormal_dSpace [CompletelyNormalSpace X] [h : DSpace X] :
    SoberSpace X := by
  have := h.t0
  refine { sober := fun {S} hS hSc => ?_ }
  have hdir : DirectedOn SpecLE S := fun x hx y hy => by
    rcases specLE_total_of_isPreirreducible hS.2 hx hy with hxy | hyx
    · exact ⟨y, hy, hxy, specLE_refl y⟩
    · exact ⟨x, hx, specLE_refl x, hyx⟩
  obtain ⟨s, hs, hsc⟩ := h.exists_lub_and_mem_closure S hS.1 hdir
  rw [hSc.closure_eq] at hsc
  refine ⟨s, ?_⟩
  refine (hSc.closure_subset_iff.2 (singleton_subset_iff.2 hsc)).antisymm fun x hx => ?_
  exact hs.1 x hx

end TopologyByExample.CompletelyNormalDSpaceSober
