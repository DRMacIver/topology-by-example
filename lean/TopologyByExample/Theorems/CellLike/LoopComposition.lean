/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.LoopOps

/-!
# Composition after looping

Looping preserves identities and composition. It kills compositions
with the outermost top square.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace SqOp

variable {p q r : ℕ}

theorem loop_id (p : ℕ) : loop (id (p + 1)) = id p :=
  loop_shift (SqWord.id p)

theorem loop_comp_word (v : SqWord (q + 1) (r + 1)) (w : SqWord (p + 1) (q + 1)) :
    loop ((ofWord v).comp (ofWord w)) = (loop (ofWord v)).comp (loop (ofWord w)) := by
  apply Subtype.ext
  rw [comp_word, loop_word, comp_val, run_loop_word v (loop (ofWord w)).pure, loop_word]
  exact Iterated.descent_append v.word w.word _

theorem loop_comp (a : SqOp (q + 1) (r + 1)) (b : SqOp (p + 1) (q + 1)) :
    loop (a.comp b) = (loop a).comp (loop b) := by
  induction a using induction_on with
  | zero => rw [zero_comp, map_zero, map_zero, zero_comp]
  | add a c ha hc => rw [add_comp, map_add, map_add, add_comp, ha, hc]
  | word v =>
    induction b using induction_on with
    | zero => rw [comp_zero, map_zero, map_zero, comp_zero]
    | add a c ha hc => rw [comp_add, map_add, map_add, comp_add, ha, hc]
    | word w => exact loop_comp_word v w

theorem loop_top (p : ℕ) : loop (top (p + 1)) = 0 := by
  apply Subtype.ext
  rw [top_word]
  exact loop_word (⟨[0], ⟨trivial, Nat.zero_le _⟩, rfl⟩ :
    SqWord (p + 1) (p + 1 + p + 1))

theorem loop_top_comp (a : SqOp (p + 1) (q + 1)) :
    loop ((top (q + 1)).comp a) = 0 := by
  rw [loop_comp, loop_top, zero_comp]

end SqOp

end TopologyByExample.CellLike
