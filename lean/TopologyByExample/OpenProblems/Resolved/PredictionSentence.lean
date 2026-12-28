/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.PredictionModel
public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import all TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax
import all TopologyByExample.Forcing.Bridge.AgreementInSyntax

/-!
# Consistency of few predictors of binary sequences

One closed first-order sentence says, in every transitive model, that `ℵ₁` predictors suffice for
all binary sequences. Together with the failure of `𝔟 = ℵ₁` it holds in the iterated Laver
extension of a model of CH, so the conjunction is consistent with ZFC.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

universe u

namespace TopologyByExample.Forcing.SmallPrediction

open PureDelta0 SparseAgreementIn MillerSyntax

private theorem one_def (w x i : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ OneAt (ρ w) (ρ x) (ρ i)) :=
  bex w ((pair_mem (i + 1) 0 (x + 1)).and (bex (w + 1) (mem 0 1)))

private theorem binary_def (w x : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ BinaryAt (ρ w) (ρ x)) :=
  ball w (ball (w + 1) ((pair_mem 1 0 (x + 2)).imp (ball 0 (ball (w + 3) (mem 0 1).not))))

private theorem predicts_def (w D P x : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ PredictsAt (ρ w) (ρ D) (ρ P) (ρ x)) :=
  ball D ((one_def (w + 1) (x + 1) 0).iff
    (bex (P + 1) ((isFunc 1 (w + 2) 0).and (subset 0 (x + 2)))))

private def Few : Body.{0} := fun T w κ _ W _ _ ↦
  ∃ A ∈ T, ∃ B ∈ T, HasInjectionIn T A κ ∧ HasInjectionIn T B κ ∧ (∀ D ∈ A, InfiniteAt w D) ∧
    ∀ x ∈ W, BinaryAt w x → ∃ D ∈ A, ∃ P ∈ B, PredictsAt w D P x

private theorem few_def : Expressible Few :=
  PureFormula.ex (PureFormula.ex ((hasInjection_def 1 6).and ((hasInjection_def 0 6).and
    ((ball 1 (infinite_def 8 0)).toPureFormula.and
      (ball 4 ((binary_def 8 0).imp (bex 2 (bex 2 (predicts_def 10 1 0 2))))).toPureFormula))))

/-- A closed sentence saying in any transitive model that there are few predictors of binary
sequences. -/
public theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ FewPredictorsIn M) :=
  MillerSyntax.closed few_def FewPredictorsIn (fun _ ↦ Iff.rfl)

/-- There are few predictors of binary sequences, and the bounding number is not `ℵ₁`. -/
@[expose] public def FewBinaryPredictors : Prop :=
  FewPredictorsIn (Set.univ : Set ZFSet.{0}) ∧ ¬ BoundingNumberEqAleph1In (Set.univ : Set ZFSet.{0})

/-- The conjunction of few predictors of binary sequences and a large bounding number is consistent
with ZFC. It holds in the iterated Laver extension of a model of CH. -/
public def fewBinaryPredictorsConsistent : ConsistentWithZFC FewBinaryPredictors where
  sentence := .and exists_sentence.choose (.not boundingNumberEqAleph1Sentence)
  isSentence := by
    change max _ boundingNumberEqAleph1Sentence.freeBound = 0
    rw [exists_sentence.choose_spec.1, isSentence_boundingNumberEqAleph1Sentence]
    rfl
  faithful := and_congr (exists_sentence.choose_spec.2 Set.univ)
    (not_congr satisfies_boundingNumberEqAleph1Sentence_iff)
  model := by
    obtain ⟨M, h1, h2⟩ := exists_ctm_fewPredictors.{0}
    exact ⟨M, (exists_sentence.choose_spec.2 M.carrier).mpr h1,
      (not_congr satisfies_boundingNumberEqAleph1Sentence_iff).mpr h2⟩

end TopologyByExample.Forcing.SmallPrediction
