/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Refine

/-!
# Tasks in the union of a chain

A move handles a dense set or an earlier model and, when the task is
the name of a commitment, keeps that promise throughout subsequent
moves in the smaller neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Chains

open PointProduct.Single (Total union_countable)
open FarRelationRows TransitiveModel TreePoset PPointLimit NoNewReals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I θ T p q u z f x O Y : ZFSet.{u}}

/-- The states of the descent are pairs consisting of a ready condition and a good set. -/
def states (V : Set ZFSet.{u}) [TransitiveModel V] (R k I P L T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p O ↦ Ready P L T p ∧ Good V R k I (Model.height V (ZFSet.sUnion T)) O)
    P (realsIn V)

theorem mem_states {P L : ZFSet.{u}} : ZFSet.pair p O ∈ states V R k I P L T ↔
    p ∈ P ∧ O ∈ realsIn V ∧ Ready P L T p ∧ Good V R k I (Model.height V (ZFSet.sUnion T)) O :=
  pair_mem_pairSep

/-- The relation for a single move. -/
def Action (V : Set ZFSet.{u}) [TransitiveModel V] (k I P L T z a b : ZFSet.{u}) : Prop :=
  Response P L k T z (fst a) (snd a) (fst b) ∧ snd b ⊆ snd a ∧
    ∀ u ∈ P, ∀ f ∈ pro u, z = ZFSet.pair u f → ZFSet.pair (fst a) u ∈ L →
      Kept V k I f (fst b) u (snd b)

variable (S : PointSetting V R k I)

include S

theorem states_mem (hT : T ∈ V) : states V R k I S.poset.P S.poset.le T ∈ V := by
  have hP := S.poset.P_mem
  have hL := S.poset.le_mem
  have hU := sUnion_mem hT
  have hd : Definable2 V fun p O ↦ Ready S.poset.P S.poset.le T p ∧
      Good V R k I (Model.height V (ZFSet.sUnion T)) O := by
    refine .and ?_ ((S.definable_good (inter_mem hU aleph1In_mem)).app (.var 1))
    unfold Ready Total
    zfdef
  exact pairSep_mem hd hP realsIn_mem

theorem definable_action (hT : T ∈ V) :
    Definable3 V (Action V k I S.poset.P S.poset.le T) := by
  have hP := S.poset.P_mem
  have hL := S.poset.le_mem
  have hf {n} : DefTerm V fun ρ : ℕ → ZFSet.{u} ↦ fst (ρ n) :=
    .app1 definable_fst (fun _ ↦ fst_mem) (.var n)
  have hs {n} : DefTerm V fun ρ : ℕ → ZFSet.{u} ↦ snd (ρ n) :=
    .app1 definable_snd (fun _ ↦ snd_mem) (.var n)
  refine .and (definable_response hP hL S.filt_mem hT (.var 0) hf hs hf)
    (.and ?_ (.ball' (.const hP) (.ball' (defTerm_pro (.var 0))
      (.imp ?_ (.imp ?_ (S.definable_kept' (.var 0) hf (.var 1) hs))))))
  · zfdef [definable_snd] <;> exact fun _ ↦ snd_mem
  · zfdef
  · zfdef [definable_fst]
    exact fun _ ↦ fst_mem

omit S in
theorem kept_of_restr (h : Kept V k I (restr k f (sup p) (sup u)) q p Y) :
    Kept V k I f q u Y := by
  refine Often.mono h fun _ _ _ hm ⟨hn, hb⟩ ↦
    ⟨(pair_mem_restr.mp hm).1, fun ξ hξ hu ↦ ?_, hb⟩
  by_cases hp : ξ ∈ sup p
  exacts [(pair_mem_restr.mp hm).2 ξ hp hu, hn ξ hξ hp]

/-- Each state can handle any one task. -/
theorem exists_action (hT : IsChain V θ T) (hF : NoFree V R) (hC : Close V R k I)
    (ha : Advances S T) (h0 : ∅ ∈ Model.height V (ZFSet.sUnion T))
    (hz : z ∈ ZFSet.sUnion T) (hx : x ∈ states V R k I S.poset.P S.poset.le T) :
    ∃ y ∈ states V R k I S.poset.P S.poset.le T, Action V k I S.poset.P S.poset.le T z x y := by
  obtain ⟨p, hp, O, hO, rfl, hr, hg⟩ := ZFSet.mem_pairSep.mp hx
  by_cases h : ∃ u ∈ S.poset.P, ∃ f ∈ pro u, z = ZFSet.pair u f ∧ S.poset.Le p u
  swap
  · obtain ⟨q, hq, hd, hl, hw, -⟩ := ha p hr z hz ∅ h0 O hO hg
    refine ⟨_, mem_states.mpr ⟨hq.1, hO, hq, hg⟩, ?_⟩
    simp only [Action, fst_pair, snd_pair]
    exact ⟨⟨hq, hd, hl, hw⟩, fun _ h ↦ h, fun u hu f hf he hl ↦
      (h ⟨u, hu, f, hf, he, hl⟩).elim⟩
  obtain ⟨u, hu, f, hf, rfl, hl⟩ := h
  have he := (S.le_iff.mp hl).2.2.2.2.2 f hf
  obtain ⟨K, hK, hpK⟩ := ZFSet.mem_sUnion.mp hr.2.1
  have hm := hT.model K hK
  obtain ⟨-, hs, hc⟩ := (mem_ctbl S.proms_mem).mp (mem_conds hp).2.2.1
  have hfK := hm.countable_subset (PointSetting.pars_mem_model hm hp hpK).2.2.2.2 hc he
  obtain ⟨β, hβ, hb⟩ := S.exists_bound_model hC hm hp hpK (hs he) hfK
  obtain ⟨y, hy, hi, hyt⟩ := S.exists_point (union_height_mem hT) h0 hO hg
  have hβU : β ∈ Model.height V (ZFSet.sUnion T) := ZFSet.mem_inter.mpr
    ⟨ZFSet.mem_sUnion.mpr ⟨K, hK, (ZFSet.mem_inter.mp hβ).1⟩, (ZFSet.mem_inter.mp hβ).2⟩
  obtain ⟨q, hq, Y, hY, hYO, hYg, hk⟩ := refine_at S hT hF ha hr hz hO hy hi hyt h0
    (hm.trans hfK) (hb _ hy (hyt β hβU))
  refine ⟨_, mem_states.mpr ⟨hq.1.1, hY, hq.1, hYg⟩, ?_⟩
  simp only [Action, fst_pair, snd_pair]
  refine ⟨hq, hYO, fun u' _ f' _ he _ ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact kept_of_restr hk

end TopologyByExample.Forcing.CompactPoints.Chains
