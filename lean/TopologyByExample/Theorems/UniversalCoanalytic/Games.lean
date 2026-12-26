/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DescriptiveSetTheory.KondoUniformization

/-!
# Difference-of-analytic determinacy and Wadge reductions

A two-player game has rounds consisting of two binary moves by the first player
and one by the second. Determinacy for differences of analytic payoffs gives
continuous reductions to any non-Borel coanalytic set in Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.UniversalCoanalytic

open DescriptiveSetTheory MeasureTheory

/-- The first player's stream of bit pairs. -/
abbrev Tape := ℕ → Bool × Bool

/-- The first player sees the opponent's earlier moves. -/
abbrev First := (n : ℕ) → (Fin n → Bool) → Bool × Bool

/-- The second player also sees the first player's current move. -/
abbrev Second := (n : ℕ) → (Fin (n + 1) → Bool × Bool) → Bool

/-- Play a first-player strategy against a given sequence of replies. -/
def send (s : First) (y : Cantor) : Tape := fun n ↦ s n (fun i ↦ y i)

/-- Play a second-player strategy against a given tape. -/
def reply (s : Second) (z : Tape) : Cantor := fun n ↦ s n (fun i ↦ z i)

/-- Gale–Stewart determinacy of the given payoff for the first player. -/
def Determined (P : Set (Tape × Cantor)) : Prop :=
  (∃ s : First, ∀ y, (send s y, y) ∈ P) ∨ (∃ s : Second, ∀ z, (z, reply s z) ∉ P)

/-- The fragment of projective determinacy for differences of two analytic sets,
on the above finite move spaces. -/
def DifferenceDeterminacy : Prop :=
  ∀ P Q : Set (Tape × Cantor), AnalyticSet P → AnalyticSet Q → Determined (P \ Q)

theorem continuous_send (s : First) : Continuous (send s) :=
  continuous_pi fun n ↦ (continuous_of_discreteTopology (f := s n)).comp
    (continuous_pi fun i ↦ continuous_apply i.val)

theorem continuous_reply (s : Second) : Continuous (reply s) :=
  continuous_pi fun n ↦ (continuous_of_discreteTopology (f := s n)).comp
    (continuous_pi fun i ↦ continuous_apply i.val)

theorem reply_eq {s : Second} {x y : Tape} {n : ℕ} (h : ∀ i ≤ n, x i = y i) :
    reply s x n = reply s y n :=
  congrArg (s n) (funext fun i ↦ h i.val (Nat.le_of_lt_succ i.isLt))

/-- If the target is coanalytic non-Borel, a second-player strategy reduces
any coanalytic set to it. A winning first-player strategy would show that
the target is analytic as well. -/
theorem wadge (hd : DifferenceDeterminacy) {H : Set Tape} {A : Set Cantor}
    (hH : AnalyticSet Hᶜ) (hA : AnalyticSet Aᶜ) (hn : ¬MeasurableSet A) :
    ∃ s : Second, ∀ z, reply s z ∈ A ↔ z ∈ H := by
  have : PolishSpace Cantor := {}
  have : PolishSpace Tape := {}
  have : PolishSpace (Tape × Cantor) := {}
  let P : Set (Tape × Cantor) := Prod.fst ⁻¹' Hᶜ
  let Q : Set (Tape × Cantor) := Prod.snd ⁻¹' Aᶜ
  have hP : AnalyticSet P := analyticSet_preimage_of_continuous continuous_fst hH
  have hQ : AnalyticSet Q := analyticSet_preimage_of_continuous continuous_snd hA
  rcases hd _ _ (analyticSet_union hP hQ) (analyticSet_inter hP hQ) with ⟨s, hs⟩ | ⟨s, hs⟩
  · have he : A = send s ⁻¹' Hᶜ := by
      ext y
      have h := hs y
      simp only [P, Q, Set.mem_sdiff, mem_union, mem_inter_iff, mem_preimage, mem_compl_iff] at h ⊢
      tauto
    have ha : AnalyticSet A := he.symm ▸ analyticSet_preimage_of_continuous (continuous_send s) hH
    exact (hn (ha.measurableSet_of_compl hA)).elim
  · refine ⟨s, fun z ↦ ?_⟩
    have h := hs z
    simp only [P, Q, Set.mem_sdiff, mem_union, mem_inter_iff, mem_preimage, mem_compl_iff] at h
    tauto

end TopologyByExample.UniversalCoanalytic
