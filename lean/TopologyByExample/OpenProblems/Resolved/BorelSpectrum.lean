/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.Theorems.BorelSelection

/-!
# Bounds on the Rothberger spectrum under Borel’s conjecture

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions

open Set Opit2Ch01To17 SelectionPrinciples Ordinal

private theorem schedule (Y : Type) [Nonempty Y] [Countable Y] :
    ∃ f : omega0.{0}.ToType → Y, Function.Surjective f := by
  obtain ⟨g, hg⟩ := countable_iff_exists_surjective.mp (inferInstance : Countable Y)
  obtain ⟨e⟩ : Nonempty (omega0.{0}.ToType ≃ ℕ) := by
    apply Cardinal.eq.mp
    rw [Cardinal.mk_toType, card_omega0, Cardinal.mk_nat]
  exact ⟨g ∘ e, hg.comp e.surjective⟩

private theorem win {Y : Type} [Nonempty Y] [Countable Y]
    {C : Set (Set (Set Y))} (hcov : ∀ U ∈ C, ∀ y, ∃ V ∈ U, y ∈ V)
    (hout : ∀ U : omega0.{0}.ToType → Set (Set Y), (∀ i, U i ∈ C) →
      ∀ V : omega0.{0}.ToType → Set Y, (∀ i, V i ∈ U i) → (∀ y, ∃ i, y ∈ V i) → range V ∈ C) :
    TwoWinsG1Ord omega0 C C := by
  classical
  obtain ⟨f, hf⟩ := schedule Y
  have h (i : omega0.{0}.ToType) (U : Set (Set Y)) : ∃ V, U ∈ C → V ∈ U ∧ f i ∈ V := by
    by_cases hu : U ∈ C
    · obtain ⟨V, hv⟩ := hcov U hu (f i)
      exact ⟨V, fun _ ↦ hv⟩
    exact ⟨∅, fun h ↦ (hu h).elim⟩
  choose V hv using h
  refine ⟨fun i H ↦ V i (H ⟨i, le_rfl⟩), fun U hu ↦
    ⟨fun i ↦ (hv i _ (hu i)).1, hout U hu _ (fun i ↦ (hv i _ (hu i)).1) ?_⟩⟩
  intro y
  obtain ⟨i, rfl⟩ := hf y
  exact ⟨i, (hv i _ (hu i)).2⟩

private theorem win_proper (Y : Type) [TopologicalSpace Y] [Countable Y] :
    TwoWinsG1Ord omega0 (SelectionPrinciples.openCovers Y) (SelectionPrinciples.openCovers Y) := by
  cases isEmpty_or_nonempty Y with
  | inl he =>
    refine ⟨fun _ _ ↦ ∅, fun U hu ↦ ?_⟩
    have hn : Nonempty omega0.{0}.ToType := not_isEmpty_iff.mp
      (fun h ↦ omega0_ne_zero (isEmpty_toType_iff.mp h))
    obtain ⟨i⟩ := hn
    obtain ⟨V, hv⟩ := (hu i).nonempty
    exact ((hu i).not_univ ((eq_univ_of_forall fun y ↦ isEmptyElim y : V = Set.univ) ▸ hv)).elim
  | inr hn =>
    refine win (fun _ h ↦ h.covers) (fun U hu V hv hc ↦ ?_)
    have hi : Nonempty omega0.{0}.ToType := not_isEmpty_iff.mp
      (fun h ↦ omega0_ne_zero (isEmpty_toType_iff.mp h))
    refine ⟨⟨range_nonempty _, fun y ↦ ?_, ?_⟩, ?_⟩
    · obtain ⟨i, h⟩ := hc y
      exact ⟨_, mem_range_self i, h⟩
    · rintro ⟨i, he⟩
      exact (hu i).not_univ (he ▸ hv i)
    · rintro _ ⟨i, rfl⟩
      exact (hu i).isOpen _ (hv i)

/-- In TBE-OP-1317 the least winning length is at most ω in the Laver model. -/
theorem op1317_of_borelConjecture (h : BorelConjecture) :
    ScheepersRothbergerSpectrumRealsUpperBound := by
  intro Y γ hr _ hmin
  have := Rothberger.countable (X := Y) hr h
  have he : γ ≤ omega0 := le_of_not_gt fun hlt ↦ hmin _ hlt (win_proper Y)
  rcases he.eq_or_lt with rfl | hlt
  · exact Or.inr ⟨omega0_le_omega _, omega0_ne_zero, fun _ hb ↦ isSuccLimit_omega0.succ_lt hb⟩
  exact Or.inl hlt

/-- In TBE-OP-2162 the required ω₁ in the spectrum is impossible in the Laver model. -/
theorem not_op2162_of_borelConjecture (h : BorelConjecture) :
    ¬ ScheepersRothbergerSpectrumRealsIntermediate := by
  intro hs
  obtain ⟨Y, hr, _, hmin⟩ := hs.1 _ (Or.inr rfl)
  have := Rothberger.countable (X := Y) hr h
  cases isEmpty_or_nonempty (↥Y) with
  | inl he =>
    apply hmin 0 (omega0_pos.trans omega0_lt_omega_one)
    exact ⟨fun _ _ ↦ ∅, fun _ _ ↦ ⟨fun i ↦ isEmptyElim i,
      fun _ h ↦ by obtain ⟨i, _⟩ := h; exact isEmptyElim i,
      eq_univ_of_forall fun y ↦ isEmptyElim y⟩⟩
  | inr hn =>
    apply hmin _ omega0_lt_omega_one
    refine win (fun U hu y ↦ mem_sUnion.mp (hu.2.symm ▸ mem_univ y))
      (fun U hu V hv hc ↦ ⟨?_, eq_univ_of_forall fun y ↦ ?_⟩)
    · rintro _ ⟨i, rfl⟩
      exact (hu i).1 _ (hv i)
    · obtain ⟨i, hi⟩ := hc y
      exact mem_sUnion.mpr ⟨_, mem_range_self i, hi⟩

end TopologyByExample.OpenProblems.Solutions
