/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.Solutions.TbeOp2703.VietorisFusion

/-!
# Finite Vietoris tests for the positive half

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by
Claude agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2703

open Set Filter Topology TopologicalSpace Function

noncomputable section

open WijsmanBaire PiNat

/-- A common hyperspace member of two finite tests witnesses both directions of
prefix refinement when the second test uses longer words. -/
theorem compatible_tests (i : ℕ) {S T : Set (Amb CTK)} {l m : ℕ} (hl : l ≤ m)
    {F : VietorisHyperspace (Block i)} (hs : F ∈ basicSet _ S l) (ht : F ∈ basicSet _ T m) :
    (∀ s ∈ S, ∃ t ∈ T, t ∈ cylinder s l) ∧ ∀ t ∈ T, ∃ s ∈ S, t ∈ cylinder s l := by
  constructor
  · intro s h
    obtain ⟨x, hx, old⟩ := hs.2 s h
    obtain ⟨t, ht', new⟩ := ht.1 x hx
    exact ⟨t, ht', fun k hk ↦ (new k (hk.trans_le hl)).symm.trans (old k hk)⟩
  · intro t h
    obtain ⟨x, hx, new⟩ := ht.2 t h
    obtain ⟨s, hs', old⟩ := hs.1 x hx
    exact ⟨s, hs', fun k hk ↦ (new k (hk.trans_le hl)).symm.trans (old k hk)⟩

/-- Every branch belongs to the block if its finite levels stay below a tail ordinal
and they collectively force entries cofinal in that ordinal. -/
theorem branch_mem (i : ℕ) {a : CTK} (ha : a ∈ tail i) (S : ℕ → Set (Amb CTK)) (L : ℕ → ℕ)
    (grow : ∀ n, n ≤ L n)
    (bound : ∀ n, ∀ s ∈ S n, ∀ k < L n, (s k).fv < a)
    (records : ∀ b < a, ∃ n, ∀ s ∈ S n, ∃ k < L n, b ≤ (s k).fv)
    (p : Amb CTK) (hp : ∀ n, ∃ s ∈ S n, p ∈ cylinder s (L n)) : p ∈ Block i := by
  obtain ⟨z, hz⟩ := exists_ctI (yOf p)
  refine ⟨z, hz, a, ha, fun k ↦ ?_, fun b hb ↦ ?_⟩
  · obtain ⟨s, hs, h⟩ := hp (k + 1)
    have hk : k < L (k + 1) := (Nat.lt_succ_self k).trans_le (grow _)
    exact (congrArg Letter.fv (h k hk)).trans_lt (bound _ s hs _ hk)
  · obtain ⟨n, hd⟩ := records b hb
    obtain ⟨s, hs, h⟩ := hp n
    obtain ⟨k, hk, hv⟩ := hd s hs
    exact ⟨k, hv.trans_eq (congrArg Letter.fv (h k hk)).symm⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2703

