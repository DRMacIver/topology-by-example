/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RankedPSpaces.Split

/-!
# The tree of ranked sets

Iterating the splitting families produces countably many levels. Two nodes
with uncountable intersection are comparable, and equal ranges can occur
only at the same level.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.RankedPSpaces

/-- The identity enumeration at the top of the tree. -/
def root : Node := Embedding.refl _

/-- Nodes reached from the root in exactly the given number of successor steps. -/
def level (F : Node → Set Node) : ℕ → Set Node
  | 0 => {root}
  | n + 1 => {q | ∃ p ∈ level F n, q ∈ F p}

/-- All nodes on levels congruent to `k` modulo two. -/
def side (F : Node → Set Node) (k : ℕ) : Set Node :=
  {p | ∃ n, p ∈ level F n ∧ n % 2 = k}

variable {F : Node → Set Node} (hF : ∀ p, Splits p (F p))

theorem Apart.not_sub {p q : Node} (h : Apart p q) : ¬range q ⊆ range p :=
  fun hq ↦ uncountable q (Set.Countable.mono (subset_inter hq Subset.rfl) h)

include hF

theorem same {n : ℕ} {p q : Node} (hp : p ∈ level F n) (hq : q ∈ level F n)
    (hne : p ≠ q) : Apart p q := by
  induction n generalizing p q with
  | zero =>
    have hp' : p = root := hp
    have hq' : q = root := hq
    exact (hne (hp'.trans hq'.symm)).elim
  | succ n ih =>
    obtain ⟨r, hr, hp⟩ := hp
    obtain ⟨s, hs, hq⟩ := hq
    by_cases he : r = s
    · subst s
      exact (hF r).apart p hp q hq hne
    · exact (ih hr hs he).mono ((hF r).below _ hp).sub ((hF s).below _ hq).sub

theorem later {m n : ℕ} {p q : Node} (hmn : m < n) (hp : p ∈ level F m)
    (hq : q ∈ level F n) : Below q p ∨ Apart q p := by
  induction n generalizing q with
  | zero => omega
  | succ n ih =>
    obtain ⟨r, hr, hq⟩ := hq
    have hb := (hF r).below _ hq
    have ha : Below r p ∨ Apart r p ∨ r = p := by
      rcases (Nat.le_of_lt_succ hmn).eq_or_lt with he | hlt
      · subst n
        by_cases he : r = p
        · exact Or.inr (Or.inr he)
        exact Or.inr (Or.inl (same hF hr hp he))
      · exact (ih hlt hr).imp_right Or.inl
    rcases ha with h | h | rfl
    · exact Or.inl (hb.trans h)
    · exact Or.inr (h.mono hb.sub Subset.rfl)
    · exact Or.inl hb

theorem compare_nodes {m n : ℕ} {p q : Node} (hp : p ∈ level F m) (hq : q ∈ level F n) :
    range p ⊆ range q ∨ Apart p q ∨ Below q p := by
  rcases lt_trichotomy m n with h | rfl | h
  · exact Or.inr ((later hF h hp hq).symm.imp_left Apart.symm)
  · by_cases he : p = q
    · exact Or.inl (he ▸ Subset.rfl)
    · exact Or.inr (Or.inl (same hF hp hq he))
  · exact (later hF h hq hp).imp Below.sub Or.inl

theorem eq_level {m n : ℕ} {p q : Node} (hp : p ∈ level F m) (hq : q ∈ level F n)
    (he : range p = range q) : m = n := by
  have aux {a b : ℕ} {x y : Node} (hx : x ∈ level F a) (hy : y ∈ level F b)
      (h : range x ⊆ range y) : b ≤ a := by
    by_contra! hab
    exact (later hF hab hx hy).elim (fun hb ↦ hb.not_sub h) (fun hu ↦ hu.not_sub h)
  exact le_antisymm (aux hq hp he.symm.subset) (aux hp hq he.subset)

theorem child (p : Node) : ∃ q, q ∈ F p := by
  rcases (hF p).decide (range p) with ⟨q, hq, -⟩ | ⟨S, hs, hc, he⟩
  · exact ⟨q, hq⟩
  obtain ⟨i, hi, hi'⟩ := survives p S hc (fun q hq ↦ (hF p).below q (hs hq)) _ he
  have h := mem_range_self (f := p) i
  exact (hi ⟨⟨h, h⟩, fun h' ↦ by
    obtain ⟨q, hq, hq'⟩ := mem_iUnion₂.mp h'
    exact hi' q hq hq'⟩).elim

end TopologyByExample.OpenProblems.Resolved.RankedPSpaces
