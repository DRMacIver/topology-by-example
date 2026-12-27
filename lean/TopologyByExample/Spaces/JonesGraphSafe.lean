/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphConnectors

/-!
# Safety under passage to all routes

A conflict on an unassigned vertical cannot use only old maps.
If it has minimum positive length its inputs are distinct, and
the corresponding signed pattern gives a forbidden solution.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

variable {a : Frame} {J : Jobs} {S : Set Plane} {d : Draft}
    {x y : Plane} {l : List Step}

theorem Finished.eliminate (f : Finished a J S d) (hb : Blocked a.maps S d)
    (h : Route a.maps d x l y) (hx : x.1 ∉ domain S) (he : x.1 = y.1)
    (hs : Shorter a.maps S d l.length) : x = y := by
  cases l with
  | nil =>
    rw [Route] at h
    obtain ⟨g, hg, rfl⟩ := h
    exact (f.stable.safe _ hg _ hx he.symm).symm
  | cons b l =>
    by_contra hn
    obtain ⟨p, hp⟩ := h.pattern a.closed he
    have hi := f.distinct_inputs h hx he hn hs
    have ha : b.point.1 ∈ domain S := hb p _ hi hp
    rw [Route] at h
    exact (f.step_fresh b (f.old_fresh h.1 hx)).1 ha

theorem Finished.route_safe (f : Finished a J S d) (hb : Blocked a.maps S d)
    (h : Route a.maps d x l y) (hx : x.1 ∉ domain S) (he : x.1 = y.1) : x = y := by
  have hall (n) : Shorter a.maps S d n := by
    induction n with
    | zero => exact fun l hl ↦ (Nat.not_lt_zero _ hl).elim
    | succ n ih =>
      intro m hm x y ht hx' he'
      exact f.eliminate hb ht hx' he' fun l hl ↦ ih l (hl.trans_le (Nat.le_of_lt_succ hm))
  exact hall _ _ (Nat.lt_succ_self _) h hx he

end TopologyByExample.JonesGraph
