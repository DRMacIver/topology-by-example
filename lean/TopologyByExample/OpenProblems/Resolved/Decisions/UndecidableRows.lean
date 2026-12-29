/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Threshold.ThresholdCoherent

/-!
# A coherent sequence with no uncountable decision under diamond

Use the least ordinal in a diamond guess to specify which colour should
be avoided. At a suitable stage, an increasing cofinal sequence through
the rest of the guess can be made to avoid that colour while preserving
coherence with earlier rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CoherentDecisions

open OrdinalCombinatorics Order Threshold

local notation "Ω" => OrdinalCombinatorics.OmegaOne

/-- The first ordinal is used to record which decision to defeat. -/
noncomputable local instance rowsBot : OrderBot Ω := WellFoundedLT.toOrderBot Ω

/-- Colour i can be avoided along infinitely many guessed points. -/
def Splitting (c : Ω → Ω → Fin 2) : Prop :=
  ∀ X : Set Ω, ¬ X.Countable → ∀ i : Fin 2,
    ∃ a, {x | x ∈ X ∧ x < a ∧ c a x ≠ i}.Infinite

private theorem guess_unbounded (d : DiamondSequence) (X : Set Ω) (hx : ¬ X.Countable)
    (i : Fin 2) : ∃ a, IsSuccLimit a ∧ (⊥ ∈ d.guess a ↔ i = 0) ∧
      (d.guess a \ {⊥}) ⊆ X ∧ ∀ b < a, ∃ x ∈ d.guess a \ {⊥}, b < x := by
  classical
  let A := (X \ {⊥}) ∪ {x : Ω | x = ⊥ ∧ i = 0}
  have h (b : Ω) : ∃ x ∈ X, b < x := by
    obtain ⟨y, hy⟩ := exists_gt b
    obtain ⟨x, hX, he⟩ := isCofinal_of_uncountable hx y
    exact ⟨x, hX, hy.trans_le he⟩
  choose f hf hlt using h
  obtain ⟨a, ha, hl, hc⟩ := d.stationary A (isClub_limitStages.inter
    omegaOne_cof_ne_aleph0 (IsClub.diag omegaOne_cof_ne_aleph0 fun b ↦ isClub_Ioi (f b)))
  change d.guess a = A ∩ Iio a at ha
  change IsSuccLimit a at hl
  refine ⟨a, hl, ?_, ?_, ?_⟩
  · simp [ha, A, hl.bot_lt]
  · rw [ha]
    rintro x ⟨⟨hX | h0, _⟩, hn⟩
    · exact hX.1
    · exact (hn h0.1).elim
  · intro b hb
    have hne : f b ≠ ⊥ := (lt_of_le_of_lt bot_le (hlt b)).ne'
    rw [ha]
    exact ⟨f b, ⟨⟨Or.inl ⟨hf b, hne⟩, hc b hb⟩, hne⟩, hlt b⟩

private theorem thin_guess (d : DiamondSequence) (a : Ω) :
    ∃ S : Set Ω, S ⊆ d.guess a \ {⊥} ∧ (∀ b < a, (S ∩ Iio b).Finite) ∧
      (IsSuccLimit a → (∀ b < a, ∃ x ∈ d.guess a \ {⊥}, b < x) → S.Infinite) := by
  classical
  by_cases h : IsSuccLimit a ∧ ∀ b < a, ∃ x ∈ d.guess a \ {⊥}, b < x
  · obtain ⟨L, hL⟩ := exists_ladder_in ⟨a, h.1⟩ (sdiff_subset.trans (d.below a)) h.2
    refine ⟨range L.point, hL, ?_, fun _ _ ↦ infinite_range_of_injective L.strictMono.injective⟩
    intro b hb
    obtain ⟨n, hn⟩ := L.cofinal b hb
    refine ((finite_lt_nat n).image L.point).subset ?_
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    exact ⟨k, L.strictMono.lt_iff_lt.mp (lt_trans hk hn), rfl⟩
  · exact ⟨∅, empty_subset _, fun _ _ ↦ by simp, fun hl hc ↦ (h ⟨hl, hc⟩).elim⟩

theorem exists_splitting (d : DiamondSequence) :
    ∃ c : Ω → Ω → Fin 2, Coherent c ∧ Splitting c := by
  classical
  choose S hs hf hi using thin_guess d
  let flag (a : Ω) : Fin 2 := if ⊥ ∈ d.guess a then 0 else 1
  let R (a : Ω) (i : Fin 2) := if i = flag a then S a else ∅
  obtain ⟨c, hc, hr⟩ := avoid_requirements R
  refine ⟨c, hc, fun X hx i ↦ ?_⟩
  obtain ⟨a, hl, he, hX, hg⟩ := guess_unbounded d X hx i
  have heq : flag a = i := by
    unfold flag
    split_ifs with h
    · exact (he.mp h).symm
    · have := mt he.mpr h
      omega
  have hm : ∃ j, R a j = ∅ := by
    obtain ⟨j, hj⟩ := exists_ne (flag a)
    exact ⟨j, by simp [R, hj]⟩
  have ha (b) (hb : b < a) : Avoids b (R a) (c b) := by
    intro j
    refine (hf a b hb).subset fun x hx' ↦ ⟨?_, hx'.1⟩
    have hr' := hx'.2.1
    unfold R at hr'
    split at hr'
    · exact hr'
    · contradiction
  refine ⟨a, (hi a hl hg).mono ?_⟩
  intro x h
  exact ⟨hX (hs a h), d.below a (hs a h).1, hr a hm ha i x (by simpa [R, heq])⟩

end TopologyByExample.OpenProblems.Resolved.CoherentDecisions
