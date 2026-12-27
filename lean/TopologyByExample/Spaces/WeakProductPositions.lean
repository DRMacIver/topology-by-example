/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductBlocks
public import Mathlib.Data.Nat.Nth

/-!
# Enumerating active slots inside countable blocks

A finite change of status still leaves infinitely many active
slots. Counting earlier active slots inverts the enumeration.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

variable {I : Type} {L : Set I}

/-- Binary status changing at finitely many coordinates. -/
abbrev Status (L : Set I) := Space (baseBit L)

namespace Blocks

variable (d : Blocks L) (m : Status L)

theorem many (i : I) : {n | m.val (d.index (i, n)) = true}.Infinite := by
  have hi : Function.Injective (fun n : ℕ ↦ d.index (i, n)) :=
    fun _ _ h ↦ congrArg Prod.snd (d.index.injective h)
  have hf := (supp_finite m).preimage hi.injOn
  refine ((d.ample i).sdiff hf).mono fun n hn ↦ ?_
  exact (not_not.mp hn.2 : m.val (d.index (i, n)) = baseBit L _).trans
    ((baseBit_true _ _).mpr hn.1)

/-- The nth active index of a block, counting from zero. -/
def place (p : I × ℕ) : I :=
  d.index (p.1, Nat.nth (fun n ↦ m.val (d.index (p.1, n)) = true) p.2)

/-- The position assigned to an active index in its block. -/
def position (i : I) : I × ℕ :=
  let p := d.index.symm i
  (p.1, Nat.count (fun n ↦ m.val (d.index (p.1, n)) = true) p.2)

theorem place_active (p : I × ℕ) : m.val (d.place m p) = true :=
  Nat.nth_mem_of_infinite (d.many m p.1) p.2

theorem position_place (p : I × ℕ) : d.position m (d.place m p) = p := by
  simp only [place, position, Equiv.symm_apply_apply]
  exact Prod.ext rfl (Nat.count_nth_of_infinite (d.many m p.1) p.2)

theorem place_position {i : I} (hi : m.val i = true) : d.place m (d.position m i) = i := by
  let p (n : ℕ) := m.val (d.index ((d.index.symm i).1, n)) = true
  have hp : p (d.index.symm i).2 := by simpa [p]
  simp only [position, place]
  rw [Nat.nth_count hp, Prod.mk.eta, Equiv.apply_symm_apply]

theorem place_injective : Function.Injective (d.place m) :=
  Function.LeftInverse.injective (d.position_place m)

end Blocks

end Switch

end TopologyByExample.WeakProduct
