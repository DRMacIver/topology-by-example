/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Propagation

/-!
# Conditional arc consistency for finite relation maps

To exclude a mask of images, force that mask temporarily and propagate
along the supplied arcs. An empty domain at any source vertex then
justifies excluding the whole mask. Unsuccessful probes leave the
state unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.MapSearch

namespace Arc.Frame

variable (P : Frame)

/-- Exclude a set of possible images if they lead to a contradiction. -/
def probe (D x z U k pathCode : ℕ) : ℕ :=
  if Nat.blt z P.n && Nat.beq
      (blk P.m (P.path k pathCode (andBlk P.m D x U)) z) 0 then
    diffBlk P.m D x U
  else D

/-- A command contains two nine-bit indices and a twelve-bit arc count.
The first index 511 indicates unconditional propagation. Otherwise the
payload begins with the target mask for a probe, followed by the arcs. -/
def command (D t : ℕ) : ℕ :=
  let x := Nat.mod t 512
  let z := Nat.mod (Nat.shiftRight t 9) 512
  let k := Nat.mod (Nat.shiftRight t 18) 4096
  let r := Nat.shiftRight t 30
  if Nat.beq x 511 then P.path k r D
  else P.probe D x z (Nat.land r (full P.m)) k (Nat.shiftRight r P.m)

/-- Apply a list of arc paths with optional probes. -/
def run (D : ℕ) (t : List ℕ) : ℕ :=
  t.foldl P.command D

theorem run_append (D : ℕ) (a b : List ℕ) :
    P.run D (a ++ b) = P.run (P.run D a) b :=
  List.foldl_append

variable {P} {f : ℕ → ℕ} {D : ℕ}

theorem Allows.exclude (hd : P.Allows D f) (x a : ℕ)
    (h : x < P.n → a.testBit (f x) = false) : P.Allows (diffBlk P.m D x a) f := by
  intro i hi
  have hlt : diff (blk P.m D x) a < 2 ^ P.m := by
    refine Nat.lt_pow_two_of_testBit _ fun j hj ↦ ?_
    rw [testBit_diff, testBit_blk, decide_eq_false (by omega : ¬j < P.m),
      Bool.false_and, Bool.false_and]
  rw [diffBlk, blk_setBlk hlt]
  split
  · subst i
    rw [testBit_diff, hd _ hi, h hi]
    rfl
  exact hd i hi

theorem Allows.probe (hd : P.Allows D f) (hf : P.Valid f) (x z U k t : ℕ) :
    P.Allows (P.probe D x z U k t) f := by
  unfold Frame.probe
  split
  · rename_i h
    rw [Bool.and_eq_true, Nat.blt_eq] at h
    refine hd.exclude _ _ fun _ ↦ Bool.eq_false_iff.mpr fun he ↦ ?_
    have hv := ((hd.narrow _ _ (fun _ : x < P.n ↦ he)).path hf k t) z h.1
    rw [Nat.eq_of_beq_eq_true h.2, Nat.zero_testBit] at hv
    exact Bool.false_ne_true hv
  exact hd

theorem Allows.command (hd : P.Allows D f) (hf : P.Valid f) (t : ℕ) :
    P.Allows (P.command D t) f := by
  unfold Frame.command
  dsimp only
  split
  · exact hd.path hf _ _
  exact hd.probe hf _ _ _ _ _

theorem Allows.run (hd : P.Allows D f) (hf : P.Valid f) (ts : List ℕ) :
    P.Allows (P.run D ts) f := by
  induction ts generalizing D with
  | nil => exact hd
  | cons t ts ih => exact ih (hd.command hf t)

theorem Allows.nonempty (hd : P.Allows D f) {x : ℕ} (hx : x < P.n) :
    blk P.m D x ≠ 0 := by
  intro h
  have hv := hd _ hx
  rw [h, Nat.zero_testBit] at hv
  exact Bool.false_ne_true hv

end Arc.Frame

end TopologyByExample.FinitePoset.MapSearch
