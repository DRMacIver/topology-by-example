/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplittingCompacta.Supports

/-!
# Reading prefix tests from first differences

Encode a binary sequence in the odd places of a row. For each test and
each point admitted by that test, copy the odd places of the point and
insert a single marker at the even place just after the required prefix.
A first difference at the marker certifies equality of these prefixes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplittingCompacta.PrefixTest

open Set OrdinalCombinatorics

local notation "Ω" => OrdinalCombinatorics.OmegaOne

private theorem num_lt {i j : ℕ} : num i < num j ↔ i < j := by
  rw [num, num, Ordinal.ToType.mk.strictMono.lt_iff_lt]
  change (i : Ordinal.{0}) < j ↔ _
  exact Nat.cast_lt

/-- Odd places carrying the value one. -/
def Bit (x : ℕ → Bool) (b : Ω) : Prop := ∃ m, b = num (2 * m + 1) ∧ x m = true

/-- A single row whose even places are blank. -/
def row (x : ℕ → Bool) : Set (Ω × Ω) := {p | p.1 = num 0 ∧ Bit x p.2}

theorem countable_row (x : ℕ → Bool) : (row x).Countable := by
  refine ((countable_range num).prod (countable_range num)).mono ?_
  rintro ⟨a, b⟩ ⟨h, m, hm, -⟩
  exact ⟨⟨0, h.symm⟩, _, hm.symm⟩

private theorem bit_even {x : ℕ → Bool} {n : ℕ} : ¬ Bit x (num (2 * n)) := by
  rintro ⟨m, h, -⟩
  have := num_injective h
  omega

private theorem bit_odd {x : ℕ → Bool} {n : ℕ} :
    Bit x (num (2 * n + 1)) ↔ x n = true := by
  refine ⟨?_, fun hx ↦ ⟨n, rfl, hx⟩⟩
  rintro ⟨m, h, hx⟩
  have := num_injective h
  exact (show m = n by omega) ▸ hx

/-- Row `(n,i)` records the point `y i` and, if it passes test `n`, the marker at `2*d n`. -/
private def test (d : ℕ → ℕ) (y : ℕ → ℕ → Bool) (P : ℕ → ℕ → Prop) : Set (Ω × Ω) :=
  {p | ∃ n i, p.1 = num (Nat.pair n i) ∧
    (Bit (y i) p.2 ∨ (p.2 = num (2 * d n) ∧ P n i))}

private theorem test_iff {d : ℕ → ℕ} {y : ℕ → ℕ → Bool} {P : ℕ → ℕ → Prop}
    {b : Ω} {n i : ℕ} : (num (Nat.pair n i), b) ∈ test d y P ↔
      Bit (y i) b ∨ (b = num (2 * d n) ∧ P n i) := by
  refine ⟨?_, fun h ↦ ⟨n, i, rfl, h⟩⟩
  rintro ⟨m, j, h, hh⟩
  obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp (num_injective h)
  exact hh

private theorem prefix_iff {d : ℕ → ℕ} {y : ℕ → ℕ → Bool} {P : ℕ → ℕ → Prop}
    {x : ℕ → Bool} {n i : ℕ} :
    (∀ b < num (2 * d n), (num 0, b) ∈ row x ↔ (num (Nat.pair n i), b) ∈ test d y P) ↔
      ∀ m < d n, y i m = x m := by
  constructor
  · intro h m hm
    have ht := num_lt.mpr (show 2 * m + 1 < 2 * d n by omega)
    have hh := h _ ht
    rw [test_iff, row, mem_ofPred_eq, and_iff_right rfl] at hh
    change Bit x (num (2 * m + 1)) ↔ _ at hh
    simp only [bit_odd, ht.ne, false_and, or_false] at hh
    exact Bool.eq_iff_iff.mpr hh.symm
  intro h b hb
  rw [test_iff, row, mem_ofPred_eq, and_iff_right rfl]
  change Bit x b ↔ _
  simp only [hb.ne, false_and, or_false]
  constructor
  · rintro ⟨m, rfl, hm⟩
    have ht := num_lt.mp hb
    exact ⟨m, rfl, (h m (by omega)).trans hm⟩
  rintro ⟨m, rfl, hm⟩
  have ht := num_lt.mp hb
  exact ⟨m, rfl, (h m (by omega)).symm.trans hm⟩

/-- Fixed countable tables test arbitrary rows for agreement with accepted prefixes. -/
theorem exists_test {d : ℕ → ℕ} (hd : StrictMono d) (y : ℕ → ℕ → Bool) (P : ℕ → ℕ → Prop) :
    ∃ (γ : Ω) (L Y : Set (Ω × Ω)), L.Countable ∧ Y.Countable ∧
      ∀ (x : ℕ → Bool) n, n ∈ firstDiffs (row x) L Y (num 0) γ γ ↔
        ∃ i, P n i ∧ ∀ m < d n, y i m = x m := by
  obtain ⟨γ, hγ⟩ := exists_forall_lt (countable_range num)
  let L := range (fun n ↦ (num (2 * d n), num n))
  have hc := (countable_range num).prod (countable_range num)
  refine ⟨γ, L, test d y P, countable_range _, hc.mono ?_, ?_⟩
  · rintro ⟨a, b⟩ ⟨n, i, h, hh⟩
    refine ⟨⟨_, h.symm⟩, ?_⟩
    rcases hh with ⟨m, hm, -⟩ | ⟨hm, -⟩
    · exact ⟨_, hm.symm⟩
    exact ⟨_, hm.symm⟩
  intro x n
  constructor
  · rintro ⟨a, -, ⟨n', he⟩, k, -, hbit, hp⟩
    obtain ⟨rfl, he'⟩ := Prod.mk.inj he
    obtain rfl := num_injective he'
    have hm : (k, num (2 * d n')) ∈ test d y P :=
      Classical.byContradiction fun hm ↦ bit_even ((hbit.mpr hm).2)
    obtain ⟨m, i, hk, hm'⟩ := hm
    change k = _ at hk
    subst k
    obtain ⟨hnum, hpi⟩ := hm'.resolve_left bit_even
    have hnm := num_injective hnum
    obtain rfl := hd.injective (show d n' = d m by omega)
    exact ⟨i, hpi, prefix_iff.mp hp⟩
  rintro ⟨i, hpi, hp⟩
  refine ⟨_, hγ _ (mem_range_self _), ⟨n, rfl⟩, _, hγ _ (mem_range_self (Nat.pair n i)), ?_,
    prefix_iff.mpr hp⟩
  exact ⟨fun h ↦ (bit_even h.2).elim, fun h ↦ (h (test_iff.mpr (.inr ⟨rfl, hpi⟩))).elim⟩

end TopologyByExample.SplittingCompacta.PrefixTest
