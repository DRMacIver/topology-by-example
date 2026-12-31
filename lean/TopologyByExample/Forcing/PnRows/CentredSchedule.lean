/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MixedIteration.Reserve
public import TopologyByExample.Forcing.PnRows.RowMartin

/-!
# Scheduling all σ-centred orders

Each proposal is interpreted separately in each intermediate extension.
Retain the proposed relation there if it is σ-centred, choosing any
σ-centred order otherwise. This is weaker than requiring literal equality
of names and suffices for the forcing axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel SubOstaszewski

variable {M : CTM.{u}}

/-- Use a σ-centred order agreeing with the proposal whenever possible. -/
@[expose] def centredRule (M : CTM.{u}) : Book.Rule M := fun B F₀ F _ hα ↦
  ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
    IsCentredOrder (M.extend _ hK).carrier (aleph1In M.carrier) (B.listed (B.index_lt hα) F K) ∧
    (IsCentredOrder (M.extend _ hK).carrier (aleph1In M.carrier) (B.listed (B.index_lt hα) F₀ K) →
      B.listed (B.index_lt hα) F K = B.listed (B.index_lt hα) F₀ K)

/-- The full relation works whenever the proposal fails the test. -/
theorem followable_centred : (centredRule M).Followable := by
  let Ψ (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop := ∃ c q, ρ 3 = ZFSet.pair c q ∧
    ∃ w f, q = ZFSet.pair w f ∧ OrderForm T (ρ 2) (ρ 0) w f ∧
      (OrderForm T (ρ 2) (ρ 1) w f → ρ 0 = ρ 1)
  have hΨ : PureFormula Ψ := .bex_pair 3 (.bex_pair 0 ((orderForm_def 6 4 1 0).and
    ((orderForm_def 6 5 1 0).imp (PureDelta0.eq 4 5).toPureFormula)))
  have he (T : Set ZFSet.{u}) (R S : ZFSet.{u}) :
      Ψ T (Avoid.env R S (aleph1In M.carrier) (params M ∅)) ↔
        IsCentredOrder T (aleph1In M.carrier) R ∧
          (IsCentredOrder T (aleph1In M.carrier) S → R = S) := by
    constructor
    · rintro ⟨c, q, h₁, w, f, h₂, hr, hs⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show params M ∅ = _ from h₁)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
      exact ⟨orderForm_iff.mp hr, fun h ↦ hs (orderForm_iff.mpr h)⟩
    · exact fun h ↦ ⟨_, _, rfl, _, _, rfl, orderForm_iff.mpr h.1,
        fun h' ↦ h.2 (orderForm_iff.mp h')⟩
  refine (Book.followable_companion hΨ (params_mem (M := M) (empty_mem _)) ?_).congr
    fun B F₀ _ F _ α hα ↦ forall₂_congr fun K hK ↦ he _ _ _
  intro B α hα K hK S hS hs
  by_cases h : IsCentredOrder (M.extend _ hK).carrier (aleph1In M.carrier) S
  · exact ⟨S, hS, hs, (he _ _ _).mpr ⟨h, fun _ ↦ rfl⟩⟩
  have hm : aleph1In M.carrier ∈ (M.extend _ hK).carrier :=
    subset_genericExtension _ hK.one_mem aleph1In_mem
  exact ⟨_, prod_mem hm hm, fun _ h ↦ h, (he _ _ _).mpr
    ⟨isCentredOrder_prod hm (omega_subset_aleph1In ZFSet.omega_zero), fun hs ↦ (h hs).elim⟩⟩

/-- Other iterands are allowed freely, provided all stages are good. -/
theorem martinAxiom_of_visits (hGCH : GCHIn M.carrier) {B : Book M}
    (hg : ∀ α ∈ aleph2In M.carrier, B.Good α) (hv : B.Visits (centredRule M))
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G) :
    MartinAxiomSigmaCentredIn (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier := by
  refine martinAxiom_of_centred_book hGCH B hg (fun F hF γ hγ ↦ ?_) hG
  obtain ⟨α, hα, hγα, h⟩ := hv F hF γ hγ
  exact ⟨α, hα, hγα, fun K hK ↦ (h K hK).2⟩

end TopologyByExample.Forcing.PnRows
