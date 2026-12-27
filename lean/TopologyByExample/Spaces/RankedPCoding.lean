/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPLabels

/-!
# Coding labelled trees by their finite addresses

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

variable {A : Type}

open Classical in
/-- Record the rank and tag at a finite address, with absence distinguished. -/
def entry : List ℝ → Label A → Option (Height × A)
  | [], .node r a _ _ => some (r, a)
  | x :: l, .node _ _ J f =>
      if h : x ∈ J then entry l (f ⟨x, h⟩) else none

theorem entry_empty (a : Label A) : entry [] a = some (rank a, tag a) := by
  cases a
  rfl

theorem entry_one (r : Height) (a : A) (J : Set ℝ) (f : J → Label A) (x : ℝ) :
    entry [x] (.node r a J f) ≠ none ↔ x ∈ J := by
  by_cases hx : x ∈ J <;> simp [entry, hx, entry_empty]

theorem entry_injective :
    Function.Injective (fun a : Label A ↦ fun l ↦ entry l a) := by
  intro x
  induction x with
  | node r a J f ih =>
    rintro ⟨s, b, K, g⟩ he
    obtain ⟨rfl, rfl⟩ : r = s ∧ a = b := by
      simpa only [entry, Option.some.injEq, Prod.mk.injEq] using congrFun he []
    have hj : J = K := by
      ext x
      rw [← entry_one r a J f, ← entry_one r a K g]
      exact iff_of_eq (congrArg (· ≠ none) (congrFun he [x]))
    subst K
    have hf : f = g := by
      funext i
      apply ih i
      funext l
      simpa only [entry, dite_eq_left i.property] using congrFun he (i.val :: l)
    rw [hf]

end TopologyByExample.RankedP
