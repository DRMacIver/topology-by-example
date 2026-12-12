/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastPairs
public import TopologyByExample.Wip.FiniteT0FastCap

/-!
# Checking finite space constructions on packed words

Prove the formulas for all 32 coordinates once. Each application then checks
one equality of natural numbers together with the hypotheses of the construction.
For a capped row and its source we can extend the list with a single proof of
the source, even if the source is itself a sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Compact

/-- Keep the two group bits, dimension, connectedness and bits 19 through 31. -/
def cap (w : ℕ) := 4294455488 &&& w

theorem cap_eq (w : ℕ) (i : Fin 32) :
    FastCap.capRow (wordRow32 w) i = wordRow32 (cap w) i := by
  unfold cap wordRow32
  rw [Nat.testBit_and]
  fin_cases i <;> rfl

/-- Keep the invariant bits and move rigidity to the abelian group bit. -/
def double (w : ℕ) := 3886030592 &&& w ||| 128 &&& (w <<< 1)

theorem double_eq (w : ℕ) (i : Fin 32) :
    FastSum.doubleRow (wordRow32 w) i = wordRow32 (double w) i := by
  unfold double wordRow32
  rw [Nat.testBit_or, Nat.testBit_and, Nat.testBit_and, Nat.testBit_shiftLeft]
  fin_cases i <;> first | rfl | exact (Bool.or_false _).symm

/-- Conjunction on the shared properties, disjunction on bits 20 and 21. The Euler
bit comes from the proposed target and is verified separately by the sum theorem. -/
def pair (w v t : ℕ) := 1736449984 &&& (w &&& v) ||| (3145728 &&& (w ||| v) ||| 2147483648 &&& t)

theorem pair_eq (w v t : ℕ) (i : Fin 32) :
    FastSum.pairRow (wordRow32 w) (wordRow32 v) (t.testBit 31) i =
      wordRow32 (pair w v t) i := by
  unfold pair wordRow32
  simp only [Nat.testBit_or, Nat.testBit_and]
  fin_cases i <;> first | rfl | exact (Bool.or_false _).symm

theorem withCap {w v : ℕ} {l : List ℕ} (h : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ cap w = v)
    (hl : AllRealised32 l) : AllRealised32 (w :: v :: l) :=
  .cons h (.cons (FastCap.cap_word h hc.1 hc.2.1 (hc.2.2 ▸ cap_eq w)) hl)

theorem double_word {w v : ℕ} (h : wordRow32 w ∈ realisedRows)
    (hd : w.testBit 13 = true ∧ w.testBit 0 = false ∧ double w = v) :
    wordRow32 v ∈ realisedRows :=
  FastSum.double_word h hd.1 hd.2.1 (hd.2.2 ▸ double_eq w)

theorem pair_word {a b : Code} {w v t : ℕ}
    (h : a.RealisesWord32 w) (k : b.RealisesWord32 v)
    (checks : (w.testBit 0 = false ∧ v.testBit 0 = false) ∧
      ((w.testBit 13 = true ∧ b.n < a.n) ∨
        ((w.testBit 7 && v.testBit 7) = false ∧ (w.testBit 20 || v.testBit 20) = false)) ∧
      FastSum.eulerCheck a b w v = t.testBit 31 ∧ pair w v t = t) :
    wordRow32 t ∈ realisedRows := by
  obtain ⟨hd, hm, he, ht⟩ := checks
  refine FastSum.pair_word h k hd hm he ?_
  intro i
  rw [pair_eq, ht]

end TopologyByExample.FinitePoset.Compact
