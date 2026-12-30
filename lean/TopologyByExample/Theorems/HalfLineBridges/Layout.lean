/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Merge

/-!
# A basis with disjoint tails

A basis set at a nonisolated point consists of the point and a tail of
pairwise disjoint basis sets centred at earlier points. Separate the even
and odd terms to get two arms.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

variable {X Y : Type}

/-- Data for a scattered basis with recursively decomposed neighbourhoods. -/
structure Layout (X : Type) where
  /-- Isolated points. -/
  leaf : Set X
  /-- Dependency relation. -/
  lower : X → X → Prop
  /-- Recursion on this relation is allowed. -/
  wf : WellFounded lower
  /-- Numbered basic neighbourhoods. -/
  K : X → ℕ → Set X
  /-- Which earlier neighbourhood to use in each slot. Ignored at leaves. -/
  child : X → ℕ → X × ℕ
  /-- Neighbourhoods at a leaf are singletons. -/
  single : ∀ x ∈ leaf, ∀ n, K x n = {x}
  /-- Each part is earlier. -/
  earlier : ∀ x ∉ leaf, ∀ n, lower (child x n).1 x
  /-- The centre is separate from all the parts. -/
  miss : ∀ x ∉ leaf, ∀ n, x ∉ K (child x n).1 (child x n).2
  /-- The pieces are pairwise disjoint. -/
  apart : ∀ x ∉ leaf, ∀ i j, i ≠ j →
    Disjoint (K (child x i).1 (child x i).2) (K (child x j).1 (child x j).2)
  /-- The neighbourhoods are tails of this decomposition. -/
  tail : ∀ x ∉ leaf, ∀ n y, y ∈ K x n ↔
    y = x ∨ ∃ i ≥ n, y ∈ K (child x i).1 (child x i).2

namespace Layout

/-- Starting offset within the even or odd subsequence. -/
def offset (b : Bool) (k : ℕ) := if b then k / 2 else (k + 1) / 2

/-- Slot number in the original sequence. -/
def slot (b : Bool) (k n : ℕ) := 2 * (offset b k + n) + b.toNat

theorem slot_same (b : Bool) (k m n : ℕ) :
    slot b k (offset b m + n) = slot b m (offset b k + n) := by
  unfold slot
  omega

theorem slot_inj (b : Bool) (k : ℕ) : Injective (slot b k) := by
  intro m n
  unfold slot
  omega

theorem slot_apart (k i j : ℕ) : slot false k i ≠ slot true k j := by
  simp only [slot, Bool.toNat_false, Bool.toNat_true]
  omega

theorem slot_ge (b : Bool) (k n : ℕ) : k ≤ slot b k n := by
  cases b <;> simp [slot, offset] <;> omega

theorem slot_cover {i k : ℕ} (h : k ≤ i) :
    (∃ n, i = slot false k n) ∨ (∃ n, i = slot true k n) := by
  by_cases he : i % 2 = 0
  · exact Or.inl ⟨i / 2 - (k + 1) / 2, by simp [slot, offset]; omega⟩
  exact Or.inr ⟨i / 2 - k / 2, by simp [slot, offset]; omega⟩

theorem slot_index {i n : ℕ} {b : Bool} (h : 2 * i ≤ slot b 0 n) : i ≤ n := by
  cases b <;> simp [slot, offset] at h <;> omega

variable (T : Layout X) (P : Ports Y T.leaf)

/-- The tiles required at a point. -/
abbrev Tiles (x : X) := ∀ k, P.Tile false (T.K x k)

/-- Inductive input to a stage of the construction. -/
abbrev Earlier (x : X) := ∀ y, T.lower y x → T.Tiles P y

variable {T P} {x : X} (h : x ∉ T.leaf) (r : T.Earlier P x)

/-- An old tile, reversed if it occurs on the right arm. -/
def part (h : x ∉ T.leaf) (r : T.Earlier P x) (b : Bool) (i : ℕ) : P.Part b := by
  let t := r (T.child x i).1 (T.earlier x h i) (T.child x i).2
  cases b
  · exact ⟨_, t⟩
  exact ⟨_, t.back⟩

theorem part_set (b : Bool) (i : ℕ) :
    (part h r b i).set = T.K (T.child x i).1 (T.child x i).2 := by cases b <;> rfl

/-- Select a single arm of an old sequence. -/
def arm (h : x ∉ T.leaf) (r : T.Earlier P x) (k : ℕ) (b : Bool) : P.Arm b x where
  piece n := part h r b (slot b k n)
  apart := by
    intro i j hij
    rw [part_set, part_set]
    exact T.apart x h _ _ ((slot_inj b k).ne hij)
  avoid n := by
    rw [part_set]
    exact T.miss x h _

/-- The complete pair of arms for a basis set. -/
def arms (h : x ∉ T.leaf) (r : T.Earlier P x) (k : ℕ) : P.Pair x (T.K x k) where
  left := arm h r k false
  right := arm h r k true
  apart i j := by
    simp only [arm, part_set]
    exact T.apart x h _ _ (slot_apart k i j)
  all y := by
    rw [T.tail x h]
    simp only [arm, part_set]
    refine or_congr Iff.rfl ?_
    constructor
    · rintro ⟨i, hi, hy⟩
      rcases slot_cover hi with ⟨n, rfl⟩ | ⟨n, rfl⟩
      · exact Or.inl ⟨_, hy⟩
      exact Or.inr ⟨_, hy⟩
    rintro (⟨n, hn⟩ | ⟨n, hn⟩) <;> exact ⟨_, slot_ge _ _ _, hn⟩

end Layout

end TopologyByExample.HalfLineBridges
