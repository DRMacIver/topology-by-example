/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Sparse
public import TopologyByExample.Forcing.LadderDiamond.Meeting

/-!
# The injection read from a directed family

A directed family meeting the dense sets of the submodel assigns values exactly
to the ordinary rows below its height. Every condition in the family can be
enlarged to include this entire injection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

open PPointLimit NoNewReals PartitionTight

namespace Sparse

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K U p q t i j n : ZFSet.{u}}

local notation "κ₁" => aleph1In V
local notation "ι" => insert κ₁ κ₁
local notation "δ" => Model.height V K

/-- A directed family through the auxiliary order in a countable submodel. -/
structure Family (V : Set ZFSet.{u}) [TransitiveModel V] (θ K U : ZFSet.{u}) : Prop where
  model : Model V θ K
  carrier : conds V ∈ K
  le : (order V).le ∈ K
  directed : DirectedMeeting (order V) K U
  empty : ∅ ∈ U

/-- A candidate for the injection given by the family. -/
def Reads (d U t : ZFSet.{u}) : Prop :=
  t ⊆ ZFSet.prod d ZFSet.omega ∧ ∀ i ∈ d, ∀ n ∈ ZFSet.omega,
    ZFSet.pair i n ∈ t ↔ ∃ p ∈ U, ZFSet.pair i n ∈ p

namespace Family

variable (h : Family V θ K U)
include h

theorem mem (hp : p ∈ U) : p ∈ conds V ∧ p ∈ K :=
  ZFSet.mem_inter.mp (h.directed.sub hp)

theorem joint {x y : ZFSet.{u}} (hx : ∃ p ∈ U, x ∈ p) (hy : ∃ q ∈ U, y ∈ q) :
    ∃ r ∈ conds V, x ∈ r ∧ y ∈ r := by
  obtain ⟨p, hp, hxp⟩ := hx
  obtain ⟨q, hq, hyq⟩ := hy
  obtain ⟨r, hr, hrp, hrq⟩ := h.directed.directed _ hp _ hq
  exact ⟨r, (h.mem hr).1, (le_iff.mp hrp).2.2 hxp, (le_iff.mp hrq).2.2 hyq⟩

theorem inj (hi : i ∈ ι) (hj : j ∈ ι) (hn : n ∈ ZFSet.omega)
    (h₁ : ∃ p ∈ U, ZFSet.pair i n ∈ p) (h₂ : ∃ q ∈ U, ZFSet.pair j n ∈ q) : i = j := by
  obtain ⟨r, hr, ha, hb⟩ := h.joint h₁ h₂
  exact (mem_conds.mp hr).2.2.1 _ hi _ hj _ hn ha hb

theorem below (hi : i ∈ κ₁) (hn : n ∈ ZFSet.omega) (hp : p ∈ U)
    (ha : ZFSet.pair i n ∈ p) : i ∈ δ := by
  obtain ⟨hp', hpk⟩ := h.mem hp
  have he : ∃ x, x ∈ K := ⟨_, hpk⟩
  have hnK := h.model.countable_subset (h.model.omega_mem hpk) isCountableIn_omega hn
  have hs : ZFSet.sep (fun j ↦ ZFSet.pair j n ∈ p) κ₁ ∈ K :=
    sep_mem_model h.model (h.model.aleph1 hpk) (by bdef he)
  obtain ⟨j, hj, hj'⟩ := h.model.pick hs ⟨i, ZFSet.mem_sep.mpr ⟨hi, ha⟩⟩
  obtain ⟨hj₁, hb⟩ := ZFSet.mem_sep.mp hj'
  have e := (mem_conds.mp hp').2.2.1 _ (ZFSet.mem_insert_iff.mpr (.inr hi)) _
    (ZFSet.mem_insert_iff.mpr (.inr hj₁)) _ hn ha hb
  exact ZFSet.mem_inter.mpr ⟨e.symm ▸ hj, hi⟩

theorem assign (hi : i ∈ δ) :
    ∃ n ∈ ZFSet.omega, ∃ p ∈ U, ZFSet.pair i n ∈ p := by
  obtain ⟨hiK, hi⟩ := ZFSet.mem_inter.mp hi
  have he : ∃ x, x ∈ K := ⟨_, hiK⟩
  have hw := h.model.omega_mem hiK
  let D := ZFSet.sep (fun p ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair i n ∈ p) (conds V)
  have hD : D ∈ K := sep_mem_model h.model h.carrier (by bdef he)
  have hd : (order V).IsDense D := by
    intro p hp
    by_cases ha : ∃ n ∈ ZFSet.omega, ZFSet.pair i n ∈ p
    · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, ha⟩, .refl hp⟩
    obtain ⟨n, hn, -, hf⟩ := (mem_conds.mp hp).2.2.2.1 _ ZFSet.omega_zero
    have ht := add hp (ZFSet.mem_insert_iff.mpr (.inr hi))
      (fun _ m hm e ↦ ha ⟨m, hm, e⟩) hn hf
    exact ⟨_, ZFSet.mem_sep.mpr ⟨ht.mem_left, _, hn, ZFSet.mem_insert _ _⟩, ht⟩
  obtain ⟨p, hp, ha, -⟩ := h.directed.meets _ hD ZFSet.sep_subset hd _ h.empty
  obtain ⟨-, n, hn, hnp⟩ := ZFSet.mem_sep.mp ha
  exact ⟨_, hn, _, hp, hnp⟩

theorem reserve (hn : n ∈ ZFSet.omega) :
    ∃ m ∈ ZFSet.omega, n ∈ m ∧ ∃ p ∈ U, ZFSet.pair κ₁ m ∈ p := by
  have hk := h.model.aleph1 h.carrier
  have he : ∃ x, x ∈ K := ⟨_, hk⟩
  have hw := h.model.omega_mem hk
  have hnK := h.model.countable_subset hw isCountableIn_omega hn
  let D := ZFSet.sep (fun p ↦ ∃ m ∈ ZFSet.omega, n ∈ m ∧ ZFSet.pair κ₁ m ∈ p) (conds V)
  have hD : D ∈ K := sep_mem_model h.model h.carrier (by bdef he)
  have hd : (order V).IsDense D := by
    intro p hp
    obtain ⟨m, hm, hnm, hf⟩ := (mem_conds.mp hp).2.2.2.1 _ hn
    have ht := add hp (ZFSet.mem_insert _ _) (fun e ↦ (ZFSet.mem_irrefl _ e).elim) hm hf
    exact ⟨_, ZFSet.mem_sep.mpr ⟨ht.mem_left, _, hm, hnm, ZFSet.mem_insert _ _⟩, ht⟩
  obtain ⟨p, hp, ha, -⟩ := h.directed.meets _ hD ZFSet.sep_subset hd _ h.empty
  obtain ⟨-, m, hm, hnm, hmp⟩ := ZFSet.mem_sep.mp ha
  exact ⟨_, hm, hnm, _, hp, hmp⟩

theorem injection (ht : Reads δ U t) : IsInjection δ ZFSet.omega t := by
  refine ⟨⟨ht.1, fun i hi ↦ ?_⟩, fun i hi j hj n hn ha hb ↦ ?_⟩
  · obtain ⟨n, hn, ha⟩ := h.assign hi
    refine ⟨n, (ht.2 i hi n hn).mpr ha, fun m hm ↦ ?_⟩
    have hm' := (ZFSet.pair_mem_prod.mp (ht.1 hm)).2
    obtain ⟨r, hr, hx, hy⟩ := h.joint ((ht.2 i hi m hm').mp hm) ha
    exact (mem_conds.mp hr).2.1 _ (ZFSet.mem_inter.mp hi).2 _ hm' _ hn hx hy
  · exact h.inj (ZFSet.mem_insert_iff.mpr (.inr (ZFSet.mem_inter.mp hi).2))
      (ZFSet.mem_insert_iff.mpr (.inr (ZFSet.mem_inter.mp hj).2)) hn
      ((ht.2 i hi n hn).mp ha) ((ht.2 j hj n hn).mp hb)

theorem join (ht : Reads δ U t) (hv : t ∈ V) (hp : p ∈ U) :
    (order V).Le (p ∪ t) p := by
  have hk : κ₁ ∉ δ := fun he ↦ ZFSet.mem_irrefl _ (ZFSet.mem_inter.mp he).2
  have hm : ∀ z ∈ p ∪ t, ∃ q ∈ U, z ∈ q := by
    intro z hz
    rcases ZFSet.mem_union.mp hz with ha | ha
    · exact ⟨p, hp, ha⟩
    obtain ⟨a, ha', b, hb, rfl⟩ := ZFSet.mem_prod.mp (ht.1 ha)
    exact (ht.2 a ha' b hb).mp ha
  have hq := (h.mem hp).1
  obtain ⟨⟨hpv, hps⟩, -, -, -, k, hk', hb⟩ := mem_conds.mp hq
  have hr (m : ZFSet.{u}) (hm : m ∈ ZFSet.omega) (hkm : k ∈ m) :
      ZFSet.pair κ₁ m ∉ p ∪ t := by
    intro he
    rcases ZFSet.mem_union.mp he with ha | ha
    · exact hb m hm hkm ha
    · exact hk (ZFSet.pair_mem_prod.mp (ht.1 ha)).1
  refine le_iff.mpr ⟨mem_conds.mpr ⟨⟨union_mem hpv hv, ?_⟩, ?_, ?_, ?_, k, hk', hr⟩, hq,
    fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩
  · intro z hz
    rcases ZFSet.mem_union.mp hz with ha | ha
    · exact hps ha
    obtain ⟨a, ha', b, hb, rfl⟩ := ZFSet.mem_prod.mp (ht.1 ha)
    exact ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.mem_insert_iff.mpr (.inr (ZFSet.mem_inter.mp ha').2), hb⟩
  · intro a ha m hm' n hn he hf
    obtain ⟨r, hr', hx, hy⟩ := h.joint (hm _ he) (hm _ hf)
    exact (mem_conds.mp hr').2.1 _ ha _ hm' _ hn hx hy
  · exact fun a ha b hb m hm' he hf ↦ h.inj ha hb hm' (hm _ he) (hm _ hf)
  · intro n hn
    obtain ⟨a, ha, hx⟩ := omega_max hk' hn
    obtain ⟨m, hm', ham, he⟩ := h.reserve ha
    obtain ⟨hkm, hnm⟩ := hx m hm' ham
    refine ⟨m, hm', hnm, fun i hi e ↦ ?_⟩
    have eq := h.inj hi (ZFSet.mem_insert _ _) hm' (hm _ e) he
    exact hr _ hm' hkm (eq ▸ e)

end Family

end Sparse

end TopologyByExample.Forcing.MarkedTree
