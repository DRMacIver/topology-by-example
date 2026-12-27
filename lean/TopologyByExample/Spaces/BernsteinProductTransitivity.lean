/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinProductGroup

/-!
# The coordinate equality obstruction to two-point homogeneity

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.BernsteinCross

open BernsteinAction

variable (A : Set Index) [Nontrivial A]

theorem not_two : ¬StronglyTwoHomogeneousSpace (Product A) := by
  classical
  obtain ⟨i, j, hij⟩ := exists_pair_ne A
  have (k : A) := nontrivial k.val
  let x : Product A := 0
  obtain ⟨a, ha⟩ := exists_ne (x i)
  obtain ⟨b, hb⟩ := exists_ne (x j)
  have hn : x ≠ update x i a := by
    intro h
    exact ha ((update_self i a x).symm.trans (congrFun h.symm i))
  have hm : x ≠ update x j b := by
    intro h
    exact hb ((update_self j b x).symm.trans (congrFun h.symm j))
  intro h
  obtain ⟨f, hf, he⟩ := h.out _ _ _ _ hn hm
  have hy := depends A f.continuous j (show update x i a j = x j from update_of_ne hij.symm _ _)
  rw [hf, he, update_self] at hy
  exact hb hy

end TopologyByExample.BernsteinCross
