/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Factorization.Factor
public import TopologyByExample.Forcing.Boolean.Total.Generics
public import TopologyByExample.Forcing.Boolean.Total.Isomorphism

/-!
# A Boolean presentation of the quotient along a complete embedding

The product uses one ground set of labels over the original prefix.
Evaluation at a generic gives a surjective comparison with the actual
quotient. The total forcing maps densely to the larger positive completion,
with the prescribed action on the prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} (i : CompleteEmbedding P Q)

/-- The quotient as an order of fixed labels with Boolean comparisons. -/
abbrev quotientStage : BooleanStage P i.quotientName.totalLabels := i.quotientName.booleanStage

theorem quotientStage_eval {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    ∃ e : CompleteEmbedding (i.quotientStage.eval hG) (i.quotient hG), e.Dense ∧
      (∀ σ ∈ i.quotientName.totalLabels.X, apply e.fn σ = val G σ) ∧
      ∀ q ∈ (i.quotient hG).P, ∃ σ ∈ i.quotientName.totalLabels.X, apply e.fn σ = q := by
  rw [← i.quotientName_eval hG]
  exact ⟨_, i.quotientName.labelEmbedding_dense hG,
    fun _ ↦ i.quotientName.labelEmbedding_apply hG,
    fun _ ↦ i.quotientName.labelEmbedding_surjective hG⟩

/-- Send each total pair to the code of its principal event in the larger forcing. -/
def quotientStageEmbedding : CompleteEmbedding i.quotientStage.total Q.booleanPoset :=
  i.factorEmbedding.comp i.quotientName.totalEmbedding

theorem quotientStageEmbedding_dense : i.quotientStageEmbedding.Dense :=
  i.factorEmbedding_dense.comp i.quotientName.totalEmbedding_dense

theorem quotientStageEmbedding_first :
    i.quotientStageEmbedding.comp i.quotientStage.first = Q.booleanEmbedding.comp i := by
  rw [quotientStageEmbedding, comp_assoc,
    i.quotientName.totalEmbedding_first, i.factorEmbedding_first]

theorem quotientStageEmbedding_apply {s : ZFSet.{u}} (hs : s ∈ i.quotientStage.total.P) :
    apply i.quotientStageEmbedding.fn s = i.factorCode s := by
  rw [quotientStageEmbedding, comp_apply _ _ hs, i.quotientName.totalEmbedding_apply hs]
  exact i.presents_quotient.embedding_apply (i.quotientName.total_mem hs)

/-- The isomorphism of positive completions inside the ground. -/
def quotientStageOnPositive :
    CompleteEmbedding i.quotientStage.total.booleanPoset Q.booleanPoset :=
  i.factorOnPositive.comp i.quotientName.totalEmbedding.onPositive

theorem quotientStageOnPositive_isIso : i.quotientStageOnPositive.IsIso :=
  i.factorOnPositive_isIso.comp i.quotientName.totalEmbedding_dense.onPositive_isIso

theorem quotientStageOnPositive_unit :
    i.quotientStageOnPositive.comp i.quotientStage.total.booleanEmbedding =
      i.quotientStageEmbedding := by
  rw [quotientStageOnPositive, comp_assoc, naturality, ← comp_assoc]
  exact congrArg (·.comp i.quotientName.totalEmbedding) i.presents_quotient.onPositive_unit

theorem quotientStageOnPositive_first :
    i.quotientStageOnPositive.comp i.quotientStage.first.onPositive = i.onPositive := by
  rw [quotientStageOnPositive, comp_assoc,
    i.quotientName.totalEmbedding_onPositive_first, i.factorOnPositive_first]

/-- Boolean isomorphism on all external regular opens. -/
def quotientStageIso : i.quotientStage.total.Values ≃o Q.Values :=
  i.quotientName.totalEmbedding_dense.valuesIso.trans i.factorIso

theorem quotientStageIso_first (a : P.Values) :
    i.quotientStageIso (i.quotientStage.first.values a) = i.values a := by
  change i.factorIso (i.quotientName.totalEmbedding_dense.valuesIso
    (i.quotientName.booleanStage.first.values a)) = i.values a
  rw [i.quotientName.total_valuesIso_first, i.factorIso_first]

/-- A generic on total pairs records both filters, with no prefix choices. -/
def quotientStageGenerics :
    {H : Set ZFSet.{u} // IsGeneric Q H} ≃
      {K : Set ZFSet.{u} // IsGeneric i.quotientStage.total K} :=
  i.factorGenerics.trans i.quotientName.totalGenerics

theorem quotientStageGenerics_extend (H : {H : Set ZFSet.{u} // IsGeneric Q H}) :
    M.extend _ (i.quotientStageGenerics H).property = M.extend Q H.property :=
  (i.quotientName.totalGenerics_extend (i.factorGenerics H)).trans (i.factorGenerics_extend H)

theorem mem_quotientStageGenerics (H : {H : Set ZFSet.{u} // IsGeneric Q H}) {p σ : ZFSet.{u}} :
    ZFSet.pair p σ ∈ (i.quotientStageGenerics H).val ↔ p ∈ i.preimage H.val ∧
      σ ∈ i.quotientName.totalLabels.X ∧ val (i.preimage H.val) σ ∈ H.val := by
  change ZFSet.pair p σ ∈
    i.quotientName.totalEmbedding.preimage (i.presents_quotient.pairs H.val) ↔ _
  rw [i.quotientName.mem_total_preimage, i.presents_quotient.mem_pairs H.property]
  constructor
  · rintro ⟨hs, -, hp, hv⟩
    exact ⟨hp, (ZFSet.pair_mem_prod.mp hs).2, hv⟩
  · rintro ⟨hp, ht, hv⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hp.1, ht⟩, i.quotientName.pair_of_total hp.1 ht, hp, hv⟩

end TopologyByExample.Forcing.CompleteEmbedding
