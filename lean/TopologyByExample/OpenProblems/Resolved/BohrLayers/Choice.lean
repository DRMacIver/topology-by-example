/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLayers.Basic

/-!
# Choosing a representative of maximal p-height

If the next point has order p modulo the domain, choose a representative
of maximal height. Multiplication by any integer prime to p preserves
the upper bound on the heights of that coset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLayers

open BohrRank (multiplesOf)

variable {D : Type} [AddCommGroup D] {N p b t k : ℕ} {A : AddSubgroup D} {x : D}

/-- A coset of order p, represented at maximal height. -/
structure Choice (A : AddSubgroup D) (p k : ℕ) (x : D) : Prop where
  outside : x ∉ A
  times : p • x ∈ A
  high : x ∈ multiplesOf D (p ^ k)
  maximal : ∀ a ∈ A, ∀ i, a + x ∈ multiplesOf D (p ^ i) → i ≤ k

theorem next_coset (hx : p ^ b • x = 0) (ho : x ∉ A) :
    ∃ z, p ^ b • z = 0 ∧ z ∉ A ∧ p • z ∈ A := by
  suffices step : ∀ m : ℕ, p ^ m • x ∈ A →
      ∃ z, p ^ b • z = 0 ∧ z ∉ A ∧ p • z ∈ A from step b (hx ▸ A.zero_mem)
  intro m hm
  induction m with
  | zero => exact (ho (by simpa using hm)).elim
  | succ m ih =>
    by_cases e : p ^ m • x ∈ A
    · exact ih e
    exact ⟨p ^ m • x, by rw [smul_comm, hx, smul_zero], e, by rwa [← mul_smul, ← pow_succ']⟩

theorem choose_coset (h : Part N p b t) (hD : ∀ x : D, N • x = 0)
    (hA : ∀ a ∈ A, p ^ b • a = 0) (hx : p ^ b • x = 0) (ho : x ∉ A) :
    ∃ k < b, ∃ z, p ^ b • z = 0 ∧ Choice A p k z := by
  obtain ⟨v, hv, hout, hm⟩ := next_coset hx ho
  let P (i : ℕ) := ∃ a ∈ A, a + v ∈ multiplesOf D (p ^ i)
  have hP : P 0 := ⟨0, A.zero_mem, v, by simp⟩
  have hl (i) (hi : P i) : i < b := by
    obtain ⟨a, ha, h'⟩ := hi
    by_contra! hbi
    have he := h.cap hD
      (show p ^ b • (a + v) = 0 by rw [smul_add, hA _ ha, hv, add_zero])
      (multiple_mono (pow_dvd_pow p hbi) h')
    apply hout
    rw [eq_neg_of_add_eq_zero_right he]
    exact A.neg_mem ha
  classical
  let k := Nat.findGreatest P b
  have hk : P k := Nat.findGreatest_spec (Nat.zero_le b) hP
  have hkb := hl k hk
  obtain ⟨a, ha, hk⟩ := hk
  refine ⟨k, hkb, a + v, by rw [smul_add, hA _ ha, hv, add_zero],
    fun e ↦ hout ((A.add_mem_cancel_left ha).mp e), ?_, hk, ?_⟩
  · rw [smul_add]
    exact A.add_mem (A.nsmul_mem ha p) hm
  intro u hu i hi
  have he : P i := ⟨u + a, A.add_mem hu ha, by rwa [add_assoc]⟩
  exact Nat.le_findGreatest (hl i he).le he

end TopologyByExample.OpenProblems.Resolved.BohrLayers
