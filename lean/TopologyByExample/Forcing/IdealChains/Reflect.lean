/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.IdealChains.Setting

/-!
# Reflecting a table to the larger ground submodel

All its entries are pairs of members of the smaller ground submodel, with empty
second component. Thus a table is old. In the larger submodel of the extension,
reflect a witness from the ground set bounding all tables, then use genericity
to see that it belongs to the larger ground submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees.IdealChains

open TransitiveModel PPointLimit TreePoset


open NoNewReals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G G' : Set ZFSet.{u}}
  {θ θ' K N C g E F Y T σ : ZFSet.{u}}

namespace Setup

variable (h : Setup P C θ θ' K N g) (s : Suits P K N g G)
include h s

omit h in
theorem countable (A) (ha : IsCountableIn M.carrier A) :
    IsCountableIn (M.extend P s.generic).carrier A := by
  obtain ⟨f, hf, hf'⟩ := ha
  exact ⟨f, subset_genericExtension P s.generic.one_mem hf, hf'⟩

private theorem table_mem (hT : T ∈ (M.extend P s.generic).carrier)
    (ht : T ⊆ ZFSet.prod (ZFSet.prod (names P K) (names P K)) {∅}) :
    T ∈ tableSpace M.carrier K := by
  have hK := h.small.model
  have hN := h.large.model
  have hX := prod_mem hK.elem.1 binPairs_mem
  refine (mem_powersetIn (prod_mem hK.elem.1 (finSubsetsIn_mem hX))).mpr ?_
  have hsub : T ⊆ ZFSet.prod K (finSubsetsIn M.carrier (ZFSet.prod K (binPairs M.carrier))) := by
    intro t h
    obtain ⟨p, hp, z, hz, rfl⟩ := ZFSet.mem_prod.mp (ht h)
    obtain ⟨σ, hσ, τ, hτ, rfl⟩ := ZFSet.mem_prod.mp hp
    rw [ZFSet.mem_singleton.mp hz]
    exact ZFSet.pair_mem_prod.mpr ⟨hK.pair (mem_names.mp hσ).1 (mem_names.mp hτ).1,
      (mem_finSubsetsIn_iff hX).mpr ⟨ZFSet.empty_subset _, by simp⟩⟩
  have hsub' : T ⊆ N := by
    intro t htm
    obtain ⟨p, hp, z, hz, rfl⟩ := ZFSet.mem_prod.mp (ht htm)
    have hpK := (ZFSet.pair_mem_prod.mp (hsub htm)).1
    rw [ZFSet.mem_singleton.mp hz]
    exact hN.pair (hN.countable_subset h.mem hK.elem.2.1 hpK)
      (elemSubmodel_empty_mem hN.mem hN.regular hN.omega hN.elem.2.2 ⟨_, h.mem⟩)
  exact ⟨h.noNew G s.generic N hN.elem.1 T hT hsub'
    (isCountableIn_of_subset hT (subset_genericExtension P s.generic.one_mem hN.elem.1)
      hsub' (countable s N hN.elem.2.1)), hsub⟩

/-- Each promise of the smaller extended submodel has a serving table in `N`. -/
theorem reflected (hE : E ∈ genericSubmodel P N G)
    (hv : View (names P K) E (genericSubmodel P K G) (val G))
    (hFY : ZFSet.pair F Y ∈ genericSubmodel P K G)
    (hp : ZFSet.pair F Y ∈ promises (M.extend P s.generic).carrier) :
    ∃ T ∈ N, Serves (M.extend P s.generic).carrier (genericSubmodel P K G)
      F Y (names P K) E T := by
  let V := (M.extend P s.generic).carrier
  have hm := h.largeModel s
  have hP := h.largeOrder s
  have hU := h.submodel s
  have hA := h.names_large s
  have h₁ := hm.aleph1 hP
  have hC := model_ctbl_mem hm hP
  have hJ := model_finSubsets_mem hm (model_goods_mem hm hP)
  have hD := model_finSubsets_mem hm (Model.prod_mem hm (model_goods_mem hm hP) h₁)
  have hD' : finSubsetsIn V (points V) ∈ genericSubmodel P N G := hD
  have hF := hm.unpair (hm.countable_subset hU (h.smallModel s).elem.2.1 hFY)
  obtain ⟨T, hT, ht, hr⟩ := exists_table (covered_of_model (h.smallModel s) (h.smallOrder s))
    (hm.trans hA) (hm.trans hE) hv hp
  obtain ⟨t, htN, ht', htR⟩ := hm.witness (h.large.sub s.generic h.tables)
    (P := Serves V (genericSubmodel P K G) F Y (names P K) E)
    (pureDelta0_table 1 2 3 4 5 6 7 8 9 10 0)
    [aleph1In V, ctbl V (points V), finSubsetsIn V (points V), finSubsetsIn V (goods V),
      idealConds V, genericSubmodel P K G, F, Y, names P K, E] (by
        simp [V, h₁, hC, hJ, hP, hU, hF.1, hF.2, hA, hE, show finSubsetsIn
          (M.extend P s.generic).carrier (points (M.extend P s.generic).carrier) ∈
            genericSubmodel P N G from hD']) (fun _ _ ↦ Iff.rfl)
      ⟨T, h.table_mem s hT ht, hr⟩
  exact ⟨t, h.large.ground s.generic s.second htN h.tables ht', htR⟩

end Setup

end TopologyByExample.Forcing.RandomTrees.IdealChains
