/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartLoops.Cover
public import Mathlib.Order.Sum.Order

/-!
# Extending a cover by charts with two sides

Build the ordered cover in independent stages. Each new chart meets the
portion already covered in two contractible open sets meeting the root.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

variable {Y : Type} [TopologicalSpace Y]

/-- An open contractible piece. -/
structure Patch (Y : Type) [TopologicalSpace Y] where
  /-- Underlying set. -/
  set : Set Y
  /-- Openness. -/
  opened : IsOpen set
  /-- Contractibility. -/
  contractible : ContractibleSpace set

/-- A chart with a distinguished pair of disjoint sides. -/
structure Addition (R : Set Y) where
  /-- The entire new chart. -/
  body : Patch Y
  /-- The first side. -/
  left : Patch Y
  /-- The second side. -/
  right : Patch Y
  /-- The two sides do not meet. -/
  disjoint : Disjoint left.set right.set
  /-- Both sides lie in the chart. -/
  includes : left.set ∪ right.set ⊆ body.set
  /-- The first anchor. -/
  meets_left : (left.set ∩ R).Nonempty
  /-- The second anchor. -/
  meets_right : (right.set ∩ R).Nonempty

/-- Enlarge S to T by adding charts, each meeting the portion already
covered in its two distinguished sides. -/
structure Growth (R : Set Y) (I : Type) [LinearOrder I] (S T : Set Y) where
  /-- Charts in the order in which they are added. -/
  step : I → Addition R
  /-- The union obtained after all additions. -/
  done : ∀ y, y ∈ T ↔ y ∈ S ∨ ∃ i, y ∈ (step i).body.set
  /-- The portion of a chart that has already been covered. -/
  overlap : ∀ i y (_ : y ∈ (step i).body.set),
    (y ∈ S ∨ ∃ j < i, y ∈ (step j).body.set) ↔
      y ∈ (step i).left.set ∨ y ∈ (step i).right.set

namespace Growth

variable {R S T U : Set Y} {I J : Type} [LinearOrder I] [LinearOrder J]

/-- Enlarge a region by just one chart. -/
def one (a : Addition R) (hd : T = S ∪ a.body.set)
    (ho : ∀ y ∈ a.body.set, y ∈ S ↔ y ∈ a.left.set ∨ y ∈ a.right.set) :
    Growth R Unit S T where
  step _ := a
  done y := by rw [hd]; simp
  overlap _ y hy := by simpa using ho y hy

/-- Append a second stage, with every index of the first stage coming earlier. -/
def append (A : Growth R I S T) (B : Growth R J T U) : Growth R (I ⊕ₗ J) S U where
  step i := Sum.elim A.step B.step (ofLex i)
  done y := by
    rw [B.done, A.done]
    constructor
    · rintro ((hs | ⟨i, hi⟩) | ⟨j, hj⟩)
      · exact Or.inl hs
      · exact Or.inr ⟨toLex (.inl i), hi⟩
      exact Or.inr ⟨toLex (.inr j), hj⟩
    rintro (hs | ⟨k, hk⟩)
    · exact Or.inl (Or.inl hs)
    obtain ⟨i | j, rfl⟩ := toLex.surjective k
    · exact Or.inl (Or.inr ⟨i, hk⟩)
    exact Or.inr ⟨j, hk⟩
  overlap k y hy := by
    obtain ⟨i | j, rfl⟩ := toLex.surjective k
    · refine Iff.trans ?_ (A.overlap i y hy)
      refine or_congr_right ⟨?_, ?_⟩
      · rintro ⟨k, hk, hm⟩
        obtain ⟨l | r, rfl⟩ := toLex.surjective k
        · exact ⟨l, Sum.Lex.inl_lt_inl_iff.mp hk, hm⟩
        exact (Sum.Lex.not_inr_lt_inl hk).elim
      rintro ⟨a, ha, hm⟩
      exact ⟨toLex (.inl a), Sum.Lex.inl_lt_inl_iff.mpr ha, hm⟩
    refine Iff.trans ?_ (B.overlap j y hy)
    rw [A.done]
    constructor
    · rintro (hs | ⟨k, hk, hm⟩)
      · exact Or.inl (Or.inl hs)
      obtain ⟨l | r, rfl⟩ := toLex.surjective k
      · exact Or.inl (Or.inr ⟨l, hm⟩)
      exact Or.inr ⟨r, Sum.Lex.inr_lt_inr_iff.mp hk, hm⟩
    rintro ((hs | ⟨l, hl⟩) | ⟨r, hr, hm⟩)
    · exact Or.inl hs
    · exact Or.inr ⟨toLex (.inl l), Sum.Lex.inl_lt_inr _ _, hl⟩
    exact Or.inr ⟨toLex (.inr r), Sum.Lex.inr_lt_inr_iff.mpr hr, hm⟩

end Growth

end Bands

end TopologyByExample.HalfLineBridges
