/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Masters
import TopologyByExample.Forcing.Boolean.Elementary.Height
import TopologyByExample.Forcing.LadderRows.OffIteration

/-!
# Reading the bits decided by a directed family

Record the conditions forcing membership of each countable ordinal in a fixed name.
A directed family meeting all dense sets of an elementary submodel decides membership
below its height. A lower bound is generic for the submodel, so it forces that the
height belongs to each club named there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderDiamond

open TransitiveModel PPointLimit NoNewReals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {θ K p q A σ τ : ZFSet.{u}}
  {H : Set ZFSet.{u}}

/-- A table in the ground model whose trace on the family reads the whole initial segment. -/
theorem exists_reading (P : ForcingPoset M.carrier) (hσ : σ ∈ M.carrier)
    (hn : IsName P.P σ) :
    ∃ F ∈ M.carrier, ∀ θ K, Model M.carrier θ K → P.P ∈ K → P.le ∈ K → F ∈ K →
      ∀ A, DirectedMeeting P K A → ∀ p ∈ A, ∀ H, IsGeneric P H → (∀ x ∈ A, x ∈ H) →
        ∀ β ∈ Model.height M.carrier K, β ∈ val H σ ↔ ∃ x ∈ A, ZFSet.pair x β ∈ F := by
  let F := ZFSet.pairSep (fun x β ↦ ForcesMem P x (check P.one β) σ)
    P.P (aleph1In M.carrier)
  refine ⟨F, pairSep_mem (definable2_forcesCheckMem P hσ) P.P_mem aleph1In_mem,
    fun θ K hK hP hL hF A ha p hp H hH hsub β hβ ↦ ?_⟩
  obtain ⟨hβK, hβo⟩ := ZFSet.mem_inter.mp hβ
  have ht := truth_mem hH (check_mem P.one_mem (trans aleph1In_mem hβo)) hσ
    (isName_check P.one_mem_P β) hn
  rw [val_check hH.one_mem] at ht
  refine ht.trans ⟨?_, fun ⟨x, hx, h⟩ ↦ ⟨x, hsub _ hx, (pair_mem_pairSep.mp h).2.2⟩⟩
  rintro ⟨x, hx, hf⟩
  let D := ZFSet.sep (fun y ↦ ZFSet.pair y β ∈ F ∨
    ∀ z ∈ P.P, ZFSet.pair z y ∈ P.le → ZFSet.pair z β ∉ F) P.P
  have hd : D ∈ K := hK.sep hP ((PureDelta0.pair_mem 0 1 2).or
    (.ball 3 ((PureDelta0.pair_mem 0 1 5).imp (PureDelta0.pair_mem 0 2 3).not)))
    [β, F, P.P, P.le] (by simp [hβK, hF, hP, hL]) (fun _ _ ↦ Iff.rfl)
  have hdd : P.IsDense D := by
    intro y hy
    by_cases h : ∃ z, P.Le z y ∧ ZFSet.pair z β ∈ F
    · obtain ⟨z, hz, hzf⟩ := h
      exact ⟨z, ZFSet.mem_sep.mpr ⟨hz.mem_left, .inl hzf⟩, hz⟩
    · exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, .inr fun z _ hzy hzf ↦ h ⟨z, hzy, hzf⟩⟩, .refl hy⟩
  obtain ⟨y, hy, hyD, -⟩ := ha.meets D hd ZFSet.sep_subset hdd p hp
  refine ⟨y, hy, (ZFSet.mem_sep.mp hyD).2.resolve_right fun h ↦ ?_⟩
  obtain ⟨z, hz, hzx, hzy⟩ := hH.directed hx (hsub _ hy)
  exact h z (hH.subset hz) hzy (pair_mem_pairSep.mpr ⟨hH.subset hz, hβo, hf.mono hzx⟩)

/-- A generic containing a lower bound puts the model's height in the named club. -/
theorem height_mem (hK : Model M.carrier θ K) (hP : P.P ∈ K) (hl : P.le ∈ K) (ho : P.one ∈ K)
    (hw : powersetIn M.carrier P.P ∈ K) (ht : τ ∈ K) (htn : IsName P.P τ)
    (ha : DirectedMeeting P K A) (hp : p ∈ A) (hq : ∀ x ∈ A, P.Le q x)
    (hH : IsGeneric P H) (hqH : q ∈ H)
    (h1 : aleph1In (M.extend _ hH).carrier = aleph1In M.carrier)
    (hc : IsClubInAt (aleph1In M.carrier) (val H τ)) :
    Model.height M.carrier K ∈ val H τ := by
  have hqK : IsNGenericIn M.carrier P K q := by
    refine ⟨(hq _ hp).mem_left, fun D hd hs hdd y hy ↦ ?_⟩
    obtain ⟨z, hz, hzD, -⟩ := ha.meets D hd hs hdd p hp
    exact ⟨z, ZFSet.mem_inter.mpr ⟨hzD, (ZFSet.mem_inter.mp (ha.sub hz)).2⟩,
      .of_le (hy.trans (hq _ hz))⟩
  have hm := model_extend hH h1 hK hP hl (hK.hered hw) hqK hqH
  have hcK : val H τ ∈ genericSubmodel P K H :=
    (mem_genericSubmodel_iff P hH.one_mem).mpr ⟨τ, ht, htn, rfl⟩
  have hmodel : Elementary.CountableElemModel (M.extend _ hH).carrier θ (genericSubmodel P K H) :=
    ⟨⟨⟨hm.mem, hm.regular, hm.large⟩, hm.elem.1, hm.elem.2.2, _, hcK⟩, hm.elem.2.1⟩
  rw [← ProperIteration.height_genericSubmodel hK (hK.hered hw) hP hl ho hqK hH hqH h1]
  rw [← h1] at hc
  exact hmodel.height_mem_club hcK hc

end TopologyByExample.Forcing.LadderDiamond
