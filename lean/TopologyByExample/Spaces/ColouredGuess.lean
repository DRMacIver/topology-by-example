/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColouredSupports

/-!
# Guessing coloured ladders and sequences of families under diamond

Use one column of the countable ordinals for markers. A marker specifies the
colour of a ladder request. When no marker is present, the other columns
describe countable exceptional sets, indexed by the inning of a cover game.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order
open scoped Cardinal Ordinal

namespace TopologyByExample.Coloured

open OrdinalCombinatorics

/-- Either a set of ordinals with a requested colour or a sequence of families. -/
inductive Guess
  /-- A ladder request. -/
  | ladder (n : ℕ) (B : Set I)
  /-- A sequence of families of exceptional sets. -/
  | covers (U : ℕ → Set (Set I))

/-- Both sorts of requests occur at limit ordinals closed under any prescribed map. -/
structure Oracle where
  /-- The request at each stage. -/
  g : I → Guess
  /-- An ordinal identifying an inning and a countable exceptional set. -/
  code : ℕ → Set I → I
  /-- Guess a colour and a set up to the chosen stage. -/
  ladder : ∀ (n : ℕ) (B : Set I) (f : I → I), ∃ a : I, IsSuccLimit a ∧
    (∀ b < a, f b < a) ∧ g a = Guess.ladder n (B ∩ Iio a)
  /-- Guess subfamilies containing all sets whose codes precede the chosen stage. -/
  covers : ∀ (U : ℕ → Set (Set I)), (∀ m, ∀ s ∈ U m, s.Countable) →
    ∀ (f : I → I), ∃ (a : I) (V : ℕ → Set (Set I)), IsSuccLimit a ∧
      (∀ b < a, f b < a) ∧ g a = Guess.covers V ∧ (∀ m, V m ⊆ U m) ∧
      ∀ m, ∀ s ∈ U m, code m s < a → s ∈ V m

/-- The least countable ordinal supplies the initial stage. -/
local instance : OrderBot I := WellFoundedLT.toOrderBot I

private theorem closure_guess (d : DiamondSequence) (A : Set I) (f : I → I) :
    ∃ a : I, IsSuccLimit a ∧ (∀ b < a, f b < a) ∧ d.guess a = A ∩ Iio a := by
  have hcf : Order.cof I ≠ ℵ₀ := by
    simpa only [I, OmegaOne, RudinDowker.cof_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_lt_aleph_one.ne'
  have hc : IsClub {a : I | ∀ b < a, f b < a} :=
    IsClub.diag hcf (fun b ↦ isClub_Ioi (f b))
  obtain ⟨a, h, hl, hf⟩ := d.stationary A (isClub_limitStages.inter hcf hc)
  exact ⟨a, hl, hf, h⟩

/-- A single diamond sequence provides both types of guesses. -/
theorem exists_oracle (h : Diamond) : Nonempty Oracle := by
  classical
  obtain ⟨d⟩ := h
  have hsize : #(ℕ × I) ≤ #I := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat,
      Cardinal.aleph0_mul_mk_eq]
  obtain ⟨e⟩ := hsize
  let tag (n : ℕ) := e (0, e (n, ⊥))
  let pos (x : I) := e (1, x)
  let index (s : Set I) : I := if hs : s.Countable then (d.exists_delayed hs).choose else ⊥
  have hindex {s : Set I} (hs : s.Countable) : d.delayed (index s) = s := by
    simpa only [index, dite_eq_left hs] using (d.exists_delayed hs).choose_spec
  let code (m : ℕ) (s : Set I) := e (m + 1, index s)
  let V (a : I) (m : ℕ) := {s : Set I | s.Countable ∧ code m s ∈ d.guess a}
  let g (a : I) := if ht : ∃ n, tag n ∈ d.guess a then
      Guess.ladder ht.choose {x | x < a ∧ pos x ∈ d.guess a}
    else Guess.covers (V a)
  refine ⟨⟨g, code, ?_, ?_⟩⟩
  · intro n B f
    let A := insert (tag n) (pos '' B)
    obtain ⟨a, hl, hc, hg⟩ := closure_guess d A fun x ↦ max (f x) (max (tag n) (pos x))
    have ht : ∃ k, tag k ∈ d.guess a := by
      rw [hg]
      exact ⟨n, mem_insert _ _, (max_lt_iff.mp (max_lt_iff.mp (hc ⊥ hl.bot_lt)).2).1⟩
    have he : ht.choose = n := by
      have hm : tag ht.choose ∈ A := ((hg ▸ ht.choose_spec) : tag ht.choose ∈ A ∩ Iio a).1
      rcases hm with h | ⟨x, _, h⟩
      · exact congrArg Prod.fst (e.injective (congrArg Prod.snd (e.injective h)))
      · exact absurd (congrArg Prod.fst (e.injective h)) (Nat.succ_ne_zero 0)
    refine ⟨a, hl, fun x hx ↦ (max_lt_iff.mp (hc x hx)).1, ?_⟩
    simp only [g, dite_eq_left ht, he]
    congr 1
    ext x
    rw [mem_ofPred_eq, hg, mem_inter_iff, mem_inter_iff, mem_Iio]
    constructor
    · rintro ⟨hxa, (heq | ⟨z, hz, heq⟩), _⟩
      · exact absurd (congrArg Prod.fst (e.injective heq)) (Nat.succ_ne_zero 0)
      · exact ⟨(show z = x from congrArg Prod.snd (e.injective heq)) ▸ hz, hxa⟩
    · rintro ⟨hx, hxa⟩
      exact ⟨hxa, mem_insert_of_mem _ (mem_image_of_mem pos hx),
        (max_lt_iff.mp (max_lt_iff.mp (hc x hxa)).2).2⟩
  · intro U hu f
    let A := {i : I | ∃ m, ∃ s ∈ U m, code m s = i}
    obtain ⟨a, hl, hc, hg⟩ := closure_guess d A f
    have ht : ¬∃ k, tag k ∈ d.guess a := by
      rw [hg]
      rintro ⟨k, ⟨m, s, _, h⟩, _⟩
      exact Nat.succ_ne_zero m (congrArg Prod.fst (e.injective h))
    refine ⟨a, V a, hl, hc, dite_eq_right ht, ?_, ?_⟩
    · rintro m s ⟨hs, h⟩
      rw [hg] at h
      obtain ⟨k, t, ht, he⟩ := h.1
      have hk : k = m := Nat.succ.inj (congrArg Prod.fst (e.injective he))
      have heq : index t = index s := congrArg Prod.snd (e.injective he)
      have hts : t = s := (hindex (hu k t ht)).symm.trans ((congrArg d.delayed heq).trans
        (hindex hs))
      exact hk ▸ hts ▸ ht
    · intro m s hs hsa
      exact ⟨hu m s hs, hg.symm ▸ ⟨⟨m, s, hs, rfl⟩, hsa⟩⟩

end TopologyByExample.Coloured
