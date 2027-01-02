/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsPrefixes

/-!
# Recovering the Baire property from dense decisions

If every cylinder can be refined to decide membership on points meeting a
fixed countable family of dense open sets, take the union of the cylinders
giving a positive answer. It agrees with the given set where those tests
are met and at least one decision is available.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel


variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I X f A D O B x : ZFSet.{u}}

/-- All the dense requirements hold at this point. -/
def Hits (D x : ZFSet.{u}) : Prop :=
  ∀ j ∈ ZFSet.omega, x ∈ apply D j

/-- An internal sequence of dense open sets. -/
structure Requirements (V : Set ZFSet.{u}) [TransitiveModel V] (X D : ZFSet.{u}) : Prop where
  tests : D ∈ funsIn V ZFSet.omega (powersetIn V X)
  dense : ∀ j ∈ ZFSet.omega, BranchOpen X (apply D j) ∧ BranchDense X (apply D j)

/-- The union of all cylinders on which B holds wherever the requirements are met. -/
private def chooseOpen (I X D : ZFSet.{u}) (B : ZFSet.{u} → Prop) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ s ∈ finSeqs I, s ⊆ x ∧
    ∀ y ∈ X, s ⊆ y → Hits D y → B y) X

private theorem chooseOpen_mem (hI : I ∈ V) (hx : X ∈ V) (hd : D ∈ V)
    {B : ZFSet.{u} → Prop} (hb : Definable1 V B) : chooseOpen I X D B ∈ V := by
  have hs := finSeqs_mem_of_mem hI
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  exact sep_mem_of_definable (by unfold Hits; zfdef [hb]) hx

private theorem chooseOpen_open (hI : I ∈ V) (D : ZFSet.{u}) (B : ZFSet.{u} → Prop) :
    BranchOpen (branches V I) (chooseOpen I (branches V I) D B) := by
  intro x hx ho
  obtain ⟨-, s, hs, hsx, hdec⟩ := ZFSet.mem_sep.mp ho
  have hxf := ((mem_branches hI).mp hx).2
  obtain ⟨n, hn, rfl⟩ := prefix_of_subset hxf hs hsx
  exact ⟨n, hn, fun _ hy h ↦ ZFSet.mem_sep.mpr ⟨hy, _, hs,
    (prefix_same hxf ((mem_branches hI).mp hy).2 hn).mp h, hdec⟩⟩

private theorem chooseOpen_spec {B : ZFSet.{u} → Prop}
    (h : x ∈ chooseOpen I X D B) (hh : Hits D x) : B x := by
  obtain ⟨hx, s, -, hs, hd⟩ := ZFSet.mem_sep.mp h
  exact hd _ hx hs hh

private theorem intersect_dense (hd : Requirements V X D) (hx : X ∈ V)
    (hov : O ∈ V) (ho : BranchOpen X O) (ho' : BranchDense X O) :
    ∃ E, Requirements V X E ∧ ∀ x, Hits E x → Hits D x ∧ x ∈ O := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hp := powersetIn_mem hx
  obtain ⟨hdv, hdf⟩ := (mem_funsIn hw hp).mp hd.tests
  let R (i Y : ZFSet.{u}) := Y = apply D i ∩ O
  have hr : Definable2 V R := by unfold R; zfdef
  obtain ⟨E, he, hef, heq⟩ := exists_selector_of_definable hw hp hr
    (fun i hi ↦ by
      have h := (mem_powersetIn hx).mp (apply_mem_codomain hdf hi)
      exact ⟨_, (mem_powersetIn hx).mpr
        ⟨inter_mem h.1 hov, fun _ h' ↦ h.2 (ZFSet.mem_inter.mp h').1⟩, rfl⟩)
  have hm (i) (hi : i ∈ ZFSet.omega) (x) : x ∈ apply E i ↔ x ∈ apply D i ∧ x ∈ O := by
    rw [show apply E i = _ from heq i hi, ZFSet.mem_inter]
  refine ⟨E, ⟨(mem_funsIn hw hp).mpr ⟨he, hef⟩, fun j hj ↦ ?_⟩,
    fun _ hh ↦ ⟨fun i hi ↦ ((hm i hi _).mp (hh i hi)).1,
      ((hm _ ZFSet.omega_zero _).mp (hh _ ZFSet.omega_zero)).2⟩⟩
  obtain ⟨hop, hde⟩ := hd.dense j hj
  constructor
  · intro x hx hxe
    obtain ⟨hxd, hxo⟩ := (hm j hj x).mp hxe
    obtain ⟨n, hn, hs⟩ := hop x hx hxd
    obtain ⟨m, hm', ht⟩ := ho x hx hxo
    obtain ⟨l, hl, hnl, hml⟩ := common_bound hn hm'
    exact ⟨l, hl, fun y hy hyx ↦ (hm j hj y).mpr
      ⟨hs y hy (hyx.mono hnl), ht y hy (hyx.mono hml)⟩⟩
  intro x hx n hn
  obtain ⟨y, hy, hxy, hyo⟩ := ho' x hx n hn
  obtain ⟨m, hm', hs⟩ := ho y hy hyo
  obtain ⟨l, hl, hnl, hml⟩ := common_bound hn hm'
  obtain ⟨z, hz, hyz, hzd⟩ := hde y hy l hl
  exact ⟨z, hz, hxy.trans (hyz.mono hnl), (hm j hj z).mpr ⟨hzd, hs z hz (hyz.mono hml)⟩⟩

/-- A single sequence of requirements on whose intersection the decisions
are correct suffices for the Baire property. -/
theorem baire_of_dense_decisions (hI : I ∈ V) (hf : f ∈ V) (ha : A ∈ V)
    (hd : Requirements V (branches V I) D)
    (hdec : ∀ s ∈ finSeqs I, ∃ t ∈ finSeqs I, s ⊆ t ∧ ∃ side : Prop,
      ∀ y ∈ branches V I, t ⊆ y → Hits D y → (apply f y ∈ A ↔ side)) :
    BaireIn V (branches V I) f A := by
  let X := branches V I
  have hx := branches_mem hI
  have hdv := ((mem_funsIn omega_mem (powersetIn_mem hx)).mp hd.tests).1
  let U := chooseOpen I X D (fun y ↦ apply f y ∈ A)
  let W := chooseOpen I X D (fun y ↦ apply f y ∉ A)
  have hu : U ∈ V := chooseOpen_mem hI hx hdv (by zfdef)
  have hw : W ∈ V := chooseOpen_mem hI hx hdv (by zfdef)
  have ho : BranchOpen X (U ∪ W) := by
    intro x hx h
    rcases ZFSet.mem_union.mp h with h | h
    · obtain ⟨n, hn, ht⟩ := chooseOpen_open hI _ _ x hx h
      exact ⟨n, hn, fun _ hy hyx ↦ ZFSet.mem_union.mpr (.inl (ht _ hy hyx))⟩
    obtain ⟨n, hn, ht⟩ := chooseOpen_open hI _ _ x hx h
    exact ⟨n, hn, fun _ hy hyx ↦ ZFSet.mem_union.mpr (.inr (ht _ hy hyx))⟩
  have hde : BranchDense X (U ∪ W) := by
    intro x hx n hn
    have hxf := ((mem_branches hI).mp hx).2
    obtain ⟨t, ht, hst, side, hs⟩ := hdec _ (prefix_mem hxf hn)
    obtain ⟨z, hz, htz⟩ := extend_prefix hI hx ht
    refine ⟨z, hz, (prefix_same hxf ((mem_branches hI).mp hz).2 hn).mpr (hst.trans htz),
      ZFSet.mem_union.mpr ?_⟩
    by_cases h : side
    · exact .inl (ZFSet.mem_sep.mpr ⟨hz, t, ht, htz, fun y hy hty hh ↦
        (hs y hy hty hh).mpr h⟩)
    exact .inr (ZFSet.mem_sep.mpr ⟨hz, t, ht, htz, fun y hy hty hh he ↦
      h ((hs y hy hty hh).mp he)⟩)
  obtain ⟨E, he, hall⟩ := intersect_dense hd hx (union_mem hu hw) ho hde
  refine ⟨U, (mem_powersetIn hx).mpr ⟨hu, ZFSet.sep_subset⟩, E, he.tests,
    chooseOpen_open hI _ _, he.dense, fun y _ hy ↦ ?_⟩
  obtain ⟨hh, h⟩ := hall y hy
  exact ⟨fun hya ↦ (ZFSet.mem_union.mp h).resolve_right
    (fun hyw ↦ chooseOpen_spec hyw hh hya), fun hyu ↦
      chooseOpen_spec (B := fun t ↦ apply f t ∈ A) hyu hh⟩

end TopologyByExample.Forcing.UniversalBaire
