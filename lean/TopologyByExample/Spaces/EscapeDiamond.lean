/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapeOracle

/-!
# Simultaneous guessing under diamond

A marker distinguishes the first three sorts of requests. Unmarked
stages are for countable exceptional sets. Close the stage under the
codes for all columns so every initial trace is read correctly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

open Set Order Cardinal
open scoped Ordinal

namespace TopologyByExample.Escaping

open OrdinalCombinatorics

/-- The least countable ordinal serves as the empty supremum. -/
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

private abbrev Marker := Option (Option Height)

private def marked (m : Marker) (A : ℕ → Set I) : Guess :=
  match m with
  | none => .escape (A 0)
  | some none => .hit (A 0)
  | some (some h) => .height h A

private theorem marker_card (h : Diamond) : #Marker ≤ #I := by
  have hh : #Height ≤ 𝔠 := (mk_set_le _).trans_eq mk_real
  have hi : #I = 𝔠 := by
    rw [h.continuum_hypothesis]
    simp only [I, OmegaOne, RudinDowker.cardinal_index, Nat.cast_zero, zero_add]
  rw [Marker, mk_option, mk_option, hi]
  exact (add_le_add ((add_le_add hh le_rfl).trans_eq
    (add_one_eq aleph0_le_continuum)) le_rfl).trans_eq (add_one_eq aleph0_le_continuum)

/-- One diamond sequence supplies all requests at suitable limit stages. -/
theorem exists_oracle (h : Diamond) : Nonempty Oracle := by
  classical
  obtain ⟨t⟩ := marker_card h
  obtain ⟨d⟩ := h
  have hsize : #(ℕ × I) ≤ #I := by
    rw [mk_prod, lift_id, lift_id, mk_nat, aleph0_mul_mk_eq]
  obtain ⟨e⟩ := hsize
  let tag (m : Marker) := e (0, t m)
  let pos (n : ℕ) (x : I) := e (n + 1, x)
  let index (s : Set I) : I := if hs : s.Countable then (d.exists_delayed hs).choose else ⊥
  have hindex {s : Set I} (hs : s.Countable) : d.delayed (index s) = s := by
    simpa only [index, dite_eq_left hs] using (d.exists_delayed hs).choose_spec
  let code (m : ℕ) (s : Set I) := pos m (index s)
  let V (a : I) (m : ℕ) := {s : Set I | s.Countable ∧ code m s ∈ d.guess a}
  let read (a : I) (n : ℕ) := {x | x < a ∧ pos n x ∈ d.guess a}
  let g (a : I) := if ht : ∃ m, tag m ∈ d.guess a then marked ht.choose (read a)
    else Guess.covers (V a)
  have request (m : Marker) (B : ℕ → Set I) (f : I → I) :
      ∃ a : I, IsSuccLimit a ∧ (∀ b < a, f b < a) ∧
        g a = marked m (fun n ↦ B n ∩ Iio a) := by
    let A := insert (tag m) {i | ∃ n, ∃ x ∈ B n, pos n x = i}
    choose bound hb using fun x ↦ exists_bound_of_countable
      (countable_range (fun n ↦ pos n x))
    obtain ⟨a, hl, hc, hg⟩ := closure_guess d A fun x ↦ max (f x) (max (tag m) (bound x))
    have ht : ∃ k, tag k ∈ d.guess a := by
      rw [hg]
      exact ⟨m, mem_insert _ _, (max_lt_iff.mp (max_lt_iff.mp (hc ⊥ hl.bot_lt)).2).1⟩
    have he : ht.choose = m := by
      have hm : tag ht.choose ∈ A := ((hg ▸ ht.choose_spec) : tag ht.choose ∈ A ∩ Iio a).1
      rcases hm with h | ⟨n, x, _, h⟩
      · exact t.injective (congrArg Prod.snd (e.injective h))
      exact absurd (congrArg Prod.fst (e.injective h)) (Nat.succ_ne_zero n)
    refine ⟨a, hl, fun x hx ↦ (max_lt_iff.mp (hc x hx)).1, ?_⟩
    simp only [g, dite_eq_left ht, he]
    congr 1
    funext n
    ext x
    change x < a ∧ pos n x ∈ d.guess a ↔ x ∈ B n ∧ x < a
    rw [hg]
    constructor
    · rintro ⟨hxa, (heq | ⟨j, y, hy, heq⟩), _⟩
      · exact absurd (congrArg Prod.fst (e.injective heq)) (Nat.succ_ne_zero n)
      have hj : j = n := Nat.succ.inj (congrArg Prod.fst (e.injective heq))
      have hx : y = x := congrArg Prod.snd (e.injective heq)
      exact ⟨hj ▸ hx ▸ hy, hxa⟩
    · rintro ⟨hx, hxa⟩
      have hn : pos n x < bound x := hb x (mem_range_self n)
      exact ⟨hxa, Or.inr ⟨n, x, hx, rfl⟩,
        hn.trans (max_lt_iff.mp (max_lt_iff.mp (hc x hxa)).2).2⟩
  refine ⟨⟨g, code, fun B ↦ request none (fun _ ↦ B),
    fun B ↦ request (some none) (fun _ ↦ B), fun h ↦ request (some (some h)), ?_⟩⟩
  intro U hu f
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

end TopologyByExample.Escaping
