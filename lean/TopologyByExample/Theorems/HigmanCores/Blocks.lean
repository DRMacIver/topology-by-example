/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Probes

/-!
# Packed streams of arc consistency commands

The data for a block is one list of hexadecimal limbs. Decoding a
command and consuming a prefix of the stream preserves every valid map
independently of any choices made in writing the data.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.MapSearch

namespace Arc

/-- Reassemble an integer from little-endian limbs. -/
def pack (width : ℕ) (limbs : List ℕ) : ℕ :=
  limbs.foldr (fun a t ↦ Nat.add a (Nat.shiftLeft t width)) 0

namespace Frame

variable (P : Frame)

/-- Size in bits of the next command in a stream. -/
def bits (t : ℕ) : ℕ :=
  let k := Nat.mod (Nat.shiftRight t 18) 4096
  let a := Nat.add 30 (Nat.mul k 19)
  if Nat.beq (Nat.mod t 512) 511 then a else Nat.add a P.m

/-- Execute k commands on the state D. -/
def stream : ℕ → ℕ → ℕ → ℕ
  | 0, D, _ => D
  | k + 1, D, t =>
    let h := P.bits t
    stream k (P.command D (Nat.land t (full h))) (Nat.shiftRight t h)

/-- One block of packed commands, using 256-bit limbs. -/
abbrev Block := ℕ × List ℕ

/-- Execute the commands in a sequence of blocks. -/
def blocks (D : ℕ) (bs : List Block) : ℕ :=
  bs.foldl (fun S b ↦ P.stream b.1 S (pack 256 b.2)) D

theorem blocks_append (D : ℕ) (a b : List Block) :
    P.blocks D (a ++ b) = P.blocks (P.blocks D a) b :=
  List.foldl_append

variable {P} {f : ℕ → ℕ} {D : ℕ}

theorem Allows.stream (hd : P.Allows D f) (hf : P.Valid f) (k t : ℕ) :
    P.Allows (P.stream k D t) f := by
  induction k generalizing D t with
  | zero => exact hd
  | succ k ih => exact ih (hd.command hf _) _

theorem Allows.blocks (hd : P.Allows D f) (hf : P.Valid f) (bs : List Block) :
    P.Allows (P.blocks D bs) f := by
  induction bs generalizing D with
  | nil => exact hd
  | cons b bs ih => exact ih (hd.stream hf _ _)

theorem Allows.transfer (hd : P.Allows D f) (hf : P.Valid f) (bs : List Block)
    {E : ℕ} (he : P.blocks D bs = E) : P.Allows E f :=
  he ▸ hd.blocks hf bs

end Frame

end Arc

end TopologyByExample.FinitePoset.MapSearch
