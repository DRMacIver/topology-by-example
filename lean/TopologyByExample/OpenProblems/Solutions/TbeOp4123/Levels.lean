/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4123.Patterns

/-!
# Completing descending chains that start at later levels

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4123

open Set Filter Topology TopologicalSpace Function

noncomputable section

open QagtPartQ2 TbeOp2247 Metric

variable {X : Type} [MetricSpace X]

/-- The Wijsman topology on the hyperspace, used locally in this file. -/
local instance instWijsmanLevels : TopologicalSpace (VietorisHyperspace X) :=
  wijsmanTopology X

/-- Retain the members of a π-base sequence that admit a nested prefix. -/
def level (G : ℕ → Set (Set X)) : ℕ → Set (Set X)
  | 0 => G 0
  | n + 1 => {P | P ∈ G (n + 1) ∧ ∃ Q ∈ level G n, closure P ⊆ Q}

private theorem level_subset (G : ℕ → Set (Set X)) (n : ℕ) : level G n ⊆ G n := by
  cases n with
  | zero => exact Subset.rfl
  | succ n => exact fun _ h ↦ h.1

/-- Shrinking at each step leaves a π-base at every level. -/
theorem level_base (G : ℕ → Set (Set X)) (hG : ∀ n, PiBase (G n)) (n : ℕ) :
    PiBase (level G n) := by
  induction n with
  | zero => exact hG 0
  | succ n ih =>
    refine ⟨fun P h ↦ (hG _).1 P (level_subset G _ h), fun U ho hU ↦ ?_⟩
    obtain ⟨Q, hQ, hQU⟩ := ih.2 U ho hU
    obtain ⟨a, ha⟩ := (ih.1 Q hQ).2
    obtain ⟨K, hK, hc, hKQ⟩ := exists_mem_nhds_isClosed_subset ((ih.1 Q hQ).1.mem_nhds ha)
    obtain ⟨P, hP, hPK⟩ := (hG (n + 1)).2 (interior K) isOpen_interior
      ⟨a, mem_interior_iff_mem_nhds.mpr hK⟩
    have sub := hPK.trans interior_subset
    exact ⟨P, ⟨hP, Q, hQ, (closure_minimal sub hc).trans hKQ⟩, sub.trans (hKQ.trans hQU)⟩

/-- A chain beginning at a later level can be prefixed to invoke pseudocompleteness. -/
theorem tail_meets (G : ℕ → Set (Set X))
    (comp : ∀ p : ℕ → Set X, (∀ j, p j ∈ G j) → (∀ j, closure (p (j + 1)) ⊆ p j) →
      (⋂ j, p j).Nonempty)
    (n : ℕ) (p : ℕ → Set X) (hp : ∀ j, p j ∈ level G (n + j))
    (hsub : ∀ j, closure (p (j + 1)) ⊆ p j) : (⋂ j, p j).Nonempty := by
  induction n generalizing p with
  | zero => exact comp p (fun j ↦ level_subset G j (by simpa using hp j)) hsub
  | succ n ih =>
    obtain ⟨Q, hQ, hcl⟩ := (hp 0).2
    let q (j : ℕ) : Set X := Nat.casesOn j Q p
    have hq (j : ℕ) : q j ∈ level G (n + j) := by
      cases j with
      | zero => exact hQ
      | succ j => simpa only [Nat.succ_add, Nat.add_succ] using hp j
    have hn (j : ℕ) : closure (q (j + 1)) ⊆ q j := by
      cases j with
      | zero => exact hcl
      | succ j => exact hsub j
    obtain ⟨x, hx⟩ := ih q hq hn
    exact ⟨x, mem_iInter.mpr fun j ↦ mem_iInter.mp hx (j + 1)⟩

/-- Points that belong to some finite test at every sufficiently late level. -/
@[expose] def persistent (B : ℕ → Finset (Set X)) : Set X :=
  {x | ∀ᶠ j in atTop, ∃ P ∈ B j, x ∈ P}

/-- Every initial test meets the persistent points. -/
theorem persistent_hits (G : ℕ → Set (Set X))
    (comp : ∀ p : ℕ → Set X, (∀ j, p j ∈ G j) → (∀ j, closure (p (j + 1)) ⊆ p j) →
      (⋂ j, p j).Nonempty)
    (B : ℕ → Finset (Set X)) (hb : ∀ n, ∀ P ∈ B n, P ∈ level G n)
    (hs : ∀ n, ∀ P ∈ B n, ∃ Q ∈ B (n + 1), closure Q ⊆ P) (n : ℕ) (P : Set X) (hP : P ∈ B n) :
    (persistent B ∩ P).Nonempty := by
  classical
  choose next hn hsub using hs
  let path (j : ℕ) : ↥(B (n + j)) := Nat.rec (motive := fun k ↦ ↥(B (n + k)))
    ⟨P, hP⟩ (fun k a ↦ ⟨next _ _ a.property, hn _ _ a.property⟩) j
  obtain ⟨x, hx⟩ := tail_meets G comp n (fun j ↦ (path j).val)
    (fun j ↦ hb _ _ (path j).property) (fun j ↦ hsub _ _ (path j).property)
  refine ⟨x, eventually_atTop.mpr ⟨n, fun m hm ↦ ?_⟩, mem_iInter.mp hx 0⟩
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hm
  exact ⟨_, (path j).property, mem_iInter.mp hx j⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp4123

