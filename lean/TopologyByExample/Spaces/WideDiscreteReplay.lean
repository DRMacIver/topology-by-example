/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteTurns

/-!
# Combining all the active Choquet strategies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.WideDiscrete

namespace Turns

variable {I : Type*} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

/-- A collection of winning strategies, one per factor. -/
structure Rules (Y : I → Type*) [∀ i, TopologicalSpace (Y i)] where
  /-- Responses are indexed by the length of the history in the factor. -/
  play : ∀ i, (n : ℕ) → (Fin n → Move (Y i)) → Move (Y i) → Set (Y i)
  legal : ∀ i n t p, p.2 ∈ 𝓝 p.1 → play i n t p ∈ 𝓝 p.1 ∧ play i n t p ⊆ p.2
  win : ∀ i (p : ℕ → Move (Y i)), (∀ n, (p n).2 ∈ 𝓝 (p n).1) →
    (∀ n, (p (n + 1)).2 ⊆ play i n (past p n) (p n)) → ∃ x, ∀ n, x ∈ (p n).2

theorem rules (h : ∀ i, StronglyChoquetSpace (Y i)) : Nonempty (Rules Y) := by
  choose V hv hw using fun i ↦ (h i).out
  exact ⟨V, hv, hw⟩

variable (B : Boxes Y) (R : Rules Y)

/-- The response from the coordinate game started exactly k rounds ago. -/
def replay {n : ℕ} (t : Fin n → Move (∀ i, Y i)) (p : Move (∀ i, Y i))
    (k : ℕ) (i : I) : Set (Y i) :=
  R.play i k (fun a ↦ B.turn i (read t p (n - k + a))) (B.turn i p)

/-- Enforce the replies of each factor started at any previous round
in which its coordinate was used, including the current round. -/
def reply (n : ℕ) (t : Fin n → Move (∀ i, Y i)) (p : Move (∀ i, Y i)) :
    Set (∀ i, Y i) :=
  ⋂ k ∈ Finset.range (n + 1), ⋂ i ∈ B.used (read t p (n - k)),
    (fun y ↦ y i) ⁻¹' replay B R t p k i

theorem legal (n : ℕ) (t : Fin n → Move (∀ i, Y i)) (p : Move (∀ i, Y i))
    (hp : p.2 ∈ 𝓝 p.1) : reply B R n t p ∈ 𝓝 p.1 ∧ reply B R n t p ⊆ p.2 := by
  constructor
  · refine (biInter_mem (Finset.finite_toSet _)).mpr fun k _ ↦ ?_
    refine (biInter_mem (Finset.finite_toSet _)).mpr fun i _ ↦ ?_
    exact (continuous_apply i).continuousAt.preimage_mem_nhds
      (R.legal i k _ (B.turn i p) (B.mem p hp i)).1
  intro y hy
  apply B.fits p hp
  intro i
  by_cases hi : i ∈ B.used p
  · have h := mem_iInter₂.mp hy 0 (by simp)
    have hi' : i ∈ B.used (read t p (n - 0)) := by simpa
    exact (R.legal i 0 _ (B.turn i p) (B.mem p hp i)).2 (mem_iInter₂.mp h i hi')
  rw [B.free p i hi]
  exact mem_univ _

end Turns

end TopologyByExample.WideDiscrete
