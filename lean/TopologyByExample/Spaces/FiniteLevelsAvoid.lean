/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Union
public import Mathlib.Order.Filter.AtTopBot.Finite
public import Mathlib.Order.Filter.Finite

/-!
# A sequence of extensions with disjoint new parts

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter

namespace TopologyByExample.FiniteLevels

/-- Choose successive finite sets so that every finite test is eventually
avoided off the prescribed root. -/
theorem escaping_sequence {D : Type} (s : Finset D) (P : Finset D → Prop)
    (h : ∀ F : Finset D, ∃ t, P t ∧ ∀ d ∈ F, d ∈ t → d ∈ s) :
    ∃ t : ℕ → Finset D, (∀ i, P (t i)) ∧
      ∀ F : Finset D, ∀ᶠ i in atTop, ∀ d ∈ F, d ∈ t i → d ∈ s := by
  classical
  choose g hg ha using h
  let V : ℕ → Finset D := Nat.rec ∅ fun _ F ↦ F ∪ g F
  have hm : Monotone V := monotone_nat_of_le_succ fun _ ↦ Finset.subset_union_left
  refine ⟨fun i ↦ g (V i), fun i ↦ hg _, fun F ↦ (eventually_all_finset F).mpr ?_⟩
  intro d _
  rcases Classical.em (∃ j : ℕ, d ∈ V j) with he | he
  · obtain ⟨j, hj⟩ := he
    exact (eventually_ge_atTop j).mono fun i hi ↦ ha _ _ (hm hi hj)
  exact Eventually.of_forall fun i hdi ↦
    (he ⟨i + 1, Finset.mem_union_right _ hdi⟩).elim

end TopologyByExample.FiniteLevels
