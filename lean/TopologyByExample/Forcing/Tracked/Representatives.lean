/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Catch
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Definability.Choice

/-!
# Countable representatives for decisions

For each fixed support and starting condition, take a countable dense
subset of the attainable terminal values. Keep one decision for each selected
value. This replaces a bound on support ranks by a countable list of actual
decisions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells SubOstaszewski

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {R k I : ZFSet.{u}}
  {D q p s b a δ ξ η α β U W x : ZFSet.{u}}

variable {f d : ZFSet.{u}}

/-- One of the decisions in `d` witnesses the box. -/
def Witnesses (T : Space.{u}) (S : PointSetting V R k I) (d q U W : ZFSet.{u}) : Prop :=
  ∃ y ∈ T.X, y ∈ U ∧ ∃ s ∈ S.poset.P, S.poset.Le s q ∧ ZFSet.pair s y ∈ d ∧ Adds k s q W

/-- Some decision of the given rank witnesses the box. -/
private def AtRank (T : Space.{u}) (S : PointSetting V R k I)
    (D f q α U W : ZFSet.{u}) : Prop :=
  ∃ y ∈ T.X, y ∈ U ∧ ∃ s ∈ S.poset.P, S.poset.Le s q ∧ ZFSet.pair s y ∈ D ∧
    Adds k s q W ∧ apply f (sup s) = α

private theorem representatives (S : PointSetting V R k I) (hT : T.Good V) (hhs : T.HS V)
    (hD : D ∈ V) (hf : f ∈ V) (hff : IsInjection (supps V) (aleph1In V) f)
    (hq : q ∈ S.poset.P) (hα : α ∈ V) :
    ∃ d ∈ cntSubsetsIn V D, ∀ U ∈ T.B, ∀ W ∈ realsIn V, AtRank T S D f q α U W →
      Witnesses T S d q U W := by
  have hP := S.poset.P_mem
  have hL := definable_le S.poset
  have hqV := trans hP hq
  let Y := ZFSet.sep (fun y ↦ ∃ s ∈ S.poset.P, S.poset.Le s q ∧ ZFSet.pair s y ∈ D ∧
    apply f (sup s) = α) T.X
  have hY : Y ∈ V := sep_mem_of_definable
    (by zfdef [hL, definable_sup]; exact fun _ ↦ sup_mem) hT.x_mem
  obtain ⟨A, hA, hs, hc, hden⟩ := hhs Y hY ZFSet.sep_subset
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hA hD
    (P := fun y z ↦ ∃ s ∈ S.poset.P, S.poset.Le s q ∧ z = ZFSet.pair s y ∧
      apply f (sup s) = α)
    (by zfdef [hL, definable_sup]; exact fun _ ↦ sup_mem) fun y hy ↦ by
      obtain ⟨-, s, hs, hsq, hsy, he⟩ := ZFSet.mem_sep.mp (hs hy)
      exact ⟨_, hsy, s, hs, hsq, rfl, he⟩
  have hr : ran g ⊆ D := by
    intro z hz
    obtain ⟨y, h⟩ := mem_ran.mp hz
    exact (ZFSet.pair_mem_prod.mp (hgf.1 h)).2
  refine ⟨ran g, (mem_cntSubsetsIn hD).mpr
    ⟨ran_mem hg, hr, isCountableIn_ran hA hc hg hgf⟩, ?_⟩
  rintro U hU W - ⟨x, hx, hxU, s, hsp, hsq, hsx, ha, he⟩
  obtain ⟨y, hy, hyU⟩ := hden x (ZFSet.mem_sep.mpr ⟨hx, s, hsp, hsq, hsx, he⟩) U hU hxU
  obtain ⟨t, ht, htq, hty, he'⟩ := hgs y hy
  have same : sup t = sup s := by
    have pair {Z} (hZ : Z ∈ supps V) (he : apply f Z = α) : ZFSet.pair Z α ∈ f :=
      he ▸ pair_apply_mem (isFunction_of_isFunc hff.1) ((dom_eq_of_isFunc hff.1).symm ▸ hZ)
    have hs := (mem_conds hsp).1
    have ht := (mem_conds ht).1
    exact hff.2 _ ht _ hs α (he ▸ apply_mem_codomain hff.1 hs) (pair ht he') (pair hs he)
  refine ⟨y, ZFSet.sep_subset (hs hy), hyU, t, ht, htq, ?_, ?_⟩
  · rw [← hty]
    exact mem_ran.mpr ⟨y, pair_apply_mem (isFunction_of_isFunc hgf)
      ((dom_eq_of_isFunc hgf).symm ▸ hy)⟩
  · unfold Adds
    rw [same]
    exact ha

/-- A condition and a countable table cover all boxes at late pairs. -/
def Lists (T : Space.{u}) (S : PointSetting V R k I) (p q β d : ZFSet.{u}) : Prop :=
  ∀ x ∈ T.X, ∀ ξ ∈ aleph1In V, T.At p β x → At I ξ β →
    ∀ U ∈ T.B, ∀ W ∈ realsIn V, x ∈ U → Inside V R k ξ W → Witnesses T S d q U W

theorem exists_lists (S : Prepared V R k I) (hT : T.Good V) (hC : T.Close V) (hp : p ∈ T.R)
    (hJ : Joint V T R k I) (hD : IsFamily S.setting.poset T.X D)
    (hq : q ∈ S.setting.poset.P) (hl : T.Reaches S.setting.poset p D q) :
    ∃ β ∈ aleph1In V, ∃ d ∈ cntSubsetsIn V D, Lists T S.setting p q β d := by
  obtain ⟨f, hf, hff⟩ := oca_ch_cntSubsets_aleph1_inj S.ch
  obtain ⟨β, hβ, hc⟩ := exists_catch S hT hC hp hJ hD hf hff.1 hq hl
  have hβV := trans aleph1In_mem hβ
  have hD' := hD.mem
  have hP := S.setting.poset.P_mem
  have hL := definable_le S.setting.poset
  have hqV := trans hP hq
  have hX := hT.x_mem
  have hB := hT.b_mem
  have hr := realsIn_mem (V := V)
  have hk := S.setting.filt_mem
  have hd : Definable2 V fun α d ↦ ∀ U ∈ T.B, ∀ W ∈ realsIn V,
      AtRank T S.setting D f q α U W → Witnesses T S.setting d q U W := by
    unfold AtRank Witnesses Adds In
    zfdef [hL, definable_sup] <;> exact fun _ ↦ sup_mem
  obtain ⟨d, hd, hs, hdc, hh⟩ := Space.collect hβV
    (isCountableIn_of_mem_aleph1In hβ) hD' hd fun _ hα ↦
      representatives S.setting hT (Space.hs_of_close hT hC) hD' hf hff hq (trans hβV hα)
  refine ⟨β, hβ, d, (mem_cntSubsetsIn hD').mpr ⟨hd, hs, hdc⟩,
    fun x hx ξ hξ hxa hξa U hU W hW hxU hi ↦ ?_⟩
  obtain ⟨y, hy, hyU, s, hs, hsq, hsy, hnew, hα⟩ :=
    hc x hx ξ hξ hxa hξa U hU W hW hxU hi
  obtain ⟨e, he, h⟩ := hh _ hα
  obtain ⟨y, hy, hyU, s, hs, hsq, hsy, hnew⟩ :=
    h U hU W hW ⟨y, hy, hyU, s, hs, hsq, hsy, hnew, rfl⟩
  exact ⟨y, hy, hyU, s, hs, hsq, he hsy, hnew⟩

end TopologyByExample.Forcing.Tracked
