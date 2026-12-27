/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphVertical
public import TopologyByExample.Spaces.JonesGraphFrame

/-!
# Adding the new orbits and marking a whole cycle

Choose the height at each exit and extend by the old orbits.
Both ends of the new edge then belong to the enlarged graph and
lie outside the two prescribed dense sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

namespace Room

variable {a : Frame} {r : Room a} {n : ℕ} {p : Pattern a.maps n}
    {z y : Coords n} {e : Draft}

private theorem mark_edge {S : Set Plane} {l q : Plane} (b : Bool)
    (hl : l ∈ S) (hq : q ∈ S) (hl' : l.1 ∉ domain r.graph) (hq' : q.1 ∉ domain r.graph)
    (h : e.axis (entry b l.1 q.1) = exit b l.1 q.1)
    (hv : e.skew.over (entry b l.1 q.1) (entry b l.2 q.2) = exit b l.2 q.2) :
    Tagged a S e (entry b l.1 q.1) := by
  have hm (x : Plane) (hx : x.1 ∉ domain r.graph) : x ∉ a.D.val ∧ x ∉ a.E.val :=
    ⟨fun h ↦ hx ⟨x, r.source h, rfl⟩, fun h ↦ hx ⟨x, r.target h, rfl⟩⟩
  cases b
  · have he : e.skew q = l := Prod.ext h hv
    refine ⟨q, hq, rfl, ?_⟩
    rw [he]
    exact ⟨hl, iff_of_false (hm q hq').1 (hm l hl').2⟩
  have he : e.skew l = q := Prod.ext h hv
  refine ⟨l, hl, rfl, ?_⟩
  rw [he]
  exact ⟨hq, iff_of_false (hm l hl').1 (hm q hq').2⟩

theorem install (hf : Draft.Frozen r.marks r.d e)
    (hh : (p.horiz e).Fits z) (hv : (p.vertical e z).Fits y)
    (hs : Separate a.maps z) (hn : ∀ i, z i ∉ domain r.graph) :
    ∃ s : Room a, r ≤ s ∧ s.d = e ∧ s.marks = r.marks ∪ range (p.arg z) := by
  let q (i) : Plane := (z i, y i)
  let S := extend a.maps r.graph q
  have ht : Stable a.maps S := r.stable.extend_many (p := q) a.closed hn hs
  have hc : S.Countable := extend_countable a.countable r.countable q
  have hx (i) : q i ∈ S := extend_chosen a.closed _ _ i
  have hm : ∀ x ∈ range (p.arg z), Tagged a S e x := by
    rintro _ ⟨i, rfl⟩
    let l := (p.g i).val (q (prev n i))
    have hl : l ∈ S := ht.maps _ (p.g i).property _ (hx _)
    have hl' : l.1 ∉ domain r.graph :=
      r.stable.fresh a.closed (p.g i).property (hn _)
    exact mark_edge (p.sign i) hl (hx i) hl' (hn i) (hh i) (hv i)
  obtain ⟨s, h, he, -, hm⟩ := expand (extend_contains _ _ _) hc ht hf (finite_range _) hm
  exact ⟨s, h, he, hm⟩

end Room

end TopologyByExample.JonesGraph
