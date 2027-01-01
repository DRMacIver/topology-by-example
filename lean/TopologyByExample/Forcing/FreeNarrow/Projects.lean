/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeNarrow.Avoid
public import TopologyByExample.Forcing.HechlerSplitting.Pairing

/-!
# Synchronising two copies of the narrow forcing

The stems in a pair of conditions must agree. A dense extension of either condition
can be chosen with fresh digits outside the narrow set on the other side. This gives a
matching stem there too.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Narrow

open TransitiveModel Hechler

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {L Y Z O R S e e' K p q s : ZFSet.{u}}

local notation "ω" => ZFSet.omega

/-- The narrow sets of the model. -/
@[expose] noncomputable def promises (V : Set ZFSet.{u}) [TransitiveModel V]
    (L : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (IsNarrow ω natSeqs L) (powersetIn V ω)

/-- The set of promises belongs to the model. -/
theorem promises_mem (hL : L ∈ V) : promises V L ∈ V := by
  have hω := omega_mem (M := V)
  have hF := natSeqs_mem (V := V)
  exact sep_mem_of_definable (by unfold IsNarrow; zfdef) (powersetIn_mem hω)

/-- A promise is any narrow set in the model. -/
theorem mem_promises : Y ∈ promises V L ↔ Y ∈ V ∧ IsNarrow ω natSeqs L Y :=
  ZFSet.mem_sep.trans ⟨fun h ↦ ⟨((mem_powersetIn omega_mem).mp h.1).1, h.2⟩,
    fun h ↦ ⟨(mem_powersetIn omega_mem).mpr ⟨h.1, h.2.1⟩, h.2⟩⟩

/-- The enumeration assigns stem `s` and narrow set `Y` to condition `p`. -/
@[expose] def Code (V : Set ZFSet.{u}) [TransitiveModel V] (L e p s Y : ZFSet.{u}) : Prop :=
  s ∈ natSeqs ∧ Y ∈ promises V L ∧ ZFSet.pair p (ZFSet.pair s Y) ∈ e

/-- Each condition has a code. -/
theorem IsCopy.code (h : IsCopy V ω natSeqs L R O e) (hp : p ∈ O) :
    ∃ t ∈ natSeqs, ∃ Y ∈ promises V L, ZFSet.pair p (ZFSet.pair t Y) ∈ e := by
  obtain ⟨t, ht, Y, hy, hy', hc⟩ := h.total _ hp
  exact ⟨t, ht, Y, mem_promises.mpr ⟨hy, hy'⟩, hc⟩

/-- Conditions in the two models match if they have a common stem. -/
@[expose] def Match (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W]
    (L e e' p q : ZFSet.{u}) : Prop :=
  ∃ s Y Z, Code V L e p s Y ∧ Code W L e' q s Z

/-- Two copies with agreement on the labels of `K` can be extended together. -/
theorem projects (h : IsCopy V ω natSeqs L R O e) (h' : IsCopy W ω natSeqs L S O e')
    (hL : L ∈ V) (he : e ∈ V) (hr : R ∈ V) (ho : O ∈ V) (pre : IsPre O R)
    (hk : K ⊆ O) (agree : ∀ i ∈ K, ∃ s Y, Code V L e i s Y ∧ Code W L e' i s Y) :
    Pairing.Projects V O R S K (Match V W L e e') where
  meet p hp q hq hm D hd hD := by
    obtain ⟨s, Y, Z, ⟨hs, hy, hc⟩, _, hz, hc'⟩ := hm
    obtain ⟨hy, hy'⟩ := mem_promises.mp hy
    obtain ⟨hz, hz'⟩ := mem_promises.mp hz
    let Q := ZFSet.sep (fun t ↦ ∃ r ∈ D, ZFSet.pair r p ∈ R ∧
      ∃ A ∈ promises V L, ZFSet.pair r (ZFSet.pair t A) ∈ e) natSeqs
    have hpv := trans ho hp
    have hP := promises_mem hL
    have hQ : Q ∈ V := sep_mem_of_definable (by zfdef) natSeqs_mem
    obtain ⟨t, ht, hle⟩ := avoid_external hL hs hQ ZFSet.sep_subset (fun X hx hx' ↦ by
      have hu := union_mem hy hx
      have hu' := hy'.union hx'
      obtain ⟨i, hi, hi'⟩ := h.surj _ hs _ hu hu'
      obtain ⟨r, hd, hr⟩ := hD _ hi
      have hr' := pre.left hr
      obtain ⟨t, ht, A, ha, ha', hrt⟩ := h.total _ hr'
      have hext := (h.le_iff _ hr' _ hi _ ht _ hs _ ha _ hu ha' hu' hrt hi').mp hr
      have hip := (h.le_iff _ hi _ hp _ hs _ hs _ hu _ hy hu' hy' hi' hc).mpr
        ⟨subset_rfl, fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ _ _ _ h ↦ h⟩
      exact ⟨_, ZFSet.mem_sep.mpr ⟨ht, r, hd, pre.trans _ _ _ hr hip, A,
        mem_promises.mpr ⟨ha, ha'⟩, hrt⟩, hext.1, subset_rfl,
          fun _ h ↦ hext.2.2 _ (ZFSet.mem_union.mpr (.inr h))⟩) hz'
    obtain ⟨ht, r, hrd, hrp, A, ha, hrt⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨j, hj, hj'⟩ := h'.surj _ ht _ hz hz'
    exact ⟨r, hrd, j, hrp, (h'.le_iff _ hj _ hq _ ht _ hs _ hz _ hz hz' hz' hj' hc').mpr hle,
      t, A, Z, ⟨ht, ha, hrt⟩, ht, mem_promises.mpr ⟨hz, hz'⟩, hj'⟩
  test p hp q hq hm i hi hpi := by
    obtain ⟨s, Y, Z, ⟨hs, hy, hc⟩, _, hz, hc'⟩ := hm
    obtain ⟨t, A, ⟨ht, ha, hA⟩, _, hb, hB⟩ := agree _ hi
    obtain ⟨hy, hy'⟩ := mem_promises.mp hy
    obtain ⟨hz, hz'⟩ := mem_promises.mp hz
    obtain ⟨ha, ha'⟩ := mem_promises.mp ha
    obtain ⟨hb, hb'⟩ := mem_promises.mp hb
    have hl := (h.le_iff _ hp _ (hk hi) _ hs _ ht _ hy _ ha hy' ha' hc hA).mp hpi
    obtain ⟨j, -, h⟩ := h'.exists_common hq (hk hi) hs ht hz hb hz' hb' hc' hB hl.1 hl.2.2
    exact ⟨j, h⟩

end TopologyByExample.Forcing.Narrow
