/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.15: Cantor's normal form theorem

This item says that every positive ordinal can be written, in exactly one way, as a finite sum of
terms `ω^e · k` in which the exponents strictly decrease, the first exponent is at most the ordinal,
and each coefficient `k` is a positive integer. A representation is rendered as a finite list of
pairs `(e, k)` with `e : Ordinal` and `k : ℕ`, listed in the book's order, so the first pair is the
leading term; the length of the list is the number of terms `n + 1`. The condition
`α ≥ α₀ > α₁ > … > αₙ ≥ 0` becomes four clauses on that list: the list is non-empty, its exponents
strictly decrease, the first exponent is at most `α`, and every exponent is non-negative. The sum is
the right fold of `ω^e · k` with ordinal addition. Ordinal addition is associative, so the grouping of
the book's sum does not matter.

The representation is given by the local predicate `CantorNormalFormOf`; the book's uniqueness claim
is that exactly one list satisfies it. The statement is the glossary's `Halbeisen.cnf` with its
positivity and integrality conditions made explicit. Nothing in this item is deferred. The proof
goes through Mathlib's base-`ω` expansion: existence is read off that expansion, and uniqueness
shows that any representation is that expansion, by induction on the list.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

-- LOCAL DEF

/-- Halbeisen 5.15 (local). The list `l` of pairs `(αᵢ, kᵢ)` is a representation of `α` in the
form `ω^{α₀} · k₀ + … + ω^{αₙ} · kₙ` of the theorem: the list is non-empty, the exponents strictly
decrease, the first exponent is at most `α`, the exponents are non-negative, the coefficients are
positive natural numbers, and the sum of the terms `ω^e · k` is `α`. -/
def CantorNormalFormOf (α : Ordinal.{u}) (l : List (Ordinal.{u} × ℕ)) : Prop :=
  l ≠ [] ∧
  (l.map Prod.fst).Pairwise (· > ·) ∧
  (∀ p ∈ l.head?, p.1 ≤ α) ∧
  (∀ p ∈ l, 0 ≤ p.1) ∧
  (∀ p ∈ l, 0 < p.2) ∧
  l.foldr (fun p r => Ordinal.omega0 ^ p.1 * (p.2 : Ordinal.{u}) + r) 0 = α

/-- Lift a pair with a natural-number coefficient to a pair with an ordinal coefficient. -/
private def liftCoeff (p : Ordinal.{u} × ℕ) : Ordinal.{u} × Ordinal.{u} :=
  (p.1, (p.2 : Ordinal.{u}))

/-- A positive natural number is a positive ordinal. -/
private theorem natCast_pos_aux {n : ℕ} (h : 0 < n) : (0 : Ordinal.{u}) < (n : Ordinal.{u}) := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  rw [Nat.cast_succ, ← Order.succ_eq_add_one]
  exact Order.lt_succ_of_le zero_le

private theorem liftCoeff_injective : Function.Injective (liftCoeff.{u}) := by
  intro p q h
  simp only [liftCoeff, Prod.mk.injEq] at h
  exact Prod.ext h.1 (Nat.cast_injective h.2)

/-- A list of terms with strictly decreasing exponents, all below `e`, and with coefficients
in `(0, ω)` sums to less than `ω ^ e`. The induction peels off the leading term, whose coefficient
is below `ω`, and uses the bound for the rest of the list at the next exponent. -/
private theorem foldr_lt_opow :
    ∀ (M : List (Ordinal.{u} × Ordinal.{u})) (e : Ordinal.{u}),
      (M.map Prod.fst).Pairwise (· > ·) → (∀ p ∈ M, 0 < p.2 ∧ p.2 < Ordinal.omega0) →
      (∀ p ∈ M, p.1 < e) →
      M.foldr (fun p s => Ordinal.omega0 ^ p.1 * p.2 + s) 0 < Ordinal.omega0 ^ e
  | [], e, _, _, _ => by
      show (0 : Ordinal.{u}) < Ordinal.omega0 ^ e
      exact Ordinal.opow_pos e Ordinal.omega0_pos
  | (e', k) :: r, e, hs, hc, hl => by
      rw [List.map_cons, List.pairwise_cons] at hs
      have hr_lt : ∀ q ∈ r, q.1 < e' := fun q hq => hs.1 q.1 (List.mem_map_of_mem hq)
      have hk := hc (e', k) List.mem_cons_self
      have hS := foldr_lt_opow r e' hs.2 (fun q hq => hc q (List.mem_cons_of_mem _ hq)) hr_lt
      have he : e' < e := hl (e', k) List.mem_cons_self
      show Ordinal.omega0 ^ e' * k + r.foldr (fun p s => Ordinal.omega0 ^ p.1 * p.2 + s) 0
        < Ordinal.omega0 ^ e
      calc Ordinal.omega0 ^ e' * k + r.foldr (fun p s => Ordinal.omega0 ^ p.1 * p.2 + s) 0
          < Ordinal.omega0 ^ e' * k + Ordinal.omega0 ^ e' := (add_lt_add_iff_left _).2 hS
        _ = Ordinal.omega0 ^ e' * Order.succ k := (Ordinal.mul_succ _ _).symm
        _ ≤ Ordinal.omega0 ^ e' * Ordinal.omega0 :=
            mul_le_mul_right (Order.succ_le_of_lt hk.2) _
        _ = Ordinal.omega0 ^ (e' + 1) := (Ordinal.opow_add_one _ _).symm
        _ ≤ Ordinal.omega0 ^ e :=
            Ordinal.opow_le_opow_right Ordinal.omega0_pos (Order.add_one_le_of_lt he)

/-- A list of terms with strictly decreasing exponents and coefficients in `(0, ω)` is exactly the
base-`ω` expansion of the ordinal it sums to. The induction adds the leading term, using that the
rest of the list sums to less than the leading power of `ω`, which is the content of
`Ordinal.CNF.opow_mul_add`. -/
private theorem eq_cnf_of_sorted :
    ∀ M : List (Ordinal.{u} × Ordinal.{u}),
      (M.map Prod.fst).Pairwise (· > ·) → (∀ p ∈ M, 0 < p.2 ∧ p.2 < Ordinal.omega0) →
      M = Ordinal.CNF Ordinal.omega0 (M.foldr (fun p s => Ordinal.omega0 ^ p.1 * p.2 + s) 0)
  | [], _, _ => by simp
  | (e, k) :: r, hs, hc => by
      rw [List.map_cons, List.pairwise_cons] at hs
      have hr_lt : ∀ q ∈ r, q.1 < e := fun q hq => hs.1 q.1 (List.mem_map_of_mem hq)
      have hk := hc (e, k) List.mem_cons_self
      have hS := foldr_lt_opow r e hs.2 (fun q hq => hc q (List.mem_cons_of_mem _ hq)) hr_lt
      have ih := eq_cnf_of_sorted r hs.2 (fun q hq => hc q (List.mem_cons_of_mem _ hq))
      show (e, k) :: r = Ordinal.CNF Ordinal.omega0
        (Ordinal.omega0 ^ e * k + r.foldr (fun p s => Ordinal.omega0 ^ p.1 * p.2 + s) 0)
      rw [Ordinal.CNF.opow_mul_add Ordinal.one_lt_omega0 hk.1.ne' hk.2 hS, ← ih]

/-- The coefficient-lifted list of a representation is the base-`ω` expansion of `α`. -/
private theorem map_lift_eq_cnf {α : Ordinal.{u}} {L : List (Ordinal.{u} × ℕ)}
    (hL : CantorNormalFormOf α L) : L.map liftCoeff = Ordinal.CNF Ordinal.omega0 α := by
  obtain ⟨-, hpw, -, -, hpos, hsum⟩ := hL
  have hfst : (L.map liftCoeff).map Prod.fst = L.map Prod.fst := by
    simp [List.map_map, Function.comp_def, liftCoeff]
  have hcoef : ∀ q ∈ L.map liftCoeff, 0 < q.2 ∧ q.2 < Ordinal.omega0 := by
    intro q hq
    obtain ⟨p, hp, rfl⟩ := List.mem_map.1 hq
    exact ⟨natCast_pos_aux (hpos p hp), Ordinal.natCast_lt_omega0 _⟩
  have hsum' : (L.map liftCoeff).foldr (fun p s => Ordinal.omega0 ^ p.1 * p.2 + s) 0 = α := by
    rw [List.foldr_map]
    exact hsum
  have key := eq_cnf_of_sorted (L.map liftCoeff) (by rw [hfst]; exact hpw) hcoef
  rw [hsum'] at key
  exact key

/-- Every list of natural-number coefficients lifts to any list whose coefficients are natural
numbers. -/
private theorem exists_lift_of_nat :
    ∀ (N : List (Ordinal.{u} × Ordinal.{u})), (∀ p ∈ N, ∃ n : ℕ, p.2 = n) →
      ∃ L : List (Ordinal.{u} × ℕ), L.map liftCoeff = N
  | [], _ => ⟨[], rfl⟩
  | p :: N, h => by
      obtain ⟨n, hn⟩ := h p List.mem_cons_self
      obtain ⟨L, hL⟩ := exists_lift_of_nat N (fun q hq => h q (List.mem_cons_of_mem _ hq))
      refine ⟨(p.1, n) :: L, ?_⟩
      rw [List.map_cons, hL]
      congr 1
      exact Prod.ext rfl hn.symm

/-- A list whose lift is the base-`ω` expansion of a positive `α` is a representation of `α`. -/
private theorem cantorNormalFormOf_of_map {α : Ordinal.{u}} (hα : 0 < α)
    {L : List (Ordinal.{u} × ℕ)} (hL : L.map liftCoeff = Ordinal.CNF Ordinal.omega0 α) :
    CantorNormalFormOf α L := by
  have hne : Ordinal.CNF Ordinal.omega0 α ≠ [] := by
    rw [Ordinal.CNF.ne_zero hα.ne']
    simp
  have hfst : L.map Prod.fst = (Ordinal.CNF Ordinal.omega0 α).map Prod.fst := by
    rw [← hL]
    simp [List.map_map, Function.comp_def, liftCoeff]
  have hmem : ∀ p ∈ L, liftCoeff p ∈ Ordinal.CNF Ordinal.omega0 α := fun p hp => by
    rw [← hL]
    exact List.mem_map_of_mem hp
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rintro rfl
    exact hne (hL.symm.trans (by simp))
  · rw [hfst]
    exact (Ordinal.CNF.sortedGT _ _).pairwise
  · intro p hp
    have hpL : p ∈ L := List.mem_of_mem_head? hp
    exact (Ordinal.CNF.fst_le_log (hmem p hpL)).trans (Ordinal.log_le_self _ _)
  · intro p _
    exact zero_le
  · intro p hp
    have h := Ordinal.CNF.snd_pos (hmem p hp)
    simp only [liftCoeff] at h
    refine Nat.pos_of_ne_zero fun h0 => ?_
    rw [h0, Nat.cast_zero] at h
    exact lt_irrefl _ h
  · have h := Ordinal.CNF.foldr Ordinal.omega0 α
    rw [← hL, List.foldr_map] at h
    exact h

/-- Halbeisen 5.15. Every positive ordinal `α` has exactly one representation as a finite sum of
terms `ω^e · k` with strictly decreasing exponents, the leading exponent at most `α`, and positive
integer coefficients. -/
theorem cantorNormalForm_existsUnique (α : Ordinal.{u}) (hα : 0 < α) :
    ∃! l : List (Ordinal.{u} × ℕ), CantorNormalFormOf α l := by
  obtain ⟨L, hL⟩ := exists_lift_of_nat (Ordinal.CNF Ordinal.omega0 α) fun p hp =>
    Ordinal.lt_omega0.1 (Ordinal.CNF.snd_lt Ordinal.one_lt_omega0 hp)
  refine ⟨L, cantorNormalFormOf_of_map hα hL, fun L' hL' => ?_⟩
  apply List.map_injective_iff.2 liftCoeff_injective
  rw [map_lift_eq_cnf hL', hL]

end Halbeisen
