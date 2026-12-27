/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinPosition

/-!
# Two opposite assignments

Orbits outside the previous colours can be assigned separately.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

namespace Position

variable {p : Position} {x y : V}

theorem assign (hp : p.Small) (hx : x ∉ p.Q) (hy : y ∉ p.P) (he : y ∉ orbit p.G x) :
    ∃ q, p ≤ q ∧ q.Small ∧ x ∈ q.P ∧ y ∈ q.Q := by
  have hs : Safe p.G (insert x p.P) (insert y p.Q) := by
    refine ⟨p.good, ?_⟩
    intro g hg t ht h'
    rcases ht with rfl | ht
    · rcases h' with hz | hz
      · exact he (orbit_iff.mpr ⟨g, hg, hz⟩)
      · exact p.neg.outside hg hx hz
    · rcases h' with hz | hz
      · exact hy (hz ▸ p.pos g hg ht)
      · exact disjoint_left.mp p.disjoint (p.pos g hg ht) hz
  exact ⟨expand hs, le_expand hs (subset_insert _ _) (subset_insert _ _) le_rfl,
    expand_small hs (hp.1.insert x) (hp.2.1.insert y) hp.2.2,
    subset_saturate _ _ (mem_insert _ _), subset_saturate _ _ (mem_insert _ _)⟩

theorem hit (hp : p.Small) {F : Set V} (hf : ¬F.Countable) :
    ∃ q, p ≤ q ∧ q.Small ∧ (F ∩ q.P).Nonempty ∧ (F ∩ q.Q).Nonempty := by
  have : Countable p.G := hp.2.2
  obtain ⟨x, hx, h'⟩ := Set.not_subset.mp (mt hp.2.1.mono hf)
  have ho : (orbit p.G x).Countable := Set.countable_range _
  obtain ⟨y, hy, he⟩ := Set.not_subset.mp (mt (hp.1.union ho).mono hf)
  obtain ⟨q, hq, hs, hu, hv⟩ := assign hp h' (not_or.mp he).1 (not_or.mp he).2
  exact ⟨q, hq, hs, ⟨x, hx, hu⟩, ⟨y, hy, hv⟩⟩

end Position

end TopologyByExample.VerticalBernstein
