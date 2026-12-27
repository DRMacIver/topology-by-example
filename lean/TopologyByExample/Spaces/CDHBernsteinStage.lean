/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinRequests

/-!
# Meeting closed sets while registering both matches

At a single stage decide one point, meet an uncountable closed set
in both colors, and match or exclude one pair of dense sets in each
color. All conditions persist under extension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.CDHBernstein

namespace Position

section
variable {V : Type} [TopologicalSpace V]

/-- Meet the closed-set requirement on the first side. -/
theorem meet_first {p : Position V} (hp : p.Small) {F : Set V} (hF : ¬F.Countable) :
    ∃ q, p ≤ q ∧ q.Small ∧ (F ∩ q.X).Nonempty := by
  obtain ⟨x, hx, h⟩ := not_subset.mp (show ¬F ⊆ p.Y from fun he ↦ hF (hp.2.1.mono he))
  obtain ⟨q, hq, hc, hxq⟩ := add hp h
  exact ⟨q, hq, hc, x, hx, hxq⟩

/-- Meet the closed-set requirement on both sides. -/
theorem meet {p : Position V} (hp : p.Small) (F : Set V) :
    ∃ q, p ≤ q ∧ q.Small ∧ (¬F.Countable → (F ∩ q.X).Nonempty ∧ (F ∩ q.Y).Nonempty) := by
  by_cases hF : F.Countable
  · exact ⟨p, le_rfl, hp, fun h ↦ (h hF).elim⟩
  obtain ⟨q, hq, hc, x, hx, hxq⟩ := meet_first hp hF
  obtain ⟨r, hr, he, hy⟩ := meet_first hc.swap hF
  exact ⟨r.swap, hq.trans (swap_le hr), he.swap, fun _ ↦
    ⟨⟨x, hx, hr.2.1 hxq⟩, hy⟩⟩

/-- Assign a point to one color. -/
theorem assign {p : Position V} (hp : p.Small) (x : V) :
    ∃ q, p ≤ q ∧ q.Small ∧ x ∈ q.X ∪ q.Y := by
  by_cases hx : x ∈ p.Y
  · exact ⟨p, le_rfl, hp, .inr hx⟩
  obtain ⟨q, hq, hc, hy⟩ := add hp hx
  exact ⟨q, hq, hc, .inl hy⟩

/-- A complete set of requirements for one stage. -/
def Request (x : V) (F : Closed V) (d : Test V × Test V) (p : Position V) : Prop :=
  x ∈ p.X ∪ p.Y ∧
  (¬F.val.Countable → (F.val ∩ p.X).Nonempty ∧ (F.val ∩ p.Y).Nonempty) ∧
  Match d p ∧ Match d p.swap

theorem request_mono (x : V) (F : Closed V) (d : Test V × Test V) :
    Monotone (Request x F d) := by
  intro p q h he
  refine ⟨union_subset_union h.1 h.2.1 he.1, ?_, match_mono d h he.2.2.1,
    match_mono d (swap_le h) he.2.2.2⟩
  intro hF
  obtain ⟨⟨x, hx, hx'⟩, ⟨y, hy, hy'⟩⟩ := he.2.1 hF
  exact ⟨⟨x, hx, h.1 hx'⟩, ⟨y, hy, h.2.1 hy'⟩⟩

end

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [CompleteSpace V]

/-- Carry out all tasks for one stage. -/
theorem perform {p : Position V} (hp : p.Small) (x : V) (F : Closed V) (d : Test V × Test V) :
    ∃ q, p ≤ q ∧ q.Small ∧ Request x F d q := by
  obtain ⟨a, ha, hca, hx⟩ := assign hp x
  obtain ⟨b, hb, hcb, hF⟩ := meet hca F.val
  obtain ⟨c, hc, hcc, hd⟩ := match_both hcb d
  have hac := hb.trans hc
  refine ⟨c, ha.trans hac, hcc, union_subset_union hac.1 hac.2.1 hx, ?_, hd⟩
  intro hu
  obtain ⟨⟨u, hu, hu'⟩, ⟨v, hv, hv'⟩⟩ := hF hu
  exact ⟨⟨u, hu, hc.1 hu'⟩, ⟨v, hv, hc.2.1 hv'⟩⟩

end Position

end TopologyByExample.CDHBernstein
