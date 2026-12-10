/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.OpenProblems.Solutions.TbeOp1750.Pullback

/-!
# Substitution between two ternary prefix codes

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1750

/-- The three letters represented by either of the two complete binary prefix codes. -/
inductive Tile where
  /-- The source word 1 and the target word 11. -/
  | a
  /-- The source word 01 and the target word 0. -/
  | b
  /-- The source word 00 and the target word 10. -/
  | c

namespace Tile

/-- A codeword, written as its first bit and its optional second bit. -/
def bits : Bool → Tile → Bool × Option Bool
  | false, a => (true, none)
  | false, b => (false, some true)
  | false, c => (false, some false)
  | true, a => (true, some true)
  | true, b => (false, none)
  | true, c => (true, some false)

/-- The first letter of a stream in the chosen code. -/
def read : Bool → Stream → Tile
  | false, x => if x 0 then a else if x 1 then b else c
  | true, x => if x 0 then (if x 1 then a else c) else b

/-- The unread suffix following the first complete letter. -/
def rest (m : Bool) (x : Stream) : Stream :=
  if x 0 == !m then tail x else tail (tail x)

/-- Adjoin a codeword to a stream. -/
def paste (m : Bool) (t : Tile) (x : Stream) : Stream :=
  cons (bits m t).1 (match (bits m t).2 with | none => x | some bit => cons bit x)

/-- The adjoined letter can be read back. -/
@[simp] theorem read_paste (m : Bool) (t : Tile) (x : Stream) :
    read m (paste m t x) = t := by cases m <;> cases t <;> rfl

/-- The suffix of an adjoined letter can be read back. -/
@[simp] theorem rest_paste (m : Bool) (t : Tile) (x : Stream) :
    rest m (paste m t x) = x := by cases m <;> cases t <;> rfl

/-- Reading a letter and retaining its suffix determine the stream. -/
@[simp] theorem paste_read_rest (m : Bool) (x : Stream) : paste m (read m x) (rest m x) = x := by
  have h (a b : Bool) (z : Stream) :
      let y := cons a (cons b z)
      paste m (read m y) (rest m y) = y := by cases m <;> cases a <;> cases b <;> rfl
  simpa only [cons_head_tail] using h (x 0) (tail x 0) (tail (tail x))

/-- A coordinate of the stream obtained by codeword substitution. -/
def out (m k : Bool) : ℕ → Stream → Bool
  | 0, x => (bits k (read m x)).1
  | n + 1, x =>
    match (bits k (read m x)).2, n with
    | none, j => out m k j (rest m x)
    | some bit, 0 => bit
    | some _, j + 1 => out m k j (rest m x)

/-- Read letters in the first code, writing the same letters in the second code. -/
def recode (m k : Bool) (x : Stream) : Stream := fun i ↦ out m k i x

/-- Substitution commutes with adjoining a letter. -/
theorem recode_paste (m k : Bool) (t : Tile) (x : Stream) :
    recode m k (paste m t x) = paste k t (recode m k x) := by
  funext n
  cases n with
  | zero => simp only [recode, out, read_paste]; rfl
  | succ n =>
    cases n <;> cases m <;> cases k <;> cases t <;> rfl

private theorem paste_agree (m : Bool) (t : Tile) (n : ℕ) (x y : Stream)
    (h : ∀ i < n, x i = y i) : paste m t x n = paste m t y n := by
  cases n with
  | zero => rfl
  | succ n =>
    cases n <;> cases m <;> cases t <;> simp only [paste, bits, cons] <;> apply h <;> omega

/-- Substitution in the opposite direction recovers every coordinate. -/
theorem recode_inverse (m k : Bool) (x : Stream) : recode k m (recode m k x) = x := by
  funext n
  induction n using Nat.strong_induction_on generalizing x with
  | ind n ih =>
    let y := rest m x
    let t := read m x
    have he : paste m t y = x := paste_read_rest m x
    calc
      _ = recode k m (recode m k (paste m t y)) n := by rw [he]
      _ = paste m t (recode k m (recode m k y)) n := by rw [recode_paste, recode_paste]
      _ = paste m t y n := paste_agree _ _ _ _ _ fun i hi ↦ ih i hi y
      _ = x n := congrFun he n

end Tile

end TopologyByExample.OpenProblems.Solutions.TbeOp1750
