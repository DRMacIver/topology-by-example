/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Escape.Decisions
public import TopologyByExample.Forcing.CreatureQSet.Escape.Prune
public import TopologyByExample.Forcing.CreatureQSet.Proper

/-!
# Reading a row table and hitting an external set

The first fusion supplies a continuous reading of all the rows. The
choice of a reading tree takes place inside the submodel. We can then
test reliable decisions there and thin the tree to hit an external set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet.Params

open TransitiveModel PartitionForcing PartitionForcing.Different PPointLimit RowHitting
open TrivialInPowerRows

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {S p Y a C E X c₀ c₁ : ZFSet.{u}}

/-- Continuously read all the rows of a table in one strong step. -/
theorem IsCond.exists_row_step (hS : D.IsCond ZFSet.omega Y S) (hv : D.Valid V)
    (hMV : M ⊆ V) (hY : Y ∈ V) (hSV : S ∈ V) (hE : E ∈ V) (hX : X ∈ V)
    (ht : SetTable (D.poset hMV omega_mem hY) E X)
    (haV : a ∈ V) (ha : a ⊆ aleph1In M) (haf : {z | z ∈ a}.Finite) (n : ℕ) :
    ∃ k, ∀ l ≥ k, ∃ p ∈ V, D.Step ZFSet.omega Y S a n l p ∧
      ReadsRows (D.conds V ZFSet.omega Y) E X p := by
  let C := D.conds V ZFSet.omega Y
  let R := ZFSet.pairSep (fun m r ↦ ∃ i ∈ ZFSet.omega, ZFSet.pair m i ∈ E ∧ ZFSet.pair r i ∈ X)
    ZFSet.omega C
  have hC : C ∈ V := D.conds_mem hMV omega_mem hY
  have hR : R ∈ V := pairSep_mem (by zfdef) omega_mem hC
  have hd (m) (hm : m ∈ ZFSet.omega) (r) (hr : r ∈ C) : ∃ b ∈ C, b ⊆ r ∧ ZFSet.pair m b ∈ R := by
    obtain ⟨i, hi, hmi, b, hb, hbr, hbi⟩ := ht r hr m hm
    exact ⟨b, hb, ((poset_le hMV omega_mem hY).mp hbr).2.2,
      ZFSet.mem_pairSep.mpr ⟨m, hm, b, hb, rfl, i, hi, hmi, hbi⟩⟩
  obtain ⟨k, hk⟩ := hS.exists_step hv hMV omega_mem hY hSV haV ha haf n
  refine ⟨k, fun l hl ↦ ?_⟩
  obtain ⟨r, hrV, hr⟩ := hk l hl
  have hrC := (mem_conds_of_valid hMV hv).mpr ⟨hrV, hr.cond⟩
  obtain ⟨p, hpC, hpr, hpl, hpb, h⟩ := exists_levels_dense hv hMV omega_mem hY hR hd hrC hr.big
  obtain ⟨hpV, hp⟩ := (mem_conds_of_valid hMV hv).mp hpC
  refine ⟨p, hpV, hr.trans hp hpr hpl hpb, fun m hm j ↦ ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨L, hL⟩ := h m
  refine ⟨max L (j+1), by omega, fun v hv he ↦ ?_⟩
  obtain ⟨w, hw, hwv, hwl⟩ := exists_cut (n := L) (hp.tree.seq hv) (by omega)
  have hwp := hp.down _ hv _ hw hwv
  obtain ⟨r, hrc, hrR, hsub⟩ := hL _ hwp hwl
  obtain ⟨_, _, _, _, e, i, hi, hmi, hri⟩ := ZFSet.mem_pairSep.mp hrR
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  exact ⟨i, hi, hmi, Reports.mono ⟨r, hrc, hri, hsub⟩ hp.tree (fun _ h ↦ h) hv hwp hwv⟩

private theorem readsRows_iff (hp : D.IsTree p) :
    ReadsRows C E X p ↔ ∀ m ∈ ZFSet.omega, ∀ l ∈ ZFSet.omega, ∃ L ∈ ZFSet.omega,
      l ∈ L ∧ ∀ v ∈ p, dom v = L → ∃ i ∈ ZFSet.omega, ZFSet.pair m i ∈ E ∧
        Reports C X p v i := by
  refine forall₂_congr fun m _ ↦ ?_
  rw [forall_mem_omega]
  refine forall_congr' fun l ↦ ?_
  rw [exists_mem_omega]
  refine exists_congr fun L ↦ and_congr zfNat_mem_iff.symm (forall₂_congr fun v hv ↦ ?_)
  rw [dom_eq (hp.seq hv), zfNat_injective.eq_iff]

/-- Use a reading tree in the submodel that offers right labels also
for the prescribed ordinals outside the submodel. -/
theorem exists_reader_param (hv : D.Valid V) (hMV : M ⊆ V) (hY : Y ∈ V) (hE : E ∈ V) :
    ∃ π ∈ V, ∀ θ N, Model V θ N → π ∈ N →
      ∀ S ∈ N, D.IsCond ZFSet.omega Y S → ∀ X ∈ N,
        X ⊆ ZFSet.prod (D.conds V ZFSet.omega Y) ZFSet.omega →
        SetTable (D.poset hMV omega_mem hY) E X → ∀ n : ℕ,
        ∀ a : ZFSet.{u}, a ⊆ aleph1In M → {z | z ∈ a}.Finite → ∃ k, ∀ l ≥ k, ∃ p ∈ N,
          D.Layer ZFSet.omega Y S a n l p ∧ ReadsRows (D.conds V ZFSet.omega Y) E X p := by
  let C := D.conds V ZFSet.omega Y
  let A := powersetIn V (ZFSet.prod C ZFSet.omega)
  let Γ := ZFSet.pairSep (fun X e ↦ ∃ l ∈ ZFSet.omega, ∃ p ∈ C, e = ZFSet.pair l p ∧
    ReadsRows C E X p) A (ZFSet.prod ZFSet.omega C)
  have hC : C ∈ V := D.conds_mem hMV omega_mem hY
  have hA : A ∈ V := powersetIn_mem (prod_mem hC omega_mem)
  have hΓ : Γ ∈ V := by
    refine pairSep_mem ?_ hA (prod_mem omega_mem hC)
    refine .of_iff ?_ fun X e ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
      exists_congr fun p ↦ and_congr_right fun hp ↦ and_congr_right fun _ ↦
        (readsRows_iff ((mem_conds_of_valid hMV hv).mp hp).2.tree).symm
    unfold Reports
    zfdef
    exact .subtreeAt (.var _) (.var _)
  obtain ⟨π, hπ, h⟩ := exists_offer_param hv hMV omega_mem hY hA hΓ
  refine ⟨π, hπ, fun θ N hm hπN S hSN hS X hXN hX ht n a ha haf ↦ ?_⟩
  have hXA := (mem_powersetIn (prod_mem hC omega_mem)).mpr ⟨hm.trans hXN, hX⟩
  obtain ⟨k, hk⟩ := h θ N hm hπN S hSN hS X hXN hXA n (by
    intro b hbV hb hbf
    obtain ⟨k, hk⟩ := hS.exists_row_step hv hMV hY (hm.trans hSN) hE (hm.trans hXN)
      ht hbV hb hbf n
    refine ⟨k, fun l hl ↦ ?_⟩
    obtain ⟨p, hpV, hp, hr⟩ := hk l hl
    have hpC := (mem_conds_of_valid hMV hv).mpr ⟨hpV, hp.cond⟩
    exact ⟨p, hpV, hp, ZFSet.mem_pairSep.mpr ⟨_, hXA, _,
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega l, hpC⟩, rfl, _, zfNat_mem_omega l,
      p, hpC, rfl, hr⟩⟩) a ha haf
  refine ⟨k, fun l hl ↦ ?_⟩
  obtain ⟨p, hpN, hp, hΓ⟩ := hk l hl
  obtain ⟨_, _, _, _, e, _, _, _, _, e', hr⟩ := ZFSet.mem_pairSep.mp hΓ
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
  exact ⟨p, hpN, hp, hr⟩

/-- Every hit required by the submodel can be achieved by a single layer
in it, even when the finite set of promises is external. -/
theorem exists_hit_param (hv : D.Valid V) (hMV : M ⊆ V) (hY : Y ∈ V) (hs : D.SignCover V Y)
    (hc : Digits c₀ c₁) (hE : c₀ ∪ c₁ ∈ V) :
    ∃ π ∈ V, ∀ θ N, Model V θ N → π ∈ N → ∀ H : ZFSet.{u},
      (∀ W ∈ N, MeetsSet (c₀ ∪ c₁) W → ∃ i ∈ W, i ∈ H) →
      ∀ S ∈ N, D.IsCond ZFSet.omega Y S → ∀ X ∈ N,
        X ⊆ ZFSet.prod (D.conds V ZFSet.omega Y) ZFSet.omega →
        SetTable (D.poset hMV omega_mem hY) (c₀ ∪ c₁) X → ∀ n : ℕ,
        ∀ a ∈ V, a ⊆ aleph1In M → {z | z ∈ a}.Finite → ∃ k, ∀ l ≥ k, ∃ p ∈ N,
          D.Layer ZFSet.omega Y S a n l p ∧ Got (D.conds V ZFSet.omega Y) X H p := by
  obtain ⟨Z, hZ, hZc, hs⟩ := hs
  obtain ⟨π, hπ, hread⟩ := exists_reader_param hv hMV hY hE
  obtain ⟨ρ, hρ, hw⟩ := D.exists_reliable_param hMV hY (D.conds_mem hMV omega_mem hY) hZ
  refine ⟨_, pair_mem hπ (pair_mem hρ hZ), fun θ N hm h H hit S hSN hS X hXN hX ht n a
    haV ha haf ↦ ?_⟩
  obtain ⟨hπN, h⟩ := hm.unpair h
  obtain ⟨hρN, hZN⟩ := hm.unpair h
  obtain ⟨B, hB, haB, j, hj⟩ := hs a haV ha haf
  obtain ⟨k, hk⟩ := hread θ N hm hπN S hSN hS X hXN hX ht (n+3) a ha haf
  refine ⟨max k (j+1), fun l hl ↦ ?_⟩
  obtain ⟨p, hpN, hp, hr⟩ := hk l (by omega)
  have hpC := (mem_conds_of_valid hMV hv).mpr ⟨hm.trans hpN, hp.cond⟩
  have hal (b) (hb : b ∈ B) (b') (hb' : b' ∈ B) : D.Aligned Y (b ∪ b') l := by
    obtain ⟨hsub, ⟨F, hF, hcard⟩, h⟩ := hj b hb b' hb'
    exact ⟨hsub, ⟨F, hF, by omega⟩, fun m hm ↦ h m (by omega)⟩
  refine hp.glue hm hpN fun u hu hul ↦ ?_
  have hW := hw θ N hm hρN p hpN hpC hp.cond.tree X hXN hX B (hm.countable_subset hZN hZc hB)
    hB u (hp.cond.tree.sub_model hm hpN hu) hu n l
  obtain ⟨i, hi, hiH⟩ := hit _ hW (reliable_meets hc hMV (hm.trans hpN) hp.cond hu hul (by omega)
    (fun t ht h ↦ hp.big _ ht h (zfNat_mem_omega _)) hal hr)
  exact ⟨i, hiH, (ZFSet.mem_sep.mp hi).2 _ haB
    (fun t ht h ↦ hp.offers _ ht h (zfNat_mem_omega _))⟩

end TopologyByExample.Forcing.CreatureQSet.Params
