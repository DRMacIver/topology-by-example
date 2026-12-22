/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiamondLadders

/-!
# Guessing a ladder endpoint and a set of possible ladder points

One column of the diamond sequence codes a single endpoint, a second codes the
set. Bounded guesses also schedule every subset of the natural numbers cofinally.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order
open scoped Cardinal Ordinal

namespace TopologyByExample.LabelledLadders

open OrdinalCombinatorics

/-- The countable ordinals. -/
abbrev I := OrdinalCombinatorics.OmegaOne

/-- First stage of the construction. -/
scoped instance : OrderBot I := WellFoundedLT.toOrderBot I

/-- Requests for a ladder, and a schedule of labels for individual points. -/
structure Oracle where
  /-- The prospective endpoint. -/
  tip : I → I
  /-- The points available at each stage. -/
  pool : I → Set I
  /-- The prospective label. -/
  label : I → Set ℕ
  /-- Guesses can be made at limit stages closed under prescribed bounds. -/
  guess : ∀ (x : I) (S : Set I) (f : I → I), ∃ a : I, IsSuccLimit a ∧
    (∀ b < a, f b < a) ∧ x < a ∧ tip a = x ∧ pool a = S ∩ Iio a
  /-- Every possible label is scheduled arbitrarily late. -/
  late : ∀ (H : Set ℕ) (b : I), ∃ a : I, b < a ∧ label a = H

/-- Diamond simultaneously provides the guesses and the cofinal schedule. -/
theorem exists_oracle (h : Diamond) : Nonempty Oracle := by
  classical
  obtain ⟨d⟩ := h
  have hsize : #(ℕ × I) ≤ #I := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat,
      Cardinal.aleph0_mul_mk_eq]
  obtain ⟨e⟩ := hsize
  let tag (x : I) := e (0, x)
  let pos (x : I) := e (1, x)
  let tip (a : I) := if ht : ∃ x, tag x ∈ d.guess a then ht.choose else ⊥
  let pool (a : I) := {x | x < a ∧ pos x ∈ d.guess a}
  let code (n : ℕ) := e (n, ⊥)
  let label (a : I) := code ⁻¹' d.guess a
  refine ⟨⟨tip, pool, label, ?_, ?_⟩⟩
  · intro x S f
    let A := insert (tag x) (pos '' S)
    let g (b : I) := max (max x (tag x)) (max (f b) (pos b))
    have hcf : Order.cof I ≠ ℵ₀ := by
      simpa only [I, OmegaOne, RudinDowker.cof_index, Nat.cast_zero, zero_add] using
        Cardinal.aleph0_lt_aleph_one.ne'
    have hc : IsClub {a : I | ∀ b < a, g b < a} :=
      IsClub.diag hcf (fun b ↦ isClub_Ioi (g b))
    obtain ⟨a, hg, hl, hcl⟩ := d.stationary A (isClub_limitStages.inter hcf hc)
    change d.guess a = A ∩ Iio a at hg
    change IsSuccLimit a at hl
    have hx := max_lt_iff.mp (max_lt_iff.mp (hcl ⊥ hl.bot_lt)).1
    have hb (b : I) (hba : b < a) := max_lt_iff.mp (max_lt_iff.mp (hcl b hba)).2
    refine ⟨a, hl, fun b hba ↦ (hb b hba).1, hx.1, ?_, ?_⟩
    · have ht : ∃ z, tag z ∈ d.guess a := ⟨x, hg.symm ▸ ⟨mem_insert _ _, hx.2⟩⟩
      rw [show tip a = ht.choose from dite_eq_left ht]
      have hm : tag ht.choose ∈ A := (hg.subset ht.choose_spec).1
      rcases hm with h | ⟨y, _, h⟩
      · exact congrArg Prod.snd (e.injective h)
      · exact absurd (congrArg Prod.fst (e.injective h)) (Nat.succ_ne_zero 0)
    ext y
    change (y < a ∧ pos y ∈ d.guess a) ↔ y ∈ S ∧ y < a
    rw [hg]
    constructor
    · rintro ⟨hy, (he | ⟨z, hz, he⟩), _⟩
      · exact absurd (congrArg Prod.fst (e.injective he)) (Nat.succ_ne_zero 0)
      · exact ⟨(show z = y from congrArg Prod.snd (e.injective he)) ▸ hz, hy⟩
    · rintro ⟨hy, hya⟩
      exact ⟨hya, mem_insert_of_mem _ (mem_image_of_mem pos hy), (hb y hya).2⟩
  intro H b
  obtain ⟨c, hc⟩ := exists_bound_of_countable (countable_range code)
  obtain ⟨a, ha, hg⟩ := d.guess_bounded (b := max b c) <|
    (image_subset_range code H).trans (hc.trans (Iio_subset_Iio (le_max_right _ _)))
  refine ⟨a, (le_max_left _ _).trans_lt ha, ?_⟩
  unfold label
  rw [hg, preimage_image_eq _ (show Function.Injective code from
    fun _ _ h ↦ congrArg Prod.fst (e.injective h))]

/-- An endpoint is approximated by a pool at arbitrarily high ranks. -/
def Ready (a : I) (B : I → Set ℕ) (x : I) (S : Set I) : Prop :=
  IsSuccLimit a ∧ x < a ∧ ∀ t : Finset ℕ, (t : Set ℕ) ⊆ B x →
    ∀ b < a, ∃ y ∈ S, y < a ∧ b < y ∧ (t : Set ℕ) ⊆ B y

/-- Uncountably many approximations at each precision are guessed cofinally at a stage. -/
theorem Oracle.ready (o : Oracle) (B : I → Set ℕ) (x : I) (S : Set I)
    (h : ∀ t : Finset ℕ, (t : Set ℕ) ⊆ B x → ¬{y ∈ S | (t : Set ℕ) ⊆ B y}.Countable) :
    ∃ a, o.tip a = x ∧ o.pool a ⊆ S ∧ Ready a B (o.tip a) (o.pool a) := by
  let T := {t : Finset ℕ // (t : Set ℕ) ⊆ B x}
  have above (b : I) (t : T) : ∃ y ∈ S, b < y ∧ (t.val : Set ℕ) ⊆ B y := by
    obtain ⟨c, hc⟩ := exists_gt b
    obtain ⟨y, hy, hcy⟩ := isCofinal_of_uncountable (h _ t.property) c
    exact ⟨y, hy.1, hc.trans_le hcy, hy.2⟩
  choose y hy hb ht using above
  choose f hf using fun b ↦ exists_bound_of_countable (countable_range (y b))
  obtain ⟨a, hl, hc, hxa, he, hs⟩ := o.guess x S f
  refine ⟨a, he, hs.subset.trans inter_subset_left, ?_⟩
  rw [he, hs]
  refine ⟨hl, hxa, fun t htx b hba ↦ ?_⟩
  let u : T := ⟨t, htx⟩
  have ha := (show y b u < f b from hf b (mem_range_self u)).trans (hc b hba)
  exact ⟨_, ⟨hy b u, ha⟩, ha, hb b u, ht b u⟩

end TopologyByExample.LabelledLadders
