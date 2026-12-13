/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReducedForcedSquares

/-!
# Commutativity from images of pairs

Suppose two automorphisms take a point x to y and z. Propagating the
assignment x ↦ y bounds the first map's possible images of z. The same
check with y and z exchanged bounds the second map's images of y.
If the union of these two sets is a singleton, the composites agree at x.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.MapSearch

namespace Problem

/-- Narrow the possible images after imposing one assignment. -/
def imageAt (P : Problem) (S x y : ℕ) : ℕ :=
  P.propagate (fun _ ↦ false) P.fuel (andBlk P.n S x (2 ^ y))

/-- Check that the two compositions have the same forced value at every point. -/
def forcedProducts (P : Problem) : Bool :=
  let S := P.narrowed
  natAll (fun x ↦
    let D := blk P.n S x
    natAll (fun y ↦ !bit D y ||
      natAll (fun z ↦ !bit D z ||
        let m := blk P.n (P.imageAt S x y) z ||| blk P.n (P.imageAt S x z) y
        Nat.beq m (2 ^ m.log2)) P.n) P.n) P.n

theorem comm_of_forcedProducts {P : Problem} {f g : ℕ → ℕ}
    (hf : P.Admissible f) (hg : P.Admissible g)
    (hw : P.downs < 2 ^ (P.n * P.n)) (hu : P.upsValid = true)
    (hd : Sat P.n P.degreeState f) (he : Sat P.n P.degreeState g)
    (hs : P.forcedProducts = true) {x : ℕ} (hx : x < P.n) :
    f (g x) = g (f x) := by
  have hS : Sat P.n P.narrowed f := sat_propagate hw hu hf _ _ hd
  have hT : Sat P.n P.narrowed g := sat_propagate hw hu hg _ _ he
  have hy := hf.lt x hx
  have hz := hg.lt x hx
  have h := natAll_sound (natAll_sound hs x hx) (f x) hy
  simp only [bit_eq, hS x hx, Bool.not_true, Bool.false_or] at h
  have h' := natAll_sound h (g x) hz
  simp only [hT x hx, Bool.not_true, Bool.false_or, Nat.beq_eq] at h'
  have hf' : Sat P.n (P.imageAt P.narrowed x (f x)) f :=
    sat_propagate hw hu hf _ _
      (sat_andBlk hS (fun _ ↦ by rw [Nat.testBit_two_pow, decide_eq_true rfl]))
  have hg' : Sat P.n (P.imageAt P.narrowed x (g x)) g :=
    sat_propagate hw hu hg _ _
      (sat_andBlk hT (fun _ ↦ by rw [Nat.testBit_two_pow, decide_eq_true rfl]))
  have h1 := congr($(h').testBit (f (g x)))
  have h2 := congr($(h').testBit (g (f x)))
  rw [Nat.testBit_or, hf' _ hz, Bool.true_or, Nat.testBit_two_pow, eq_comm, decide_eq_true_eq] at h1
  rw [Nat.testBit_or, hg' _ hy, Bool.or_true, Nat.testBit_two_pow, eq_comm, decide_eq_true_eq] at h2
  exact h1.symm.trans h2

end Problem

namespace Code
open Problem

theorem orderAutomorphismsCommute_of_forcedProducts {c : Code} {P : Problem}
    (hm : P.Matches c = true) (h : P.run 0 [0] = true) (hs : P.strict = true)
    (hi : P.forcedProducts = true) : OrderAutomorphismsCommute c.Space := by
  intro σ τ hσ hτ a
  have hd := sat_degreeState h (isModel_of_matches hm) hs hσ
  have he := sat_degreeState h (isModel_of_matches hm) hs hτ
  have hf := admissible_of_preservesOrder h (isModel_of_matches hm) hσ
  have hg := admissible_of_preservesOrder h (isModel_of_matches hm) hτ
  rw [run, Bool.and_eq_true, Bool.and_eq_true, Nat.blt_eq] at h
  have := comm_of_forcedProducts hf hg h.1.1 h.1.2 hd he hi (codeEquiv hm a).isLt
  rw [toNat_apply, toNat_apply, toNat_apply, toNat_apply, Fin.val_inj,
    Equiv.apply_eq_iff_eq] at this
  exact this

end Code
end TopologyByExample.FinitePoset.MapSearch
