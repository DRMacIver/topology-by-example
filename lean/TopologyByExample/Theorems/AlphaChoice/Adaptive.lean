/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaChoice.Static
public import TopologyByExample.Theorems.AlphaGameHistory

/-!
# Adaptive offers and the second α-property

Adaptivity makes all three timing rules equivalent. The first player
can repeat an offer until it receives a reply. Conversely it suffices
to consider a countably branching tree of possible replies, so that
α₂ can answer at every position simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Choice

open Games

variable {X : Type*} [TopologicalSpace X] {x : X} {P : Set ℕ → Prop}

/-- The first player cannot prevent a convergent reply on an allowed
infinite set of innings. An offer can depend on the inning and on the
full history of answered innings, which also records all earlier passes. -/
def Adaptive (x : X) (P : Set ℕ → Prop) : Prop :=
  ∀ σ : ℕ → List (ℕ × X) → Offer x, ∃ t : ℕ → ℕ, StrictMono t ∧ P (range t) ∧
    ∃ u : ℕ → X, Tendsto u atTop (𝓝 x) ∧
      ∀ n, u n ∈ (σ (t n) (past (fun j ↦ (t j, u j)) n)).val

/-- Waiting for a reply permits the first player to insist on every
offer even when the second player is allowed to pass. -/
theorem Adaptive.two (h : Adaptive x P) : Selects .two x := by
  apply every_iff.mp
  intro a
  obtain ⟨_, -, -, u, hu, he⟩ := h fun _ l ↦ a l.length
  exact ⟨u, hu, fun n ↦ by simpa only [past_length] using he n⟩

/-- Even with arbitrary adaptive offers there is a convergent play
answering every inning. -/
theorem adaptive_of_two (h : Selects .two x) (hp : P univ) : Adaptive x P := by
  intro σ
  choose v hv ht using fun A : Offer x ↦ A.property
  let r (l : List (ℕ × X)) (i : ℕ) := (l.length, v (σ l.length l) i)
  let A (l : List ℕ) := σ (interpret r l).length (interpret r l)
  let B (l : List ℕ) : Offer x :=
    ⟨range (v (A l)), v (A l), fun i ↦ mem_range_self i, ht _⟩
  obtain ⟨e⟩ : Nonempty (List ℕ ≃ ℕ) := nonempty_equiv_of_countable
  obtain ⟨z, hz, he⟩ := every_iff.mpr h (B ∘ e.symm)
  have hex (l : List ℕ) : ∃ i, v (A l) i = z (e l) := by
    have hm := he (e l)
    rw [comp_apply, Equiv.symm_apply_apply] at hm
    exact hm
  choose d hd using hex
  obtain ⟨a, ha⟩ := follow d
  let u := z ∘ e ∘ past a
  have eu (i) : r (interpret r (past a i)) (a i) = (i, u i) := by
    apply Prod.ext
    · exact (interpret_length r _).trans (past_length _ _)
    change v (A (past a i)) (a i) = z (e (past a i))
    rw [ha i, hd]
  have hl (n) : past (fun i ↦ (i, u i)) n = interpret r (past a n) := by
    rw [interpret_past, funext eu]
  refine ⟨id, strictMono_id, by rwa [range_id], u,
    hz.comp (e.injective.comp (past_injective a)).nat_tendsto_atTop, fun n ↦ ?_⟩
  change u n ∈ (σ n (past (fun i ↦ (i, u i)) n)).val
  have hm : v (A (past a n)) (a n) = u n := congr_arg Prod.snd (eu n)
  have he' : A (past a n) = σ n (interpret r (past a n)) := by
    unfold A
    rw [interpret_length, past_length]
  rw [hl, ← he', ← hm]
  exact hv _ _

/-- The adaptive game has the same criterion for every rule allowing
all innings. In particular a counterstrategy can be chosen to depend
only on how many replies have been made. -/
theorem adaptive_iff (hp : P univ) : Adaptive x P ↔ Selects .two x :=
  ⟨Adaptive.two, fun h ↦ adaptive_of_two h hp⟩

end TopologyByExample.Alpha.Choice
