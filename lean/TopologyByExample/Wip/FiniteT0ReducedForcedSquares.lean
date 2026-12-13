/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.MapSearchCode

/-!
# Checking squares of automorphisms by constraint propagation

First narrow the possible images of every point using the order and the numbers
of points above and below each point. For each remaining possibility that a point
maps to a different point, impose that assignment and propagate again. If the second
point must map back to the first in every case, all automorphisms square to the identity
and hence commute.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.MapSearch

namespace Problem

/-- Possible images after propagating the degree constraints. -/
def narrowed (P : Problem) : ℕ := P.propagate (fun _ ↦ false) P.fuel P.degreeState

/-- Check all possible images of a point, looking for the forced reverse assignment. -/
def forcedSquares (P : Problem) : Bool :=
  let S := P.narrowed
  natAll (fun x ↦ natAll (fun y ↦
    Nat.beq x y || !bit (blk P.n S x) y ||
      Nat.beq (blk P.n (P.propagate (fun _ ↦ false) P.fuel
        (andBlk P.n S x (2 ^ y))) y) (2 ^ x)) P.n) P.n

theorem square_of_forcedSquares {P : Problem} {f : ℕ → ℕ} (hf : P.Admissible f)
    (hw : P.downs < 2 ^ (P.n * P.n)) (hu : P.upsValid = true)
    (hd : Sat P.n P.degreeState f) (hs : P.forcedSquares = true) {x : ℕ} (hx : x < P.n) :
    f (f x) = x := by
  by_cases he : x = f x
  · exact (congrArg f he.symm).trans he.symm
  have hS : Sat P.n P.narrowed f := sat_propagate hw hu hf _ _ hd
  have hy := hf.lt x hx
  have h := natAll_sound (natAll_sound hs x hx) (f x) hy
  simp only [bit_eq, hS x hx, Bool.not_true, Bool.or_false, Bool.or_eq_true,
    Nat.beq_eq, he, false_or] at h
  have ha : Sat P.n (andBlk P.n P.narrowed x (2 ^ f x)) f :=
    sat_andBlk hS (fun _ ↦ by rw [Nat.testBit_two_pow, decide_eq_true rfl])
  have hb := sat_propagate hw hu hf (fun _ ↦ false) P.fuel ha (f x) hy
  rw [h, Nat.testBit_two_pow, decide_eq_true_eq] at hb
  exact hb.symm

end Problem

namespace Code

open Problem

theorem orderAutomorphismsCommute_of_forcedSquares {c : Code} {P : Problem}
    (hm : P.Matches c = true) (h : P.run 0 [0] = true) (hs : P.strict = true)
    (hi : P.forcedSquares = true) : OrderAutomorphismsCommute c.Space := by
  have square (σ : Equiv.Perm c.Space) (hσ : PreservesOrder σ) (a : c.Space) : σ (σ a) = a := by
    have hd := sat_degreeState h (isModel_of_matches hm) hs hσ
    have hf := admissible_of_preservesOrder h (isModel_of_matches hm) hσ
    rw [run, Bool.and_eq_true, Bool.and_eq_true, Nat.blt_eq] at h
    have := square_of_forcedSquares hf h.1.1 h.1.2 hd hi (codeEquiv hm a).isLt
    rw [toNat_apply, toNat_apply, Fin.val_inj, Equiv.apply_eq_iff_eq] at this
    exact this
  intro σ τ hσ hτ a
  have hστ : PreservesOrder (τ.trans σ) := fun x y ↦ (hσ _ _).trans (hτ x y)
  have hprod : σ (τ (σ (τ (τ a)))) = τ a := square _ hστ (τ a)
  rw [square τ hτ] at hprod
  exact σ.injective (by rw [square σ hσ, hprod])

end Code

end TopologyByExample.FinitePoset.MapSearch
