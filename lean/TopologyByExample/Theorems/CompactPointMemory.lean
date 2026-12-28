/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointBasic

/-!
# Forgetting the old moves between designated points

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactPoint

namespace Strategy

variable {X : Type} [TopologicalSpace X] (s : Strategy X) (f : ℕ → X)

/-- The round, the visible suffix and the forbidden filler indices
contain all the information needed during a filler block. -/
structure Same (h g : List X) : Prop where
  /-- The next round is the same. -/
  length : h.length = g.length
  /-- The visible moves agree. -/
  recent : s.recent h = s.recent g
  /-- The same filler indices can be used. -/
  banned : f ⁻¹' s.spent h = f ⁻¹' s.spent g

/-- A boundary history at which only fillers are visible. -/
def Ready (h : List X) : Prop := ∃ u : List ℕ, s.recent h = u.map f

theorem ready_nil : s.Ready f [] := ⟨[], by simp [recent]⟩

theorem ready_append (h : List X) (u : List ℕ) (hu : u.length = s.depth) :
    s.Ready f (h ++ u.map f) := by
  refine ⟨u, ?_⟩
  simp [recent, hu]

theorem recent_append (h : List X) (y : X) :
    s.recent (h ++ [y]) = (s.recent h ++ [y]).drop
      (h.length + 1 - s.depth - (h.length - s.depth)) := by
  have he : h.length - s.depth + (h.length + 1 - s.depth - (h.length - s.depth)) =
      h.length + 1 - s.depth := by omega
  unfold recent
  rw [← List.drop_append_of_le_length (Nat.sub_le h.length s.depth), List.drop_drop, he]
  simp

variable {s f} {h g : List X}

theorem Same.reply_append (e : s.Same f h g) (y : X) :
    s.reply (h ++ [y]) = s.reply (g ++ [y]) := by
  simp only [reply, List.length_append, recent_append, e.length, e.recent]

theorem Same.append (e : s.Same f h g) (y : X) : s.Same f (h ++ [y]) (g ++ [y]) := by
  refine ⟨by simp [e.length], by rw [recent_append, recent_append, e.length, e.recent], ?_⟩
  rw [spent_append, spent_append, preimage_union, preimage_union, e.banned, e.reply_append]

end Strategy

end TopologyByExample.CompactPoint
