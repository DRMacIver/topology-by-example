/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.LoopBasis

/-!
# Kernel of looping

In the positive degrees the kernel is the image of top square
if the output degree is even, and zero otherwise. The argument
compares the support of an operation before and after looping.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

namespace SqOp

variable {p q : ℕ}

theorem kernel_of_ne_zero {a : SqOp (p + 1) (q + 1)} (ha : a ≠ 0) (h : loop a = 0) :
    ∃ n, n + n = q + 1 ∧ ∃ b : SqOp (p + 1) n, ((top n).comp b).val = a.val := by
  let A := Space.frame p
  obtain ⟨s, hs, he⟩ := A.expand a
  have he0 : sigma p (A.simple.total s) = 0 := by
    rw [he, ← loop_val, h, Submodule.coe_zero]
  obtain ⟨t, rfl⟩ := A.non_initial (Space.Frame.loop_independent p) hs he0
  have hdeg (i) (hi : i ∈ t) : A.simple.deg i + A.simple.deg i = q + 1 :=
    (A.increase_deg i).symm.trans (hs _ (mem_map_of_mem _ hi))
  have ht : t ≠ ∅ := by
    intro e
    rw [e, map_empty, Family.total_empty] at he
    exact ha (Subtype.ext he.symm)
  obtain ⟨i, hi⟩ := ne_empty_iff_nonempty.mp ht
  have hm : A.simple.total t ∈ generated (p + 1) (A.simple.deg i) := by
    have e := hdeg i hi
    apply A.mem_iff.mpr
    exact ⟨t, fun j hj ↦ by have := hdeg j hj; omega, rfl⟩
  refine ⟨A.simple.deg i, hdeg i hi, ⟨_, hm⟩, ?_⟩
  rw [top_val, ← he, A.increase_total, sq_zero]

theorem loop_even (p n : ℕ) {a : SqOp (p + 1) (n + 1 + n + 1)} :
    loop a = 0 ↔ ∃ b : SqOp (p + 1) (n + 1), (top (n + 1)).comp b = a := by
  constructor
  · intro h
    by_cases ha : a = 0
    · exact ⟨0, (comp_zero _).trans ha.symm⟩
    obtain ⟨m, hm, b, hb⟩ := kernel_of_ne_zero ha h
    have e : m = n + 1 := by omega
    subst m
    exact ⟨b, Subtype.ext hb⟩
  · rintro ⟨b, rfl⟩
    exact loop_top_comp _

theorem loop_odd (p n : ℕ) : Injective (@loop p (n + n)) := by
  intro a b h
  apply eq_of_sum_zero
  by_contra he
  obtain ⟨m, hm, _⟩ := kernel_of_ne_zero he (by rw [map_add, h, twice_zero])
  omega

end SqOp

end TopologyByExample.CellLike
