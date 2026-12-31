/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Decisions

/-!
# Labels chosen by diamond

At each height read the guessed bits using the pairing function. Use the resulting
graph when it is an injection, and an arbitrary injection otherwise. For any
fixed list of parameters there is a correct row, at which the graph comes from
a directed family in the auxiliary order. This supplies reflection in a countable
elementary submodel containing those parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

open PPointLimit LadderDiamond

namespace Sparse

variable {V : Set ZFSet.{u}} [TransitiveModel V] {d b D T : ZFSet.{u}}

local notation "κ₁" => aleph1In V

private def Match (b D δ t : ZFSet.{u}) : Prop :=
  ∀ i ∈ δ, ∀ n ∈ ZFSet.omega, ZFSet.pair i n ∈ t ↔ apply b (ZFSet.pair i n) ∈ apply D δ

private theorem choose_labels (hb : b ∈ V) (hD : D ∈ V) :
    ∃ T ∈ V, Labels κ₁ T ∧ ∀ δ ∈ κ₁,
      (∃ t ∈ V, IsInjection δ ZFSet.omega t ∧ Match b D δ t) → Match b D δ (apply T δ) := by
  have hk : κ₁ ∈ V := aleph1In_mem
  have hw : ZFSet.omega ∈ V := omega_mem
  have hp := prod_mem hk hw
  let C := fun δ t ↦ IsInjection δ ZFSet.omega t ∧
    ((∃ u ∈ V, IsInjection δ ZFSet.omega u ∧ Match b D δ u) → Match b D δ t)
  have hc : Definable2 V C := by unfold C IsInjection Match; zfdef
  obtain ⟨T, hT, hf, h⟩ := exists_selector_of_definable hk (powersetIn_mem hp) hc
    fun δ hδ ↦ by
      have sub (u : ZFSet.{u}) (hu : u ∈ V) (hi : IsInjection δ ZFSet.omega u) :
          u ∈ powersetIn V (ZFSet.prod κ₁ ZFSet.omega) := by
        refine (mem_powersetIn hp).mpr ⟨hu, fun z hz ↦ ?_⟩
        obtain ⟨i, hi, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hi.1.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.mem_trans hi hδ, hn⟩
      by_cases he : ∃ u ∈ V, IsInjection δ ZFSet.omega u ∧ Match b D δ u
      · obtain ⟨u, hu, hi, hm⟩ := he
        exact ⟨u, sub u hu hi, hi, fun _ ↦ hm⟩
      obtain ⟨u, hu, hi⟩ := isCountableIn_of_mem_aleph1In hδ
      exact ⟨u, sub u hu hi, hi, fun h ↦ (he h).elim⟩
  exact ⟨T, hT, ⟨isFunction_of_isFunc hf, dom_eq_of_isFunc hf, fun _ hδ ↦ (h _ hδ).1⟩,
    fun _ hδ ↦ (h _ hδ).2⟩

private def bits (V : Set ZFSet.{u}) [TransitiveModel V] (b : ZFSet.{u}) :=
  ZFSet.pairSep (fun p β ↦ ∃ i ∈ aleph1In V, ∃ n ∈ ZFSet.omega,
    ZFSet.pair i n ∈ p ∧ apply b (ZFSet.pair i n) = β) (conds V) (aleph1In V)

private theorem bits_mem (hb : b ∈ V) : bits V b ∈ V := by
  have hw : ZFSet.omega ∈ V := omega_mem
  have hk : κ₁ ∈ V := aleph1In_mem
  exact pairSep_mem (by zfdef) conds_mem hk

private theorem read {θ K U : ZFSet.{u}} (hd : DiamondTable V d b) (hb : b ∈ K)
    (hD : D ∈ V) (h : Family V θ K U) (hl : Labels κ₁ T)
    (hchoice : ∀ δ ∈ κ₁, (∃ t ∈ V, IsInjection δ ZFSet.omega t ∧ Match b D δ t) →
      Match b D δ (apply T δ))
    (hbit : ∀ β ∈ Model.height V K, β ∈ apply D (Model.height V K) ↔
      ∃ p ∈ U, ZFSet.pair p β ∈ bits V b) :
    Reads (Model.height V K) U (apply T (Model.height V K)) := by
  let δ := Model.height V K
  have hδ : δ ∈ κ₁ := h.model.height_mem
  have hδv := trans aleph1In_mem hδ
  have hbV := hd.pairing
  have hw : ZFSet.omega ∈ V := omega_mem
  have he (i : ZFSet.{u}) (hi : i ∈ δ) (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) :
      apply b (ZFSet.pair i n) ∈ apply D δ ↔ ∃ p ∈ U, ZFSet.pair i n ∈ p := by
    obtain ⟨hiK, hi₁⟩ := ZFSet.mem_inter.mp hi
    have hnK := h.model.countable_subset (h.model.omega_mem hb) isCountableIn_omega hn
    have ha : ZFSet.pair i n ∈ ZFSet.prod κ₁ κ₁ :=
      ZFSet.pair_mem_prod.mpr ⟨hi₁, omega_subset_aleph1In hn⟩
    have hβ := apply_mem_codomain hd.inj.1 ha
    have hβK := elemSubmodel_apply_mem h.model.mem h.model.regular h.model.elem.2.2 hb
      (h.model.pair hiK hnK) (isFunction_of_isFunc hd.inj.1) ((dom_eq_of_isFunc hd.inj.1).symm ▸ ha)
    refine (hbit _ (ZFSet.mem_inter.mpr ⟨hβK, hβ⟩)).trans ⟨?_, ?_⟩
    · rintro ⟨p, hp, hpb⟩
      obtain ⟨-, -, j, hj, m, hm, hpm, heq⟩ := pair_mem_pairSep.mp hpb
      have eq := hd.inj.apply_inj
        (ZFSet.pair_mem_prod.mpr ⟨hj, omega_subset_aleph1In hm⟩) ha heq
      exact ⟨p, hp, eq ▸ hpm⟩
    · rintro ⟨p, hp, hpn⟩
      exact ⟨p, hp, pair_mem_pairSep.mpr ⟨(h.mem hp).1, hβ, _, hi₁, _, hn, hpn, rfl⟩⟩
  let t := ZFSet.pairSep (fun i n ↦ apply b (ZFSet.pair i n) ∈ apply D δ) δ ZFSet.omega
  have htv : t ∈ V := pairSep_mem (by zfdef) hδv hw
  have htm : Match b D δ t := fun _ hi _ hn ↦
    pair_mem_pairSep.trans ((and_iff_right hi).trans (and_iff_right hn))
  have htr : Reads δ U t := by
    refine ⟨?_, fun i hi n hn ↦ (htm _ hi _ hn).trans (he _ hi _ hn)⟩
    intro z hz
    obtain ⟨i, hi, n, hn, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩
  have hm := hchoice δ hδ ⟨t, htv, h.injection htr, htm⟩
  exact ⟨(hl.2.2 δ hδ).1.1, fun i hi n hn ↦ (hm _ hi _ hn).trans (he _ hi _ hn)⟩

/-- A single labelling with reflection for arbitrarily specified parameters. -/
theorem exists_labels (hdiam : DiamondIn V) :
    ∃ T ∈ V, Labels κ₁ T ∧ ∀ xs : List ZFSet.{u}, (∀ x ∈ xs, x ∈ V) →
      ∃ θ K, Model V θ K ∧ (∀ x ∈ xs, x ∈ K) ∧
        Reflects K (Model.height V K) (ancestors T (Model.height V K)) := by
  obtain ⟨d, b, hd⟩ := DiamondTable.exists_table hdiam
  obtain ⟨D, hD, -, -, hh⟩ := exists_guesses hd
  obtain ⟨T, hT, hl, hc⟩ := choose_labels hd.pairing hD
  refine ⟨T, hT, hl, fun xs hxs ↦ ?_⟩
  obtain ⟨θ, K, X, e, hm, hk, he, -, hev, -, ha⟩ := exists_correct (order V) hd
    (empty_mem V) (bits_mem hd.pairing) (T :: ran T :: b :: (order V).P :: (order V).le :: xs)
    (by simpa [hT, ran_mem hT, hd.pairing, (order V).P_mem, (order V).le_mem] using hxs)
  simp only [List.forall_mem_cons] at hk
  obtain ⟨ht, hr, hb, hp, ho, hxs'⟩ := hk
  obtain ⟨U, hu, hu', hb'⟩ := hh _ hm.height_mem
    (ha.exists_meets hm hev hp ho (order V).one_mem_P he)
  obtain ⟨W, hw, he', hdec⟩ := ha.decode hm hev he hu hu'
  have h : Family V θ K W := ⟨hm, hp, ho, hw, he'⟩
  have ht' := read hd hb hD h hl hc fun β hβ ↦ (hb' _ hβ).trans (hdec _ hβ)
  exact ⟨θ, K, hm, hxs', h.reflects ht hr hl ht'⟩

end Sparse

end TopologyByExample.Forcing.MarkedTree
