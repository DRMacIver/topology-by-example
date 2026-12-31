/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Hit
public import TopologyByExample.Forcing.LadderDiamond.Hull

/-!
# Predicting all the tests of a countable model

Code the elements of a Skolem hull by countable ordinals. Guess
the relation between a code for a test and a code for a request.
Leave one tag unused so that the chosen height carries a ladder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {d b π θ K X f : ZFSet.{u}}

/-- A request with a condition attached. -/
abbrev ticket (s x j m t : ZFSet.{u}) := ZFSet.pair (request s x j m) t

/-- The predictions on the model at height δ. Only the empty condition is needed. -/
def Predicts (V : Set ZFSet.{u}) [TransitiveModel V] (d b π K δ : ZFSet.{u}) : Prop :=
  ∀ T ∈ K, ∃ k ∈ δ, ∀ s ∈ beginnings V δ, ∀ x ∈ δ, ∀ j ∈ ZFSet.omega, ∀ m ∈ δ,
    Guessed d b π δ k s x j m ↔ ticket s x j m ∅ ∈ T

/-- Relation to be predicted by the diamond table. -/
def record (Z X f π n k i : ZFSet.{u}) : Prop :=
  n = zfNat 1 ∧ ∃ T ∈ X, apply f T = k ∧ ∃ u ∈ Z, apply π u = i ∧ ZFSet.pair u ∅ ∈ T

theorem Guide.predicts_at (h : Guide V d b π) (hK : Model V θ K)
    (hc : LadderDiamond.Cut V X f K) (hp : π ∈ K)
    (hr : ∀ k ∈ Model.height V K, ∀ i ∈ Model.height V K,
      LadderDiamond.read d b (Model.height V K) 1 k i ↔ record (requestsIn V) X f π (zfNat 1) k i) :
    Predicts V d b π K (Model.height V K) := by
  refine fun T ht ↦ ⟨_, hc.below ht, fun s hs x hx j hj m hm ↦ ?_⟩
  have hsK := beginning_in_model hK hp hs
  have hxK := (ZFSet.mem_inter.mp hx).1
  have hjK := hK.countable_subset (hK.omega_mem hp) isCountableIn_omega hj
  have hmK := (ZFSet.mem_inter.mp hm).1
  have hu := mem_requestsIn.mpr ⟨beginnings_mono hK.height_mem hs,
    ⟨(ZFSet.mem_inter.mp hx).2, hj⟩, (ZFSet.mem_inter.mp hm).2⟩
  have huK := hK.pair hsK (hK.pair (hK.pair hxK hjK) hmK)
  have hi : apply π (request s x j m) ∈ Model.height V K :=
    ZFSet.mem_inter.mpr ⟨lookup hK hp huK, apply_mem_codomain h.inj_req.1 hu⟩
  rw [Guessed, hr _ (hc.below ht) _ hi]
  constructor
  · rintro ⟨-, T', ht', he, u, hu', he', hz⟩
    obtain rfl := hc.inj.apply_inj ht' (hc.sub ht) he
    obtain rfl := h.inj_req.apply_inj hu' hu he'
    exact hz
  exact fun hz ↦ ⟨rfl, T, hc.sub ht, rfl, _, hu, rfl, hz⟩


theorem height_limit (hK : Model V θ K) {a : ZFSet.{u}} (ha : a ∈ K)
    (β : ZFSet.{u}) (hβ : β ∈ Model.height V K) : ∃ γ ∈ Model.height V K, β ∈ γ := by
  obtain ⟨hβK, hβo⟩ := ZFSet.mem_inter.mp hβ
  obtain ⟨γ, hγK, hγo, h⟩ := hK.witness (hK.aleph1 ha) (P := fun γ ↦ β ∈ γ)
    (PureDelta0.mem 1 0) [β] (by simp [hβK]) (fun _ _ ↦ Iff.rfl)
    ⟨_, succ_mem_aleph1 hβo, ZFSet.mem_insert _ _⟩
  exact ⟨γ, ZFSet.mem_inter.mpr ⟨hγK, hγo⟩, h⟩

/-- Predictions hold at the heights of models containing any prescribed finite list. -/
theorem Guide.exists_prediction (h : Guide V d b π) (xs : List ZFSet.{u})
    (hxs : ∀ x ∈ xs, x ∈ V) :
    ∃ θ K, Model V θ K ∧ (∀ x ∈ xs, x ∈ K) ∧ Model.height V K ∈ places V d ∧
      Predicts V d b π K (Model.height V K) := by
  obtain ⟨X, hX, f, hf, hcut⟩ := LadderDiamond.exists_coding (V := V) (b :: π :: xs)
    (by simpa [h.pairing, h.mem] using hxs)
  have hr : Definable3 V (record (requestsIn V) X f π) := by
    have hp := h.mem
    have hz := requestsIn_mem (V := V)
    unfold record
    zfdef
  obtain ⟨T, -, hT, hg⟩ := h.guess hr
  obtain ⟨θ, K, hK, hk, hlist, hc⟩ := hcut T hT
  simp only [List.mem_cons, forall_eq_or_imp] at hlist
  obtain ⟨hb, hp, hxs⟩ := hlist
  have hm : Elementary.ElemModel V θ K :=
    ⟨⟨hK.mem, hK.regular, hK.large⟩, hK.elem.1, hK.elem.2.2, b, hb⟩
  have hr := hg θ K hm hb hk
  refine ⟨θ, K, hK, hxs, mem_places.mpr ⟨hK.height_mem, height_positive hK hb,
    height_limit hK hb, ?_⟩, h.predicts_at hK hc hp (hr _ (zfNat_mem_omega 1))⟩
  let z := zfNat.{u} 0
  have hz : z ∈ K := hm.omega_sub (zfNat_mem_omega 0)
  have ho : z ∈ aleph1In V := omega_subset_aleph1In (zfNat_mem_omega 0)
  have hδ : z ∈ Model.height V K := ZFSet.mem_inter.mpr ⟨hz, ho⟩
  have hcode : DiamondTable.code b z z z ∈ Model.height V K :=
    ZFSet.mem_inter.mpr ⟨hm.lookup hb (hm.pair hz (hm.lookup hb (hm.pair hz hz))),
      DiamondTable.code_mem h.inj ho ho ho⟩
  intro hall
  have hh : DiamondTable.code b z z z ∈ apply d (Model.height V K) := hall.symm ▸ hcode
  have ht := (hr z (zfNat_mem_omega 0) z hδ z hδ).mp hh
  simp [record, z, zfNat_injective.eq_iff] at ht

end TopologyByExample.Forcing.VariableLadders
