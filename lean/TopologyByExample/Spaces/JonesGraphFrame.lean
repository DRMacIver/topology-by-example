/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphAssign
public import TopologyByExample.Spaces.JonesGraphFrozen
public import TopologyByExample.Spaces.CDHBernsteinListing

/-!
# Finite matches for two dense sets

A marked first coordinate stands for a whole vertical action. Its
point of the growing graph maps into that graph, with membership
in the two dense sets corresponding.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open CDHBernstein
open Draft (Frozen)

/-- Fixed data during one countable matching problem. -/
structure Frame where
  /-- Old transformations. -/
  maps : Set Skew
  closed : ClosedGroup maps
  countable : maps.Countable
  /-- Prescribed dense input set. -/
  D : Test Plane
  /-- Prescribed dense output set. -/
  E : Test Plane

/-- A marked fibre already gives a legal matched pair in the graph. -/
def Tagged (a : Frame) (S : Set Plane) (d : Draft) (x : ℝ) : Prop :=
  ∃ p ∈ S, p.1 = x ∧ d.skew p ∈ S ∧ (p ∈ a.D.val ↔ d.skew p ∈ a.E.val)

/-- A finite match, with a draft and the current countable partial graph. -/
structure Room (a : Frame) where
  /-- Current partial graph. -/
  graph : Set Plane
  stable : Stable a.maps graph
  countable : graph.Countable
  source : a.D.val ⊆ graph
  target : a.E.val ⊆ graph
  /-- Current draft. -/
  d : Draft
  /-- Horizontal arguments that must stay fixed in future interpolation. -/
  marks : Set ℝ
  finite : marks.Finite
  tagged : ∀ x ∈ marks, Tagged a graph d x

namespace Room

variable {a : Frame} {r s : Room a}

instance : Preorder (Room a) where
  le u v := u.graph ⊆ v.graph ∧ u.marks ⊆ v.marks ∧ Frozen u.marks u.d v.d
  le_refl u := ⟨Subset.rfl, Subset.rfl, Frozen.refl _ _⟩
  le_trans _ _ _ h k := ⟨h.1.trans k.1, h.2.1.trans k.2.1, h.2.2.trans (k.2.2.mono h.2.1)⟩

theorem marked (r : Room a) : r.marks ⊆ domain r.graph := by
  intro x hx
  obtain ⟨p, hp, hx', -⟩ := r.tagged x hx
  exact ⟨p, hp, hx'⟩

theorem carry {S : Set Plane} {e : Draft} (h : r.graph ⊆ S) (he : Frozen r.marks r.d e) :
    ∀ x ∈ r.marks, Tagged a S e x := by
  intro x hx
  obtain ⟨p, hp, rfl, hq, hm⟩ := r.tagged x hx
  refine ⟨p, h hp, rfl, ?_⟩
  rw [← he.action hx]
  exact ⟨h hq, hm⟩

theorem expand {S : Set Plane} {e : Draft} {P : Set ℝ}
    (h : r.graph ⊆ S) (hc : S.Countable) (hs : Stable a.maps S)
    (he : Frozen r.marks r.d e) (hp : P.Finite) (hm : ∀ x ∈ P, Tagged a S e x) :
    ∃ s : Room a, r ≤ s ∧ s.d = e ∧ s.graph = S ∧ s.marks = r.marks ∪ P := by
  have ht : ∀ x ∈ r.marks ∪ P, Tagged a S e x := fun x hx ↦
    hx.elim (carry h he x) (hm x)
  exact ⟨⟨_, hs, hc, r.source.trans h, r.target.trans h, e, _, r.finite.union hp, ht⟩,
    ⟨h, subset_union_left, he⟩, rfl, rfl, rfl⟩

theorem commit {S : Set Plane} {e : Draft} {p q : Plane}
    (h : r.graph ⊆ S) (hc : S.Countable) (hs : Stable a.maps S)
    (he : Frozen r.marks r.d e) (hp : p ∈ S) (hq : q ∈ S)
    (hm : p ∈ a.D.val ↔ q ∈ a.E.val) (hf : e.skew p = q) :
    ∃ s : Room a, r ≤ s ∧ s.d = e ∧ p ∈ s.graph ∧ p.1 ∈ s.marks := by
  have ht : Tagged a S e p.1 := ⟨p, hp, rfl, hf.symm ▸ hq, hf.symm ▸ hm⟩
  obtain ⟨s, hr, hse, hsg, hsp⟩ := expand h hc hs he (finite_singleton p.1)
    (by simpa using ht)
  exact ⟨s, hr, hse, hsg.symm ▸ hp, hsp.symm ▸ Or.inr rfl⟩

end Room

end TopologyByExample.JonesGraph
