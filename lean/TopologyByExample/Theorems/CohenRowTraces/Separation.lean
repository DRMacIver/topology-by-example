/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CohenRowTraces.Covers
public import Mathlib.Topology.GDelta.Basic
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Two countable sets that no countable closed cover separates

This gives the weak λ-set bound from countable traces. Compare
Corral Rojas, Rodrigues and Ronchim, Weak λ-sets and almost-normal
Isbell–Mrówka spaces, Definition 1.1 and Corollary 6.6.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace Filter

namespace TopologyByExample.SetTheory.CohenRowTraces

open Cardinal Ordinal

variable {X : Type} [TopologicalSpace X] [SecondCountableTopology X]

/-- Choose a pair in each of the predetermined cofinal subsequences. -/
theorem Traces.obstruction (h : Traces) (hx : ℵ₁ < #X) :
    ∃ A B : Set X, A.Countable ∧ B.Countable ∧ Disjoint A B ∧
      ∀ C : ℕ → Set X, (∀ j, IsClosed (C j)) → (∀ x, ∃ j, x ∈ C j) →
        ∃ j, (A ∩ C j).Nonempty ∧ (B ∩ C j).Nonempty := by
  obtain ⟨x⟩ : #Index ≤ #X := by
    rw [mk_toType, card_omega, ← one_add_one_eq_two, ← succ_aleph]
    exact Order.succ_le_of_lt hx
  obtain ⟨D, hd, hc⟩ := h.closedCovers x
  have : Nonempty Index := mk_ne_zero_iff.mp (by
    rw [mk_toType, card_omega]
    exact (aleph_pos _).ne')
  have hd' (j : ℕ) : (D j).Infinite := by
    intro hf
    obtain ⟨b, hb⟩ := hf.bddAbove
    obtain ⟨a, ha, hm⟩ := hd j b
    exact ha.not_ge (hb hm)
  obtain ⟨u, hu, hm⟩ := Alpha.choose_distinct (fun k ↦ D k.unpair.2) fun k ↦ hd' _
  let a (n : ℕ) := x (u (Nat.pair 0 n))
  let b (n : ℕ) := x (u (Nat.pair 1 n))
  refine ⟨range a, range b, countable_range _, countable_range _, ?_, ?_⟩
  · apply disjoint_left.mpr
    rintro _ ⟨n, rfl⟩ ⟨m, he⟩
    have := congrArg Nat.unpair (hu (x.injective he))
    simp at this
  intro C hC hcov
  obtain ⟨n, j, hj⟩ := hc C hC fun i ↦ hcov (x i)
  have hmem (l : ℕ) : x (u (Nat.pair l n)) ∈ C j := hj _ (by
    simpa only [Nat.unpair_pair] using hm (Nat.pair l n))
  exact ⟨j, ⟨_, mem_range_self n, hmem 0⟩, ⟨_, mem_range_self n, hmem 1⟩⟩

/-- Every second countable weak λ-space then has size at most ℵ₁. -/
theorem Traces.weak_lambda (h : Traces)
    (hl : ∀ A B : Set X, A.Countable → B.Countable → Disjoint A B →
      ∃ H : Set X, A ⊆ H ∧ B ⊆ Hᶜ ∧ IsGδ H ∧ IsGδ Hᶜ) : #X ≤ ℵ₁ := by
  by_contra! hx
  obtain ⟨A, B, ha, hb, hd, hc⟩ := h.obstruction hx
  obtain ⟨H, hA, hB, hg, hg'⟩ := hl A B ha hb hd
  obtain ⟨U, hu, he⟩ := hg.eq_iInter_nat
  obtain ⟨V, hv, hf⟩ := hg'.eq_iInter_nat
  let C (n : ℕ) := if n.unpair.1 = 0 then (U n.unpair.2)ᶜ else (V n.unpair.2)ᶜ
  have hcl (n : ℕ) : IsClosed (C n) := by
    unfold C
    split
    · exact (hu _).isClosed_compl
    · exact (hv _).isClosed_compl
  have hcov (x : X) : ∃ n, x ∈ C n := by
    by_contra! hn
    apply (show x ∈ Hᶜ by
      rw [hf]
      exact mem_iInter.mpr fun j ↦ by simpa [C] using hn (Nat.pair 1 j))
    rw [he]
    exact mem_iInter.mpr fun j ↦ by simpa [C] using hn (Nat.pair 0 j)
  obtain ⟨j, ⟨a, ha, ha'⟩, b, hb, hb'⟩ := hc C hcl hcov
  by_cases hj : j.unpair.1 = 0
  · have hh : a ∈ U j.unpair.2 := mem_iInter.mp (he ▸ hA ha) _
    exact (show a ∉ U j.unpair.2 by simpa [C, hj] using ha') hh
  have hh : b ∈ V j.unpair.2 := mem_iInter.mp (hf ▸ hB hb) _
  exact (show b ∉ V j.unpair.2 by simpa [C, hj] using hb') hh

end TopologyByExample.SetTheory.CohenRowTraces
