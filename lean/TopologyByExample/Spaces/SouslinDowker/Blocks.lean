/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SouslinDowker.Tree

/-!
# Compact neighbourhoods assembled from earlier neighbourhoods

Each node appears at every finite rank. We assign neighbourhood bases in order of
height, breaking ties by rank. At each point we attach a sequence of blocks that are
finite unions of previously available basic sets. Neighbourhoods consist of the centre
and a tail of those blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Order

namespace TopologyByExample.SouslinDowker

/-- A node and its rank in the countable sequence of copies of the tree. -/
@[ext]
structure Point (T : Tree) where
  /-- The underlying node. -/
  node : T.Node
  /-- The index of its copy of the tree. -/
  rank : ℕ

namespace Point

variable {T : Tree} {p q r : Point T}

/-- The level of a point in its own copy. -/
abbrev ht (p : Point T) := T.height p.node

/-- A strict cone in all copies at once. -/
def cone (s : T.Node) : Set (Point T) := {p | T.Prefix s p.node ∧ T.height s < p.ht}

/-- Construction order, permitting simultaneous choices at a given height and rank. -/
def Before (p q : Point T) : Prop := p.ht < q.ht ∨ p.ht = q.ht ∧ p.rank < q.rank

/-- Transitivity of the construction order. -/
theorem Before.trans (h : p.Before q) (h' : q.Before r) : p.Before r := by
  rcases h with h | ⟨he, h⟩ <;> rcases h' with h' | ⟨he', h'⟩
  · exact .inl (h.trans h')
  · exact .inl (h.trans_le he'.le)
  · exact .inl (he.le.trans_lt h')
  · exact .inr ⟨he.trans he', h.trans h'⟩

/-- Earlier points are at no greater height. -/
theorem Before.ht_le (h : p.Before q) : p.ht ≤ q.ht :=
  h.elim le_of_lt fun e ↦ e.1.le

/-- The construction order is well-founded. -/
theorem before_wf : WellFounded (@Before T) := by
  let key := fun p : Point T ↦ (p.ht, p.rank)
  refine Subrelation.wf ?_
    (InvImage.wf key (Prod.lex ⟨(· < ·), wellFounded_lt⟩ ⟨(· < ·), wellFounded_lt⟩).wf)
  intro x y h
  change Prod.Lex (· < ·) (· < ·) (key x) (key y)
  exact Prod.lex_def.mpr h

/-- The initial segment through a given level across every rank is countable. -/
theorem countable_initial (a : OmegaOne) : {p : Point T | p.ht ≤ a}.Countable := by
  apply ((T.countable_below a).prod (countable_univ (α := ℕ)) |>.image
    (fun t : T.Node × ℕ ↦ Point.mk t.1 t.2)).mono
  exact fun p hp ↦ ⟨(p.node, p.rank), ⟨hp, mem_univ _⟩, rfl⟩

/-- Every construction stage has only countably many predecessors. -/
theorem countable_before (p : Point T) : {q : Point T | q.Before p}.Countable :=
  (countable_initial p.ht).mono fun _ h ↦ Before.ht_le h

/-- A decreasing basic system obtained by deleting finitely many initial blocks. -/
def tail (p : Point T) (b : ℕ → Set (Point T)) (n : ℕ) : Set (Point T) :=
  {q | q = p ∨ ∃ i, n ≤ i ∧ q ∈ b i}

/-- Basic sets contain their centres. -/
theorem mem_tail (p : Point T) (b : ℕ → Set (Point T)) (n : ℕ) : p ∈ tail p b n :=
  Or.inl rfl

/-- Basic sets decrease. -/
theorem tail_mono (p : Point T) (b : ℕ → Set (Point T)) : Antitone (tail p b) := by
  rintro _ _ h q (rfl | ⟨i, hi, hq⟩)
  · exact mem_tail _ _ _
  · exact Or.inr ⟨i, h.trans hi, hq⟩

/-- One step of the decomposition of a basic set. -/
theorem tail_eq (p : Point T) (b : ℕ → Set (Point T)) (n : ℕ) :
    tail p b n = b n ∪ tail p b (n + 1) := by
  ext q
  constructor
  · rintro (rfl | ⟨i, hi, hq⟩)
    · exact Or.inr (mem_tail _ _ _)
    rcases hi.eq_or_lt with rfl | h
    · exact Or.inl hq
    · exact Or.inr (Or.inr ⟨i, h, hq⟩)
  · rintro (h | h)
    · exact Or.inr ⟨n, le_rfl, h⟩
    · exact tail_mono _ _ (Nat.le_succ _) h

/-- A choice of block sequences. -/
abbrev Blocks (T : Tree) := Point T → ℕ → Set (Point T)

/-- A finite union of earlier basic neighbourhoods. -/
inductive Piece (f : Blocks T) (p : Point T) : Set (Point T) → Prop
  | empty : Piece f p ∅
  | single {q : Point T} (hq : q.Before p) (n : ℕ) : Piece f p (tail q (f q) n)
  | union {s t} : Piece f p s → Piece f p t → Piece f p (s ∪ t)

/-- Requirements for adding a new point `p` with blocks `b` after the earlier choices `f`. -/
structure Admissible (f : Blocks T) (p : Point T) (b : ℕ → Set (Point T)) : Prop where
  /-- Each block is a finite union of previous basic sets. -/
  piece : ∀ i, Piece f p (b i)
  /-- Blocks never move to a larger rank and consist of earlier points. -/
  earlier : ∀ i, ∀ q ∈ b i, q.Before p ∧ q.rank ≤ p.rank
  /-- Earlier basic sets eventually miss the neighbourhoods. -/
  avoid : ∀ q, q.Before p → ∃ n, Disjoint (tail p b n) (tail q (f q) 0)
  /-- Strict cones are neighbourhoods of their points. -/
  narrow : ∀ s, p ∈ cone s → ∃ n, tail p b n ⊆ cone s
  /-- Each neighbourhood contains a final interval of the branch in this copy. -/
  vertical : ∀ n, ∀ a < p.ht, ∃ d < p.ht, ∀ y, T.Prefix y p.node → d < T.height y →
    (⟨y, p.rank⟩ : Point T) ∈ tail p b n
  /-- At limit levels each neighbourhood visits the preceding copy at the same level. -/
  horizontal : IsSuccLimit p.ht → ∀ n m, p.rank = m + 1 →
    ∃ y, T.height y = p.ht ∧ (⟨y, m⟩ : Point T) ∈ tail p b n
  /-- Nonlimit levels consist of isolated points. -/
  isolated : ¬IsSuccLimit p.ht → tail p b 0 = {p}

variable {f g : Blocks T} {b : ℕ → Set (Point T)}

/-- Membership in a basic set constrains both height and rank. -/
theorem Admissible.bounds (h : Admissible f p b) {n : ℕ} (hq : q ∈ tail p b n) :
    (q = p ∨ q.Before p) ∧ q.rank ≤ p.rank := by
  rcases hq with rfl | ⟨i, _, hi⟩
  · exact ⟨Or.inl rfl, le_rfl⟩
  · exact ⟨Or.inr (h.earlier i q hi).1, (h.earlier i q hi).2⟩

/-- A basic set is bounded in height by its centre. -/
theorem Admissible.ht_le (h : Admissible f p b) {n : ℕ} (hq : q ∈ tail p b n) :
    q.ht ≤ p.ht := (h.bounds hq).1.elim (fun e ↦ e ▸ le_rfl) Before.ht_le

/-- The conditions on new blocks depend only on the earlier blocks. -/
theorem Admissible.congr (h : Admissible f p b) (he : ∀ q, q.Before p → f q = g q) :
    Admissible g p b := by
  refine ⟨fun i ↦ ?_, h.earlier, fun q hq ↦ ?_, h.narrow, h.vertical, h.horizontal, h.isolated⟩
  · have hpiece : ∀ s, Piece f p s → Piece g p s := by
      intro s hs
      induction hs with
      | empty => exact .empty
      | @single q hq n => rw [he q hq]; exact .single hq n
      | union _ _ ih ik => exact .union ih ik
    exact hpiece _ (h.piece i)
  · rw [← he q hq]
    exact h.avoid q hq

end Point

end TopologyByExample.SouslinDowker
