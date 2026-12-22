/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableTip

/-!
# Distinguishing a dense set and the added point by natural numbers

A homeomorphism preserving the numbers fixes the tip. On the original copy
it agrees with the identity on a dense subset. Hausdorffness of that copy
suffices to conclude, even if the extension fails to be Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CountableTip

variable {X : Type} [TopologicalSpace X] [T2Space X]

private theorem fixed_of_dense {D : Set X} (hd : Dense D) (e : Space X ≃ₜ Space X)
    (ht : e tip = tip) (he : ∀ x ∈ D, e (old x) = old x) : ∀ y, e y = y := by
  have hm (x : X) : e (old x) ∈ range old := by
    by_contra h
    have hn : e (old x) ∈ (range old)ᶜ := h
    rw [compl_range_old, mem_singleton_iff, ← ht] at hn
    exact old_ne_tip x (e.injective hn)
  choose f hf using hm
  have hc : Continuous f := by
    apply old_embedding.isInducing.continuous_iff.mpr
    have eq : old ∘ f = e ∘ old := funext hf
    rw [eq]
    exact e.continuous.comp old_embedding.continuous
  have hfid : f = id := Continuous.ext_on hd hc continuous_id fun x hx ↦
    old_injective ((hf x).trans (he x hx))
  intro y
  cases y with
  | none => exact ht
  | some x => exact (hf x).symm.trans (congrArg old (congrFun hfid x))

/-- Paint the tip with one, a countable dense set with distinct numbers at least
two, and every remaining point with zero. The only homeomorphism preserving
this colouring is the identity. -/
theorem paint [SecondCountableTopology X] :
    ∃ d : Space X → ℕ, d tip = 1 ∧ (∀ x, d (old x) ≠ 1) ∧
      (∃ D : Set X, D.Countable ∧ Dense D ∧ Set.InjOn (fun x ↦ d (old x)) D ∧
        (∀ x ∈ D, 2 ≤ d (old x)) ∧ ∀ x ∉ D, d (old x) = 0) ∧
      ∀ e : Space X ≃ₜ Space X, (∀ y, d (e y) = d y) → ∀ y, e y = y := by
  classical
  obtain ⟨D, hc, hd⟩ := TopologicalSpace.exists_countable_dense X
  have := hc.to_subtype
  obtain ⟨j, hj⟩ := Countable.exists_injective_nat D
  let d : Space X → ℕ := fun y ↦ Option.elim y 1 fun x ↦ if h : x ∈ D then j ⟨x, h⟩ + 2 else 0
  have hp (x : X) (hx : x ∈ D) : d (old x) = j ⟨x, hx⟩ + 2 := dite_eq_left hx
  have hz (x : X) (hx : x ∉ D) : d (old x) = 0 := dite_eq_right hx
  have hi : InjOn (fun x ↦ d (old x)) D := by
    intro x hx y hy h
    change d (old x) = d (old y) at h
    rw [hp x hx, hp y hy] at h
    exact congrArg Subtype.val (hj (Nat.add_right_cancel h))
  have hl (x : X) (hx : x ∈ D) : 2 ≤ d (old x) := by rw [hp x hx]; omega
  have hn (x : X) : d (old x) ≠ 1 := by
    by_cases hx : x ∈ D
    · have := hl x hx
      omega
    · rw [hz x hx]
      decide
  refine ⟨d, rfl, hn, ⟨D, hc, hd, hi, hl, hz⟩, fun e he ↦ fixed_of_dense hd e ?_ ?_⟩
  · have h : d (e tip) = 1 := he tip
    cases ht : e tip with
    | none => rfl
    | some x =>
      rw [ht] at h
      exact (hn x h).elim
  · intro x hx
    have h := he (old x)
    have h2 := hl x hx
    cases hy : e (old x) with
    | none =>
      rw [hy] at h
      exact (hn x h.symm).elim
    | some y =>
      rw [hy] at h
      have hy' : y ∈ D := by
        by_contra h'
        have h0 : 0 = d (old x) := (hz y h').symm.trans h
        omega
      exact congrArg old (hi hy' hx h)

end TopologyByExample.CountableTip
