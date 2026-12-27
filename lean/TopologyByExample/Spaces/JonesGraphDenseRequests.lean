/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphRequests
public import TopologyByExample.Spaces.CDHBernsteinAmbient

/-!
# Deciding whether a pair of dense sets can survive

Assign a conflicting height if either dense set is missing a point.
Otherwise the sets are already part of the countable partial graph
and the local matching problem applies.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Cardinal CDHBernstein

namespace Stage

/-- The local matching problem. -/
def CanMatch : Prop :=
  ∀ p : Stage, p.size ≤ ℵ₀ → ∀ D E : Test Plane, D.val ⊆ p.graph → E.val ⊆ p.graph →
    ∃ q : Stage, p ≤ q ∧ q.size ≤ ℵ₀ ∧ ∃ g ∈ q.maps, g '' D.val = E.val

/-- The two dense sets can never both lie in the final graph,
or a prescribed map matches them. -/
def Decided (D E : Set Plane) (p : Stage) : Prop :=
  (∃ a ∈ D ∪ E, ∃ z ∈ p.graph, z.1 = a.1 ∧ z ≠ a) ∨
    ∃ g ∈ p.maps, g '' D = E

theorem decided_mono (D E : Set Plane) : Monotone (Decided D E) := by
  intro p q h
  rintro (⟨a, ha, z, hz, he⟩ | ⟨g, hg, he⟩)
  · exact Or.inl ⟨a, ha, z, h.2 hz, he⟩
  exact Or.inr ⟨g, h.1 hg, he⟩

theorem decide_dense (h : CanMatch) {p : Stage} (hp : p.size ≤ ℵ₀) (D E : Test Plane) :
    ∃ q : Stage, p ≤ q ∧ q.size ≤ ℵ₀ ∧ Decided D.val E.val q := by
  by_cases hs : D.val ∪ E.val ⊆ p.graph
  · obtain ⟨q, hq, hq', hm⟩ := h p hp D E (subset_union_left.trans hs) (subset_union_right.trans hs)
    exact ⟨q, hq, hq', Or.inr hm⟩
  obtain ⟨a, ha, hn⟩ := not_subset.mp hs
  by_cases hm : a.1 ∈ domain p.graph
  · obtain ⟨z, hz, he⟩ := hm
    exact ⟨p, le_rfl, hp, Or.inl ⟨a, ha, z, hz, he, fun h ↦ hn (h ▸ hz)⟩⟩
  have ht : (a.1, a.2 + 1) ≠ a := by
    intro he
    have hh : a.2 + 1 = a.2 + 0 := (congrArg Prod.snd he).trans (add_zero _).symm
    exact one_ne_zero (add_left_cancel hh)
  obtain ⟨q, hq, hq', hz, -⟩ := assign hp (a := (a.1, a.2 + 1)) hm
  exact ⟨q, hq, hq', Or.inl ⟨a, ha, _, hz, rfl, ht⟩⟩

theorem matched {p : Stage} (h : ∀ D E : Test Plane, Decided D.val E.val p) :
    Matched p.graph := by
  intro D E hd hu he hv hx hy
  rcases h ⟨D, hd, hu⟩ ⟨E, he, hv⟩ with ⟨a, ha, z, hz, hf, hn⟩ | ⟨g, hg, hge⟩
  · exact (hn (p.stable.single hz (union_subset hx hy ha) hf)).elim
  refine ⟨g.homeo, hge, fun x ↦ ⟨?_, p.stable.maps _ hg x⟩⟩
  intro hm
  exact g.symm_apply_apply x ▸ p.stable.maps _ (p.closed.symm hg) _ hm

end Stage

end TopologyByExample.JonesGraph
