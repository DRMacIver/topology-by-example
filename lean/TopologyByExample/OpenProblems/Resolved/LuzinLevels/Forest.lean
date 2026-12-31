/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import Mathlib.Order.Filter.AtTopBot.CountablyGenerated

/-!
# A countable forest for Miller's Borel order construction

Use a separate vertex at each rank below the desired level. A vertex above
the leaves has infinitely many children, and only finitely many of those
children fall strictly below any given smaller rank. This permits a finite
restriction of a coloring to retain all constraints imposed on low ranks.

See A. W. Miller, *Descriptive Set Theory and Forcing*, §§12–13.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.LuzinLevels

open Set Filter

/-- Vertices have a rank label and a natural number distinguishing siblings.
The tail gives the unique possible parent. -/
abbrev Node (ι : Type) := List (WithBot ι × ℕ)

variable {ι : Type} [LinearOrder ι] (a : ι)

/-- Rank below level `a`, with bottom reserved for leaves. -/
def rank : Node ι → WithBot ι
  | [] => ⊥
  | (r, _) :: _ => if r < a then r else ⊥

lemma rank_lt (s : Node ι) : rank a s < a := by
  cases s with
  | nil => exact WithBot.bot_lt_coe _
  | cons x s =>
    obtain ⟨r, n⟩ := x
    rw [rank]
    split
    · assumption
    · exact WithBot.bot_lt_coe _

lemma rank_exists {i : ι} (hi : i < a) : ∃ s : Node ι, rank a s = i :=
  ⟨[(i, 0)], ite_eq_left (WithBot.coe_lt_coe.mpr hi)⟩

variable [Countable ι]

/-- A sequence below a given nonbottom rank, eventually above each smaller bound. -/
theorem lowerSequence (r : WithBot ι) :
    ∃ f : ℕ → WithBot ι, (r ≠ ⊥ → ∀ n, f n < r) ∧
      ∀ j < r, ∀ᶠ n in atTop, j ≤ f n := by
  by_cases h : r = ⊥
  · exact ⟨fun _ ↦ ⊥, fun hn ↦ (hn h).elim, fun j hj ↦
      (not_lt_bot (h ▸ hj : j < ⊥)).elim⟩
  have : Nonempty (Iio r) := ⟨⟨⊥, bot_lt_iff_ne_bot.mpr h⟩⟩
  obtain ⟨f, -, hf⟩ := exists_seq_monotone_tendsto_atTop_atTop (Iio r)
  exact ⟨fun n ↦ f n, fun _ n ↦ (f n).property, fun j hj ↦
    (tendsto_atTop.1 hf ⟨j, hj⟩)⟩

/-- The numbered successors of a vertex. Only used at vertices above bottom. -/
def child (s : Node ι) (n : ℕ) : Node ι :=
  ((lowerSequence (rank a s)).choose n, n) :: s

lemma child_injective (s : Node ι) : Function.Injective (child a s) :=
  fun _ _ h ↦ congrArg Prod.snd (List.cons.inj h).1

lemma child_rank {s : Node ι} (hs : rank a s ≠ ⊥) (n : ℕ) :
    rank a (child a s n) < rank a s := by
  have h := (lowerSequence (rank a s)).choose_spec.1 hs n
  exact (ite_eq_left (h.trans (rank_lt a s))).trans_lt h

lemma low_children {s : Node ι} {j : WithBot ι} (hj : j < rank a s) :
    {n | rank a (child a s n) < j}.Finite := by
  obtain ⟨N, hN⟩ := eventually_atTop.1
    ((lowerSequence (rank a s)).choose_spec.2 j hj)
  have hs := (bot_lt_iff_ne_bot.mp (bot_le.trans_lt hj))
  refine (finite_lt_nat N).subset fun n hn ↦ show n < N from lt_of_not_ge fun h ↦ ?_
  have h' := (lowerSequence (rank a s)).choose_spec.1 hs n
  change rank a (child a s n) < j at hn
  apply hn.not_ge
  exact (hN n h).trans_eq (ite_eq_left (h'.trans (rank_lt a s))).symm

/-- Edges of the forest, oriented from parent to child. -/
def Edge (s t : Node ι) : Prop := rank a s ≠ ⊥ ∧ ∃ n, child a s n = t

lemma Edge.lt {s t : Node ι} (h : Edge a s t) : rank a t < rank a s := by
  obtain ⟨hs, n, rfl⟩ := h
  exact child_rank a hs n

lemma Edge.tail {s t : Node ι} (h : Edge a s t) : t.tail = s := by
  obtain ⟨-, n, rfl⟩ := h
  rfl

/-- Restrict a finite domain to ranks at most `j`, adding the children below
`j` of any higher vertex of the domain. -/
lemma restrict_domain (D : Set (Node ι)) (hd : D.Finite) (j : WithBot ι) :
    ∃ E : Set (Node ι), E.Finite ∧ (∀ s ∈ E, rank a s ≤ j) ∧
      (∀ s ∈ D, rank a s ≤ j → s ∈ E) ∧
      ∀ s ∈ D, j < rank a s → ∀ t, Edge a s t → rank a t < j → t ∈ E := by
  let L := {s ∈ D | j < rank a s}
  let C (s : Node ι) := child a s '' {n | rank a (child a s n) < j}
  have hf : L.Finite := hd.subset fun _ h ↦ h.1
  have hc (s) (hs : s ∈ L) : (C s).Finite :=
    (low_children a hs.2).image _
  refine ⟨{s ∈ D | rank a s ≤ j} ∪ ⋃ s ∈ L, C s,
    (hd.sep fun s ↦ rank a s ≤ j).union (hf.biUnion hc), ?_,
    fun _ h h' ↦ .inl ⟨h, h'⟩, ?_⟩
  · rintro t (ht | ht)
    · exact ht.2
    obtain ⟨s, -, n, hn, rfl⟩ := mem_iUnion₂.mp ht
    exact le_of_lt hn
  · rintro s hs hj t ⟨-, n, rfl⟩ ht
    exact .inr (mem_iUnion₂.mpr ⟨s, ⟨hs, hj⟩, n, ht, rfl⟩)

end TopologyByExample.OpenProblems.Resolved.LuzinLevels
