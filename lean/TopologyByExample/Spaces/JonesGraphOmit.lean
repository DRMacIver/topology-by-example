/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphTransit

/-!
# Deleting a repeated traversal in a shortest conflict

If two inputs coincide horizontally, the intervening shorter
route either returns to the previous entry or has both endpoints
equal. The first situation allows omission of a segment and the
second also cancels the two opposite traversals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

/-- No shorter route connects unequal points of one unassigned vertical. -/
def Shorter (G : Set Skew) (S : Set Plane) (d : Draft) (n : ℕ) : Prop :=
  ∀ l : List Step, l.length < n → ∀ {x y : Plane}, Route G d x l y →
    x.1 ∉ domain S → x.1 = y.1 → x = y

variable {a : Frame} {J : Jobs} {S : Set Plane} {d : Draft}
    {x y : Plane} {L M R : List Step} {b c : Step}

private theorem step_cases (d : Draft) (h : b.point.1 = c.point.1) :
    (b.start d).1 = (c.start d).1 ∨
      ((b.finish d).1 = (c.start d).1 ∧
        (b.finish d = c.start d → b.start d = c.finish d)) := by
  rcases b with ⟨(_ | _), p⟩ <;> rcases c with ⟨(_ | _), q⟩
  · exact Or.inl (congrArg d.axis h)
  · exact Or.inr ⟨h, fun he ↦ congrArg d.skew he⟩
  · exact Or.inr ⟨congrArg d.axis h, fun he ↦ d.skew.injective he⟩
  exact Or.inl h

theorem Finished.omit_repeat (f : Finished a J S d)
    (h : Route a.maps d x (L ++ b :: (M ++ c :: R)) y) (hx : x.1 ∉ domain S)
    (he : x.1 = y.1) (hs : Shorter a.maps S d (L ++ b :: (M ++ c :: R)).length)
    (hb : b.point.1 = c.point.1) : x = y := by
  obtain ⟨hl, hm⟩ := h.split
  obtain ⟨hm', hr⟩ := hm.split
  have hn := f.route_fresh hl hx
  have hi := Route.single (d := d) a.closed
  rcases step_cases d hb with h₁ | ⟨h₂, h₃⟩
  · have hq := (hi b).append hm' a.closed
    have ht : b.start d = c.start d := hs _ (by simp; omega) hq hn h₁
    rw [ht] at hl
    exact hs _ (by simp) (hl.append ((hi c).append hr a.closed) a.closed) hx he
  have ht : b.start d = c.finish d :=
    h₃ (hs _ (by simp; omega) hm' (f.step_fresh b hn).2 h₂)
  rw [ht] at hl
  exact hs _ (by simp; omega) (hl.append hr a.closed) hx he

end TopologyByExample.JonesGraph
