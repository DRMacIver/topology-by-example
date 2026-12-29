/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTower.Changes
import TopologyByExample.Forcing.OrbitTower.Tables

/-!
# Recoding the labels for a mixed tower

We leave the code for each free stage and the zero label unchanged.
At a tower stage we decode a positive label into the old label, a height
and a change of branch. We retain the old stem and use the adjusted
promises. Both tables are constructed in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTower

open TransitiveModel Tower MixedTower

/-- The new tables have the same stages and the same universe of promise sets. -/
structure Recoding (V : Set ZFSet.{u}) [TransitiveModel V] (D : MixedTower.Code.{u})
    (A C e : ZFSet.{u}) (D' : MixedTower.Code.{u}) : Prop where
  stages : D'.T = D.T
  sets : D'.X = D.X
  stems : D'.S ∈ V
  promises : D'.E ∈ V
  sub : ∀ β i z, ZFSet.pair β (ZFSet.pair i z) ∈ D'.E → z ∈ ZFSet.sUnion D'.X
  keep : ∀ β ∈ aleph2In V, ∀ i ∈ aleph1In V, β ∉ D.T ∨ i = ∅ →
    D'.st β i = D.st β i ∧ D'.pr β i = D.pr β i
  label : ∀ β ∈ D.T, ∀ a ∈ aleph1In V, ∀ ξ ∈ aleph1In V, ∀ d ∈ finSubsetsIn V (aleph1In V),
    D'.st β (apply e (ZFSet.pair a (ZFSet.pair ξ d))) = D.st β a ∧
    D'.pr β (apply e (ZFSet.pair a (ZFSet.pair ξ d))) = adjusted A C β ξ d (D.pr β a)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : MixedTower.Code.{u}}
  {A C e r T β a ξ d i : ZFSet.{u}} {u : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}

/-- A test of the old entry at an unchanged label, or of the entry at a decoded label. -/
private def Entry (V : Set ZFSet.{u}) [TransitiveModel V] (T e β i : ZFSet.{u}) (old : Prop)
    (new : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ((β ∉ T ∨ i = ∅) ∧ old) ∨ (β ∈ T ∧ ∃ a ∈ aleph1In V, ∃ ξ ∈ aleph1In V,
    ∃ d ∈ finSubsetsIn V (aleph1In V), apply e (ZFSet.pair a (ZFSet.pair ξ d)) = i ∧ new a ξ d)

private theorem Numbers.entry_keep (hn : Numbers V e r) (h : β ∉ T ∨ i = ∅)
    {old : Prop} {new : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} :
    Entry V T e β i old new ↔ old := by
  refine ⟨?_, fun ho ↦ .inl ⟨h, ho⟩⟩
  rintro (⟨-, ho⟩ | ⟨hb, a, ha, ξ, hξ, d, hd, he, -⟩)
  · exact ho
  exact ((hn.enc a ha ξ hξ d hd).2.1 (he.trans (h.resolve_left (not_not.mpr hb)))).elim

private theorem Numbers.entry_label (hn : Numbers V e r) (hb : β ∈ T) (ha : a ∈ aleph1In V)
    (hξ : ξ ∈ aleph1In V) (hd : d ∈ finSubsetsIn V (aleph1In V)) {old : Prop}
    {new : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} :
    Entry V T e β (apply e (ZFSet.pair a (ZFSet.pair ξ d))) old new ↔ new a ξ d := by
  refine ⟨?_, fun h ↦ .inr ⟨hb, a, ha, ξ, hξ, d, hd, rfl, h⟩⟩
  rintro (⟨h, -⟩ | ⟨-, a', ha', ξ', hξ', d', hd', he, h⟩)
  · exact ((hn.enc a ha ξ hξ d hd).2.1 (h.resolve_left (not_not.mpr hb))).elim
  have hu := congrArg (apply r) he
  rw [(hn.enc a' ha' ξ' hξ' d' hd').2.2, (hn.enc a ha ξ hξ d hd).2.2] at hu
  obtain ⟨rfl, hp⟩ := ZFSet.pair_inj.mp hu
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  exact h

theorem exists_recoding (ok : D.Ok V) (hx : D.X = finSubsetsIn V (promises V D.T))
    (hn : Numbers V e r) (hs : Shifts V A C u) : ∃ D', Recoding V D A C e D' := by
  let Stem (β i z : ZFSet.{u}) := Entry V D.T e β i (ZFSet.pair β (ZFSet.pair i z) ∈ D.S)
    fun a _ _ ↦ ZFSet.pair β (ZFSet.pair a z) ∈ D.S
  let Prom (β i z : ZFSet.{u}) := Entry V D.T e β i (ZFSet.pair β (ZFSet.pair i z) ∈ D.E)
    fun a ξ d ↦ z ∈ adjusted A C β ξ d (D.pr β a)
  have hT := ok.T_mem
  have hW := aleph1In_mem (M := V)
  have hΓ := finSubsetsIn_mem hW
  have he := hn.mem
  have hU := sUnion_mem ok.X_mem
  have ds : Definable3 V Stem := by
    have hv := ok.S_mem
    unfold Stem Entry
    zfdef
  have dp : Definable3 V Prom := by
    have hv := ok.E_mem
    have ha := hs.mem
    have dc := definable_clear hs.mem hs.sets
    have dt := definable_translate V
    unfold Prom Entry adjusted Tower.Code.pr
    simp only [ZFSet.mem_sep]
    zfdef [dc, dt]
  obtain ⟨S, hS, hsm⟩ := exists_table (prod_mem omega_mem omega_mem) ds
  obtain ⟨E, hE, hem⟩ := exists_table hU dp
  let D' : MixedTower.Code.{u} := ⟨⟨S, E, D.X⟩, D.T⟩
  have hst {β i : ZFSet.{u}} (hb : β ∈ aleph2In V) (hi : i ∈ aleph1In V) (j k : ℕ) :
      D'.st β i j k ↔ Stem β i (ZFSet.pair (zfNat j) (zfNat k)) :=
    (hsm _ _ _).trans ((and_iff_right hb).trans ((and_iff_right hi).trans
      (and_iff_right (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, zfNat_mem_omega k⟩))))
  have hpr {β i : ZFSet.{u}} (hb : β ∈ aleph2In V) (hi : i ∈ aleph1In V) (z : ZFSet.{u}) :
      z ∈ D'.pr β i ↔ z ∈ ZFSet.sUnion D.X ∧ Prom β i z :=
    ZFSet.mem_sep.trans (and_congr_right fun hz ↦
      (hem _ _ _).trans ((and_iff_right hb).trans ((and_iff_right hi).trans (and_iff_right hz))))
  refine ⟨D', rfl, rfl, hS, hE, fun β i z h ↦ ((hem β i z).mp h).2.2.1,
    fun β hb i hi h ↦ ?_, fun β hb a ha ξ hξ d hd ↦ ?_⟩
  · constructor
    · exact funext fun j ↦ funext fun k ↦ propext ((hst hb hi j k).trans (hn.entry_keep h))
    exact ZFSet.ext fun z ↦ (hpr hb hi z).trans
      ((and_congr_right fun _ ↦ hn.entry_keep h).trans
        (by unfold Tower.Code.pr; rw [ZFSet.mem_sep]))
  have hβ := ok.T_sub hb
  have hi := (hn.enc a ha ξ hξ d hd).1
  constructor
  · exact funext fun j ↦ funext fun k ↦ propext
      ((hst hβ hi j k).trans (hn.entry_label hb ha hξ hd))
  have hm : adjusted A C β ξ d (D.pr β a) ∈ D.X := by
    rw [hx]
    exact hs.adjusted_mem ok.T_mem hd (hx ▸ (ok.prom β hβ a ha).1) β ξ
  refine ZFSet.ext fun z ↦ (hpr hβ hi z).trans
    ((and_congr_right fun _ ↦ hn.entry_label hb ha hξ hd).trans ?_)
  exact ⟨And.right, fun hz ↦ ⟨ZFSet.mem_sUnion.mpr ⟨_, hm, hz⟩, hz⟩⟩

end TopologyByExample.Forcing.OrbitTower
