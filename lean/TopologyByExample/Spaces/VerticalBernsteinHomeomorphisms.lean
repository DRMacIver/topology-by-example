/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinRequests

/-!
# Requirements prescribing homeomorphisms

Use unrestricted motions on countable dense sets and scaled motions on single pairs.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open CDHBernstein

/-- Only a previously forbidden point can excuse a pair of dense sets. -/
def Match (D E : Test V) (p : Position) : Prop :=
  Disjoint (D.val ∪ E.val) p.Q → ∃ g ∈ p.G, g '' D.val = E.val

theorem match_request (D E : Test V) : Demand (Match D E) where
  mono := by
    intro p q h he hd
    obtain ⟨g, hg, hu⟩ := he (hd.mono_right h.2.1)
    exact ⟨g, h.2.2 hg, hu⟩
  step p hp := by
    by_cases hd : Disjoint (D.val ∪ E.val) p.Q
    · have : Countable p.G := hp.2.2
      have hc := hp.1.union (D.property.1.union E.property.1)
      obtain ⟨f, hf, hs⟩ := adjoin_matches p.good hc hp.2.1 p.neg
        (disjoint_union_left.mpr ⟨p.disjoint, hd⟩)
        D.property.1 D.property.2 E.property.1 E.property.2
        (subset_union_left.trans subset_union_right) (subset_union_right.trans subset_union_right)
      exact ⟨Position.expand hs,
        Position.le_expand hs subset_union_left subset_rfl (enlarged_le _ _),
        Position.expand_small hs hc hp.2.1 (countable_enlarged _),
        fun _ ↦ ⟨f, enlarged_mem _ _, hf⟩⟩
    · exact ⟨p, le_rfl, hp, fun h ↦ (hd h).elim⟩

/-- Carry one point to another while preserving the distinguished hyperplane. -/
def Move (x y : V) (p : Position) : Prop :=
  x ∈ H → y ∈ H → x ∉ p.Q → y ∉ p.Q → ∃ g ∈ p.G, Vertical g ∧ g x = y

theorem move_request (x y : V) : Demand (Move x y) where
  mono := by
    intro p q h he hx hy hu hv
    obtain ⟨g, hg, ht⟩ := he hx hy (fun u ↦ hu (h.2.1 u)) (fun v ↦ hv (h.2.1 v))
    exact ⟨g, h.2.2 hg, ht⟩
  step p hp := by
    by_cases h : x ∈ H ∧ y ∈ H ∧ x ∉ p.Q ∧ y ∉ p.Q
    · have : Countable p.G := hp.2.2
      have hc := (hp.1.insert y).insert x
      have hd : Disjoint (insert x (insert y p.P)) p.Q := by
        simp [h.2.2.1, h.2.2.2, p.disjoint]
      obtain ⟨f, hf, hv, hs⟩ := adjoin_pair p.good hc hp.2.1 p.neg hd
        (mem_insert _ _) (mem_insert_of_mem _ (mem_insert _ _)) h.1 h.2.1
      exact ⟨Position.expand hs, Position.le_expand hs
        ((subset_insert _ _).trans (subset_insert _ _)) subset_rfl (enlarged_le _ _),
        Position.expand_small hs hc hp.2.1 (countable_enlarged _),
        fun _ _ _ _ ↦ ⟨f, enlarged_mem _ _, hv, hf⟩⟩
    · exact ⟨p, le_rfl, hp, fun hx hy hu hv ↦ (h ⟨hx, hy, hu, hv⟩).elim⟩

end TopologyByExample.VerticalBernstein
