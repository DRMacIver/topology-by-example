/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Preorder.Chain
public import Mathlib.Topology.Bases

/-!
# Countably closed families of open sets on second countable spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.SparseCube

/-- Conditions ordered with stronger conditions above weaker ones.
Every countable chain, including the empty chain, has an upper bound. -/
def ChainBounds (P : Type*) [Preorder P] : Prop :=
  ∀ s : Set P, s.Countable → IsChain (· ≤ ·) s → BddAbove s

/-- Make successive decisions about a sequence of upward closed requirements. -/
theorem ChainBounds.decide {P : Type*} [Preorder P] (h : ChainBounds P)
    (p : P) (R : ℕ → P → Prop) (hr : ∀ n, Monotone (R n)) :
    ∃ q ≥ p, ∀ n, (∃ r ≥ q, R n r) → R n q := by
  classical
  have step (n : ℕ) (a : P) : ∃ b ≥ a, (∃ r ≥ a, R n r) → R n b := by
    by_cases he : ∃ r ≥ a, R n r
    · obtain ⟨r, ha, hb⟩ := he
      exact ⟨r, ha, fun _ ↦ hb⟩
    exact ⟨a, le_rfl, fun hr ↦ (he hr).elim⟩
  choose g hg hk using step
  let f : ℕ → P := Nat.rec p g
  have hf : Monotone f := monotone_nat_of_le_succ fun n ↦ hg n (f n)
  obtain ⟨q, hq⟩ := h _ (countable_range f) hf.isChain_range
  refine ⟨q, hq (mem_range_self 0), fun n he ↦ ?_⟩
  obtain ⟨r, hqr, hr'⟩ := he
  exact hr n (hq (mem_range_self (n + 1))) (hk n (f n)
    ⟨r, (hq (mem_range_self n)).trans hqr, hr'⟩)

/-- In a second countable space one condition can secure a cover. -/
theorem ChainBounds.second {P X : Type*} [Preorder P] [TopologicalSpace X]
    [SecondCountableTopology X] (h : ChainBounds P) {U : P → Set X} (hm : Monotone U)
    (ho : ∀ p, IsOpen (U p)) (hd : ∀ p x, ∃ q ≥ p, x ∈ U q) (p : P) :
    ∃ q ≥ p, ∀ x, x ∈ U q := by
  obtain ⟨B, hc, _, hb⟩ := exists_countable_basis X
  obtain ⟨f, hf⟩ := (hc.insert ∅).exists_eq_range (insert_nonempty _ _)
  obtain ⟨q, hq, hs⟩ := h.decide p (fun n a ↦ f n ⊆ U a)
    (fun _ _ _ hab hsub ↦ hsub.trans (hm hab))
  refine ⟨q, hq, fun x ↦ ?_⟩
  obtain ⟨r, hr, hx⟩ := hd q x
  obtain ⟨V, hv, hV, ht⟩ := hb.mem_nhds_iff.mp ((ho r).mem_nhds hx)
  have hv' : V ∈ range f := by rw [← hf]; exact mem_insert_of_mem _ hv
  obtain ⟨n, rfl⟩ := hv'
  exact hs n ⟨r, hr, ht⟩ hV

end TopologyByExample.SparseCube
