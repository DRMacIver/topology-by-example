/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Answers.Table
public import TopologyByExample.Forcing.PointChains.Ground

/-!
# Responses and tables in the ground model

For a tower of three elementary submodels, the smallest determines
the cells. The middle submodel contains the restrictions used as
responses. The last submodel contains a table describing all the
valid responses on these restrictions. Both the restrictions and
the table belong to the ground model because the forcing adds no
countable subsets of old sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open TransitiveModel TreePoset PPointLimit NoNewReals PointProduct.Single FarRelationRows

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
variable {C θ K N J β R k I A a p : ZFSet.{u}}

theorem lift_height (hK : Base P C θ K) (hG : IsGeneric P G) (hk : GenFor P K G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    Model.height (M.extend P hG).carrier (genericSubmodel P K G) =
      Model.height M.carrier K := by
  ext x
  rw [Model.height, Model.height, ZFSet.mem_inter, ZFSet.mem_inter, h1]
  exact and_congr_left fun h ↦ ⟨fun hx ↦ hK.ground hG hk hx (hK.model.aleph1 hK.P_mem) h,
    hK.sub hG⟩

theorem named {x : ZFSet.{u}} (hG : IsGeneric P G) (hx : x ∈ genericSubmodel P K G) :
    ∃ a ∈ names P K, val G a = x := by
  obtain ⟨a, h, ha, rfl⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp hx
  exact ⟨a, mem_names.mpr ⟨h, ha⟩, rfl⟩

theorem evaluated (hG : IsGeneric P G) (ha : a ∈ names P K) :
    val G a ∈ genericSubmodel P K G :=
  let ⟨h, h'⟩ := mem_names.mp ha
  (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨a, h, h', rfl⟩

theorem Params.ground_answer (hn : NoNew P) (hK : Base P C θ K) (hN : Base P C β N)
    (hKN : K ∈ N) (hG : IsGeneric P G) (hn' : GenFor P N G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (h : Params (M.extend P hG).carrier θ (genericSubmodel P K G) R k I)
    (S : PointSetting (M.extend P hG).carrier R k I) (L : PointList (M.extend P hG).carrier R k)
    (hc : LevelClosed (M.extend P hG).carrier R k I) (hF : NoFree (M.extend P hG).carrier R)
    (hP : Pointed (M.extend P hG).carrier R k I) (hC : Close (M.extend P hG).carrier R k I)
    (hp : p ∈ conds (M.extend P hG).carrier R k I) (hpK : p ∈ genericSubmodel P K G)
    (hAN : A ∈ N) (hAs : A ⊆ Model.height M.carrier K)
    (hA : Usable (M.extend P hG).carrier R k I (genericSubmodel P K G) A)
    (ha : a ∈ names P K)
    (hf : val G a = ∅ ∨ val G a ∈ proms (M.extend P hG).carrier R k I) :
    ∃ B ∈ N, ∃ b ∈ names P K,
      Answer (M.extend P hG).carrier R k I (genericSubmodel P K G) A (val G a) B (val G b) := by
  obtain ⟨B, hBN, t, ht, hr⟩ := h.exists_answer S L hc hF hP hC (lift_model hN hG hn' h1)
    (lifted_mem hN hG hKN) (hN.sub hG hAN) hA hp hpK (evaluated hG ha) hf
  have hAc := isCountableIn_of_subset (hN.model.trans hAN)
    (trans aleph1In_mem hK.model.height_mem) hAs
    (isCountableIn_of_mem_aleph1In hK.model.height_mem)
  obtain ⟨b, hb, rfl⟩ := named hG (h.mem_model ht)
  exact ⟨B, pull_back hn hN hG hn' hAN hAc hBN (fun _ h ↦ hr.1 _ h), b, hb, hr⟩

theorem Params.ground_table (hn : NoNew P) (hK : Base P C θ K) (hN : Base P C β N)
    (hJ : Base P C β J) (hKJ : K ∈ J) (hNJ : N ∈ J) (hG : IsGeneric P G)
    (hj : GenFor P J G) (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (h : Params (M.extend P hG).carrier θ (genericSubmodel P K G) R k I) :
    ∃ T ∈ J, ∀ a ∈ names P K, ∀ A ∈ N, ∀ b ∈ names P K, ∀ B ∈ N,
      entry a A b B ∈ T ↔
        Answer (M.extend P hG).carrier R k I (genericSubmodel P K G) A (val G a) B (val G b) := by
  obtain ⟨E, hE, -, he⟩ := eval_table hJ hKJ hG
  obtain ⟨T, hT, hs, ht⟩ := h.table (lift_model hJ hG hj h1) (lifted_mem hJ hG hKJ)
    (hJ.sub hG hKJ) (hJ.sub hG hNJ) hE
  have hm := hJ.model.prod_mem hKJ hNJ
  have hc := isCountableIn_prod hK.model.elem.1 hN.model.elem.1 hK.model.elem.2.1 hN.model.elem.2.1
  have hv := hJ.model.trans hm
  refine ⟨T, pull_back hn hJ hG hj (hJ.model.prod_mem hm hm) (isCountableIn_prod hv hv hc hc)
    hT hs, fun a ha A hA b hb B hB ↦ ?_⟩
  rw [ht a (mem_names.mp ha).1 A hA b (mem_names.mp hb).1 B hB]
  constructor
  · rintro ⟨f, -, haf, t, -, hbt, hr⟩
    rwa [(he a ha f).mp haf, (he b hb t).mp hbt]
  · exact fun hr ↦ ⟨_, evaluated hG ha, (he a ha _).mpr rfl,
      _, evaluated hG hb, (he b hb _).mpr rfl, hr⟩

end TopologyByExample.Forcing.CompactPoints.Cells
