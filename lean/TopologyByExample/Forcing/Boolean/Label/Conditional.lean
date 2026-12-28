/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Factorization.Split
public import TopologyByExample.Forcing.Boolean.Label.Choice
public import TopologyByExample.Forcing.Boolean.Total.Reading

/-!
# A conditional second stage for arbitrary names

Choose an existing forced poset on either side of a Boolean event.
The input pools and carriers can differ. The global iteration has
exactly the extensions of the chosen branch above each prefix generic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace ForcedPosetData

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (b : P.completion)
  (D E : ForcedPosetData M P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)

/-- Use total labels to make a conditional second stage on a fixed carrier. -/
def choice : BooleanStage P (D.totalLabels.prod E.totalLabels) :=
  BooleanStage.choose b D.booleanStage E.booleanStage

/-- A name for the conditional forcing. -/
def branch : ForcedPosetData M P := (choice b D E).name

theorem choice_left (hb : hG.point b) :
    ∃ i : CompleteEmbedding ((choice b D E).eval hG) (D.eval hG), i.Dense := by
  obtain ⟨i, hi⟩ := BooleanStage.choose_left hG D.booleanStage E.booleanStage hb
  exact ⟨_, (D.labelEmbedding_dense hG).comp hi⟩

theorem choice_right (hb : ¬ hG.point b) :
    ∃ i : CompleteEmbedding ((choice b D E).eval hG) (E.eval hG), i.Dense := by
  obtain ⟨i, hi⟩ := BooleanStage.choose_right hG D.booleanStage E.booleanStage hb
  exact ⟨_, (E.labelEmbedding_dense hG).comp hi⟩

/-- State an assertion about the final model, given the first generic. -/
def after (D : ForcedPosetData M P) (hG : IsGeneric P G) (φ : CTM.{u} → Prop) : Prop :=
  ∀ H (hH : IsGeneric (D.eval hG) H), φ ((M.extend P hG).extend _ hH)

theorem after_branch_iff (φ : CTM.{u} → Prop) :
    (branch b D E).after hG φ ↔
      (hG.point b → D.after hG φ) ∧ (¬ hG.point b → E.after hG φ) := by
  unfold after branch
  rw [BooleanStage.name_eval]
  by_cases hb : hG.point b
  · obtain ⟨i, hi⟩ := choice_left b D E hG hb
    rw [hi.forall_generic_iff]
    simp [hb]
  · obtain ⟨i, hi⟩ := choice_right b D E hG hb
    rw [hi.forall_generic_iff]
    simp [hb]

/-- One ground iteration, with no need to commute the two alternatives. -/
theorem forall_branch_iff (φ : Set ZFSet.{u} → CTM.{u} → CTM.{u} → Prop) :
    (∀ K (hk : IsGeneric (twoStepPoset M P (branch b D E)) K),
      φ ((twoStepFstEmbedding M P (branch b D E)).preimage K)
        (M.extend P ((twoStepFstEmbedding M P (branch b D E)).preimage_isGeneric hk))
        (M.extend _ hk)) ↔
      ∀ G (hg : IsGeneric P G),
        (hg.point b → D.after hg (φ G (M.extend P hg))) ∧
        (¬ hg.point b → E.after hg (φ G (M.extend P hg))) :=
  (TwoStep.forall_generic_iff (branch b D E) (fun G _ => φ G)).trans
    (forall_congr' fun G => forall_congr' fun hg =>
      after_branch_iff b D E hg (φ G (M.extend P hg)))

end ForcedPosetData

end TopologyByExample.Forcing
