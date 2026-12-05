/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.25: the injective sequence count of a cardinal is never its power

For every cardinal `𝔪` with `2 ≤ 𝔪`, the cardinal `seq^{1-1}(𝔪)` of repetition-free finite sequences
over a set of size `𝔪` differs from `2 ^ 𝔪`. The statement is about arbitrary cardinals `Cardinal.{u}`,
with `injSeqCard` and cardinal exponentiation as in the glossary and Mathlib. The hypothesis `2 ≤ 𝔪` is
the book's own; no degenerate-case hypothesis is added.

The proof splits on whether `𝔪` is finite. For a finite `𝔪 = n` (with `n ≥ 2`), `seq^{1-1}(n)` is the
natural number `n*`, and `n* ≠ 2^n` because the repetition-free lists over an `n`-element set already
number more than `2^n` (the sorted lists of subsets, together with one unsorted list). For an infinite
`𝔪`, the repetition-free lists form a set of size at most that of all finite lists, which has size `𝔪`,
and Cantor's theorem gives `𝔪 < 2 ^ 𝔪`.

This route uses the cardinal arithmetic that Mathlib provides under the Axiom of Choice; it does not
follow the book's ZF-only argument through its Lemmas 5.22 and 5.24, which is not formalised here. The
statement uses no Cited or Unproved proposition as a hypothesis.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.25 (finite part, helper). For `n ≥ 2`, the count `n*` is at least `2^n + 1`: the
sorted lists of the subsets of `Fin n` give `2^n` distinct repetition-free lists, and the list `[1, 0]`
is repetition-free but not sorted. -/
private theorem two_pow_add_one_le_nStar {n : ℕ} (hn : 2 ≤ n) : 2 ^ n + 1 ≤ nStar n := by
  have h0 : 0 < n := by omega
  have h1 : 1 < n := by omega
  let a : Fin n := ⟨0, h0⟩
  let b : Fin n := ⟨1, h1⟩
  have hbn : [b, a].Nodup := by
    simp [a, b, Fin.ext_iff]
  let f : Option (Finset (Fin n)) → {l : List (Fin n) // l.Nodup} := fun o =>
    match o with
    | none => ⟨[b, a], hbn⟩
    | some s => ⟨s.sort (· ≤ ·), Finset.sort_nodup _ _⟩
  have hf : Function.Injective f := by
    intro o p hop
    have hval := congrArg Subtype.val hop
    cases o with
    | none =>
      cases p with
      | none => rfl
      | some t =>
        exfalso
        have hs := Finset.pairwise_sort t (· ≤ ·)
        change [b, a] = t.sort (· ≤ ·) at hval
        rw [← hval] at hs
        have hba : b ≤ a := (List.pairwise_cons.1 hs).1 a (by simp)
        have h10 : (1 : ℕ) ≤ 0 := hba
        omega
    | some s =>
      cases p with
      | none =>
        exfalso
        have hs := Finset.pairwise_sort s (· ≤ ·)
        change s.sort (· ≤ ·) = [b, a] at hval
        rw [hval] at hs
        have hba : b ≤ a := (List.pairwise_cons.1 hs).1 a (by simp)
        have h10 : (1 : ℕ) ≤ 0 := hba
        omega
      | some t =>
        congr 1
        change s.sort (· ≤ ·) = t.sort (· ≤ ·) at hval
        have := congrArg List.toFinset hval
        simpa using this
  have hcard := Nat.card_le_card_of_injective f hf
  have hcard' : Nat.card (Option (Finset (Fin n))) = 2 ^ n + 1 := by
    simp [Nat.card_eq_fintype_card, Fintype.card_option, Fintype.card_finset]
  rw [hcard'] at hcard
  exact hcard

/-- Halbeisen 5.25 (finite part, helper). For `n ≥ 2`, `n* ≠ 2^n`. -/
private theorem nStar_ne_two_pow {n : ℕ} (hn : 2 ≤ n) : nStar n ≠ 2 ^ n := by
  have := two_pow_add_one_le_nStar hn
  omega

/-- Halbeisen 5.25 (finite part, helper). For `n ∈ ω`, the cardinal `seq^{1-1}(n)` is the natural
number `n*`, viewed in `Cardinal.{u}`. The cardinal is computed on the representative `ULift (Fin n)`,
which carries the same repetition-free lists as `Fin n`. -/
private theorem injSeqCard_natCast (n : ℕ) :
    injSeqCard.{u} (n : Cardinal.{u}) = (nStar n : Cardinal.{u}) := by
  have hn : (n : Cardinal.{u}) = Cardinal.mk (ULift.{u} (Fin n)) := by
    rw [Cardinal.mk_uLift, Cardinal.mk_fin, Cardinal.lift_natCast]
  let e : {l : List (ULift.{u} (Fin n)) // l.Nodup} ≃ {l : List (Fin n) // l.Nodup} :=
    Equiv.subtypeEquiv (Equiv.listEquivOfEquiv Equiv.ulift)
      (fun l => (List.nodup_map_iff Equiv.ulift.injective).symm)
  have hmk : Cardinal.mk {l : List (ULift.{u} (Fin n)) // l.Nodup} =
      Cardinal.mk (ULift.{u} {l : List (Fin n) // l.Nodup}) :=
    Cardinal.mk_congr (e.trans Equiv.ulift.symm)
  rw [hn, injSeqCard_mk, hmk, Cardinal.mk_uLift, ← natCast_nStar, Cardinal.lift_natCast]

/-- Halbeisen 5.25. For every cardinal `𝔪` at least `2`, the cardinal `seq^{1-1}(𝔪)` is not equal
to `2 ^ 𝔪`. -/
theorem injSeqCard_ne_two_pow {m : Cardinal.{u}} (hm : 2 ≤ m) : injSeqCard m ≠ 2 ^ m := by
  by_cases hfin : m < Cardinal.aleph0
  · obtain ⟨n, rfl⟩ := Cardinal.lt_aleph0.1 hfin
    have hn : 2 ≤ n := by exact_mod_cast hm
    have key : (2 : Cardinal.{u}) ^ (n : Cardinal.{u}) = ((2 ^ n : ℕ) : Cardinal.{u}) := by
      norm_cast
    rw [injSeqCard_natCast, key]
    intro h
    exact nStar_ne_two_pow hn (by exact_mod_cast h)
  · rw [not_lt] at hfin
    have hle : injSeqCard m ≤ m := by
      unfold injSeqCard
      calc Cardinal.mk {l : List m.out // l.Nodup}
          ≤ Cardinal.mk (List m.out) := Cardinal.mk_subtype_le _
        _ ≤ max Cardinal.aleph0 (Cardinal.mk m.out) := Cardinal.mk_list_le_max _
        _ = m := by rw [Cardinal.mk_out, max_eq_right hfin]
    exact ne_of_lt (lt_of_le_of_lt hle (Cardinal.cantor m))

end Halbeisen
