/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinPosition
public import TopologyByExample.Spaces.CDHBernsteinListing
public import TopologyByExample.Theorems.Consolidated.Sweep30Part03

/-!
# Recording matches between countable dense subsets

A pair of countable dense sets either has a point assigned to the opposite
color or can be matched by an ambient homeomorphism preserving that color.
This avoids any need to assume the two dense sets disjoint.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.CDHBernstein

open OpenProblems.Solutions.Sweep30F1Toolkit

namespace Position

variable {V : Type} [TopologicalSpace V]

/-- Either the first color cannot contain this pair of dense sets, or
the registered maps already include a match. -/
def Match (d : Test V × Test V) (p : Position V) : Prop :=
  ((d.1.val ∪ d.2.val) ∩ p.Y).Nonempty ∨ ∃ h ∈ p.G, h '' d.1.val = d.2.val

theorem match_mono (d : Test V × Test V) : Monotone (Match d) := by
  intro p q h he
  rcases he with ⟨x, hx, hy⟩ | ⟨g, hg, hd⟩
  · exact .inl ⟨x, hx, h.2.1 hy⟩
  · exact .inr ⟨g, h.2.2 hg, hd⟩

end Position

namespace Position

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [CompleteSpace V]

/-- Meet one request for the first color by a persistent extension. -/
theorem match_first {p : Position V} (hp : p.Small) (d : Test V × Test V) :
    ∃ q, p ≤ q ∧ q.Small ∧ Match d q := by
  by_cases ht : d.1.val ∪ d.2.val ⊆ p.X
  · have ha : Disjoint d.1.val p.Y :=
      p.disjoint.mono_left (subset_union_left.trans ht)
    have hb : Disjoint d.2.val p.Y :=
      p.disjoint.mono_left (subset_union_right.trans ht)
    obtain ⟨g, hd, hg⟩ := twoColor_cdh_of_complete_normedSpace
      d.1.property.1 d.1.property.2 d.2.property.1 d.2.property.2 hp.2.1 p.denseY ha hb
    obtain ⟨q, hq, hc, h⟩ := register hp hg
    exact ⟨q, hq, hc, .inr ⟨g, h, hd⟩⟩
  · obtain ⟨x, hx, h⟩ := not_subset.mp ht
    obtain ⟨q, hq, hc, hy⟩ := add_other hp h
    exact ⟨q, hq, hc, .inl ⟨x, hx, hy⟩⟩

/-- Process the same pair on both sides of the coloring. -/
theorem match_both {p : Position V} (hp : p.Small) (d : Test V × Test V) :
    ∃ q, p ≤ q ∧ q.Small ∧ Match d q ∧ Match d q.swap := by
  obtain ⟨q, hq, hc, h⟩ := match_first hp d
  obtain ⟨r, hr, he, hg⟩ := match_first hc.swap d
  exact ⟨r.swap, hq.trans (swap_le hr), he.swap, match_mono d (swap_le hr) h, hg⟩

end Position

end TopologyByExample.CDHBernstein
