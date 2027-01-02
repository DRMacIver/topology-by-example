/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMemory.Batches
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Scheduled strategies for choosing points

The two payoffs are convergence of the reply sequence and convergence
of the set of replies. On an infinite independent set either payoff
can be tested without memory. On the other schedules a full-history
strategy will suffice for both.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Memory

open Choice Games

variable {X : Type*} [TopologicalSpace X] {x : X} {R : ℕ → ℕ → Prop}

/-- A response rule with limited access to previous offers. -/
def Points (R : ℕ → ℕ → Prop) (x : X) (Q : (ℕ → X) → Prop) : Prop :=
  ∃ σ : ℕ → (ℕ → Offer x) → X, Uses R σ ∧
    (∀ n a, σ n a ∈ (a n).val) ∧ ∀ a, Q (fun n ↦ σ n a)

/-- Require the actual sequence of replies to converge. -/
def Sequence (R : ℕ → ℕ → Prop) (x : X) :=
  Points R x (fun u ↦ Tendsto u atTop (𝓝 x))

/-- Test only the set of replies. -/
def Ranges (R : ℕ → ℕ → Prop) (x : X) :=
  Points R x (fun u ↦ Converges x (range u))

/-- A strategy with restricted memory gives one with unrestricted
memory, with the same replies on every actual play. -/
theorem Points.forces {Q : (ℕ → X) → Prop} (h : Points R x Q) : Forces x Q := by
  classical
  obtain ⟨σ, hs, hm, hw⟩ := h
  obtain ⟨τ, he⟩ := hs.history
  have hne (A : Offer x) : A.val.Nonempty := by
    obtain ⟨u, hu, -⟩ := A.property
    exact ⟨_, hu 0⟩
  choose z hz using hne
  let r (l) (A : Offer x) := if τ l A ∈ A.val then τ l A else z A
  refine ⟨r, fun l A ↦ ?_, fun a ↦ ?_⟩
  · unfold r
    split
    · assumption
    exact hz _
  have hr : (fun n ↦ r (past a n) (a n)) = fun n ↦ σ n a := by
    funext n
    unfold r
    rw [he, ite_eq_left (hm _ _)]
  rw [hr]
  exact hw a

/-- In particular no schedule can improve on the full-memory game. -/
theorem Sequence.history (h : Sequence R x) : History x := Points.forces h

/-- The same applies when testing just the range. -/
theorem Ranges.history (h : Ranges R x) : History x :=
  rangeHistory_iff.mp (Points.forces h)

/-- The padding argument with a payoff preserved by subsequences. -/
theorem Points.pad {Q : (ℕ → X) → Prop} (h : Points R x Q) (hr : Independent R)
    (hq : ∀ (u : ℕ → X) (φ : ℕ → ℕ), StrictMono φ → Q u → Q (u ∘ φ)) :
    ∃ τ : ℕ → Offer x → X, (∀ n A, τ n A ∈ A.val) ∧
      ∀ a : ℕ → Offer x, Q (fun n ↦ τ n (a n)) := by
  obtain ⟨σ, hs, hm, hw⟩ := h
  obtain ⟨φ, τ, hp, he⟩ := hs.interleave hr
  refine ⟨τ, fun n A ↦ ?_, fun a ↦ ?_⟩
  · obtain ⟨b, hb⟩ := he (fun _ ↦ A)
    rw [← (hb n).2]
    exact (hb n).1 ▸ hm (φ n) b
  obtain ⟨b, hb⟩ := he a
  have hτ : (fun n ↦ τ n (a n)) = (fun n ↦ σ n b) ∘ φ :=
    funext fun n ↦ (hb n).2.symm
  rw [hτ]
  exact hq _ φ hp (hw _)

/-- An independent set forces the Markov condition. -/
theorem Sequence.markov (h : Sequence R x) (hr : Independent R) : Markov x :=
  Points.pad h hr fun _ _ hp hu ↦ hu.comp hp.tendsto_atTop

/-- For the range objective the resulting condition is weaker. -/
theorem Ranges.markov (h : Ranges R x) (hr : Independent R) : RangeMarkov x :=
  Points.pad h hr fun u φ _ hu ↦ hu.subset (range_comp_subset_range φ u)

end TopologyByExample.Alpha.Memory
