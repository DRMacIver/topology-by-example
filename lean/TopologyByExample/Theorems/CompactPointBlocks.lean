/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointCodes
public import TopologyByExample.Theorems.CompactPointExtensions
public import TopologyByExample.Theorems.CompactPointFill

/-!
# Bounding the replies to a block by one of countably many compact-valued maps

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactPoint

variable {X : Type} [TopologicalSpace X]

/-- A countable family of compact-valued maps on the space. -/
structure Bounds (X : Type) [TopologicalSpace X] where
  /-- The compact assigned to a designated point under a given index. -/
  atPoint : ℕ → X → Set X
  /-- Each value is compact, without any continuity assumption. -/
  compact : ∀ i x, IsCompact (atPoint i x)

/-- In a given position choose an index before seeing the next
point. That point and the index then bound the new forbidden sets. -/
structure Blocks (s : Strategy X) extends Bounds X where
  /-- A possible history at the beginning of a block. -/
  state : List X → Prop
  /-- There is no preliminary sequence of moves. -/
  start : state []
  /-- Every history under consideration is legal. -/
  legal : ∀ h, state h → s.Legal h
  /-- Every bound includes the initial response. -/
  covers : ∀ i y, s.spent [] ⊆ atPoint i y
  /-- After a legal move one can complete the block, respecting the bound. -/
  step : ∀ h, state h → ∃ i, ∀ y ∉ s.spent h, ∃ l, state l ∧ h ++ [y] <+: l ∧
    s.spent l ⊆ s.spent h ∪ atPoint i y

namespace Strategy

variable {s : Strategy X}

theorem Wins.blocks (hw : s.Wins) (hn : ¬ IsCompact (univ : Set X)) :
    Nonempty (Blocks s) := by
  obtain ⟨f, hf⟩ := hw.fillers hn
  obtain ⟨g, hg⟩ := s.representatives hf
  choose K hk ht using fun i y ↦ s.block hf (g i) y
  refine ⟨{
    atPoint := fun i y ↦ s.spent [] ∪ K i y
    compact := fun i y ↦ (s.spent_compact _).union (hk i y)
    state := fun h ↦ s.Ready f h ∧ s.Legal h
    start := ⟨s.ready_nil f, s.legal_nil⟩
    legal := fun _ h ↦ h.2
    covers := fun _ _ ↦ subset_union_left
    step := ?_ }⟩
  intro h hb
  obtain ⟨i, hi⟩ := hg h hb.1
  refine ⟨i, fun y hy ↦ ?_⟩
  obtain ⟨l, hl, hs, hp, he⟩ := ht i y h hi hb.2 hy
  exact ⟨l, ⟨hl, hs⟩, hp, he.trans (union_subset_union_right _ subset_union_right)⟩

end Strategy

end TopologyByExample.CompactPoint
