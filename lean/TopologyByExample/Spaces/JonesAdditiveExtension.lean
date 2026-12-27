/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveLimit
public import TopologyByExample.Spaces.JonesAdditiveSchedule

/-!
# Adjoining a prescribed match to a countable system

A motion can carry one countable dense subset of a graph to
another while keeping all earlier laws consistent. The graph
itself may change, so prescribed points are retained by pins.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open JonesGraph

variable {A : Set Law} {D E : Set Plane} {f : ℝ → ℝ}

/-- Add a motion matching two dense sets in a current solution. -/
theorem extend (hf : Models A f) (h : Pair f D E)
    (ha : A.Countable) (hd : D.Countable) (he : E.Countable) :
    ∃ m : Motion, Solvable (insert (.move m) A) ∧ m.skew '' D = E := by
  obtain ⟨s, -, hs, hj⟩ := Stage.run hf h ha hd he
  obtain ⟨m, hm⟩ := Stage.limit hs
  have done (j : Job A D E) : Done j m := by
    obtain ⟨n, hn⟩ := hj j
    exact hn m (hm n).1 (hm n).2
  refine ⟨m, solvable_of_passes ?_, Subset.antisymm ?_ ?_⟩
  · intro n k p N
    exact done (.inr (.inr ⟨n, k, p, N⟩))
  · rintro _ ⟨x, hx, rfl⟩
    exact done (.inl ⟨x, hx⟩)
  intro y hy
  exact done (.inr (.inl ⟨y, hy⟩))

end TopologyByExample.JonesAdditive
