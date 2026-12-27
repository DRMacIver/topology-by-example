/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Incidence

/-!
# A sentence for the joint selection principle

The ordinal domains and every quantifier over lists are interpreted
inside the given transitive model.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IncidenceTable

open TransitiveModel

open TreePoset StageChoice

/-- The second uncountable cardinal is a uniform term. -/
theorem aleph_two : StageChoice.Term.{u} fun V _ _ ↦ aleph2In V := by
  have h : Uniform.{u} fun V _ ρ ↦ ρ 1 = cardSuccIn V (ρ 0) :=
    ⟨ZFFormula.isCardSuccF 0 1, fun _ _ _ hρ ↦ realize_isCardSuccF (hρ 0) (hρ 1)⟩
  exact ⟨fun _ _ _ _ ↦ aleph2In_mem, StageChoice.Term.aleph.bind h⟩

/-- Testing a countable list's length. -/
theorem limit_term {t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : StageChoice.Term t) : Uniform fun V _ ρ ↦ IsLimitOrdinal (t V ρ) :=
  ht.bind (.bounded (.isLimitOrdinal 0))

/-- Uniformity of the conditions on the basic sets. -/
theorem uniform_base : Uniform.{u} fun V _ ρ ↦ Base (aleph1In V) (ρ 1) (ρ 0) := by
  have h : Uniform.{u} fun V _ ρ ↦
      (∀ i ∈ aleph1In V, ∀ j ∈ aleph1In V, ∀ x ∈ ρ 1, At (ρ 0) x i → At (ρ 0) x j →
        ∃ k ∈ aleph1In V, At (ρ 0) x k ∧ Sub (ρ 1) (ρ 0) k i ∧ Sub (ρ 1) (ρ 0) k j) ∧
      (∀ x ∈ ρ 1, ∃ i ∈ aleph1In V, At (ρ 0) x i ∧ ∃ j ∈ aleph1In V,
        ∀ y ∈ ρ 1, ¬ At (ρ 0) y j → ∃ k ∈ aleph1In V, At (ρ 0) y k ∧
          ∀ z ∈ ρ 1, At (ρ 0) z k → ¬ At (ρ 0) z i) ∧
      ∀ i ∈ aleph1In V, ∃ γ ∈ aleph1In V, ∀ x ∈ aleph1In V, At (ρ 0) x i → x ∈ γ := by
    unfold Sub At
    udef
  exact h.of_iff fun _ _ _ _ ↦ ⟨fun h ↦ ⟨h.1, h.2.1, h.2.2⟩,
    fun h ↦ ⟨h.refine, h.shrink, h.bounded⟩⟩

/-- The entire fourth assertion admits a uniform definition. -/
theorem uniform_discrete : Uniform.{u} fun V _ _ ↦ DiscreteIn V := by
  have hs : Uniform.{u} fun V _ ρ ↦ Selection V (aleph1In V) (ρ 1) (ρ 0) := by
    unfold Selection Expansion Escapes Cofinal Sub At
    udef [limit_term]
  unfold DiscreteIn Discrete At
  udef [aleph_two, uniform_base, hs]

/-- All four assertions as interpreted in the final model. -/
def Holds (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  Columns.CommonIn V ∧ ContinuumEqAleph2In V ∧ DiscreteIn V

/-- The joint principle is faithfully expressed by one closed sentence. -/
theorem principle_sentence :
    ∃ φ : ZFFormula, φ.IsSentence ∧ (Satisfies (Set.univ : Set ZFSet.{0}) φ ↔ Principle) ∧
      ∀ V : Set ZFSet.{0}, ∀ [TransitiveModel V], Satisfies V φ ↔ Holds V := by
  obtain ⟨σ, hs, he, hu⟩ := Columns.common_sentence
  obtain ⟨τ, ht, hv⟩ := sentence (H := DiscreteIn.{0}) uniform_discrete
  refine ⟨.and σ (.and continuumEqAleph2Sentence τ), ?_, ?_, ?_⟩
  · change max σ.freeBound (max 0 τ.freeBound) = 0
    rw [show σ.freeBound = 0 from hs, show τ.freeBound = 0 from ht]
    rfl
  · exact and_congr he (and_congr satisfies_continuumEqAleph2Sentence_univ_iff (hv _))
  exact fun V _ ↦ and_congr (hu V) (and_congr satisfies_continuumEqAleph2Sentence_iff (hv V))

end TopologyByExample.Forcing.IncidenceTable
