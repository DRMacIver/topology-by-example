/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchLadders

/-!
# Recurring finite patterns

Some row of an uncountable family has every finite pattern of fixed
entries repeated uncountably often inside the family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.Construction

open Set Filter Topology

variable {A : Set OmegaOne}

theorem patterns (F : Rows) (hA : ¬A.Countable) :
    ∃ I : Set ℕ, I.Infinite ∧ ∀ n : ℕ,
      ¬{b ∈ A | ∀ i ∈ I, i ≤ n → (F b).val i = b}.Countable := by
  classical
  let occurs (p : Finset ℕ) := {b ∈ A | ∀ i ∈ p, (F b).val i = b}
  let small (p) := if (occurs p).Countable then occurs p else ∅
  have hs (p) : (small p).Countable := by
    unfold small
    split
    · assumption
    exact countable_empty
  obtain ⟨b, hb, h⟩ := not_subset.mp fun he ↦ hA ((countable_iUnion hs).mono he)
  refine ⟨_, (F b).fixed, fun n hn ↦ ?_⟩
  let p := (Finset.range (n + 1)).filter fun i ↦ (F b).val i = b
  have hp : (occurs p).Countable := by
    apply Set.Countable.mono _ hn
    intro a ha
    refine ⟨ha.1, fun i hi hi' ↦ ha.2 i ?_⟩
    exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le hi'), hi⟩
  apply h
  refine mem_iUnion.mpr ⟨p, ?_⟩
  rw [show small p = occurs p from ite_eq_left hp]
  exact ⟨hb, fun i hi ↦ (Finset.mem_filter.mp hi).2⟩

theorem unbounded (hA : ¬A.Countable) (b : OmegaOne) : ∃ c ∈ A, b < c := by
  by_contra! h
  exact hA ((OmegaOne.countable_Iic b).mono fun x hx ↦ h x hx)

theorem cofinal_ladder (a : OmegaOne) (hpos : ⊥ < a) (B : ℕ → Set OmegaOne)
    (h : ∀ n, ∀ b < a, ∃ c ∈ B n, b < c ∧ c < a) :
    ∃ L : Ladder a, ∀ n, L.seq n ∈ B n := by
  obtain ⟨e, he⟩ := (OmegaOne.countable_Iio a).exists_surjective ⟨⊥, hpos⟩
  have hex (n) (b : Iio a) : ∃ c : Iio a, c.val ∈ B n ∧ b < c := by
    obtain ⟨c, hc, hbc, hca⟩ := h n b b.property
    exact ⟨⟨c, hca⟩, hc, hbc⟩
  choose f hf using hex
  let g : ℕ → Iio a := Nat.rec (f 0 (e 0)) fun n p ↦ f (n + 1) (max p (e (n + 1)))
  have hg (n) : (g n).val ∈ B n := by
    cases n
    · exact (hf _ _).1
    exact (hf _ _).1
  have hgt (n) : e n < g n := by
    cases n
    · exact (hf _ _).2
    exact (le_max_right _ _).trans_lt (hf _ _).2
  have hm : StrictMono g := strictMono_nat_of_lt_succ fun n ↦
    (le_max_left _ _).trans_lt (hf _ _).2
  refine ⟨⟨fun n ↦ (g n).val, fun n ↦ (g n).property, fun _ _ h ↦ hm h,
    tendsto_order.mpr ⟨?_, ?_⟩⟩, hg⟩
  · intro b hb
    obtain ⟨n, hn⟩ := he ⟨b, hb⟩
    have hn' := hgt n
    rw [hn] at hn'
    exact (eventually_ge_atTop n).mono fun _ h ↦ hn'.trans_le (hm.monotone h)
  intro b hb
  exact Eventually.of_forall fun n ↦ (show (g n).val < a from (g n).property).trans hb

end TopologyByExample.OrdinalPatches.Construction
