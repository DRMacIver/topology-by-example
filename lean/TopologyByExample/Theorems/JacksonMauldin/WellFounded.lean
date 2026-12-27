/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.JacksonMauldin.Limits

/-!
# Well-founded sections contain inseparable bodies

At an absent child, a solid rectangle joins successive bands. At a
present child, use the colors of its own sequence of bands. Well-founded
induction forces equality of adjacent colors at every word, so the
entire union has a single color. Passing to its closure finishes the
argument for the compact body.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.JacksonMauldin

open DescriptiveSetTheory

variable {z : Cantor} {D : Set Plane} {f : Plane → Bool}

namespace Colouring

variable (c : Colouring z D f)

theorem adjacent (hz : z ∈ good) (u : Word) (i : ℕ) :
    c.code u i = c.code u (i + 1) := by
  have hw : WellFounded (ChildRel (tree z)) := hz
  induction u using hw.induction generalizing i with
  | h u ih =>
    by_cases h : tree z (u ++ [i])
    · exact c.propagate u i (ih _ ⟨h, i, rfl⟩)
    · exact c.missing h

theorem same (hz : z ∈ good) (u : Word) (i : ℕ) : c.code u i = c.code [] 0 := by
  induction u using List.reverseRecOn generalizing i with
  | nil =>
    induction i with
    | zero => rfl
    | succ i hi => exact (c.adjacent hz [] i).symm.trans hi
  | append_singleton u j ih =>
    induction i with
    | zero => exact (c.first u j).trans (ih j)
    | succ i hi => exact (c.adjacent hz (u ++ [j]) i).symm.trans hi

theorem constant (hz : z ∈ good) {p : Plane} (hp : p ∈ blocks z \ D) :
    f p = c.code [] 0 := by
  obtain ⟨⟨u, i, h | ⟨ht, h⟩⟩, hn⟩ := hp
  · exact (c.on_band _ _ p h hn).trans (c.same hz u i)
  · exact (c.on_block ht h hn).trans (c.same hz u i)

end Colouring

/-- In the well-founded case even deleting a closed totally disconnected
set from the plane leaves the compact body connected and nonempty. -/
theorem body_connected (hz : z ∈ good) (hd : IsClosed D) (ht : IsTotallyDisconnected D) :
    IsConnected (body z \ D) := by
  constructor
  · obtain ⟨p, hp, hn⟩ := (show (band [] 0 \ D).Nonempty from rect_nonempty ht _ _)
    exact ⟨p, subset_closure (band_in z _ _ hp), hn⟩
  · apply preconnected_closure_sdiff hd
    apply isPreconnected_of_forall_constant
    intro f hf p hp q hq
    obtain ⟨c⟩ := exists_colouring hd ht hf
    exact (c.constant hz hp).trans (c.constant hz hq).symm

end TopologyByExample.JacksonMauldin
