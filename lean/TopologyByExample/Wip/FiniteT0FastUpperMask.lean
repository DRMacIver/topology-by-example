/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.DismantleCode

/-!
# Checking upper sets by rows of a finite order

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Code

variable {c : Code}

/-- A mask is an upper set if each row outside it misses it. -/
def upperMask (c : Code) (m : ℕ) : Bool :=
  allIdx (fun i r ↦ bit m i || Nat.beq (Nat.land m r) 0) c.rows 0

theorem isUpperSet_of_upperMask {m : ℕ} (h : c.upperMask m = true) :
    IsUpperSet (↑(c.maskSet m) : Set c.Space) := by
  have hx := (allIdx_points (P := fun x : c.Space ↦ m.testBit x.val = true ∨
      m &&& c.row x.val = 0) fun x ↦ by
    simp only [bit_eq_testBit, Bool.or_eq_true, Nat.beq_eq]
    rfl).mp h
  intro x y hxy hxm
  simp only [Finset.mem_coe, mem_maskSet] at hxm ⊢
  apply (hx y).resolve_right
  intro hy
  have ht := congrArg (fun n : ℕ ↦ n.testBit x.val) hy
  simp [hxm, show (c.row y.val).testBit x.val = true from hxy] at ht

end TopologyByExample.FinitePoset.Code
