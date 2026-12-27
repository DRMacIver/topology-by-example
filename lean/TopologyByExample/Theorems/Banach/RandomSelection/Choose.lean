/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.RandomSelection.Threshold

/-!
# Selecting an admissible index in a countable open cover

The open sets are tested by continuous real functions. An earlier
choice may restrict the allowed indices, provided it has the same
local constancy property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter

namespace TopologyByExample.Banach.RandomSelection

universe u v w z

open TopologicalSpace

variable {X : Type u} {Y : Type v} [TopologicalSpace X]

theorem Step.comp {f : X × unitInterval → Y} (hf : Step f) {Z : Type*} (g : Y → Z) :
    Step (g ∘ f) := by
  intro x
  apply (hf x).mono
  intro t ht h
  exact ht (h.mono fun _ hp ↦ congrArg g hp)

theorem choose_index {f : X × unitInterval → Y} (hf : Step f)
    (P : Y → ℕ → Prop) (u : ℕ → X → ℝ) (hu : ∀ i, Continuous (u i))
    (h : ∀ p, ∃ i, P (f p) i ∧ 0 < u i p.1) :
    ∃ m : X × unitInterval → ℕ, Step m ∧ ∀ p, P (f p) (m p) ∧ 0 < u (m p) p.1 := by
  classical
  let Q (p : X × unitInterval) (i : ℕ) :=
    P (f p) i.unpair.1 ∧ threshold p.2 < score u i p.1
  have he (p : X × unitInterval) : ∃ i, Q p i := by
    obtain ⟨i, hi, hh⟩ := h p
    obtain ⟨j, hj, hh'⟩ := score_gt hh p.2
    exact ⟨j, hj.symm ▸ hi, hh'⟩
  let n (p : X × unitInterval) := Nat.find (he p)
  have hn (p : X × unitInterval) : Q p (n p) := Nat.find_spec (he p)
  have hs : Step n := by
    intro x
    have ht := (countable_range fun i ↦ score u i x).preimage threshold_injective
    refine ((hf x).union ht).mono ?_
    intro t ht'
    by_contra hc
    obtain ⟨h₁, h₂⟩ := not_or.mp hc
    apply ht'
    apply first_stable he
    intro i
    filter_upwards [not_not.mp h₁, score_stable hu h₂ i] with p hp hp'
    dsimp only [Q]
    rw [hp, hp']
  exact ⟨_, hs.comp (fun i ↦ i.unpair.1), fun p ↦ ⟨(hn p).1, score_pos (hn p).2⟩⟩

variable {M : Type*} [MetricSpace M]

/-- Open sets of a metric space are positive sets of continuous functions. -/
theorem positive_set {U : Set M} (hu : IsOpen U) :
    ∃ u : M → ℝ, Continuous u ∧ ∀ x, 0 < u x ↔ x ∈ U := by
  rcases Uᶜ.eq_empty_or_nonempty with h | h
  · rw [← compl_compl U, h, compl_empty]
    exact ⟨fun _ ↦ 1, continuous_const, by simp⟩
  exact ⟨_, Metric.continuous_infDist_pt Uᶜ, fun x ↦ by
    rw [← hu.isClosed_compl.notMem_iff_infDist_pos h, notMem_compl_iff]⟩

theorem choose_open {f : M × unitInterval → Y} (hf : Step f)
    (P : Y → ℕ → Prop) {U : ℕ → Set M} (hu : ∀ i, IsOpen (U i))
    (h : ∀ p, ∃ i, P (f p) i ∧ p.1 ∈ U i) :
    ∃ m : M × unitInterval → ℕ, Step m ∧ ∀ p, P (f p) (m p) ∧ p.1 ∈ U (m p) := by
  choose u hc he using fun i ↦ positive_set (hu i)
  simp_rw [← he] at h ⊢
  exact choose_index hf P u hc h

end TopologyByExample.Banach.RandomSelection
