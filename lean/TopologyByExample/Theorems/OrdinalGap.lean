/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
import all TopologyByExample.Theorems.Consolidated.TbeOp0149

/-!
# Two sides of a Hausdorff gap

Expose the gap from the construction of a λ′-set of size ℵ₁ as a single
almost increasing family on two disjoint copies of the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.OrdinalGap

/-- A Hausdorff gap with disjoint representatives at each stage. -/
structure Gap where
  /-- The first family. -/
  A : OmegaOne → Set ℕ
  /-- The second family. -/
  B : OmegaOne → Set ℕ
  /-- The first family increases modulo finite sets. -/
  monoA : ∀ {a b}, a ≤ b → (A a \ A b).Finite
  /-- The second family increases modulo finite sets. -/
  monoB : ∀ {a b}, a ≤ b → (B a \ B b).Finite
  /-- The first family increases strictly. -/
  strict : ∀ {a b}, a < b → (A b \ A a).Infinite
  /-- At each level the two sides are disjoint. -/
  disjoint : ∀ a, Disjoint (A a) (B a)
  /-- No single set almost separates the two sides. -/
  gap : ∀ L, ¬∀ a, (A a \ L).Finite ∧ (L ∩ B a).Finite

open OpenProblems.Solutions.TbeOp0149 in
/-- Hausdorff gaps exist. -/
theorem exists_gap : Nonempty Gap :=
  ⟨⟨gapA, gapB, gapA_sub, gapB_sub, fun {_ b} h ↦ (good b).strict_a _ h,
    fun a ↦ (good a).disj, not_separated⟩⟩

/-- Fix such a gap. -/
def g : Gap := Classical.choice exists_gap

/-- The two countable sets of isolated points. -/
abbrev D := Bool × ℕ

/-- The combined set at a stage. -/
def layer (a : OmegaOne) : Set D :=
  {x | if x.1 then x.2 ∈ g.A a else x.2 ∈ g.B a}

/-- The combined sets increase modulo finite sets. -/
theorem mono {a b : OmegaOne} (h : a ≤ b) : (layer a \ layer b).Finite := by
  apply (((g.monoA h).image (Prod.mk true)).union
    ((g.monoB h).image (Prod.mk false))).subset
  rintro ⟨_ | _, n⟩ hn
  · exact Or.inr ⟨n, hn, rfl⟩
  · exact Or.inl ⟨n, hn, rfl⟩

/-- Each strict increase adds infinitely many points. -/
theorem strict {a b : OmegaOne} (h : a < b) : (layer b \ layer a).Infinite := by
  intro hf
  apply g.strict h
  exact (hf.image Prod.snd).subset fun n hn ↦ ⟨(true,n), hn, rfl⟩

private theorem cross (a b : OmegaOne) : (g.A a ∩ g.B b).Finite := by
  apply ((g.monoA (le_max_left a b)).union (g.monoB (le_max_right a b))).subset
  intro n hn
  by_cases h : n ∈ g.A (max a b)
  · exact Or.inr ⟨hn.2, disjoint_left.mp (g.disjoint _) h⟩
  exact Or.inl ⟨hn.1, h⟩

/-- After removing one bounded part of the family there is still no common
almost upper bound containing at most one of each pair of isolated points. -/
theorem no_split (i : OmegaOne) (C : Set D)
    (hc : ∀ a, ((layer a \ layer i) \ C).Finite)
    (hs : ∀ n, (true, n) ∈ C → (false, n) ∉ C) : False := by
  let L := g.A i ∪ {n | (true, n) ∈ C ∧ n ∉ g.B i}
  apply g.gap L
  intro a
  constructor
  · apply ((cross a i).union ((hc a).image Prod.snd)).subset
    rintro n ⟨hna, hn⟩
    by_cases hi : n ∈ g.B i
    · exact Or.inl ⟨hna, hi⟩
    exact Or.inr ⟨(true,n), ⟨⟨hna, fun h ↦ hn (Or.inl h)⟩,
      fun h ↦ hn (Or.inr ⟨h, hi⟩)⟩, rfl⟩
  · apply ((cross i a).union ((hc a).image Prod.snd)).subset
    rintro n ⟨hn | hn, hna⟩
    · exact Or.inl ⟨hn, hna⟩
    exact Or.inr ⟨(false,n), ⟨⟨hna, hn.2⟩, hs n hn.1⟩, rfl⟩

/-- A regressive map on the positive countable ordinals has an unbounded
set of arguments on which its values are bounded. -/
theorem bounded_values (f : OmegaOne → OmegaOne) (hf : ∀ a, ⊥ < a → f a < a) :
    ∃ i, ∀ b, ∃ a, b < a ∧ f a < i := by
  by_contra! h
  choose u hu using h
  let t : ℕ → OmegaOne := Nat.rec ⊥ (fun _ a ↦ Order.succ (max a (u a)))
  have hs (n : ℕ) : max (t n) (u (t n)) < t (n + 1) := Order.lt_succ _
  have hb := OmegaOne.bddAbove_of_countable (countable_range t)
  let d := ⨆ n, t n
  have hd (n : ℕ) : max (t n) (u (t n)) < d := (hs n).trans_le (le_ciSup hb (n+1))
  have hd0 : ⊥ < d := bot_le.trans_lt (hd 0)
  exact (hf d hd0).not_ge (ciSup_le fun n ↦ hu (t n) d
    ((le_max_right _ _).trans_lt (hd n)))

end TopologyByExample.OrdinalGap
