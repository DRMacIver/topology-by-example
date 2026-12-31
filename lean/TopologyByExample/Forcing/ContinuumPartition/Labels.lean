/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Order
public import TopologyByExample.Forcing.ContinuumPartition.TripleTests

/-!
# Labels and overlap tests

Label the coordinates of each condition injectively by natural numbers.
For a matrix of conditions, record a bit at the first pair of a triple,
the words attached to its labels, and two tables detecting equal coordinates.
The two comparisons are between entries in the same row and entries in
the same column.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenPseudoProduct

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ e f E : ZFSet.{u}}

/-- The entry at indices i and j. -/
abbrev entry (f i j : ZFSet.{u}) : ZFSet.{u} := apply f (pair i j)

/-- The label of coordinate x in condition p. -/
abbrev label (e p x : ZFSet.{u}) : ZFSet.{u} := apply (apply e p) x

theorem exists_labels (hk : κ ∈ M) :
    ∃ e ∈ M, ∀ p ∈ (poset hk).P, IsInjection (dom p) omega (apply e p) := by
  have hm := prod_mem hk (omega_mem (M := M))
  have hd : Definable2 M fun p g ↦ IsInjection (dom p) omega g := by
    unfold IsInjection
    zfdef
  obtain ⟨e, he, -, hi⟩ := exists_selector_of_definable (poset hk).P_mem
    (powersetIn_mem hm) hd fun p hp ↦ by
      obtain ⟨g, hg, hi⟩ := cnt hp
      refine ⟨g, (mem_powersetIn hm).mpr ⟨hg, fun z hz ↦ ?_⟩, hi⟩
      obtain ⟨i, h, n, hn, rfl⟩ := mem_prod.mp (hi.1.1 hz)
      exact pair_mem_prod.mpr ⟨dom_sub hp h, hn⟩
  exact ⟨e, he, hi⟩

/-- At label n the condition carries word v. -/
def Letter (e p n v : ZFSet.{u}) : Prop :=
  ∃ x ∈ dom p, n = label e p x ∧ v = apply p x

/-- Labels n and m identify a common coordinate. -/
def Overlap (e p q n m : ZFSet.{u}) : Prop :=
  ∃ x ∈ dom p, x ∈ dom q ∧ n = label e p x ∧ m = label e q x

/-- The set of possible tests. -/
def tests (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  prod omega (prod omega (omega ∪ words M))

theorem tests_mem : tests M ∈ M :=
  prod_mem omega_mem (prod_mem omega_mem (union_mem omega_mem words_mem))

theorem tests_countable : IsCountableIn M (tests M) := by
  have hu := union_mem (omega_mem (M := M)) words_mem
  have hc := isCountableIn_union omega_mem words_mem (isCountableIn_omega (M := M)) words_countable
  exact isCountableIn_prod omega_mem (prod_mem omega_mem hu) isCountableIn_omega
    (isCountableIn_prod omega_mem hu isCountableIn_omega hc)

/-- One tagged test on a triple. -/
def test (e f E i j k z : ZFSet.{u}) : Prop :=
  let p := entry f i j
  let q := entry f i k
  let r := entry f j k
  (z = pair (zfNat 0) (pair (zfNat 0) (zfNat 0)) ∧ pair i j ∈ E) ∨
  (∃ x ∈ dom p, z = pair (zfNat 1) (pair (label e p x) (apply p x))) ∨
  (∃ x ∈ dom p, x ∈ dom q ∧ z = pair (zfNat 2) (pair (label e p x) (label e q x))) ∨
  (∃ x ∈ dom q, x ∈ dom r ∧ z = pair (zfNat 3) (pair (label e q x) (label e r x)))

theorem test_bit (e f E i j k : ZFSet.{u}) :
    test e f E i j k (pair (zfNat 0) (pair (zfNat 0) (zfNat 0))) ↔ pair i j ∈ E := by
  simp [test, pair_inj, zfNat_injective.eq_iff]

theorem test_letter (e f E i j k n v : ZFSet.{u}) :
    test e f E i j k (pair (zfNat 1) (pair n v)) ↔ Letter e (entry f i j) n v := by
  simp [test, pair_inj, zfNat_injective.eq_iff, Letter]

theorem test_row (e f E i j k n m : ZFSet.{u}) :
    test e f E i j k (pair (zfNat 2) (pair n m)) ↔
      Overlap e (entry f i j) (entry f i k) n m := by
  simp [test, pair_inj, zfNat_injective.eq_iff, Overlap]

theorem test_column (e f E i j k n m : ZFSet.{u}) :
    test e f E i j k (pair (zfNat 3) (pair n m)) ↔
      Overlap e (entry f i k) (entry f j k) n m := by
  simp [test, pair_inj, zfNat_injective.eq_iff, Overlap]

/-- Apply weak compactness to the four kinds of tests simultaneously. -/
theorem homogeneous_tests (w : IsWeaklyCompactIn M κ) (he : e ∈ M) (hf : f ∈ M)
    (hE : E ∈ M) : ∃ U ∈ M, StrictlyCofinalIn κ U ∧
      ∀ i j k a b c, IncreasingTriple U i j k → IncreasingTriple U a b c →
        ∀ z ∈ tests M, test e f E i j k z ↔ test e f E a b c z := by
  let R (t z : ZFSet.{u}) := ∃ i ∈ κ, ∃ j ∈ κ, ∃ k ∈ κ,
    t = pair i (pair j k) ∧ test e f E i j k z
  have hk := w.mem
  have hR : Definable2 M R := by
    unfold R test entry label
    zfdef
  obtain ⟨U, hu, hco, h⟩ := w.tests tests_mem tests_countable hR
  have heq {i j k} (ht : IncreasingTriple U i j k) (z) :
      R (pair i (pair j k)) z ↔ test e f E i j k z := by
    refine ⟨fun ⟨_, _, _, _, _, _, h, hx⟩ ↦ ?_, fun hx ↦ ⟨i, hco.1 ht.first,
      j, hco.1 ht.second, k, hco.1 ht.third, rfl, hx⟩⟩
    obtain ⟨rfl, h₁⟩ := pair_inj.mp h
    obtain ⟨rfl, rfl⟩ := pair_inj.mp h₁
    exact hx
  exact ⟨U, hu, hco, fun _ _ _ _ _ _ g g' z hz ↦
    (heq g z).symm.trans ((h _ _ _ _ _ _ g g' z hz).trans (heq g' z))⟩

end TopologyByExample.Forcing.CohenPseudoProduct
