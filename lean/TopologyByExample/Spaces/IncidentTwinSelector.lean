/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinDisagreement
public import TopologyByExample.Spaces.IncidentTwinZero

/-!
# Clopen separators from incident cutoffs

At a pair in a marked rectangle, the first tail gives a separator.
Off the rectangles use the first disagreement of the two keys.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Filter Topology Space UrysohnSeparators

variable (G : Graph) (n : G.base.extra → ℕ)

theorem tail_unique (hn : ∀ e : G.Edge, G.level e < max (n e.val.1) (n e.val.2))
    {x : G.Space} {a b : G.base.extra} {i j : Bool}
    (h : x ∈ G.tail a i (n a)) (h' : x ∈ G.tail b j (n b)) : a = b ∧ i = j := by
  cases x with
  | old x => exact G.anchor_injective ((G.old_tail.mp h).symm.trans (G.old_tail.mp h'))
  | node e k =>
    obtain ⟨ha, hi, he⟩ := G.node_tail.mp h
    obtain ⟨hb, hj, he'⟩ := G.node_tail.mp h'
    refine ⟨?_, he.symm.trans he'⟩
    rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
    · rfl
    · exact ((hn e).not_ge (max_le hi hj)).elim
    · exact ((hn e).not_ge (max_le hj hi)).elim
    · rfl

theorem separator (hn : ∀ e : G.Edge, G.level e < max (n e.val.1) (n e.val.2))
    (p : Pairs G.Space) : ∃ V : Set G.Space,
      IsClopen V ∧ (p.val.1 ∈ V ∧ p.val.2 ∉ V) ∧
      (∀ a i j, i ≠ j → p.val.1 ∈ G.tail a i (n a) →
        p.val.2 ∈ G.tail a j (n a) → V = G.tail a i (n a)) ∧
      (p.val ∉ G.rectangles n → V = letter G.key p.val.1 p.val.2) := by
  by_cases hp : p.val ∈ G.rectangles n
  · obtain ⟨a, i, j, hij, hi, hj⟩ := hp
    refine ⟨_, ⟨G.tail_closed a i (n a), G.tail_open _ _ _⟩,
      ⟨hi, fun h ↦ hij (G.tail_unique n hn h hj).2⟩, ?_, ?_⟩
    · intro b k l _ h _
      obtain ⟨rfl, rfl⟩ := G.tail_unique n hn hi h
      rfl
    exact fun h ↦ (h ⟨a, i, j, hij, hi, hj⟩).elim
  have he : G.key p.val.1 ≠ G.key p.val.2 := fun e ↦ hp (G.rectangles_of_eq n e p.property)
  exact ⟨_, letter_clopen G.key G.continuous_key _ _, letter_separates G.key he,
    fun a i j h hi hj ↦ (hp ⟨a, i, j, h, hi, hj⟩).elim, fun _ ↦ rfl⟩

end TopologyByExample.IncidentTwins.Graph
