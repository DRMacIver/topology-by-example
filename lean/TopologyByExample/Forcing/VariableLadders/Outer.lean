/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Successor

/-!
# An outer model for the limit step

Take a second countable model which contains the first and has
height off the ladders. It can supply good extensions whenever
they exist, with bounded fillings on all previously used strips.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit NoNewReals

namespace Run

variable {M : CTM.{u}} {D : Edges.{u}} {B a b c q r t K H θ η β : ZFSet.{u}}
variable (h : Run M D B)

/-- A choice of good extensions which also covers a bounded interval. -/
def Choices (K H : ZFSet.{u}) : Prop :=
  ∀ c ∈ stages M.carrier, c ∈ K → ∀ q ∈ h.order.P, q ∈ H → ∀ t ∈ h.order.P, t ∈ K →
    ∀ β ∈ Model.height M.carrier H, h.Extend K c q t →
      ∃ p ∈ H, D.Legal M.carrier B c p ∧ h.Good K c p ∧ q ⊆ p ∧ t ⊆ p ∧
        ∀ i ∈ strips q, Filled p i β

/-- The ambient model in which the good prefixes are chosen. -/
structure Outer (K η H : ZFSet.{u}) : Prop where
  /-- A countable elementary submodel. -/
  model : Model M.carrier η H
  /-- The height carries no ladder. -/
  outside : Model.height M.carrier H ∉ D.E
  /-- The members of K belong to H. -/
  sub : K ⊆ H
  /-- Choice in H for the prescribed extensions. -/
  choices : h.Choices K H

theorem with_choices (hK : Model M.carrier θ K) :
    WithParameter M.carrier fun H ↦ K ⊆ H → h.Choices K H := by
  let L := stages M.carrier
  let W := aleph1In M.carrier
  let R (x p : ZFSet.{u}) : Prop :=
    ∃ c ∈ L, ∃ q ∈ h.order.P, ∃ t ∈ h.order.P, ∃ β ∈ W,
      x = ZFSet.pair (mark c q t) β ∧ ZFSet.pair c p ∈ h.goodSet K ∧
      q ⊆ p ∧ t ⊆ p ∧ ∀ i ∈ strips q, Filled p i β
  have hL : L ∈ M.carrier := stages_mem
  have hW : W ∈ M.carrier := aleph1In_mem
  have hp := h.order.P_mem
  have hg := h.goodSet_mem hK
  have hr := WithParameter.reflects (prod_mem (prod_mem (prod_mem hL hp) hp) hW) hp
    (A := R) (by unfold R strips Filled; zfdef)
  apply hr.imp
  rintro η H hH hs hsub c hc hcK q hq hqH t ht htK β hβ ⟨p, hp', hg', hqp, htp⟩
  have hi : strips q ⊆ c := by
    intro i hi
    obtain ⟨_, _, hz⟩ := mem_strips.mp hi
    exact (hp'.mark (hqp hz)).1
  obtain ⟨hβH, hβW⟩ := ZFSet.mem_inter.mp hβ
  obtain ⟨v, hv, hpv, hf⟩ := hp'.cover h.valid (strips_mem (trans hp hq))
    (h.legal.mp hq).count_strips hi hβW
  have hx : ZFSet.pair (mark c q t) β ∈
      ZFSet.prod (ZFSet.prod (ZFSet.prod L h.order.P) h.order.P) W :=
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hc, hq⟩, ht⟩, hβW⟩
  have hxH := hH.pair (hH.pair (hH.pair (hsub hcK) hqH) (hsub htK)) hβH
  obtain ⟨u, hu, -, _, _, _, _, _, _, _, _, he, hg'', hm⟩ := hs _ hx hxH
    ⟨v, ((h.at_stage hc).mp hv).1, c, hc, q, hq, t, ht, β, hβW, rfl,
      h.mem_goodSet.mpr ⟨hc, hv, hg'.mono hpv⟩, fun _ h ↦ hpv (hqp h),
      fun _ h ↦ hpv (htp h), hf⟩
  obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl, rfl⟩ := tri_inj.mp he'
  exact ⟨_, hu, (h.mem_goodSet.mp hg'').2.1, (h.mem_goodSet.mp hg'').2.2, hm⟩

theorem outer (hK : Model M.carrier θ K) (hq : q ∈ M.carrier) :
    ∃ η H, h.Outer K η H ∧ q ∈ H := by
  obtain ⟨T, ht, he⟩ := h.outside
  obtain ⟨x, hx, hs⟩ := h.with_choices hK
  obtain ⟨η, H, hm, hδ, hmem⟩ := exists_model_height_list ht [x, q, K]
    (by simp [hx, hq, hK.elem.1])
  simp only [List.forall_mem_cons] at hmem
  have hsub := hm.countable_subset hmem.2.2.1 hK.elem.2.1
  exact ⟨η, H, ⟨hm, he _ hδ, hsub, hs _ _ hm hmem.1 hsub⟩, hmem.2.1⟩

end Run

end TopologyByExample.Forcing.VariableLadders
