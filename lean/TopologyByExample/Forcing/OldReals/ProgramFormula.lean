/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.Arithmetic.Choice

/-!
# Bounded program evaluation and arithmetic preimages

A program outputs a value precisely when some finite computation has that output.
The bounded evaluator is primitive recursive. Existential quantification over its
time bound and output gives arithmetic preimages even for partial programs.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

noncomputable section

universe u

namespace TopologyByExample.Forcing.OldReals

open PartitionTight Encodable

/-- Run program `c` on `n` with bound `k` and input encoded as `(k,(c,n))`.
An output of `m` is recorded as `m+1`, with zero reserved for no output. -/
@[expose] public def runBounded (x : ℕ) : ℕ :=
  encode (Nat.Partrec.Code.evaln x.unpair.1
    (Denumerable.ofNat Nat.Partrec.Code x.unpair.2.unpair.1) x.unpair.2.unpair.2)

/-- The encoded step-bounded evaluator is primitive recursive. -/
public theorem primrec_runBounded : Primrec runBounded :=
  Primrec.encode.comp (Nat.Partrec.Code.primrec_evaln.comp (Primrec.pair
    (Primrec.pair (Primrec.fst.comp .unpair)
      ((Primrec.ofNat _).comp (Primrec.fst.comp (Primrec.unpair.comp (Primrec.snd.comp .unpair)))))
    (Primrec.snd.comp (Primrec.unpair.comp (Primrec.snd.comp .unpair)))))

/-- Program evaluation is witnessed by some finite computation. -/
public theorem program_iff {c n m : ℕ} :
    ZFSet.pair (zfNat.{u} c) (ZFSet.pair (zfNat n) (zfNat m)) ∈ primSet ↔
      ∃ k, runBounded (Nat.pair k (Nat.pair c n)) = m + 1 := by
  rw [mem_primSet, Nat.Partrec.Code.evaln_complete]
  refine exists_congr fun k ↦ ?_
  simp only [runBounded, Nat.unpair_pair, show m + 1 = encode (some m) from rfl, encode_inj]
  rfl

/-- Preimages of sets in an arithmetically closed family under any partial recursive
function belong to the family. -/
public theorem preimage_mem {D : Set (Set ℕ)} (hD : ArithClosed D) {S : Set ℕ}
    (hS : S ∈ D) (c : ℕ) :
    {n | ∃ m ∈ S, ZFSet.pair (zfNat.{u} c) (ZFSet.pair (zfNat n) (zfNat m)) ∈ primSet} ∈ D := by
  simp only [program_iff]
  apply RandomGuess.mem_of_ar
  simp only [Set.mem_ofPred_eq]
  have h := RandomGuess.ar_mem hS
  arith hD [h, primrec_runBounded, Primrec₂.natPair]

end TopologyByExample.Forcing.OldReals
