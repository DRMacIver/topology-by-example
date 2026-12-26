/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.IdealCode
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Forcing.LargePower.Ground

/-!
# A model of the column dichotomy with large splitting number and a power gap

Iterate the simultaneous ladder forcing and Mathias forcing, allowing
any additional uniformly presented order satisfying the label bound
at odd stages. The two occurrences of the ladder forcing may also
use the same presentation.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Columns

open TransitiveModel

open StageChoice StageReflection ProperIteration CardinalCharacteristics Cardinal

/-- The assertions used in the first part of the selection argument, in a model. -/
def CommonIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ¬ PowerAleph1EqContinuumIn V ∧ ¬ SplittingNumberEqAleph1In V ∧ Dichotomy V

/-- The power gap, large splitting number and column dichotomy. -/
def Common : Prop :=
  (2 : Cardinal.{0}) ^ ℵ₁ ≠ 𝔠 ∧ ℵ₁ < splittingNumber ∧ Dichotomy (Set.univ : Set ZFSet.{0})

/-- Additional assertions established by the odd stages can be retained. -/
theorem common_with {Ψ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (E : Presentation Ψ) (hg : ∀ N Q, Ψ N Q → Guard N Q)
    (H : ∀ _ : CTM.{u}, Prop)
    (hh : ∀ {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)}
      {G : Set ZFSet.{u}} {L : ZFSet.{u}} (hG : FinalGeneric (schedule S S) G),
      CHIn M.carrier → AllPicOn (schedule S S) L →
      ContinuumEqAleph2In (M.extend _ hG).carrier →
      (∀ α (ha : α ∈ aleph2In M.carrier), IsLimitOrdinal α →
        RowHitting.TotallyProper (stage hG ha).carrier (step hG ha)) →
      (∀ α (_ha : α ∈ aleph2In M.carrier), IsLimitOrdinal α →
        ∀ hs : insert α α ∈ aleph2In M.carrier, Ψ (stage hG hs) (step hG hs)) →
      H (M.extend _ hG)) :
    ∃ N : CTM.{u}, CommonIn N.carrier ∧ H N := by
  obtain ⟨M, hc, _, hp⟩ := exists_ctm_ch_large_power.{u}
  obtain ⟨D⟩ := ideal_presentation.{u}
  obtain ⟨d⟩ := exists_table aleph2In_mem (def_reply M D E)
  change Plan M D E at d
  have hpic := d.allPic (fun _ _ h ↦ h.1) hg
  let P := csIterPoset M d.schedule (ZFSet.mem_insert _ _)
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  change FinalGeneric d.schedule G at hG
  obtain ⟨h₂, hpow, _, hs⟩ := cardinals hG hc hpic hp
  have hd := dichotomy_of_limits hG hc hpic fun _ ha hl ↦ (Plan.first hG ha hl).2.2
  exact ⟨_, ⟨hpow, hs, hd⟩, hh hG hc hpic h₂
    (fun _ ha hl ↦ (Plan.first hG ha hl).2.1) (fun _ ha hl ↦ Plan.second hG ha hl)⟩

/-- No extra iterand is needed to realize the first three assertions. -/
theorem common_model : ∃ N : CTM.{u}, CommonIn N.carrier := by
  obtain ⟨D⟩ := ideal_presentation.{u}
  obtain ⟨N, h, _⟩ := common_with D (fun _ _ h ↦ h.1) (fun _ ↦ True)
    (fun _ _ _ _ _ _ ↦ trivial)
  exact ⟨N, h⟩

/-- The certificate's sentence agrees with the internal assertions in every model. -/
theorem common_sentence :
    ∃ φ : ZFFormula, φ.IsSentence ∧ (Satisfies (Set.univ : Set ZFSet.{0}) φ ↔ Common) ∧
      ∀ V : Set ZFSet.{0}, ∀ [TransitiveModel V], Satisfies V φ ↔ CommonIn V := by
  obtain ⟨σ, hs, he⟩ := dichotomy_sentence
  have hlt : (¬ splittingNumber = ℵ₁) ↔ ℵ₁ < splittingNumber :=
    ⟨fun h ↦ lt_of_le_of_ne aleph_one_le_splittingNumber (Ne.symm h), fun h ↦ h.ne'⟩
  refine ⟨.and (.not powerAleph1EqContinuumSentence)
    (.and (.not splittingNumberEqAleph1Sentence) σ), ?_, ?_, ?_⟩
  · change max 0 (max 0 σ.freeBound) = 0
    rw [show σ.freeBound = 0 from hs]
    rfl
  · exact and_congr (not_congr satisfies_powerAleph1EqContinuumSentence_univ_iff)
      (and_congr ((not_congr satisfies_splittingNumberEqAleph1Sentence_univ_iff).trans hlt)
        (he _))
  exact fun V _ ↦ and_congr (not_congr satisfies_powerAleph1EqContinuumSentence_iff)
    (and_congr (not_congr satisfies_splittingNumberEqAleph1Sentence_iff) (he V))

/-- Joint consistency of the power gap, large splitting number and column dichotomy. -/
def commonConsistent : ConsistentWithZFC Common := by
  let φ := common_sentence.choose
  have h := common_sentence.choose_spec
  refine ⟨φ, h.1, h.2.1, ?_⟩
  obtain ⟨N, hm⟩ := common_model.{0}
  exact ⟨N, (h.2.2 _).mpr hm⟩

end TopologyByExample.Forcing.Columns
