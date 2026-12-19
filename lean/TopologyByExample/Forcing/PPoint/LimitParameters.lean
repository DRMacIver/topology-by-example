/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitSetup
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Choosing a countable elementary submodel and a diagonal set

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q D E U B : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}

/-- Choose one diagonal set simultaneously for all members of the
ultrafilter in the model, refining the initial approximation. -/
theorem OneColour.setup (h : OneColour S hβ D U k p)
    (hp : CSIterAllProper M S) (hu : IsPPointIn M.carrier U) (he : Earlier S hβ U)
    (hl : ∀ j ∈ β, insert j j ∈ β) : ∃ B θ N w, Setup S hβ U D k p B θ N w := by
  let Q := P S hβ
  have hm := csIter_mem_M S hβ
  have hw : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  obtain ⟨T, hT, hcode⟩ := exists_code Q hm (TransitiveModel.powersetIn_mem hw) h.table.mem hu.mem
  have hx := TransitiveModel.pair_mem (TransitiveModel.pair_mem Q.P_mem Q.le_mem)
    (TransitiveModel.pair_mem (M.model.trans Q.P_mem h.condition)
      (TransitiveModel.pair_mem (M.model.trans hm h.mem) hT))
  have hpar := TransitiveModel.insert_mem (TransitiveModel.powersetIn_mem Q.P_mem)
    (TransitiveModel.singleton_mem hx)
  obtain ⟨θ, hθ, hr, h1, hh⟩ := exists_regular_uncountable_cardinal_with hpar
  have htr := heredCardLtIn_isTransitive hθ hr.1
  have hpow := htr _ hh (ZFSet.mem_insert _ _)
  obtain ⟨N, -, hN, hel⟩ := exists_countable_elemSubmodel (heredCardLtIn_mem hθ)
    (TransitiveModel.singleton_mem hx) (fun _ hz ↦ htr _ hh (ZFSet.mem_insert_of_mem _ hz))
    (isCountableIn_singleton hx)
  have H : Model M.carrier θ N := ⟨hθ, hr, h1, hel⟩
  obtain ⟨hq, hrest⟩ := elemSubmodel_pair_proj_mem hθ hr hel.2.2 (hN (ZFSet.mem_singleton.mpr rfl))
  obtain ⟨hQ, hle⟩ := elemSubmodel_pair_proj_mem hθ hr hel.2.2 hq
  obtain ⟨hpN, hrest⟩ := elemSubmodel_pair_proj_mem hθ hr hel.2.2 hrest
  obtain ⟨hkN, hTN⟩ := elemSubmodel_pair_proj_mem hθ hr hel.2.2 hrest
  obtain ⟨w, hwM, hf, hz, hi, hc⟩ := csIter_limit_cofinal_seq hθ hr H.omega hel hm
    (csIter_isOrdinal S hβ) hl h.mem hkN
  have hC := TransitiveModel.inter_mem hel.1 hu.mem
  obtain ⟨A, hA, ha⟩ := hu.pseudo hC (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
    (isCountableIn_of_subset hC hel.1 (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hel.2.1)
  obtain ⟨B, hb, happ⟩ := h.initial
  have hd : Diagonal N U (A ∩ B) := by
    refine ⟨hu.inter hA hb, fun Y hy hyN ↦ ?_⟩
    obtain ⟨n, hn, ht⟩ := ha Y (ZFSet.mem_inter.mpr ⟨hyN, hy⟩)
    exact ⟨n, hn, fun i hi ↦ ht i (ZFSet.mem_inter.mp hi).1⟩
  exact ⟨A ∩ B, θ, N, w, hp, hu, he, h, H, hpow, hQ, hle, hcode θ N H hTN, hd,
    happ.mono (fun _ h ↦ (ZFSet.mem_inter.mp h).2), hpN, hwM, hf, hz, hi, hc⟩

end TopologyByExample.Forcing.PPointLimit
