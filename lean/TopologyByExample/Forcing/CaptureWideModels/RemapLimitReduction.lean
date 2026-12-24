/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.PairFuseRun
public import TopologyByExample.Forcing.CaptureWideModels.PairPureLimit
public import TopologyByExample.Forcing.CaptureWideModels.RemapLimit

/-!
# Reduction preservation for `remapGraph` at `cf(δ) = ω` limits

Adapts `PairLimitReduction.reduction_pres_cf_omega` from `padGraph` to the
coordinate-wise guide-preserving remapping `remapGraph P_tag kinds n`
(using `restrict_remapCondAt`, `dom_remapCondAt`, `apply_remapCondAt`,
`guide_remapCondAt`, and `valid_remapCondAt` from `RemapEmbed.lean`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureEvents CaptureVertices CaptureStart
open CaptureIteration CaptureIteration.Plan CaptureTheta PairIter

variable {M : CTM.{u}} {C : Plan M.carrier true} {B₀ B₁ : ForcingPoset M.carrier}
  {δ f₀ f₁ : ZFSet.{u}}

namespace RemapLimitRed

/-! ### 1. Helper lemmas (scoped to `RemapLimitRed`) -/

/-- Every `PairTest` in `I` compares entries with the same guide index. -/
def GuideFixed (_I : PairIter C B₀ f₀ δ) : Prop :=
  ∀ j ∈ δ, ∀ a ∈ B₀.P, ∀ u ∈ C.pool j, ∀ e e',
    PairTest f₀ j a u e e' →
      ∃ n ξ ξ', e = ZFSet.pair n ξ ∧ e' = ZFSet.pair n ξ'

/-- `PairIter.Le` preserves the guide of the pool coordinate under `GuideFixed`. -/
theorem guide_sub_of_le (I : PairIter C B₀ f₀ δ) (hg : GuideFixed I)
    {a b u v : ZFSet.{u}} (hle : I.poset.Le (ZFSet.pair a u) (ZFSet.pair b v)) :
    guide v C.indices ⊆ guide u C.indices := by
  have ⟨ha, hu, _, hv, _, hdom, hpt⟩ := I.le_iff.mp hle
  intro z hz
  have hfn := C.sys.function (System.mem_poset.mp ((mem_pool.mp hv).guide_mem I.mem)).1
  obtain ⟨l, m, rfl⟩ := hfn.1 z hz
  obtain ⟨hm, ξ, hξ⟩ := pair_mem_guide.mp hz
  have hlv : l ∈ dom v := mem_dom.mpr ⟨_, hξ⟩
  have hlu : l ∈ dom u := hdom hlv
  have htest := hpt l hlv
  obtain ⟨m', ξ₁, ξ₂, he₁, he₂⟩ := hg l ((mem_pool.mp hv).bound hlv) a ha
    (restrict u l) (mem_pool.mpr ((mem_pool.mp hu).cut (TransitiveModel.trans I.mem
      ((mem_pool.mp hv).bound hlv))))
    (apply u l) (apply v l) htest
  have happ_v : apply v l = ZFSet.pair m ξ := apply_eq_of_mem (mem_pool.mp hv).fn hξ
  have hmm : m' = m := (ZFSet.pair_inj.mp (he₂.symm.trans happ_v)).1
  subst hmm
  exact pair_mem_guide.mpr ⟨hm, ξ₁, he₁ ▸ pair_apply_mem (mem_pool.mp hu).fn hlu⟩

private theorem tails_sub_plr {lo hi : ZFSet.{u}} (hlo : lo ∈ M.carrier) (hhi : hi ∈ M.carrier)
    (hsub : lo ⊆ hi) {w' : ZFSet.{u}} (hw' : w' ∈ C.tails hi) : w' ∈ C.tails lo := by
  have hp : w' ∈ (C.sys.tail hhi).P := hw'
  exact show w' ∈ (C.sys.tail hlo).P from
    System.mem_poset.mpr ⟨(System.mem_poset.mp hp).1, fun l hl ↦
      ZFSet.mem_sdiff.mpr ⟨(ZFSet.mem_sdiff.mp ((System.mem_poset.mp hp).2 hl)).1,
        fun hll ↦ (ZFSet.mem_sdiff.mp ((System.mem_poset.mp hp).2 hl)).2 (hsub hll)⟩⟩

private theorem restrict_idemp_plr {lo hi : ZFSet.{u}} (h : lo ⊆ hi) (u' : ZFSet.{u}) :
    restrict (restrict u' hi) lo = restrict u' lo := by
  ext z; simp only [mem_restrict]
  exact ⟨fun ⟨⟨hz, _⟩, l, hl, y', he⟩ ↦ ⟨hz, l, hl, y', he⟩,
    fun ⟨hz, l, hl, y', he⟩ ↦ ⟨⟨hz, l, h hl, y', he⟩, l, hl, y', he⟩⟩

private theorem def_matches_plr (C : Plan M.carrier true) :
    Def4 M.carrier fun lo hi w' v' ↦
      CaptureIteration.Plan.Matches lo hi w' v' C.indices := by
  have h : Def4 M.carrier fun lo hi w' v' ↦
      ∀ z ∈ M.carrier, (z ∈ guide v' C.indices ∧ ∃ l ∈ hi, l ∉ lo ∧ ∃ y' ∈ M.carrier,
        z = ZFSet.pair l y') → z ∈ w' := by
    bookdef [guideOn_def C.indices_mem, guideOn_internal C.indices_mem]
  refine h.of_iff fun ρ hρ ↦ ?_
  have hgm := guideOn_internal C.indices_mem (ρ 3) (hρ 3)
  have hrm := restrict_mem hgm (sdiff_mem (hρ 1) (hρ 0))
  constructor
  · intro hall z hz
    obtain ⟨hzg, l, hl, y', he⟩ := mem_restrict.mp hz
    obtain ⟨hl1, hl2⟩ := ZFSet.mem_sdiff.mp hl
    exact hall z (TransitiveModel.trans hrm hz) ⟨hzg, l, hl1, hl2, y',
      TransitiveModel.trans (ran_mem hgm) (mem_ran.mpr ⟨l, he ▸ hzg⟩), he⟩
  · intro hsub' z _ ⟨hzg, l, hl1, hl2, y', _, he⟩
    exact hsub' (mem_restrict.mpr ⟨hzg, l, ZFSet.mem_sdiff.mpr ⟨hl1, hl2⟩, y', he⟩)

private theorem def_le_at_plr (C : Plan M.carrier true) (B : ForcingPoset M.carrier)
    (hf : f₀ ∈ M.carrier) :
    Def4 M.carrier fun lo p' c r' ↦
      augLe C B f₀ lo (ZFSet.pair p' ∅) (ZFSet.pair (ZFSet.pair c (restrict r' lo)) ∅) := by
  have _ : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
  have h : Def4 M.carrier fun lo p' c r' ↦
      ∃ rr ∈ M.carrier, (∀ z ∈ M.carrier, z ∈ rr ↔
        z ∈ r' ∧ ∃ l ∈ lo, ∃ y' ∈ M.carrier, z = ZFSet.pair l y') ∧
      augLe C B f₀ lo (ZFSet.pair p' ∅) (ZFSet.pair (ZFSet.pair c rr) ∅) := by
    bookdef [def_augLe hf]
  refine h.of_iff fun ρ hρ ↦ ?_
  have hrm := restrict_mem (hρ 3) (hρ 0)
  have hiff : ∀ rr ∈ M.carrier,
      (∀ z ∈ M.carrier, z ∈ rr ↔ z ∈ ρ 3 ∧ ∃ l ∈ ρ 0, ∃ y' ∈ M.carrier, z = ZFSet.pair l y') ↔
      rr = restrict (ρ 3) (ρ 0) := fun rr hrr ↦ by
    constructor
    · intro hall; refine ZFSet.ext fun z ↦ ?_
      by_cases hz : z ∈ M.carrier
      · refine (hall z hz).trans ?_; rw [mem_restrict]
        exact and_congr_right fun hzv ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
          exists_congr fun y' ↦ ⟨fun ⟨_, he⟩ ↦ he, fun he ↦
            ⟨TransitiveModel.trans (ran_mem (hρ 3)) (mem_ran.mpr ⟨l, he ▸ hzv⟩), he⟩⟩
      · exact ⟨fun hx ↦ (hz (TransitiveModel.trans hrr hx)).elim,
          fun hx ↦ (hz (TransitiveModel.trans hrm hx)).elim⟩
    · intro he z _; rw [he, mem_restrict]
      exact and_congr_right fun hzv ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
        exists_congr fun y' ↦ ⟨fun he' ↦
          ⟨TransitiveModel.trans (ran_mem (hρ 3)) (mem_ran.mpr ⟨l, he' ▸ hzv⟩), he'⟩,
          And.right⟩
  constructor
  · rintro ⟨rr, hrr, hri, hle⟩; rwa [← (hiff rr hrr).mp hri]
  · intro hle; exact ⟨restrict (ρ 3) (ρ 0), hrm, (hiff _ hrm).mpr rfl, hle⟩

private theorem def_pair_le_res_plr (C : Plan M.carrier true) (B : ForcingPoset M.carrier)
    (hf : f₀ ∈ M.carrier) :
    Def4 M.carrier fun lo q a w' ↦
      augLe C B f₀ lo (ZFSet.pair q ∅) (ZFSet.pair (ZFSet.pair a (restrict w' lo)) ∅) :=
  def_le_at_plr C B hf

private theorem def_augLe_empty_plr (C : Plan M.carrier true) (B : ForcingPoset M.carrier)
    (hf : f₀ ∈ M.carrier) :
    Definable3 M.carrier fun lo q₁ q₂ ↦
      augLe C B f₀ lo (ZFSet.pair q₁ ∅) (ZFSet.pair q₂ ∅) := by
  have _ : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
  zfdef [def_augLe hf]

private theorem def_compat_cut_plr (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ)
    (emb : CompleteEmbedding B₀ B₁) :
    Def4 M.carrier fun lo q a' u' ↦
      ∃ b ∈ B₀.P, ∃ r ∈ C.pool δ, q = ZFSet.pair b r ∧
        ∃ c' ∈ B₁.P, ∃ s' ∈ C.pool lo,
          augLe C B₁ f₁ lo (ZFSet.pair (ZFSet.pair c' s') ∅)
            (ZFSet.pair (ZFSet.pair (apply emb.fn b) (restrict r lo)) ∅) ∧
          augLe C B₁ f₁ lo (ZFSet.pair (ZFSet.pair c' s') ∅)
            (ZFSet.pair (ZFSet.pair a' (restrict u' lo)) ∅) := by
  have _ := B₀.P_mem; have _ := B₁.P_mem; have _ := emb.fn_mem
  have _ := C.pool_mem I₀.mem
  have _ : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
  have h_app_d := CaptureVertices.def_app (V := M.carrier)
  have h_app_m := @CaptureVertices.app_mem M.carrier _
  have hle := def_pair_le_res_plr C B₁ I₁.book
  bookdef [h_app_d, h_app_m, hle, C.pool_def, C.pool_internal]

private theorem def_hit_a_plr (P_tag : TagPartition M) {kinds : ZFSet.{u}}
    (hkm : kinds ∈ M.carrier) (n_ar : ℕ)
    (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ)
    (emb : CompleteEmbedding B₀ B₁) {A : ZFSet.{u}} (hAm : A ∈ M.carrier) :
    Definable2 M.carrier fun a' u' ↦
      ∃ w_A ∈ A, I₁.poset.Compat
        (apply (remapGraph P_tag kinds n_ar I₀ I₁ emb.fn) w_A)
        (ZFSet.pair a' u') := by
  have _ := hAm; have _ := remapGraph_mem P_tag hkm n_ar I₀ I₁ emb; have _ := I₁.poset.P_mem
  have h_app_d := CaptureVertices.def_app (V := M.carrier)
  have h_app_m := @CaptureVertices.app_mem M.carrier _
  have hcomp_d : Definable2 M.carrier fun p q ↦ I₁.poset.Compat p q := by
    unfold ForcingPoset.Compat; zfdef [CapturePatterns.le_def I₁.poset]
  bookdef [h_app_d, h_app_m, hcomp_d]

private theorem def_S_reach_plr (P_tag : TagPartition M) {kinds : ZFSet.{u}}
    (hkm : kinds ∈ M.carrier) (n_ar : ℕ)
    (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ)
    (emb : CompleteEmbedding B₀ B₁) {x A : ZFSet.{u}} (hxm : x ∈ M.carrier)
    (hAm : A ∈ M.carrier) (hzero : (∅ : ZFSet.{u}) ∈ δ) :
    Definable1 M.carrier fun z ↦
      ∃ n ∈ ZFSet.omega.{u}, ∃ q ∈ I₀.poset.P, ∃ t ∈ (C.sys.tail (I₀.stage ∅ hzero).mem).P,
        z = ZFSet.pair n (ZFSet.pair q t) ∧
        ∀ a' ∈ B₁.P, ∀ u' ∈ C.pool δ,
          (∃ b ∈ B₀.P, ∃ r ∈ C.pool δ, q = ZFSet.pair b r ∧
            ∃ c' ∈ B₁.P, ∃ s' ∈ C.pool (apply x n),
              augLe C B₁ f₁ (apply x n)
                (ZFSet.pair (ZFSet.pair c' s') ∅)
                (ZFSet.pair (ZFSet.pair (apply emb.fn b)
                  (restrict (remapCondAt P_tag kinds n_ar r) (apply x n))) ∅) ∧
              augLe C B₁ f₁ (apply x n)
                (ZFSet.pair (ZFSet.pair c' s') ∅)
                (ZFSet.pair (ZFSet.pair a' (restrict u' (apply x n))) ∅)) →
          CaptureIteration.Plan.Matches (apply x n) δ t u' C.indices →
          ∃ w_A ∈ A, I₁.poset.Compat
            (apply (remapGraph P_tag kinds n_ar I₀ I₁ emb.fn) w_A)
            (ZFSet.pair a' u') := by
  have _ := hxm; have _ := B₁.P_mem; have _ := C.pool_mem I₀.mem
  have _ := I₀.poset.P_mem; have _ := (C.sys.tail (I₀.stage ∅ hzero).mem).P_mem
  have _ := I₀.mem; have hω_m : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have _ := hω_m
  have h_app_d := CaptureVertices.def_app (V := M.carrier)
  have h_app_m := @CaptureVertices.app_mem M.carrier _
  have hrem_d := def_remapCondAt_on_pool P_tag (C := C) I₀.mem hkm n_ar
  have hcc_d : Def4 M.carrier fun lo q a' u' ↦
      ∃ b ∈ B₀.P, ∃ r ∈ C.pool δ, q = ZFSet.pair b r ∧
        ∃ c' ∈ B₁.P, ∃ s' ∈ C.pool lo,
          augLe C B₁ f₁ lo
            (ZFSet.pair (ZFSet.pair c' s') ∅)
            (ZFSet.pair (ZFSet.pair (apply emb.fn b)
              (restrict (remapCondAt P_tag kinds n_ar r) lo)) ∅) ∧
          augLe C B₁ f₁ lo
            (ZFSet.pair (ZFSet.pair c' s') ∅)
            (ZFSet.pair (ZFSet.pair a' (restrict u' lo)) ∅) := by
    have _ := B₀.P_mem; have _ := emb.fn_mem
    have hle := def_augLe (C := C) (B := B₁) (f := f₁) I₁.book
    have hcc0 : Def4 M.carrier fun lo q a' u' ↦
        ∃ b ∈ B₀.P, ∃ r ∈ C.pool δ, q = ZFSet.pair b r ∧
          ∃ rv ∈ C.pool δ, (r ∈ C.pool δ ∧ rv = remapCondAt P_tag kinds n_ar r) ∧
          ∃ c' ∈ B₁.P, ∃ s' ∈ C.pool lo,
            augLe C B₁ f₁ lo
              (ZFSet.pair (ZFSet.pair c' s') ∅)
              (ZFSet.pair (ZFSet.pair (apply emb.fn b) (restrict rv lo)) ∅) ∧
            augLe C B₁ f₁ lo
              (ZFSet.pair (ZFSet.pair c' s') ∅)
              (ZFSet.pair (ZFSet.pair a' (restrict u' lo)) ∅) := by
      bookdef [h_app_d, h_app_m, hle, hrem_d, C.pool_def, C.pool_internal]
    exact hcc0.of_iff fun ρ _ ↦
      exists_congr fun b ↦ and_congr_right fun _ ↦
        exists_congr fun r ↦ and_congr_right fun hr ↦ and_congr_right fun _ ↦
          ⟨fun ⟨_, _, ⟨_, hv⟩, h⟩ ↦ by rwa [hv] at h,
           fun h ↦ ⟨remapCondAt P_tag kinds n_ar r,
             mem_pool.mpr (valid_remapCondAt P_tag hkm n_ar (mem_pool.mp hr) I₀.mem),
             ⟨hr, rfl⟩, h⟩⟩
  have hhit_d := def_hit_a_plr P_tag hkm n_ar I₀ I₁ emb hAm
  have hmt_d := def_matches_plr C
  let CC (lo q a' u' : ZFSet.{u}) : Prop :=
    ∃ b ∈ B₀.P, ∃ r ∈ C.pool δ, q = ZFSet.pair b r ∧
      ∃ c' ∈ B₁.P, ∃ s' ∈ C.pool lo,
        augLe C B₁ f₁ lo
          (ZFSet.pair (ZFSet.pair c' s') ∅)
          (ZFSet.pair (ZFSet.pair (apply emb.fn b)
            (restrict (remapCondAt P_tag kinds n_ar r) lo)) ∅) ∧
        augLe C B₁ f₁ lo
          (ZFSet.pair (ZFSet.pair c' s') ∅)
          (ZFSet.pair (ZFSet.pair a' (restrict u' lo)) ∅)
  let MT (lo hi w' v' : ZFSet.{u}) : Prop :=
    CaptureIteration.Plan.Matches lo hi w' v' C.indices
  let HT (a' u' : ZFSet.{u}) : Prop :=
    ∃ w_A ∈ A, I₁.poset.Compat
      (apply (remapGraph P_tag kinds n_ar I₀ I₁ emb.fn) w_A) (ZFSet.pair a' u')
  have hcc : Def4 M.carrier CC := hcc_d
  have hmt : Def4 M.carrier MT := hmt_d
  have hht : Definable2 M.carrier HT := hhit_d
  have h : Definable1 M.carrier fun z ↦
      ∃ n ∈ ZFSet.omega.{u}, ∃ q ∈ I₀.poset.P, ∃ t ∈ (C.sys.tail (I₀.stage ∅ hzero).mem).P,
        z = ZFSet.pair n (ZFSet.pair q t) ∧
        ∀ a' ∈ B₁.P, ∀ u' ∈ C.pool δ,
          (∃ lo ∈ M.carrier, lo = apply x n ∧ CC lo q a' u') →
          (∃ lo ∈ M.carrier, lo = apply x n ∧ MT lo δ t u') →
          HT a' u' := by
    have hM : M.carrier.Nonempty := ⟨∅, empty_mem M.carrier⟩
    have ht_cc : DefinablePred M.carrier fun ρ ↦ CC (ρ 0) (ρ 4) (ρ 2) (ρ 1) :=
      hcc.app (.var 0) (.var 4) (.var 2) (.var 1)
    have ht_mt : DefinablePred M.carrier fun ρ ↦ MT (ρ 0) δ (ρ 3) (ρ 1) :=
      hmt.app (.var 0) (.const I₀.mem) (.var 3) (.var 1)
    have ht_lo : DefinablePred M.carrier fun ρ ↦ ρ 0 = apply x (ρ 5) :=
      h_app_d.app (.var 0) (.const hxm) (.var 5)
    have ht_ht : DefinablePred M.carrier fun ρ ↦ HT (ρ 1) (ρ 0) :=
      hht.app (.var 1) (.var 0)
    have h_u : DefinablePred M.carrier fun ρ ↦
        ∀ u' ∈ C.pool δ,
          (∃ lo ∈ M.carrier, lo = apply x (ρ 3) ∧ CC lo (ρ 2) (ρ 0) u') →
          (∃ lo ∈ M.carrier, lo = apply x (ρ 3) ∧ MT lo δ (ρ 1) u') →
          HT (ρ 0) u' :=
      (DefinablePred.all' (P := fun u' ρ ↦ u' ∈ C.pool δ →
          (∃ lo ∈ M.carrier, lo = apply x (ρ 3) ∧ CC lo (ρ 2) (ρ 0) u') →
          (∃ lo ∈ M.carrier, lo = apply x (ρ 3) ∧ MT lo δ (ρ 1) u') →
          HT (ρ 0) u')
        ((DefinablePred.mem_const (C.pool_mem I₀.mem) 0).imp
          ((DefinablePred.ex' (P := fun lo ρ ↦ lo = apply x (ρ 4) ∧ CC lo (ρ 3) (ρ 1) (ρ 0))
              (ht_lo.and ht_cc)).imp
            ((DefinablePred.ex' (P := fun lo ρ ↦ lo = apply x (ρ 4) ∧ MT lo δ (ρ 2) (ρ 0))
              (ht_lo.and ht_mt)).imp ht_ht)))).of_iff fun ρ _ ↦
        ⟨fun h u hu ↦ h u (TransitiveModel.trans (C.pool_mem I₀.mem) hu) hu,
         fun h u _ hu ↦ h u hu⟩
    have h_a : DefinablePred M.carrier fun ρ ↦
        ∀ a' ∈ B₁.P, ∀ u' ∈ C.pool δ,
          (∃ lo ∈ M.carrier, lo = apply x (ρ 2) ∧ CC lo (ρ 1) a' u') →
          (∃ lo ∈ M.carrier, lo = apply x (ρ 2) ∧ MT lo δ (ρ 0) u') →
          HT a' u' :=
      (DefinablePred.all' (P := fun a' ρ ↦ a' ∈ B₁.P → ∀ u' ∈ C.pool δ,
          (∃ lo ∈ M.carrier, lo = apply x (ρ 2) ∧ CC lo (ρ 1) a' u') →
          (∃ lo ∈ M.carrier, lo = apply x (ρ 2) ∧ MT lo δ (ρ 0) u') →
          HT a' u')
        ((DefinablePred.mem_const B₁.P_mem 0).imp h_u)).of_iff fun ρ _ ↦
        ⟨fun h a ha ↦ h a (TransitiveModel.trans B₁.P_mem ha) ha,
         fun h a _ ha ↦ h a ha⟩
    have h_inner : Definable3 M.carrier fun n q t ↦
        ∀ a' ∈ B₁.P, ∀ u' ∈ C.pool δ,
          (∃ lo ∈ M.carrier, lo = apply x n ∧ CC lo q a' u') →
          (∃ lo ∈ M.carrier, lo = apply x n ∧ MT lo δ t u') →
          HT a' u' :=
      (h_a.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    have h_eq : DefinablePred M.carrier fun ρ ↦
        ρ 3 = ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) (ρ 0)) := by
      have hp : Definable3 M.carrier fun w a b ↦ w = ZFSet.pair a b := by zfdef
      exact (DefinablePred.ex'
        (P := fun p ρ ↦ p = ZFSet.pair (ρ 1) (ρ 0) ∧ ρ 3 = ZFSet.pair (ρ 2) p)
        ((hp.app (.var 0) (.var 2) (.var 1)).and
         (hp.app (.var 4) (.var 3) (.var 0)))).of_iff fun ρ hρ ↦
        ⟨fun ⟨_, _, h1, h2⟩ ↦ h1 ▸ h2,
         fun h ↦ ⟨_, pair_mem (hρ 1) (hρ 0), rfl, h⟩⟩
    have h_raw : Definable1 M.carrier fun z ↦
      ∃ n ∈ M.carrier, n ∈ ZFSet.omega.{u} ∧
        ∃ q ∈ M.carrier, q ∈ I₀.poset.P ∧
          ∃ t ∈ M.carrier, t ∈ (C.sys.tail (I₀.stage ∅ hzero).mem).P ∧
            z = ZFSet.pair n (ZFSet.pair q t) ∧
            ∀ a' ∈ B₁.P, ∀ u' ∈ C.pool δ,
              (∃ lo ∈ M.carrier, lo = apply x n ∧ CC lo q a' u') →
              (∃ lo ∈ M.carrier, lo = apply x n ∧ MT lo δ t u') →
              HT a' u' :=
      DefinablePred.ex'
        ((DefinablePred.mem_const hω_m 0).and
        (DefinablePred.ex'
          ((DefinablePred.mem_const I₀.poset.P_mem 0).and
          (DefinablePred.ex'
            ((DefinablePred.mem_const (C.sys.tail (I₀.stage ∅ hzero).mem).P_mem 0).and
              (h_eq.and (h_inner.app (.var 2) (.var 1) (.var 0))))))))
    exact h_raw.of_iff fun _ _ ↦
      exists_congr fun n ↦
        ⟨fun ⟨_, hn, q, _, hq, t, _, ht, hr⟩ ↦ ⟨hn, q, hq, t, ht, hr⟩,
         fun ⟨hn, q, hq, t, ht, hr⟩ ↦ ⟨TransitiveModel.trans hω_m hn, hn, q,
           TransitiveModel.trans I₀.poset.P_mem hq, hq, t,
           TransitiveModel.trans (C.sys.tail (I₀.stage ∅ hzero).mem).P_mem ht, ht, hr⟩⟩
  refine h.of_iff fun ρ _ ↦ exists_congr fun n ↦ and_congr_right fun hn ↦
    exists_congr fun _ ↦ and_congr_right fun _ ↦ exists_congr fun _ ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦
    forall₂_congr fun _ _ ↦ ?_
  have hlo : apply x n ∈ M.carrier :=
    CaptureVertices.app_mem _ hxm _ (TransitiveModel.trans hω_m hn)
  exact imp_congr
    ⟨fun ⟨_, _, he, hr⟩ ↦ he ▸ hr, fun hr ↦ ⟨_, hlo, rfl, hr⟩⟩
    (imp_congr ⟨fun ⟨_, _, he, hr⟩ ↦ he ▸ hr, fun hr ↦ ⟨_, hlo, rfl, hr⟩⟩ Iff.rfl)

private theorem def_Qn_pred_plr (I₀ : PairIter C B₀ f₀ δ)
    {x A W_good : ZFSet.{u}} (hxm : x ∈ M.carrier) (hAm : A ∈ M.carrier)
    (hWg_m : W_good ∈ M.carrier) :
    Definable2 M.carrier fun n q ↦
      ∀ q'' ∈ augP C B₀ (apply x n), augLe C B₀ f₀ (apply x n) q'' q →
      ∀ b'' ∈ B₀.P, ∀ r'' ∈ C.pool (apply x n), ∀ w'' ∈ C.tails (apply x n),
        q'' = ZFSet.pair (ZFSet.pair b'' r'') w'' →
        (¬ ∃ a ∈ B₀.P, ∃ w ∈ C.pool δ, ZFSet.pair a w ∈ A ∧
            augLe C B₀ f₀ (apply x n) (ZFSet.pair (ZFSet.pair b'' r'') ∅)
              (ZFSet.pair (ZFSet.pair a (restrict w (apply x n))) ∅) ∧
            CaptureIteration.Plan.Matches (apply x n) δ w'' w C.indices) ∧
        (¬ ∃ b ∈ B₀.P, ∃ r ∈ C.pool (apply x (insert n n)),
            augLe C B₀ f₀ (apply x n) (ZFSet.pair (ZFSet.pair b (restrict r (apply x n))) ∅)
              (ZFSet.pair (ZFSet.pair b'' r'') ∅) ∧
            CaptureIteration.Plan.Matches (apply x n) (apply x (insert n n)) w'' r C.indices ∧
            ZFSet.pair (insert n n)
              (ZFSet.pair (ZFSet.pair b r) (restrict w'' (C.κ \ apply x (insert n n)))) ∈
              W_good) := by
  have _ := hxm; have _ := hAm; have _ := hWg_m; have _ := B₀.P_mem
  have _ := C.pool_mem I₀.mem; have _ := I₀.book; have _ := I₀.mem; have _ := C.sys.coords
  have h_app_d := CaptureVertices.def_app (V := M.carrier)
  have h_app_m := @CaptureVertices.app_mem M.carrier _
  have h_next_m : ∀ k ∈ M.carrier, insert k k ∈ M.carrier := next_mem
  have h_augP_m : ∀ j ∈ M.carrier, augP C B₀ j ∈ M.carrier := fun _ hj ↦ augP_mem hj
  bookdef [h_app_d, h_app_m, next_def (V := M.carrier), h_next_m,
    def_augP C B₀, h_augP_m, def_augLe I₀.book,
    C.pool_def, C.pool_internal, C.tails_def, C.tails_internal,
    def_matches_plr C, def_pair_le_res_plr C B₀ I₀.book, def_le_at_plr C B₀ I₀.book,
    diff_def (V := M.carrier), diff_internal (V := M.carrier),
    restrict_def (V := M.carrier), restrict_internal (V := M.carrier)]

private theorem pairPoset_le_iff_augLe {I : PairIter C B₀ f₀ δ} {p q : ZFSet.{u}}
    (_hp : p ∈ I.poset.P) (_hq : q ∈ I.poset.P) :
    I.poset.Le p q ↔ augLe C B₀ f₀ δ (ZFSet.pair p ∅) (ZFSet.pair q ∅) := by
  have h0 : (∅ : ZFSet.{u}) ∈ (C.sys.tail I.mem).P :=
    System.mem_poset.mpr ⟨C.sys.empty,
      fun _ hx ↦ (mem_dom.mp hx).elim fun _ hy ↦ (ZFSet.notMem_empty _ hy).elim⟩
  exact (show I.poset.Le p q ↔ I.augmented.Le (ZFSet.pair p ∅) (ZFSet.pair q ∅) from
    (prodPoset_le_iff.trans (and_iff_left ((C.sys.tail I.mem).le_refl ∅ h0))).symm).trans
    (I.augLe_iff (p := ZFSet.pair p ∅) (q := ZFSet.pair q ∅)).symm

private theorem cut_le_of_le {I₀ : PairIter C B₀ f₀ δ} {lo hi : ZFSet.{u}}
    (hlo : lo ∈ δ) (hhi : hi ∈ δ) (_hlohi : lo ⊆ hi)
    {b c r v : ZFSet.{u}}
    (hle : (I₀.stage hi hhi).poset.Le (ZFSet.pair b r) (ZFSet.pair c v)) :
    (I₀.stage lo hlo).poset.Le (ZFSet.pair b (restrict r lo)) (ZFSet.pair c (restrict v lo)) := by
  have ⟨hb, hr, hc, hv, hbc, hext⟩ := (I₀.stage hi hhi).le_iff.mp hle
  exact (I₀.stage lo hlo).le_iff.mpr
    ⟨hb, mem_pool.mpr ((mem_pool.mp hr).cut (I₀.stage lo hlo).mem),
     hc, mem_pool.mpr ((mem_pool.mp hv).cut (I₀.stage lo hlo).mem),
     hbc, hext.cut (mem_pool.mp hr).fn (mem_pool.mp hv).fn (I₀.stage lo hlo).ord⟩

private theorem tail_le_sub {lo : ZFSet.{u}} (hlo : lo ∈ M.carrier)
    {t₁ t₂ : ZFSet.{u}} (h1 : t₁ ∈ (C.sys.tail hlo).P) (h2 : t₂ ∈ (C.sys.tail hlo).P) :
    (C.sys.tail hlo).Le t₁ t₂ ↔ t₂ ⊆ t₁ := by
  rw [System.le_iff]
  exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨h1, h2, h⟩⟩

private theorem restrict_tail_mem {hi : ZFSet.{u}} (hhi : hi ∈ M.carrier)
    {lo : ZFSet.{u}} (hlo : lo ∈ M.carrier) {t : ZFSet.{u}} (ht : t ∈ (C.sys.tail hlo).P) :
    restrict t (C.κ \ hi) ∈ (C.sys.tail hhi).P :=
  C.sys.restriction (E := C.κ) (F := C.κ \ hi) (hE := C.sys.coords)
    (hF := sdiff_mem C.sys.coords hhi)
    (System.mem_poset.mpr ⟨(System.mem_poset.mp ht).1,
      fun _ hl ↦ C.sys.dom_subset (System.mem_poset.mp ht).1 hl⟩)

private theorem restrict_mono_plr {lo hi : ZFSet.{u}} {a b : ZFSet.{u}}
    (h : a ⊆ b) : restrict a (hi \ lo) ⊆ restrict b (hi \ lo) :=
  fun _ hz ↦ let ⟨h1, h2⟩ := mem_restrict.mp hz; mem_restrict.mpr ⟨h h1, h2⟩

private theorem restrict_splice_plr {lo hi : ZFSet.{u}} {p r : ZFSet.{u}}
    (hr : C.Valid lo r) :
    restrict (splice hi lo p r) lo = r := by
  ext z; simp only [splice, mem_restrict]
  refine ⟨fun ⟨hz, l, hl, y, he⟩ ↦ ?_, fun hz ↦ ?_⟩
  · rcases ZFSet.mem_union.mp hz with hzr | hzp
    · exact hzr
    · obtain ⟨_, m, hm, _, he'⟩ := mem_restrict.mp hzp
      have : l = m := (ZFSet.pair_inj.mp (he.symm.trans he')).1
      exact ((ZFSet.mem_sdiff.mp hm).2 (this ▸ hl)).elim
  · obtain ⟨l, y, rfl⟩ := hr.fn.1 z hz
    exact ⟨ZFSet.mem_union.mpr (.inl hz), l, hr.bound (mem_dom.mpr ⟨y, hz⟩), y, rfl⟩

private theorem matches_splice_plr {lo hi s p r : ZFSet.{u}}
    (hr : C.Valid lo r) (hm : CaptureIteration.Plan.Matches lo hi s p C.indices) :
    CaptureIteration.Plan.Matches lo hi s (splice hi lo p r) C.indices := by
  intro z hz
  obtain ⟨hzg, l, hl, m, rfl⟩ := mem_restrict.mp hz
  obtain ⟨hl1, hl2⟩ := ZFSet.mem_sdiff.mp hl
  obtain ⟨hmi, ξ, hξ⟩ := pair_mem_guide.mp hzg
  have hzp : ZFSet.pair l (ZFSet.pair m ξ) ∈ p := by
    rcases ZFSet.mem_union.mp hξ with h1 | h2
    · exact (hl2 (hr.bound (mem_dom.mpr ⟨_, h1⟩))).elim
    · exact (mem_restrict.mp h2).1
  exact hm (mem_restrict.mpr ⟨pair_mem_guide.mpr ⟨hmi, ξ, hzp⟩, l, hl, m, rfl⟩)

private theorem matches_of_compat_guide (I₀ : PairIter C B₀ f₀ δ) (hg : GuideFixed I₀)
    {i s a b p w : ZFSet.{u}} (_hi : i ∈ δ) (hp : p ∈ C.pool δ) (_hw : w ∈ C.pool δ)
    (hmt : CaptureIteration.Plan.Matches i δ s p C.indices)
    (hdom : dom w \ i ⊆ dom p)
    (hcomp : I₀.poset.Compat (ZFSet.pair a p) (ZFSet.pair b w)) :
    CaptureIteration.Plan.Matches i δ s w C.indices := by
  obtain ⟨z, hz, hzp, hzw⟩ := hcomp
  obtain ⟨c, hc, r, hr, rfl⟩ := ZFSet.mem_prod.mp hz
  have hgp : guide p C.indices ⊆ guide r C.indices := I₀.guide_sub_of_le hg hzp
  have hgw : guide w C.indices ⊆ guide r C.indices := I₀.guide_sub_of_le hg hzw
  intro y hy
  obtain ⟨hyg, l, hl, m, rfl⟩ := mem_restrict.mp hy
  obtain ⟨hm, ξ, hξ⟩ := pair_mem_guide.mp hyg
  have hlw : l ∈ dom w := mem_dom.mpr ⟨_, hξ⟩
  have hlp : l ∈ dom p := hdom (ZFSet.mem_sdiff.mpr ⟨hlw, (ZFSet.mem_sdiff.mp hl).2⟩)
  obtain ⟨m', hm', ξ', hξ', heq'⟩ := (mem_pool.mp hp).parts hlp
  have h1 : ZFSet.pair l m ∈ guide r C.indices := hgw hyg
  have h2 : ZFSet.pair l m' ∈ guide r C.indices :=
    hgp (pair_mem_guide.mpr ⟨hm', ξ', heq'.2 ▸ pair_apply_mem (mem_pool.mp hp).fn hlp⟩)
  have hmm : m = m' :=
    (C.sys.function (System.mem_poset.mp ((mem_pool.mp hr).guide_mem I₀.mem)).1).2 l m m' h1 h2
  subst hmm
  exact hmt (pair_mem_restrict.mpr
    ⟨pair_mem_guide.mpr ⟨hm, ξ', heq'.2 ▸ pair_apply_mem (mem_pool.mp hp).fn hlp⟩, hl⟩)

/-! ### 2. `reduction_pres_cf_omega` -/

set_option linter.longDeclaration false in
/-- Complete-embedding reduction preservation at a `cf(δ) = ω` limit cut of
`PairIter`, using the Knaster–Tarski fixed point `W_good`, definable reach set
`S_reach`, and segment fusion `PairMixing.fuse`. -/
theorem reduction_pres_cf_omega_remap (P_tag : TagPartition M) {kinds : ZFSet.{u}}
    (hkm : kinds ∈ M.carrier) (n_ar : ℕ)
    (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ)
    (emb : CompleteEmbedding B₀ B₁) (mix : PairMixing I₀)
    (_hSafeK : I₀.Safe) (hSafe : ∀ j, ∀ hj : j ∈ δ, (I₀.stage j hj).Safe)
    (ha : ∀ j, ∀ hj : j ∈ δ, ∀ k, ∀ J : PairIter C B₀ f₀ k, k ⊆ j →
      PairIter.Answers J (I₀.stage j hj))
    (hccc : HasCCC M.carrier I₀.poset)
    (hzero : (∅ : ZFSet.{u}) ∈ δ)
    (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (hZ : ∃ Z ∈ M.carrier, Z ⊆ δ ∧ IsCountableIn M.carrier Z ∧ ∀ l ∈ δ, ∃ z ∈ Z, l ∈ z)
    (hmono : ∀ j ∈ δ, ∀ a ∈ B₀.P, ∀ u ∈ C.pool j, ∀ e ∈ entries M.carrier true,
      ∀ e' ∈ entries M.carrier true,
      PairTest f₀ j a u e e' →
      PairTest f₁ j (apply emb.fn a) (remapCondAt P_tag kinds n_ar u)
        (remapEntryAt P_tag kinds n_ar j e) (remapEntryAt P_tag kinds n_ar j e'))
    (hpt_dom : ∀ j ∈ δ, ∀ a ∈ B₀.P, ∀ u ∈ C.pool j, ∀ e e',
      PairTest f₀ j a u e e' →
      e ∈ entries M.carrier true ∧ e' ∈ entries M.carrier true)
    (hincompat_ih : ∀ j (hj : j ∈ δ), ∀ x ∈ (I₀.stage j hj).poset.P,
      ∀ y ∈ (I₀.stage j hj).poset.P, ¬ (I₀.stage j hj).poset.Compat x y →
        ¬ (I₁.stage j hj).poset.Compat
          (apply (remapGraph P_tag kinds n_ar (I₀.stage j hj) (I₁.stage j hj) emb.fn) x)
          (apply (remapGraph P_tag kinds n_ar (I₀.stage j hj) (I₁.stage j hj) emb.fn) y))
    (hred_ih : ∀ j (hj : j ∈ δ), ∀ y ∈ (I₁.stage j hj).poset.P,
      ∃ x ∈ (I₀.stage j hj).poset.P,
        ∀ z ∈ (I₀.stage j hj).poset.P, (I₀.stage j hj).poset.Le z x →
          (I₁.stage j hj).poset.Compat
            (apply (remapGraph P_tag kinds n_ar (I₀.stage j hj) (I₁.stage j hj) emb.fn) z) y) :
    ∀ y ∈ I₁.poset.P, ∃ x ∈ I₀.poset.P,
      ∀ z ∈ I₀.poset.P, I₀.poset.Le z x →
        I₁.poset.Compat (apply (remapGraph P_tag kinds n_ar I₀ I₁ emb.fn) z) y := by
  intro y_tgt hy_tgt
  by_contra hno
  push Not at hno
  have _ : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hpad_m : remapGraph P_tag kinds n_ar I₀ I₁ emb.fn ∈ M.carrier :=
    remapGraph_mem P_tag hkm n_ar I₀ I₁ emb
  -- Step 1: Pick a maximal antichain A of conditions whose remapGraph image is ⊥ y_tgt.
  let BadP (x : ZFSet.{u}) : Prop :=
    ∃ y ∈ I₁.poset.P,
      ZFSet.pair x y ∈ remapGraph P_tag kinds n_ar I₀ I₁ emb.fn ∧
        ¬ I₁.poset.Compat y y_tgt
  have hBadP_def : Definable1 M.carrier BadP := by
    have _ := hpad_m; have _ := TransitiveModel.trans I₁.poset.P_mem hy_tgt
    have _ := I₁.poset.P_mem
    have hcomp_d : Definable2 M.carrier fun p q ↦ I₁.poset.Compat p q := by
      unfold ForcingPoset.Compat; zfdef [CapturePatterns.le_def I₁.poset]
    unfold BadP; zfdef [hcomp_d]
  have hBadP_iff {x : ZFSet.{u}} (hx : x ∈ I₀.poset.P) :
      BadP x ↔
        ¬ I₁.poset.Compat (apply (remapGraph P_tag kinds n_ar I₀ I₁ emb.fn) x) y_tgt := by
    have hpf := remapGraph_func P_tag hkm n_ar I₀ I₁ emb
    constructor
    · rintro ⟨y, -, hxy, hnc⟩; rwa [apply_eq_of_mem (isFunction_of_isFunc hpf) hxy]
    · intro hnc; exact ⟨_, apply_mem_codomain hpf hx, graph hpf hx, hnc⟩
  have hBm : ZFSet.sep BadP I₀.poset.P ∈ M.carrier :=
    sep_mem_of_definable hBadP_def I₀.poset.P_mem
  obtain ⟨A, hA_anti, hA_sub, hA_max⟩ :=
    exists_max_antichain_in_subset I₀.poset hBm ZFSet.sep_subset
  obtain ⟨hAm, hA_ac⟩ := (mem_antichainsIn I₀.poset).mp hA_anti
  have hA_max_all : I₀.poset.IsMaxAntichain A := ⟨⟨fun _ hx ↦ ZFSet.sep_subset (hA_sub hx),
    hA_ac.2⟩, fun x hx ↦ by
      obtain ⟨z, hz, hzx, hzb⟩ := hno x hx
      obtain ⟨a, haA, hc⟩ := hA_max z (ZFSet.mem_sep.mpr ⟨hz, (hBadP_iff hz).mpr hzb⟩)
      obtain ⟨w, hw, hwz, hwa⟩ := hc
      exact ⟨a, haA, w, hw, hwz.trans hzx, hwa⟩⟩
  have hA_cnt : IsCountableIn M.carrier A := hccc A hAm hA_ac
  -- Step 2: Build X = ⋃_{(a, w) ∈ A} dom w and cofinal cut sequence H covering (X ∪ Z) \ ∅.
  let F := ZFSet.sep (fun d ↦ ∃ a ∈ B₀.P, ∃ w ∈ C.pool δ,
    ZFSet.pair a w ∈ A ∧ d = dom w) (powersetIn M.carrier δ)
  have hFm : F ∈ M.carrier := by
    have _ := hAm; have _ := B₀.P_mem; have _ := C.pool_mem I₀.mem
    exact sep_mem_of_definable
      (by zfdef [dom_def (V := M.carrier), dom_internal (V := M.carrier)])
      (powersetIn_mem I₀.mem)
  let X := ZFSet.sUnion F
  have hXm : X ∈ M.carrier := sUnion_mem hFm
  have hX_sub : X ⊆ δ := fun l hl ↦ by
    obtain ⟨d, hd, hld⟩ := ZFSet.mem_sUnion.mp hl
    exact ((mem_powersetIn I₀.mem).mp (ZFSet.sep_subset hd)).2 hld
  have hF_cnt : IsCountableIn M.carrier F := by
    have _ := hAm; have _ := B₀.P_mem; have _ := C.pool_mem I₀.mem
    let Sel (d p : ZFSet.{u}) := ∃ a ∈ B₀.P, ∃ w ∈ C.pool δ, p = ZFSet.pair a w ∧ p ∈ A ∧ d = dom w
    have hSel_d : Definable2 M.carrier Sel := by
      unfold Sel; zfdef [dom_def (V := M.carrier), dom_internal (V := M.carrier)]
    obtain ⟨s, hsm, hsf, hsr⟩ := exists_selector_of_definable hFm hAm hSel_d fun d hd ↦ by
      obtain ⟨-, a, ha, w, hw, hA, heq⟩ := ZFSet.mem_sep.mp hd
      exact ⟨ZFSet.pair a w, hA, a, ha, w, hw, rfl, hA, heq⟩
    refine hasInjectionIn_trans hFm hAm omega_mem
      ⟨s, hsm, hsf, fun d₁ hd₁ d₂ hd₂ p _ h1 h2 ↦ ?_⟩ hA_cnt
    have e1 := apply_eq_of_mem (isFunction_of_isFunc hsf) h1
    have e2 := apply_eq_of_mem (isFunction_of_isFunc hsf) h2
    obtain ⟨_, _, _, _, he1, _, hde1⟩ := hsr d₁ hd₁
    obtain ⟨_, _, _, _, he2, _, hde2⟩ := hsr d₂ hd₂
    have hww : _ = _ := (ZFSet.pair_inj.mp (he1.symm.trans (e1.trans (e2.symm.trans he2)))).2
    rw [hde1, hde2, hww]
  have hX_cnt : IsCountableIn M.carrier X :=
    isCountableIn_sUnion_of_isCountableIn hFm hF_cnt fun d hd ↦ by
      obtain ⟨_, a, -, w, hw, -, rfl⟩ := ZFSet.mem_sep.mp hd
      exact (mem_pool.mp hw).countable
  obtain ⟨Z, hZm, hZ_sub, hZ_cnt, _hZ_cof⟩ := hZ
  have hXZ_m := union_mem hXm hZm
  have hXZ_sub : X ∪ Z ⊆ δ := fun l hl ↦
    (ZFSet.mem_union.mp hl).elim (fun h ↦ hX_sub h) (fun h ↦ hZ_sub h)
  have hXZ_cnt : IsCountableIn M.carrier (X ∪ Z) := isCountableIn_union hXm hZm hX_cnt hZ_cnt
  obtain ⟨x, H, hx_cov⟩ := exists_cuts I₀.mem I₀.ord hlim hzero hXZ_m hXZ_sub hXZ_cnt
  let seq (n : ℕ) : ZFSet.{u} := apply x (zfNat n)
  have hseq (n : ℕ) : seq n ∈ δ := H.inside (zfNat n) (zfNat_mem_omega n)
  have hseq_sub (n : ℕ) : seq n ⊆ seq (n + 1) := H.step (zfNat n) (zfNat_mem_omega n)
  -- Step 3: Reduce y_tgt at cut ∅ and pick t₀' matching u₁ on δ \ ∅ via Valid.guide_mem.
  obtain ⟨a₁, ha₁, u₁, hu₁, rfl⟩ := ZFSet.mem_prod.mp hy_tgt
  have hu₁_0 : restrict u₁ ∅ ∈ C.pool ∅ :=
    mem_pool.mpr ((mem_pool.mp hu₁).cut (I₀.stage ∅ hzero).mem)
  obtain ⟨q₀, hq₀, hred₀⟩ := hred_ih ∅ hzero (ZFSet.pair a₁ (restrict u₁ ∅))
    (ZFSet.pair_mem_prod.mpr ⟨ha₁, hu₁_0⟩)
  have ht₀' : restrict (guide u₁ C.indices) (C.κ \ ∅) ∈ (C.sys.tail (I₀.stage ∅ hzero).mem).P :=
    C.sys.restriction (E := C.κ) (F := C.κ \ ∅) (hE := C.sys.coords)
      (hF := sdiff_mem C.sys.coords (I₀.stage ∅ hzero).mem)
      (System.mono C.sys.coords I₀.sub ((mem_pool.mp hu₁).guide_mem I₀.mem))
  let t₀' := restrict (guide u₁ C.indices) (C.κ \ ∅)
  have hmt₀' : CaptureIteration.Plan.Matches ∅ δ t₀' u₁ C.indices := fun _ hz ↦ by
    obtain ⟨h1, l, hl, m, he⟩ := mem_restrict.mp hz
    exact mem_restrict.mpr ⟨h1, l, ZFSet.mem_sdiff.mpr ⟨I₀.sub (ZFSet.mem_sdiff.mp hl).1,
      (ZFSet.mem_sdiff.mp hl).2⟩, m, he⟩
  -- Step 4: Knaster–Tarski least fixed point W_good of RankStep inside M.carrier.
  let I_empty := I₀.stage ∅ hzero
  let Amb := ZFSet.prod ZFSet.omega.{u}
    (ZFSet.prod I₀.poset.P (C.sys.tail I_empty.mem).P)
  have hAmb_m : Amb ∈ M.carrier :=
    prod_mem hω (prod_mem I₀.poset.P_mem (C.sys.tail I_empty.mem).P_mem)
  let Φ_rel (S z : ZFSet.{u}) : Prop :=
    ∃ n ∈ ZFSet.omega.{u},
      ∃ q ∈ augP C B₀ (apply x n),
      ∃ q₀' ∈ I₀.poset.P, ∃ t₀'' ∈ (C.sys.tail I_empty.mem).P,
        q = ZFSet.pair q₀' t₀'' ∧ z = ZFSet.pair n q ∧
      ∀ q' ∈ augP C B₀ (apply x n), augLe C B₀ f₀ (apply x n) q' q →
        ∃ q'' ∈ augP C B₀ (apply x n), augLe C B₀ f₀ (apply x n) q'' q' ∧
        ∃ b'' ∈ B₀.P, ∃ r'' ∈ C.pool (apply x n), ∃ w'' ∈ C.tails (apply x n),
          q'' = ZFSet.pair (ZFSet.pair b'' r'') w'' ∧
          ((∃ a ∈ B₀.P, ∃ w ∈ C.pool δ, ZFSet.pair a w ∈ A ∧
              augLe C B₀ f₀ (apply x n) (ZFSet.pair (ZFSet.pair b'' r'') ∅)
                (ZFSet.pair (ZFSet.pair a (restrict w (apply x n))) ∅) ∧
              CaptureIteration.Plan.Matches (apply x n) δ w'' w C.indices) ∨
           (∃ b ∈ B₀.P, ∃ r ∈ C.pool (apply x (insert n n)),
              augLe C B₀ f₀ (apply x n) (ZFSet.pair (ZFSet.pair b (restrict r (apply x n))) ∅)
                (ZFSet.pair (ZFSet.pair b'' r'') ∅) ∧
              CaptureIteration.Plan.Matches (apply x n) (apply x (insert n n)) w'' r C.indices ∧
              ZFSet.pair (insert n n)
                (ZFSet.pair (ZFSet.pair b r) (restrict w'' (C.κ \ apply x (insert n n)))) ∈ S))
  have hΦ_def : Definable2 M.carrier Φ_rel := by
    have _ := H.mem; have _ := hAm; have _ := B₀.P_mem; have _ := C.pool_mem I₀.mem
    have _ := I₀.book; have _ := I₀.mem; have _ := C.sys.coords
    have _ := I₀.poset.P_mem; have _ := (C.sys.tail I_empty.mem).P_mem
    have _ := hω
    have h_app_d := CaptureVertices.def_app (V := M.carrier)
    have h_app_m := @CaptureVertices.app_mem M.carrier _
    have h_next_m : ∀ n ∈ M.carrier, insert n n ∈ M.carrier := next_mem
    have h_augP_m : ∀ j ∈ M.carrier, augP C B₀ j ∈ M.carrier := fun _ hj ↦ augP_mem hj
    unfold Φ_rel
    bookdef [h_app_d, h_app_m, next_def (V := M.carrier), h_next_m,
      def_augP C B₀, h_augP_m, def_augLe I₀.book,
      C.pool_def, C.pool_internal, C.tails_def, C.tails_internal,
      def_matches_plr C, def_pair_le_res_plr C B₀ I₀.book,
      def_le_at_plr C B₀ I₀.book,
      diff_def (V := M.carrier), diff_internal (V := M.carrier),
      restrict_def (V := M.carrier), restrict_internal (V := M.carrier)]
  have hΦ_mono : ∀ {S₁ S₂ z}, S₁ ⊆ S₂ → Φ_rel S₁ z → Φ_rel S₂ z := by
    intro S₁ S₂ z hsub ⟨n, hn, q, hq, q₀', hq₀', t₀'', ht₀'', hqq, hzq, hall⟩
    refine ⟨n, hn, q, hq, q₀', hq₀', t₀'', ht₀'', hqq, hzq, fun q' hq' hle ↦ ?_⟩
    obtain ⟨q'', hq'', hle'', b'', hb'', r'', hr'', w'', hw'', hq''e, hbr⟩ := hall q' hq' hle
    exact ⟨q'', hq'', hle'', b'', hb'', r'', hr'', w'', hw'', hq''e,
      hbr.imp id fun ⟨b, hb, r, hr, hlr, hmt, hmem⟩ ↦ ⟨b, hb, r, hr, hlr, hmt, hsub hmem⟩⟩
  let W_good := ZFSet.sep
    (fun z ↦ ∀ S ∈ powersetIn M.carrier Amb, (∀ z' ∈ Amb, Φ_rel S z' → z' ∈ S) → z ∈ S) Amb
  have hWg_m : W_good ∈ M.carrier := by
    have _ := hAmb_m; have _ := powersetIn_mem hAmb_m
    exact sep_mem_of_definable (by zfdef [hΦ_def]) hAmb_m
  have hWg_sub : W_good ⊆ Amb := ZFSet.sep_subset
  have hWg_closed : ∀ z ∈ Amb, Φ_rel W_good z → z ∈ W_good := fun z hz hΦ ↦
    ZFSet.mem_sep.mpr ⟨hz, fun S hS hSc ↦
      have hsub : W_good ⊆ S := fun w hw ↦ (ZFSet.mem_sep.mp hw).2 S hS hSc
      hSc z hz (hΦ_mono hsub hΦ)⟩
  have hWg_least : ∀ z ∈ W_good, Φ_rel W_good z := by
    let W' := ZFSet.sep (fun z ↦ Φ_rel W_good z) Amb
    have hW'_m : W' ∈ M.carrier := sep_mem_of_definable (by zfdef [hΦ_def]) hAmb_m
    have hW'_pow : W' ∈ powersetIn M.carrier Amb :=
      (mem_powersetIn hAmb_m).mpr ⟨hW'_m, ZFSet.sep_subset⟩
    have hW'_cl : ∀ z ∈ Amb, Φ_rel W' z → z ∈ W' := fun z hz hΦ ↦
      ZFSet.mem_sep.mpr ⟨hz, hΦ_mono (fun w hw ↦ hWg_closed w (ZFSet.sep_subset hw)
        (ZFSet.mem_sep.mp hw).2) hΦ⟩
    intro z hz
    exact (ZFSet.mem_sep.mp ((ZFSet.mem_sep.mp hz).2 W' hW'_pow hW'_cl)).2
  have hWg_down : ∀ {m q q' q₀' t₀''}, m ∈ ZFSet.omega.{u} →
      ZFSet.pair m q ∈ W_good →
      q' ∈ augP C B₀ (apply x m) →
      q' = ZFSet.pair q₀' t₀'' → q₀' ∈ I₀.poset.P → t₀'' ∈ (C.sys.tail I_empty.mem).P →
      augLe C B₀ f₀ (apply x m) q' q →
      ZFSet.pair m q' ∈ W_good := by
    intro m q q' q₀' t₀'' hm hmem hq' hq'eq hq₀' ht₀'' hle
    obtain ⟨m', _, q₁, _, _, _, _, _, _, heq, hall⟩ := hWg_least _ hmem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    refine hWg_closed _ (ZFSet.pair_mem_prod.mpr
      ⟨hm, hq'eq ▸ ZFSet.pair_mem_prod.mpr ⟨hq₀', ht₀''⟩⟩)
      ⟨m, hm, q', hq', q₀', hq₀', t₀'', ht₀'', hq'eq, rfl, fun r hr hrl ↦ ?_⟩
    let I_m := I₀.stage (apply x m) (H.inside m hm)
    exact hall r hr (I_m.augLe_iff.mpr ((I_m.augLe_iff.mp hrl).trans (I_m.augLe_iff.mp hle)))
  -- Step 5: Define S_reach ∈ M.carrier and prove W_good ⊆ S_reach in one line.
  let S_reach_real := ZFSet.sep (fun z ↦
    ∃ n ∈ ZFSet.omega.{u}, ∃ q ∈ I₀.poset.P, ∃ t ∈ (C.sys.tail I_empty.mem).P,
      z = ZFSet.pair n (ZFSet.pair q t) ∧
      ∀ a' ∈ B₁.P, ∀ u' ∈ C.pool δ,
        (∃ b ∈ B₀.P, ∃ r ∈ C.pool δ, q = ZFSet.pair b r ∧
          ∃ c' ∈ B₁.P, ∃ s' ∈ C.pool (apply x n),
            augLe C B₁ f₁ (apply x n)
              (ZFSet.pair (ZFSet.pair c' s') ∅)
              (ZFSet.pair (ZFSet.pair (apply emb.fn b)
                (restrict (remapCondAt P_tag kinds n_ar r) (apply x n))) ∅) ∧
            augLe C B₁ f₁ (apply x n)
              (ZFSet.pair (ZFSet.pair c' s') ∅)
              (ZFSet.pair (ZFSet.pair a' (restrict u' (apply x n))) ∅)) →
        CaptureIteration.Plan.Matches (apply x n) δ t u' C.indices →
        ∃ w_A ∈ A, I₁.poset.Compat
          (apply (remapGraph P_tag kinds n_ar I₀ I₁ emb.fn) w_A)
          (ZFSet.pair a' u')) Amb
  have hSr_m : S_reach_real ∈ M.carrier :=
    sep_mem_of_definable (def_S_reach_plr P_tag hkm n_ar I₀ I₁ emb H.mem hAm hzero) hAmb_m
  have hSr_closed : ∀ z ∈ Amb, Φ_rel S_reach_real z → z ∈ S_reach_real := by
    intro z hz ⟨n, hn, q, hq, q₀', hq₀', t₀'', ht₀'', hqq, hzq, hall⟩
    have hlo_d := H.inside n hn
    have hhi_d := H.inside _ (next_nat hn)
    have hstep_n := H.step n hn
    let I_n := I₀.stage (apply x n) hlo_d
    let J_n := I₀.stage (apply x (insert n n)) hhi_d
    let I₁_n := I₁.stage (apply x n) hlo_d
    let J₁_n := I₁.stage (apply x (insert n n)) hhi_d
    refine ZFSet.mem_sep.mpr ⟨hz, n, hn, q₀', hq₀', t₀'', ht₀'', by rw [hzq, hqq], ?_⟩
    intro a' ha' u' hu' ⟨b₀, hb₀, r₀, hr₀, hq₀_eq, c', hc', s', hs', hle_emb, hle_u⟩ hmt_u
    have hq_pair := hqq ▸ hq
    obtain ⟨q₀_v, hq₀_in, t₀_v, ht₀_in, hpeq⟩ := ZFSet.mem_prod.mp hq_pair
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
    obtain ⟨b₀_v, hb₀_in, r₀_v, hr₀_in, hr₀_eq⟩ := ZFSet.mem_prod.mp hq₀_in
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hq₀_eq.symm.trans hr₀_eq)
    subst hq₀_eq
    have hrem_r₀ : remapCondAt P_tag kinds n_ar r₀ ∈ C.pool (apply x n) :=
      mem_pool.mpr (valid_remapCondAt P_tag hkm n_ar (mem_pool.mp hr₀_in) I_n.mem)
    have hro_eq : restrict (remapCondAt P_tag kinds n_ar r₀) (apply x n) =
        remapCondAt P_tag kinds n_ar r₀ := (mem_pool.mp hrem_r₀).cut_eq (fun _ h ↦ h)
    rw [hro_eq] at hle_emb
    have hle_emb' : I₁_n.poset.Le (ZFSet.pair c' s')
        (ZFSet.pair (apply emb.fn b₀) (remapCondAt P_tag kinds n_ar r₀)) :=
      (pairPoset_le_iff_augLe (I := I₁_n)
        (ZFSet.pair_mem_prod.mpr ⟨hc', hs'⟩)
        (ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain emb.isFunc hb₀, hrem_r₀⟩)).mpr hle_emb
    have hle_u' : I₁_n.poset.Le (ZFSet.pair c' s')
        (ZFSet.pair a' (restrict u' (apply x n))) :=
      (pairPoset_le_iff_augLe (I := I₁_n)
        (ZFSet.pair_mem_prod.mpr ⟨hc', hs'⟩)
        (ZFSet.pair_mem_prod.mpr ⟨ha', mem_pool.mpr ((mem_pool.mp hu').cut I_n.mem)⟩)).mpr hle_u
    -- Reduce (c', s') in I_n to x_p, show x_p compat q₀' via hincompat_ih, take q_r ≤ x_p, q₀'.
    obtain ⟨x_p, hx_p, hred_p⟩ := hred_ih _ hlo_d (ZFSet.pair c' s')
      (ZFSet.pair_mem_prod.mpr ⟨hc', hs'⟩)
    have hcomp_emb_x : I₁_n.poset.Compat
        (apply (remapGraph P_tag kinds n_ar I_n I₁_n emb.fn) x_p)
        (apply (remapGraph P_tag kinds n_ar I_n I₁_n emb.fn) (ZFSet.pair b₀ r₀)) := by
      obtain ⟨w, hw, hw1, hw2⟩ := hred_p x_p hx_p (I_n.poset.le_refl _ hx_p)
      rw [apply_remapGraph P_tag hkm n_ar I_n I₁_n emb hb₀ hr₀_in]
      exact ⟨w, hw, hw1, hw2.trans hle_emb'⟩
    have hcomp_x : I_n.poset.Compat x_p (ZFSet.pair b₀ r₀) := by
      by_contra hnc
      exact hincompat_ih _ hlo_d x_p hx_p _ hq₀_in hnc hcomp_emb_x
    obtain ⟨q_r, hq_r, hqr_x, hqr_q0⟩ := hcomp_x
    obtain ⟨q'', hq'', hq''q, b'', hb'', r'', hr'', w'', hw'', hq''e, hbr⟩ :=
      hall (ZFSet.pair q_r t₀'') (ZFSet.pair_mem_prod.mpr ⟨hq_r, ht₀_in⟩)
        (hqq ▸ I_n.augLe_iff.mpr (prodPoset_le_iff.mpr
          ⟨hqr_q0, (C.sys.tail I_n.mem).le_refl _ ht₀_in⟩))
    subst hq''e
    have haug_le : I_n.augmented.Le (ZFSet.pair (ZFSet.pair b'' r'') w'')
        (ZFSet.pair q_r t₀'') := I_n.augLe_iff.mp hq''q
    have hbr_le_x : I_n.poset.Le (ZFSet.pair b'' r'') x_p :=
      (prodPoset_le_iff.mp haug_le).1.trans hqr_x
    have hw''_sub : t₀'' ⊆ w'' :=
      (System.le_iff.mp (prodPoset_le_iff.mp haug_le).2).2.2
    rcases hbr with ⟨aA, haA, wA, hwA, hA_mem, hle_A, hmt_A⟩ |
                    ⟨b, hb, r, hr, hle_step, hmt_step, hmem_S⟩
    · have hle_A' : I_n.poset.Le (ZFSet.pair b'' r'')
          (ZFSet.pair aA (restrict wA (apply x n))) :=
        (prodPoset_le_iff.mp (I_n.augLe_iff.mp hle_A)).1
      obtain ⟨c_r, hc_r, hcr_emb, hcr_cs⟩ :=
        hred_p (ZFSet.pair b'' r'') (ZFSet.pair_mem_prod.mpr ⟨hb'', hr''⟩) hbr_le_x
      rw [apply_remapGraph P_tag hkm n_ar I_n I₁_n emb hb'' hr''] at hcr_emb
      have hres_wA : restrict wA (apply x n) ∈ C.pool (apply x n) :=
        mem_pool.mpr ((mem_pool.mp hwA).cut I_n.mem)
      have hrem_r'' := mem_pool.mpr (valid_remapCondAt P_tag hkm n_ar (mem_pool.mp hr'') I_n.mem)
      have hrem_wA_n := mem_pool.mpr
        (valid_remapCondAt P_tag hkm n_ar (mem_pool.mp hres_wA) I_n.mem)
      have hrem_wA := mem_pool.mpr (valid_remapCondAt P_tag hkm n_ar (mem_pool.mp hwA) I₀.mem)
      have hpad_le : I₁_n.poset.Le
          (ZFSet.pair (apply emb.fn b'') (remapCondAt P_tag kinds n_ar r''))
          (ZFSet.pair (apply emb.fn aA)
            (restrict (remapCondAt P_tag kinds n_ar wA) (apply x n))) := by
        obtain ⟨_, _, _, _, hba, hdom_e, hpt_e⟩ := I_n.le_iff.mp hle_A'
        rw [restrict_remapCondAt P_tag kinds n_ar (mem_pool.mp hwA).fn (j := apply x n)]
        refine I₁_n.le_iff.mpr
          ⟨apply_mem_codomain emb.isFunc hb'', hrem_r'',
           apply_mem_codomain emb.isFunc haA, hrem_wA_n,
           emb.mono b'' hb'' aA haA hba, fun l hl ↦ ?_, fun l hl ↦ ?_⟩
        · rw [dom_remapCondAt P_tag kinds n_ar (mem_pool.mp hr'').fn]
          rw [dom_remapCondAt P_tag kinds n_ar (mem_pool.mp hres_wA).fn] at hl
          exact hdom_e hl
        · rw [dom_remapCondAt P_tag kinds n_ar (mem_pool.mp hres_wA).fn] at hl
          have hlr := hdom_e hl
          have hlδ := I₀.ord.isTransitive _ hlo_d ((mem_pool.mp hres_wA).bound hl)
          have hrl_m : restrict r'' l ∈ C.pool l :=
            mem_pool.mpr ((mem_pool.mp hr'').cut (TransitiveModel.trans I₀.mem hlδ))
          have ht := hpt_e l hl
          obtain ⟨he, he'⟩ := hpt_dom l hlδ b'' hb'' (restrict r'' l) hrl_m _ _ ht
          rw [restrict_remapCondAt P_tag kinds n_ar (mem_pool.mp hr'').fn (j := l),
              apply_remapCondAt P_tag kinds n_ar (mem_pool.mp hr'').fn hlr,
              apply_remapCondAt P_tag kinds n_ar (mem_pool.mp hres_wA).fn hl]
          exact hmono l hlδ b'' hb'' (restrict r'' l) hrl_m _ he _ he' ht
      have hcomp_j : I₁_n.poset.Compat
          (ZFSet.pair (apply emb.fn aA) (restrict (remapCondAt P_tag kinds n_ar wA) (apply x n)))
          (ZFSet.pair a' (restrict u' (apply x n))) :=
        ⟨c_r, hc_r, hcr_emb.trans hpad_le, hcr_cs.trans hle_u'⟩
      have hag : ∀ l x₁ x₂, l ∉ apply x n →
          ZFSet.pair l x₁ ∈ guide (remapCondAt P_tag kinds n_ar wA) C.indices →
          ZFSet.pair l x₂ ∈ guide u' C.indices → x₁ = x₂ := by
        intro l x₁ x₂ hnl h1 h2
        rw [guide_remapCondAt P_tag kinds n_ar (mem_pool.mp hwA)] at h1
        obtain ⟨_, ξ₁, hξ₁⟩ := pair_mem_guide.mp h1
        obtain ⟨_, ξ₂, hξ₂⟩ := pair_mem_guide.mp h2
        have ht1 : ZFSet.pair l x₁ ∈ w'' := hmt_A (mem_restrict.mpr
          ⟨h1, l, ZFSet.mem_sdiff.mpr ⟨(mem_pool.mp hwA).bound (mem_dom.mpr ⟨_, hξ₁⟩), hnl⟩,
            x₁, rfl⟩)
        have ht2 : ZFSet.pair l x₂ ∈ w'' := hw''_sub (hmt_u (mem_restrict.mpr
          ⟨h2, l, ZFSet.mem_sdiff.mpr ⟨(mem_pool.mp hu').bound (mem_dom.mpr ⟨_, hξ₂⟩), hnl⟩,
            x₂, rfl⟩))
        have hw''_p : w'' ∈ (C.sys.tail I_n.mem).P := hw''
        exact (C.sys.function (System.mem_poset.mp hw''_p).1).2 l x₁ x₂ ht1 ht2
      refine ⟨ZFSet.pair aA wA, hA_mem, ?_⟩
      rw [apply_remapGraph P_tag hkm n_ar I₀ I₁ emb haA hwA]
      exact I₁.compat_of_prefix_compat hlo_d (apply_mem_codomain emb.isFunc haA) ha'
        (mem_pool.mp hrem_wA) (mem_pool.mp hu') hag hcomp_j
    · obtain ⟨_, n', _, q₁, hq₁, t₁, ht₁, heq_pair, hSr_next⟩ := ZFSet.mem_sep.mp hmem_S
      obtain ⟨rfl, hqt⟩ := ZFSet.pair_inj.mp heq_pair
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hqt
      have hle_s' : I_n.poset.Le
          (ZFSet.pair b (restrict r (apply x n))) (ZFSet.pair b'' r'') :=
        (prodPoset_le_iff.mp (I_n.augLe_iff.mp hle_step)).1
      obtain ⟨c_r, hc_r, hcr_emb, hcr_cs⟩ := hred_p
        (ZFSet.pair b (restrict r (apply x n)))
        (ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr ((mem_pool.mp hr).cut I_n.mem)⟩)
        (hle_s'.trans hbr_le_x)
      rw [apply_remapGraph P_tag hkm n_ar I_n I₁_n emb hb
        (mem_pool.mpr ((mem_pool.mp hr).cut I_n.mem))] at hcr_emb
      have hrem_r := mem_pool.mpr (valid_remapCondAt P_tag hkm n_ar (mem_pool.mp hr) J_n.mem)
      have hcomp_n : I₁_n.poset.Compat
          (ZFSet.pair (apply emb.fn b) (restrict (remapCondAt P_tag kinds n_ar r) (apply x n)))
          (ZFSet.pair a' (restrict u' (apply x n))) :=
        ⟨c_r, hc_r, by rwa [restrict_remapCondAt P_tag kinds n_ar (mem_pool.mp hr).fn
          (j := apply x n)], hcr_cs.trans hle_u'⟩
      have hag_s : ∀ l x₁ x₂, l ∉ apply x n →
          ZFSet.pair l x₁ ∈ guide (remapCondAt P_tag kinds n_ar r) C.indices →
          ZFSet.pair l x₂ ∈ guide (restrict u' (apply x (insert n n))) C.indices → x₁ = x₂ := by
        intro l x₁ x₂ hnl h1 h2
        rw [guide_remapCondAt P_tag kinds n_ar (mem_pool.mp hr)] at h1
        obtain ⟨hy₂, ξ₂, hξ₂⟩ := pair_mem_guide.mp h2
        obtain ⟨_, ξ₁, hξ₁⟩ := pair_mem_guide.mp h1
        have ht1 : ZFSet.pair l x₁ ∈ w'' := hmt_step (mem_restrict.mpr
          ⟨h1, l, ZFSet.mem_sdiff.mpr ⟨(mem_pool.mp hr).bound (mem_dom.mpr ⟨_, hξ₁⟩), hnl⟩,
            x₁, rfl⟩)
        have ht2 : ZFSet.pair l x₂ ∈ w'' := hw''_sub (hmt_u (mem_restrict.mpr
          ⟨pair_mem_guide.mpr ⟨hy₂, ξ₂, (mem_restrict.mp hξ₂).1⟩,
           l, ZFSet.mem_sdiff.mpr ⟨(mem_pool.mp hu').bound
            (mem_dom.mpr ⟨_, (mem_restrict.mp hξ₂).1⟩), hnl⟩, x₂, rfl⟩))
        have hw''_p : w'' ∈ (C.sys.tail I_n.mem).P := hw''
        exact (C.sys.function (System.mem_poset.mp hw''_p).1).2 l x₁ x₂ ht1 ht2
      have hcomp_next : J₁_n.poset.Compat
          (ZFSet.pair (apply emb.fn b) (remapCondAt P_tag kinds n_ar r))
          (ZFSet.pair a' (restrict u' (apply x (insert n n)))) := by
        have htri : apply x n ∈ apply x (insert n n) ∨ apply x n = apply x (insert n n) := by
          rcases (I₀.ord.mem hlo_d).mem_trichotomous (I₀.ord.mem hhi_d) with h | h | h
          · exact .inl h
          · exact .inr h
          · exact (ZFSet.mem_irrefl _ (hstep_n h)).elim
        rcases htri with hlt | heq
        · exact J₁_n.compat_of_prefix_compat hlt
            (apply_mem_codomain emb.isFunc hb) ha' (mem_pool.mp hrem_r)
            ((mem_pool.mp hu').cut J_n.mem) hag_s
            (by rwa [restrict_idemp_plr hstep_n])
        · have hr_eq : restrict (remapCondAt P_tag kinds n_ar r) (apply x n) =
              remapCondAt P_tag kinds n_ar r :=
            (mem_pool.mp hrem_r).cut_eq (by rw [heq])
          rw [hr_eq] at hcomp_n
          have hst : J₁_n.poset = I₁_n.poset := by
            congr 1; exact heq.symm
          rw [hst, ← heq]; exact hcomp_n
      obtain ⟨p_next, hp_next, hp_next_b, hp_next_u⟩ := hcomp_next
      obtain ⟨c₁, hc₁, s₁, hs₁, rfl⟩ := ZFSet.mem_prod.mp hp_next
      refine hSr_next a' ha' u' hu'
        ⟨b, hb, r, mem_pool.mpr ((mem_pool.mp hr).mono (I₀.ord.isTransitive _ hhi_d)), rfl,
         c₁, hc₁, s₁, hs₁,
         (by
           rw [(mem_pool.mp hrem_r).cut_eq (fun _ h ↦ h)]
           exact (pairPoset_le_iff_augLe (I := J₁_n)
             (ZFSet.pair_mem_prod.mpr ⟨hc₁, hs₁⟩)
             (ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain emb.isFunc hb, hrem_r⟩)).mp
             hp_next_b),
         (pairPoset_le_iff_augLe (I := J₁_n)
           (ZFSet.pair_mem_prod.mpr ⟨hc₁, hs₁⟩)
           (ZFSet.pair_mem_prod.mpr ⟨ha', mem_pool.mpr ((mem_pool.mp hu').cut J_n.mem)⟩)).mp
           hp_next_u⟩ ?_
      intro y hy
      obtain ⟨hyg, l, hl, m, rfl⟩ := mem_restrict.mp hy
      have hli := ZFSet.mem_sdiff.mp hl
      have h1 : ZFSet.pair l m ∈ w'' := hw''_sub (hmt_u (mem_restrict.mpr
        ⟨hyg, l, ZFSet.mem_sdiff.mpr ⟨hli.1, fun hln ↦ hli.2 (hstep_n hln)⟩, m, rfl⟩))
      have hw''_p : w'' ∈ (C.sys.tail I_n.mem).P := hw''
      exact mem_restrict.mpr ⟨h1, l, ZFSet.mem_sdiff.mpr
        ⟨C.sys.dom_subset (System.mem_poset.mp hw''_p).1 (mem_dom.mpr ⟨m, h1⟩),
         hli.2⟩, m, rfl⟩
  -- Step 6: Case split on whether (∅, (q₀, t₀')) ∈ W_good.
  by_cases h0_in : ZFSet.pair ∅ (ZFSet.pair q₀ t₀') ∈ W_good
  · have hmem := (ZFSet.mem_sep.mp h0_in).2 S_reach_real
      ((mem_powersetIn hAmb_m).mpr ⟨hSr_m, ZFSet.sep_subset⟩) hSr_closed
    obtain ⟨_, n, hn, q, hq, t, ht, heq, hSr⟩ := ZFSet.mem_sep.mp hmem
    obtain ⟨hn0, hqt⟩ := ZFSet.pair_inj.mp heq
    subst hn0; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hqt
    obtain ⟨b₀, hb₀, r₀, hr₀, hq₀_eq⟩ := ZFSet.mem_prod.mp hq₀
    obtain ⟨p₀, hp₀, hp₀_b, hp₀_u⟩ := hred₀ q₀ hq₀ (I_empty.poset.le_refl q₀ hq₀)
    obtain ⟨c₀, hc₀, s₀, hs₀, rfl⟩ := ZFSet.mem_prod.mp hp₀
    rw [hq₀_eq] at hp₀_b
    rw [apply_remapGraph P_tag hkm n_ar I_empty (I₁.stage ∅ hzero) emb hb₀ hr₀] at hp₀_b
    have hrem_r₀ := mem_pool.mpr (valid_remapCondAt P_tag hkm n_ar (mem_pool.mp hr₀) I_empty.mem)
    have h0d := H.inside ∅ hn
    have ⟨wA, hwA, hcomp⟩ := hSr a₁ ha₁ u₁ hu₁
      ⟨b₀, hb₀, r₀, mem_pool.mpr ((mem_pool.mp hr₀).mono (I₀.ord.isTransitive _ hzero)), hq₀_eq,
       c₀, hc₀, s₀, by rwa [H.first],
       by
         rw [H.first, (mem_pool.mp hrem_r₀).cut_eq (fun _ h ↦ h)]
         exact (pairPoset_le_iff_augLe (I := I₁.stage ∅ hzero)
           (ZFSet.pair_mem_prod.mpr ⟨hc₀, hs₀⟩)
           (ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain emb.isFunc hb₀, hrem_r₀⟩)).mp hp₀_b,
       by
         rw [H.first]
         exact (pairPoset_le_iff_augLe (I := I₁.stage ∅ hzero)
           (ZFSet.pair_mem_prod.mpr ⟨hc₀, hs₀⟩)
           (ZFSet.pair_mem_prod.mpr ⟨ha₁, hu₁_0⟩)).mp hp₀_u⟩
      (by rw [H.first]; exact hmt₀')
    exact (hBadP_iff (ZFSet.sep_subset (hA_sub hwA))).mp (ZFSet.mem_sep.mp (hA_sub hwA)).2 hcomp
  -- Step 7: Otherwise fuse Q_n (failure of RankStep) along H to contradict maximality of A.
  · let Q_n (n : ZFSet.{u}) : ZFSet.{u} :=
      ZFSet.pairSep (fun q _ ↦
        ∀ q'' ∈ augP C B₀ (apply x n), augLe C B₀ f₀ (apply x n) q'' q →
        ∀ b'' ∈ B₀.P, ∀ r'' ∈ C.pool (apply x n), ∀ w'' ∈ C.tails (apply x n),
          q'' = ZFSet.pair (ZFSet.pair b'' r'') w'' →
          (¬ ∃ a ∈ B₀.P, ∃ w ∈ C.pool δ, ZFSet.pair a w ∈ A ∧
              augLe C B₀ f₀ (apply x n) (ZFSet.pair (ZFSet.pair b'' r'') ∅)
                (ZFSet.pair (ZFSet.pair a (restrict w (apply x n))) ∅) ∧
              CaptureIteration.Plan.Matches (apply x n) δ w'' w C.indices) ∧
          (¬ ∃ b ∈ B₀.P, ∃ r ∈ C.pool (apply x (insert n n)),
              augLe C B₀ f₀ (apply x n) (ZFSet.pair (ZFSet.pair b (restrict r (apply x n))) ∅)
                (ZFSet.pair (ZFSet.pair b'' r'') ∅) ∧
              CaptureIteration.Plan.Matches (apply x n) (apply x (insert n n)) w'' r C.indices ∧
              ZFSet.pair (insert n n)
                (ZFSet.pair (ZFSet.pair b r) (restrict w'' (C.κ \ apply x (insert n n)))) ∈
                W_good))
        (augP C B₀ (apply x n)) {∅}
    let QN (n q : ZFSet.{u}) : Prop :=
      ∀ q'' ∈ augP C B₀ (apply x n), augLe C B₀ f₀ (apply x n) q'' q →
      ∀ b'' ∈ B₀.P, ∀ r'' ∈ C.pool (apply x n), ∀ w'' ∈ C.tails (apply x n),
        q'' = ZFSet.pair (ZFSet.pair b'' r'') w'' →
        (¬ ∃ a ∈ B₀.P, ∃ w ∈ C.pool δ, ZFSet.pair a w ∈ A ∧
            augLe C B₀ f₀ (apply x n) (ZFSet.pair (ZFSet.pair b'' r'') ∅)
              (ZFSet.pair (ZFSet.pair a (restrict w (apply x n))) ∅) ∧
            CaptureIteration.Plan.Matches (apply x n) δ w'' w C.indices) ∧
        (¬ ∃ b ∈ B₀.P, ∃ r ∈ C.pool (apply x (insert n n)),
            augLe C B₀ f₀ (apply x n) (ZFSet.pair (ZFSet.pair b (restrict r (apply x n))) ∅)
              (ZFSet.pair (ZFSet.pair b'' r'') ∅) ∧
            CaptureIteration.Plan.Matches (apply x n) (apply x (insert n n)) w'' r C.indices ∧
            ZFSet.pair (insert n n)
              (ZFSet.pair (ZFSet.pair b r) (restrict w'' (C.κ \ apply x (insert n n)))) ∈
              W_good)
    have hQn_pred : Definable2 M.carrier QN := def_Qn_pred_plr I₀ H.mem hAm hWg_m
    have hQn_mem : ∀ n ∈ M.carrier, Q_n n ∈ M.carrier := fun n hn ↦ by
      have _ := H.mem
      refine pairSep_mem (by zfdef [hQn_pred]) (augP_mem (CaptureVertices.app_mem _ H.mem _ hn))
        (singleton_mem (empty_mem M.carrier))
    have hQn_def : Definable2 M.carrier fun y n ↦ y = Q_n n := by
      have _ := H.mem
      have h_app_d := CaptureVertices.def_app (V := M.carrier)
      have h_app_m := @CaptureVertices.app_mem M.carrier _
      have h_augP_m : ∀ j ∈ M.carrier, augP C B₀ j ∈ M.carrier := fun _ hj ↦ augP_mem hj
      have h : Definable2 M.carrier fun y n ↦ ∀ z ∈ M.carrier, z ∈ y ↔
          ∃ q ∈ augP C B₀ (apply x n), ∃ t ∈ ({∅} : ZFSet.{u}), z = ZFSet.pair q t ∧ QN n q := by
        have hM : M.carrier.Nonempty := ⟨∅, empty_mem M.carrier⟩
        have hxm : x ∈ M.carrier := H.mem
        have h_aug_mem : Definable2 M.carrier fun n q ↦ q ∈ augP C B₀ (apply x n) := by
          have hd : Definable2 M.carrier fun P j ↦ P = augP C B₀ j := def_augP C B₀
          have h1 : Definable2 M.carrier fun n q ↦
              ∃ j ∈ M.carrier, j = apply x n ∧ ∃ P ∈ M.carrier, P = augP C B₀ j ∧ q ∈ P :=
            DefinablePred.ex' ((h_app_d.app (.var 0) (.const hxm) (.var 1)).and
              (DefinablePred.ex' ((hd.app (.var 0) (.var 1)).and
                (DefinablePred.mem hM 3 0))))
          exact h1.of_iff fun ρ hρ ↦ by
            have hj := CaptureVertices.app_mem _ hxm _ (hρ 0)
            have hP := h_augP_m _ hj
            exact ⟨fun ⟨_, _, he1, _, _, he2, hm⟩ ↦ by dsimp only; rwa [← he1, ← he2],
              fun hm ↦ ⟨_, hj, rfl, _, hP, rfl, hm⟩⟩
        have hpair : Definable3 M.carrier fun z q t ↦ z = ZFSet.pair q t := by zfdef
        have h_body : Definable3 M.carrier fun y n z ↦
            z ∈ y ↔ ∃ q ∈ M.carrier, q ∈ augP C B₀ (apply x n) ∧
              ∃ t ∈ ({∅} : ZFSet.{u}), z = ZFSet.pair q t ∧ QN n q := by
          have hsing : ({∅} : ZFSet.{u}) ∈ M.carrier := singleton_mem (empty_mem M.carrier)
          have h_t : DefinablePred M.carrier fun ρ ↦
              ∃ t ∈ M.carrier, t ∈ ({∅} : ZFSet.{u}) ∧ ρ 3 = ZFSet.pair (ρ 0) t ∧
                QN (ρ 2) (ρ 0) :=
            DefinablePred.ex' ((DefinablePred.mem_const hsing 0).and
              ((hpair.app (.var 4) (.var 1) (.var 0)).and
                (hQn_pred.app (.var 3) (.var 1))))
          have h_t' : DefinablePred M.carrier fun ρ ↦
              ∃ t ∈ ({∅} : ZFSet.{u}), ρ 3 = ZFSet.pair (ρ 0) t ∧ QN (ρ 2) (ρ 0) :=
            h_t.of_iff fun _ _ ↦
              ⟨fun ⟨t, _, h1, h2⟩ ↦ ⟨t, h1, h2⟩,
               fun ⟨t, h1, h2⟩ ↦ ⟨t, TransitiveModel.trans hsing h1, h1, h2⟩⟩
          exact (DefinablePred.iff (DefinablePred.mem hM 2 0)
            (DefinablePred.ex' ((h_aug_mem.app (.var 2) (.var 0)).and h_t'))).of_iff
              fun _ _ ↦ Iff.rfl
        have h_all : Definable2 M.carrier fun y n ↦
            ∀ z ∈ M.carrier, z ∈ y ↔ ∃ q ∈ M.carrier, q ∈ augP C B₀ (apply x n) ∧
              ∃ t ∈ ({∅} : ZFSet.{u}), z = ZFSet.pair q t ∧ QN n q :=
          DefinablePred.all' (h_body.reindex (fun | 0 => 1 | 1 => 2 | _ => 0))
        refine h_all.of_iff fun ρ hρ ↦ forall₂_congr fun z _ ↦
          iff_congr Iff.rfl (exists_congr fun q ↦ ⟨fun ⟨_, h1, h2⟩ ↦ ⟨h1, h2⟩,
            fun ⟨h1, h2⟩ ↦ ⟨TransitiveModel.trans (h_augP_m _
              (CaptureVertices.app_mem _ hxm _ (hρ 1))) h1, h1, h2⟩⟩)
      exact h.of_iff fun ρ hρ ↦ by
        change _ ↔ ρ 0 = Q_n (ρ 1)
        rw [internal_ext (hρ 0) (hQn_mem (ρ 1) (hρ 1))]
        exact forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ZFSet.mem_pairSep.symm
    have hQn_code : ∀ n, ∀ hn : n ∈ ZFSet.omega.{u},
        Code (I₀.stage _ (H.inside n hn)).augmented {∅} (Q_n n) := fun n hn ↦ by
      let I_n := I₀.stage _ (H.inside n hn)
      refine ⟨hQn_mem n (TransitiveModel.trans hω hn), ?_, fun p₁ p₂ t' hle hat ↦ ?_⟩
      · intro z hz
        obtain ⟨q, hq, t', ht', rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨I_n.augP_eq ▸ hq, ht'⟩
      · obtain ⟨q₀', hq₀', t₀'', ht₀'', hpair, hcond⟩ := ZFSet.mem_pairSep.mp hat
        obtain ⟨rfl, ht'eq⟩ := ZFSet.pair_inj.mp hpair
        have ht'0 : t' = ∅ := ht'eq.trans (ZFSet.mem_singleton.mp ht₀'')
        subst ht'0
        have hp₂ : p₂ ∈ augP C B₀ (apply x n) :=
          I_n.augP_eq ▸ hle.mem_left
        refine ZFSet.mem_pairSep.mpr ⟨p₂, hp₂, ∅, ZFSet.mem_singleton.mpr rfl, rfl,
          fun q'' hq'' hle'' ↦ hcond q'' hq''
            (I_n.augLe_iff.mpr ((I_n.augLe_iff.mp hle'').trans hle))⟩
    -- Extract a witness (q', t') ≤ (q₀, t₀') satisfying Q_n ∅.
    have hq₀_full : q₀ ∈ I₀.poset.P := by
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hq₀
      exact ZFSet.pair_mem_prod.mpr
        ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono (I₀.ord.isTransitive _ hzero))⟩
    have h0_amb : ZFSet.pair ∅ (ZFSet.pair q₀ t₀') ∈ Amb :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, ZFSet.pair_mem_prod.mpr ⟨hq₀_full, ht₀'⟩⟩
    have h0_not_Φ : ¬ Φ_rel W_good (ZFSet.pair ∅ (ZFSet.pair q₀ t₀')) :=
      fun hΦ ↦ h0_in (hWg_closed _ h0_amb hΦ)
    have hex_bad : ∃ q' ∈ I_empty.poset.P, ∃ t' ∈ (C.sys.tail I_empty.mem).P,
        I_empty.poset.Le q' q₀ ∧ (C.sys.tail I_empty.mem).Le t' t₀' ∧
        At (Q_n ∅) (ZFSet.pair q' t') ∅ := by
      by_contra hnb
      push Not at hnb
      apply h0_not_Φ
      refine ⟨∅, zfNat_mem_omega 0, ZFSet.pair q₀ t₀',
        by
          have heq := H.first
          change ZFSet.pair q₀ t₀' ∈ augP C B₀ (apply x ∅)
          rw [heq]; exact ZFSet.pair_mem_prod.mpr ⟨hq₀, ht₀'⟩,
        q₀, hq₀_full, t₀', ht₀', rfl, rfl, fun q' hq' hle' ↦ ?_⟩
      obtain ⟨p', hp', t', ht', rfl⟩ := ZFSet.mem_prod.mp (by rw [H.first] at hq'; exact hq')
      have hle_p : I_empty.poset.Le p' q₀ := by
        rw [H.first] at hle'
        exact (prodPoset_le_iff.mp (I_empty.augLe_iff.mp hle')).1
      have hle_t : (C.sys.tail I_empty.mem).Le t' t₀' := by
        rw [H.first] at hle'
        exact (prodPoset_le_iff.mp (I_empty.augLe_iff.mp hle')).2
      have hnat := hnb p' hp' t' ht' hle_p hle_t
      have hmem_not : ¬ ∀ q'' ∈ augP C B₀ (apply x ∅),
          augLe C B₀ f₀ (apply x ∅) q'' (ZFSet.pair p' t') →
          ∀ b'' ∈ B₀.P, ∀ r'' ∈ C.pool (apply x ∅), ∀ w'' ∈ C.tails (apply x ∅),
            q'' = ZFSet.pair (ZFSet.pair b'' r'') w'' →
            (¬ ∃ a ∈ B₀.P, ∃ w ∈ C.pool δ, ZFSet.pair a w ∈ A ∧
                augLe C B₀ f₀ (apply x ∅) (ZFSet.pair (ZFSet.pair b'' r'') ∅)
                  (ZFSet.pair (ZFSet.pair a (restrict w (apply x ∅))) ∅) ∧
                CaptureIteration.Plan.Matches (apply x ∅) δ w'' w C.indices) ∧
            (¬ ∃ b ∈ B₀.P, ∃ r ∈ C.pool (apply x (insert ∅ ∅)),
                augLe C B₀ f₀ (apply x ∅) (ZFSet.pair (ZFSet.pair b (restrict r (apply x ∅))) ∅)
                  (ZFSet.pair (ZFSet.pair b'' r'') ∅) ∧
                CaptureIteration.Plan.Matches (apply x ∅) (apply x (insert ∅ ∅)) w'' r C.indices ∧
                ZFSet.pair (insert ∅ ∅)
                  (ZFSet.pair (ZFSet.pair b r) (restrict w'' (C.κ \ apply x (insert ∅ ∅)))) ∈
                  W_good) := fun hall ↦ hnat (ZFSet.mem_pairSep.mpr
        ⟨ZFSet.pair p' t', by rw [H.first]; exact ZFSet.pair_mem_prod.mpr ⟨hp', ht'⟩,
          ∅, ZFSet.mem_singleton.mpr rfl, rfl, hall⟩)
      push Not at hmem_not
      obtain ⟨q'', hq'', hle'', b'', hb'', r'', hr'', w'', hw'', hq''e, hdisj⟩ := hmem_not
      refine ⟨q'', hq'', hle'', b'', hb'', r'', hr'', w'', hw'', hq''e, ?_⟩
      by_cases h1 : ∃ a ∈ B₀.P, ∃ w ∈ C.pool δ, ZFSet.pair a w ∈ A ∧
          augLe C B₀ f₀ (apply x ∅) (ZFSet.pair (ZFSet.pair b'' r'') ∅)
            (ZFSet.pair (ZFSet.pair a (restrict w (apply x ∅))) ∅) ∧
          CaptureIteration.Plan.Matches (apply x ∅) δ w'' w C.indices
      · exact .inl h1
      · exact .inr (hdisj fun a ha w hw hwA hle hmt ↦ h1 ⟨a, ha, w, hw, hwA, hle, hmt⟩)
    obtain ⟨q', hq', t', ht', -, -, hQ0⟩ := hex_bad
    obtain ⟨a', ha', u', hu', rfl⟩ := ZFSet.mem_prod.mp hq'
    obtain ⟨Ht, hHt, ht'H⟩ := exists_generic M (C.sys.tail I_empty.mem) ht'
    let s := System.total hHt
    have hs : C.Pattern ∅ s := pattern_of_generic hHt
    have ht's : t' ⊆ s := System.sub_total hHt ht'H
    have h₀_sup : I_empty.Supported s (Q_n ∅) (ZFSet.pair a' u') ∅ := by
      have hfQ := (hQn_code ∅ (zfNat_mem_omega 0)).forces hQ0
      refine ⟨t', ht', ht's, ?_⟩
      have hst : (I₀.stage (apply x ∅) (H.inside ∅ (zfNat_mem_omega 0))).augmented =
          I_empty.augmented := by congr 1; exact H.first
      exact fun p hp hle ↦ by
        obtain ⟨r, hr, hlr, hat⟩ := hfQ p (hst.symm ▸ hp) (hst.symm ▸ hle)
        exact ⟨r, hst ▸ hr, hst ▸ hlr, hat⟩
    -- Fuse Q_n along H covering X = ⋃_{(a, w) ∈ A} dom w.
    have hstep_Q : ∀ n, ∀ hn : n ∈ ZFSet.omega.{u},
        ∀ G, IsGeneric (I₀.stage _ (H.inside n hn)).poset G →
          (I₀.stage _ (H.inside n hn)).Seen s (Q_n n) G ∅ →
          (I₀.stage _ (H.inside n hn)).Seen s
            (rho C B₀ f₀ (apply x n) (apply x (insert n n)) {∅} (Q_n (insert n n))) G ∅ := by
      intro n hn G hG hseen
      have hlo_d := H.inside n hn
      have hhi_d := H.inside _ (next_nat hn)
      let I_n := I₀.stage _ hlo_d
      let J_n := I₀.stage _ hhi_d
      have hQn_c := hQn_code n hn
      have hQnext_c := hQn_code _ (next_nat hn)
      have hrho_c := I_n.rho_code J_n (singleton_mem (empty_mem M.carrier)) hQnext_c.mem
      by_contra hnot
      have hsn := hs.tail I_empty.mem I_n.mem (ZFSet.empty_subset _)
      have hneg := (I_n.seen_opposite_of_not_seen (hSafe _ hlo_d) hG hsn
        (singleton_mem (empty_mem M.carrier)) (ZFSet.mem_singleton.mpr rfl) hrho_c).mpr hnot
      obtain ⟨p_neg, hp_negG, w_neg, hw_neg, hw_neg_s, hf_neg⟩ := hneg
      obtain ⟨p_n, hp_nG, w_n, hw_n, hw_n_s, hf_n⟩ := hseen
      obtain ⟨q_c, hq_cG, hqc_neg, hqc_n⟩ := hG.directed hp_negG hp_nG
      obtain ⟨b_c, hb_c, r_c, hr_c, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hq_cG)
      -- Cover dom w_neg ∪ dom w_n by a single tail w_c ⊆ s.
      have hXd := union_mem (dom_mem (TransitiveModel.trans (C.sys.tail I_n.mem).P_mem hw_neg))
        (dom_mem (TransitiveModel.trans (C.sys.tail I_n.mem).P_mem hw_n))
      have hX_s : dom w_neg ∪ dom w_n ⊆ C.κ \ apply x n := fun l hl ↦
        (ZFSet.mem_union.mp hl).elim (fun h ↦ (System.mem_poset.mp hw_neg).2 h)
          (fun h ↦ (System.mem_poset.mp hw_n).2 h)
      have hX_cnt' := isCountableIn_union
        (dom_mem (TransitiveModel.trans (C.sys.tail I_n.mem).P_mem hw_neg))
        (dom_mem (TransitiveModel.trans (C.sys.tail I_n.mem).P_mem hw_n))
        (C.sys.countable (System.mem_poset.mp hw_neg).1)
        (C.sys.countable (System.mem_poset.mp hw_n).1)
      obtain ⟨w_c, hw_c, hw_cs, hw_cd⟩ := hsn.covers _ hXd hX_s hX_cnt'
      have hneg_wc : w_neg ⊆ w_c :=
        sub_of_cover hs.fn hw_neg_s hw_cs (fun _ h ↦ hw_cd (ZFSet.mem_union.mpr (.inl h)))
      have hn_wc : w_n ⊆ w_c :=
        sub_of_cover hs.fn hw_n_s hw_cs (fun _ h ↦ hw_cd (ZFSet.mem_union.mpr (.inr h)))
      -- Use Answers I_n J_n on G directly: Witness (Q_n (insert n n)) contradicts hf_neg.
      have hans_all := ha _ hhi_d _ I_n (H.step n hn) hsn hG
        (singleton_mem (empty_mem M.carrier)) (ZFSet.mem_singleton.mpr rfl) hQnext_c
      have hans : J_n.Witness (apply x n) G s
          (opposite J_n.augmented {∅} (Q_n (insert n n))) ∅ := by
        rcases hans_all with hwit | hopp
        · exfalso
          obtain ⟨a_w, ha_w, u_w, hu_w, hu_wG, hmt_w, w_w, hw_w, hw_ws, hf_w⟩ := hwit
          obtain ⟨q_u, hq_uG, hqu_1, hqu_2⟩ := hG.directed hq_cG hu_wG
          obtain ⟨d_u, hd_u, v_u, hv_u, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hq_uG)
          obtain ⟨r_u_val, r_u_ext⟩ := J_n.splice_le I_n (H.step n hn) hd_u (mem_pool.mp hu_w)
            (I_n.le_iff.mp hqu_2).2.2.2.2.2 (mem_pool.mp hv_u)
          let r_u := splice (apply x (insert n n)) (apply x n) u_w v_u
          have hru_pool : r_u ∈ C.pool (apply x (insert n n)) := mem_pool.mpr r_u_val
          have hru_res : restrict r_u (apply x n) = v_u := restrict_splice_plr (mem_pool.mp hv_u)
          have hru_le_uw : J_n.poset.Le (ZFSet.pair d_u r_u) (ZFSet.pair a_w u_w) :=
            J_n.le_iff.mpr ⟨hd_u, hru_pool, ha_w, hu_w, (I_n.le_iff.mp hqu_2).2.2.2.2.1, r_u_ext⟩
          have hmt_vu : CaptureIteration.Plan.Matches (apply x n) (apply x (insert n n))
              s r_u C.indices := matches_splice_plr (mem_pool.mp hv_u) hmt_w
          have hgu_m := restrict_mem
            (guideOn_internal C.indices_mem r_u
              (TransitiveModel.trans (C.pool_mem J_n.mem) hru_pool))
            (sdiff_mem J_n.mem I_n.mem)
          have hdom_gu := dom_mem hgu_m
          have hdom_wc := dom_mem (TransitiveModel.trans (C.sys.tail I_n.mem).P_mem hw_c)
          have hdom_ww := dom_mem (TransitiveModel.trans (C.sys.tail J_n.mem).P_mem hw_w)
          have hdom_u := union_mem hdom_wc (union_mem hdom_gu hdom_ww)
          have hw_c_p : w_c ∈ (C.sys.tail I_n.mem).P := hw_c
          have hsub_u : dom w_c ∪ (dom (restrict (guide r_u C.indices)
              (apply x (insert n n) \ apply x n)) ∪ dom w_w) ⊆ C.κ \ apply x n := fun l hl ↦ by
            rcases ZFSet.mem_union.mp hl with h1 | h2
            · exact (System.mem_poset.mp hw_c_p).2 h1
            · rcases ZFSet.mem_union.mp h2 with h2a | h2b
              · obtain ⟨y, hy⟩ := mem_dom.mp h2a
                obtain ⟨_, m, hm, _, heq⟩ := mem_restrict.mp hy
                rw [(ZFSet.pair_inj.mp heq).1]
                exact ZFSet.mem_sdiff.mpr ⟨J_n.sub (ZFSet.mem_sdiff.mp hm).1,
                  (ZFSet.mem_sdiff.mp hm).2⟩
              · exact (System.mem_poset.mp (show w_w ∈ (C.sys.tail I_n.mem).P from
                  tails_sub_plr I_n.mem J_n.mem (H.step n hn) hw_w)).2 h2b
          have hcnt_gu : IsCountableIn M.carrier
              (dom (restrict (guide r_u C.indices) (apply x (insert n n) \ apply x n))) :=
            isCountableIn_of_subset hdom_gu
              (dom_mem (TransitiveModel.trans (C.pool_mem J_n.mem) hru_pool))
              (fun l hl ↦ by
                obtain ⟨y, hy⟩ := mem_dom.mp hl
                obtain ⟨_, ξ, hξ⟩ := pair_mem_guide.mp (mem_restrict.mp hy).1
                exact mem_dom.mpr ⟨_, hξ⟩) r_u_val.countable
          have hcnt_u := isCountableIn_union hdom_wc (union_mem hdom_gu hdom_ww)
            (C.sys.countable (System.mem_poset.mp hw_c_p).1)
            (isCountableIn_union hdom_gu hdom_ww hcnt_gu
              (C.sys.countable (System.mem_poset.mp hw_w).1))
          obtain ⟨t_u, ht_u, ht_us, ht_ud⟩ := hsn.covers _ hdom_u hsub_u hcnt_u
          have hwc_tu : w_c ⊆ t_u :=
            sub_of_cover hs.fn hw_cs ht_us (fun _ h ↦ ht_ud (ZFSet.mem_union.mpr (.inl h)))
          have hgv_tu : CaptureIteration.Plan.Matches (apply x n) (apply x (insert n n))
              t_u r_u C.indices :=
            sub_of_cover hs.fn hmt_vu ht_us
              (fun _ h ↦ ht_ud (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl h)))))
          have hww_tu : w_w ⊆ t_u :=
            sub_of_cover hs.fn hw_ws ht_us
              (fun _ h ↦ ht_ud (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr h)))))
          have hf_vu : CaptureEvents.Forces J_n.augmented (Q_n (insert n n))
              (ZFSet.pair (ZFSet.pair d_u r_u) w_w) ∅ :=
            fun p hp hle ↦ hf_w p hp
              (hle.trans (prodPoset_le_iff.mpr ⟨hru_le_uw, (C.sys.tail J_n.mem).le_refl _ hw_w⟩))
          have hle_neg : I_n.augmented.Le
              (ZFSet.pair (ZFSet.pair d_u v_u) t_u) (ZFSet.pair p_neg w_neg) :=
            prodPoset_le_iff.mpr ⟨hqu_1.trans hqc_neg,
              (tail_le_sub I_n.mem ht_u hw_neg).mpr (hneg_wc.trans hwc_tu)⟩
          have hat_rho_u : At (rho C B₀ f₀ (apply x n) (apply x (insert n n)) {∅}
              (Q_n (insert n n))) (ZFSet.pair (ZFSet.pair d_u v_u) t_u) ∅ :=
            (I_n.at_rho J_n (ZFSet.pair_mem_prod.mpr
              ⟨ZFSet.pair_mem_prod.mpr ⟨hd_u, hv_u⟩, ht_u⟩)
              (ZFSet.mem_singleton.mpr rfl)).mpr
              ⟨d_u, hd_u, r_u, hru_pool, w_w, hw_w, hf_vu,
               by rw [hru_res]; exact I_n.poset.le_refl _ (ZFSet.pair_mem_prod.mpr ⟨hd_u, hv_u⟩),
               hww_tu, hgv_tu⟩
          obtain ⟨r_o, hr_o, hro_le, hat_o⟩ := hf_neg _
            (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hd_u, hv_u⟩, ht_u⟩) hle_neg
          exact (at_opposite.mp hat_o).2.2 r_o hr_o (I_n.augmented.le_refl r_o hr_o)
            (hrho_c.down hro_le hat_rho_u)
        · exact hopp
      obtain ⟨a_s, ha_s, u_s, hu_s, hu_sG, hmt_s, hsup_s⟩ := hans
      obtain ⟨w_s, hw_s, hw_ss, hf_s⟩ := hsup_s
      have hgs_m := restrict_mem
        (guideOn_internal C.indices_mem u_s (TransitiveModel.trans (C.pool_mem J_n.mem) hu_s))
        (sdiff_mem J_n.mem I_n.mem)
      have hdom_gs := dom_mem hgs_m
      have hdom_wc := dom_mem (TransitiveModel.trans (C.sys.tail I_n.mem).P_mem hw_c)
      have hdom_ws := dom_mem (TransitiveModel.trans (C.sys.tail J_n.mem).P_mem hw_s)
      have hdom_s := union_mem hdom_wc (union_mem hdom_gs hdom_ws)
      have hw_c_p : w_c ∈ (C.sys.tail I_n.mem).P := hw_c
      have hsub_s : dom w_c ∪ (dom (restrict (guide u_s C.indices)
          (apply x (insert n n) \ apply x n)) ∪ dom w_s) ⊆ C.κ \ apply x n := fun l hl ↦ by
        rcases ZFSet.mem_union.mp hl with h1 | h2
        · exact (System.mem_poset.mp hw_c_p).2 h1
        · rcases ZFSet.mem_union.mp h2 with h2a | h2b
          · obtain ⟨y, hy⟩ := mem_dom.mp h2a
            obtain ⟨_, m, hm, _, heq⟩ := mem_restrict.mp hy
            rw [(ZFSet.pair_inj.mp heq).1]
            exact ZFSet.mem_sdiff.mpr ⟨J_n.sub (ZFSet.mem_sdiff.mp hm).1,
              (ZFSet.mem_sdiff.mp hm).2⟩
          · exact (System.mem_poset.mp (show w_s ∈ (C.sys.tail I_n.mem).P from
              tails_sub_plr I_n.mem J_n.mem (H.step n hn) hw_s)).2 h2b
      have hcnt_gs : IsCountableIn M.carrier
          (dom (restrict (guide u_s C.indices) (apply x (insert n n) \ apply x n))) :=
        isCountableIn_of_subset hdom_gs
          (dom_mem (TransitiveModel.trans (C.pool_mem J_n.mem) hu_s))
          (fun l hl ↦ by
            obtain ⟨y, hy⟩ := mem_dom.mp hl
            obtain ⟨_, ξ, hξ⟩ := pair_mem_guide.mp (mem_restrict.mp hy).1
            exact mem_dom.mpr ⟨_, hξ⟩) (mem_pool.mp hu_s).countable
      have hcnt_s := isCountableIn_union hdom_wc (union_mem hdom_gs hdom_ws)
        (C.sys.countable (System.mem_poset.mp hw_c_p).1)
        (isCountableIn_union hdom_gs hdom_ws hcnt_gs
          (C.sys.countable (System.mem_poset.mp hw_s).1))
      obtain ⟨t'', ht'', ht''_s, ht''_d⟩ := hsn.covers _ hdom_s hsub_s hcnt_s
      have hwc_t : w_c ⊆ t'' :=
        sub_of_cover hs.fn hw_cs ht''_s (fun _ h ↦ ht''_d (ZFSet.mem_union.mpr (.inl h)))
      have hgs_t : CaptureIteration.Plan.Matches (apply x n) (apply x (insert n n))
          t'' u_s C.indices :=
        sub_of_cover hs.fn hmt_s ht''_s
          (fun _ h ↦ ht''_d (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl h)))))
      have hws_t : w_s ⊆ t'' :=
        sub_of_cover hs.fn hw_ss ht''_s
          (fun _ h ↦ ht''_d (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr h)))))
      obtain ⟨q_j, hq_jG, hqj_1, hqj_2⟩ := hG.directed hq_cG hu_sG
      obtain ⟨d_j, hd_j, v_j_raw, hv_j_raw, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hq_jG)
      obtain ⟨hv_j_val, hv_j_ext⟩ := J_n.splice_le I_n (H.step n hn) hd_j (mem_pool.mp hu_s)
        (I_n.le_iff.mp hqj_2).2.2.2.2.2 (mem_pool.mp hv_j_raw)
      let v_j := splice (apply x (insert n n)) (apply x n) u_s v_j_raw
      have hv_j : v_j ∈ C.pool (apply x (insert n n)) := mem_pool.mpr hv_j_val
      have hv_j_res : restrict v_j (apply x n) = v_j_raw :=
        restrict_splice_plr (mem_pool.mp hv_j_raw)
      have hqj_2 : J_n.poset.Le (ZFSet.pair d_j v_j) (ZFSet.pair a_s u_s) :=
        J_n.le_iff.mpr ⟨hd_j, hv_j, ha_s, hu_s, (I_n.le_iff.mp hqj_2).2.2.2.2.1, hv_j_ext⟩
      have hres_j : I_n.poset.Le (ZFSet.pair d_j (restrict v_j (apply x n)))
          (ZFSet.pair b_c r_c) := by
        rw [hv_j_res]; exact hqj_1
      have hmt_vj : CaptureIteration.Plan.Matches (apply x n) (apply x (insert n n))
          t'' v_j C.indices := matches_splice_plr (mem_pool.mp hv_j_raw) hgs_t
      have hw_j_next : restrict t'' (C.κ \ apply x (insert n n)) ∈ C.tails (apply x (insert n n)) :=
        show restrict t'' (C.κ \ apply x (insert n n)) ∈ (C.sys.tail J_n.mem).P from
          restrict_tail_mem J_n.mem I_n.mem ht''
      have hw_s_p : w_s ∈ (C.sys.tail J_n.mem).P := hw_s
      have hws_sub_res : w_s ⊆ restrict t'' (C.κ \ apply x (insert n n)) := fun z hz ↦ by
        obtain ⟨k', m', rfl⟩ := (C.sys.function (System.mem_poset.mp hw_s_p).1).1 z hz
        exact pair_mem_restrict.mpr
          ⟨hws_t hz, (System.mem_poset.mp hw_s_p).2 (mem_dom.mpr ⟨m', hz⟩)⟩
      -- Show (insert n n, (d_j, v_j, restrict t'' ...)) ∈ W_good via Φ_rel!
      have hWg_next : ZFSet.pair (insert n n)
          (ZFSet.pair (ZFSet.pair d_j v_j) (restrict t'' (C.κ \ apply x (insert n n)))) ∈
          W_good := by
        refine hWg_closed _ (ZFSet.pair_mem_prod.mpr ⟨next_nat hn,
          ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨hd_j, mem_pool.mpr ((mem_pool.mp hv_j).mono (I₀.ord.isTransitive _ hhi_d))⟩,
            tails_sub_plr I_empty.mem J_n.mem (ZFSet.empty_subset _) hw_j_next⟩⟩) ?_
        refine ⟨insert n n, next_nat hn,
          ZFSet.pair (ZFSet.pair d_j v_j) (restrict t'' (C.κ \ apply x (insert n n))),
          ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hd_j, hv_j⟩, hw_j_next⟩,
          ZFSet.pair d_j v_j,
          ZFSet.pair_mem_prod.mpr ⟨hd_j, mem_pool.mpr ((mem_pool.mp hv_j).mono
            (I₀.ord.isTransitive _ hhi_d))⟩,
          restrict t'' (C.κ \ apply x (insert n n)),
          tails_sub_plr I_empty.mem J_n.mem (ZFSet.empty_subset _) hw_j_next,
          rfl, rfl, fun q' hq' hle' ↦ ?_⟩
        have hle_us : J_n.augmented.Le q' (ZFSet.pair (ZFSet.pair a_s u_s) w_s) :=
          (J_n.augLe_iff.mp hle').trans (prodPoset_le_iff.mpr
            ⟨hqj_2, (tail_le_sub J_n.mem hw_j_next hw_s).mpr hws_sub_res⟩)
        obtain ⟨r_o, hr_o, hro_le, hat_o⟩ := hf_s q' (J_n.augP_eq ▸ hq') hle_us
        have hnot_Q : ¬ At (Q_n (insert n n)) r_o ∅ :=
          (at_opposite.mp hat_o).2.2 r_o hr_o (J_n.augmented.le_refl r_o hr_o)
        have hmem_not : ¬ ∀ q'' ∈ augP C B₀ (apply x (insert n n)),
            augLe C B₀ f₀ (apply x (insert n n)) q'' r_o →
            ∀ b'' ∈ B₀.P, ∀ r'' ∈ C.pool (apply x (insert n n)),
            ∀ w'' ∈ C.tails (apply x (insert n n)),
              q'' = ZFSet.pair (ZFSet.pair b'' r'') w'' →
              (¬ ∃ a ∈ B₀.P, ∃ w ∈ C.pool δ, ZFSet.pair a w ∈ A ∧
                  augLe C B₀ f₀ (apply x (insert n n)) (ZFSet.pair (ZFSet.pair b'' r'') ∅)
                    (ZFSet.pair (ZFSet.pair a (restrict w (apply x (insert n n)))) ∅) ∧
                  CaptureIteration.Plan.Matches (apply x (insert n n)) δ w'' w C.indices) ∧
              (¬ ∃ b ∈ B₀.P, ∃ r ∈ C.pool (apply x (insert (insert n n) (insert n n))),
                  augLe C B₀ f₀ (apply x (insert n n))
                    (ZFSet.pair (ZFSet.pair b (restrict r (apply x (insert n n)))) ∅)
                    (ZFSet.pair (ZFSet.pair b'' r'') ∅) ∧
                  CaptureIteration.Plan.Matches (apply x (insert n n))
                    (apply x (insert (insert n n) (insert n n))) w'' r C.indices ∧
                  ZFSet.pair (insert (insert n n) (insert n n))
                    (ZFSet.pair (ZFSet.pair b r)
                      (restrict w'' (C.κ \ apply x (insert (insert n n) (insert n n))))) ∈
                    W_good) := fun hall ↦ hnot_Q (ZFSet.mem_pairSep.mpr
          ⟨r_o, J_n.augP_eq ▸ hr_o, ∅, ZFSet.mem_singleton.mpr rfl, rfl, hall⟩)
        push Not at hmem_not
        obtain ⟨q'', hq'', hle'', b'', hb'', r'', hr'', w'', hw'', hq''e, hdisj⟩ := hmem_not
        refine ⟨q'', hq'', J_n.augLe_iff.mpr ((J_n.augLe_iff.mp hle'').trans hro_le),
          b'', hb'', r'', hr'', w'', hw'', hq''e, ?_⟩
        by_cases h1 : ∃ a ∈ B₀.P, ∃ w ∈ C.pool δ, ZFSet.pair a w ∈ A ∧
            augLe C B₀ f₀ (apply x (insert n n)) (ZFSet.pair (ZFSet.pair b'' r'') ∅)
              (ZFSet.pair (ZFSet.pair a (restrict w (apply x (insert n n)))) ∅) ∧
            CaptureIteration.Plan.Matches (apply x (insert n n)) δ w'' w C.indices
        · exact .inl h1
        · exact .inr (hdisj fun a ha w hw hwA hle hmt ↦ h1 ⟨a, ha, w, hw, hwA, hle, hmt⟩)
      obtain ⟨q_f, hq_f, hqf_le, hQ_t⟩ := hf_n
        (ZFSet.pair (ZFSet.pair d_j (restrict v_j (apply x n))) t'')
        (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨hd_j, mem_pool.mpr ((mem_pool.mp hv_j).cut I_n.mem)⟩, ht''⟩)
        (prodPoset_le_iff.mpr ⟨hres_j.trans hqc_n,
          (tail_le_sub I_n.mem ht'' hw_n).mpr (hn_wc.trans hwc_t)⟩)
      obtain ⟨qf_p, hqf_p, w_f, hw_f, rfl⟩ := ZFSet.mem_prod.mp hq_f
      obtain ⟨b_f, hb_f, r_f, hr_f, rfl⟩ := ZFSet.mem_prod.mp hqf_p
      have hrf_le : I_n.poset.Le (ZFSet.pair b_f r_f)
          (ZFSet.pair d_j (restrict v_j (apply x n))) := (prodPoset_le_iff.mp hqf_le).1
      have ht''_wf : t'' ⊆ w_f := (System.le_iff.mp (prodPoset_le_iff.mp hqf_le).2).2.2
      obtain ⟨_, _, _, _, hbf_dj, hrf_ext⟩ := I_n.le_iff.mp hrf_le
      obtain ⟨hrf'_val, hrf'_ext⟩ := J_n.splice_le I_n (H.step n hn) hb_f (mem_pool.mp hv_j)
        hrf_ext (mem_pool.mp hr_f)
      let r_f' := splice (apply x (insert n n)) (apply x n) v_j r_f
      have hrf'_res : restrict r_f' (apply x n) = r_f := restrict_splice_plr (mem_pool.mp hr_f)
      have hrf'_mt : CaptureIteration.Plan.Matches (apply x n) (apply x (insert n n))
          w_f r_f' C.indices :=
        matches_splice_plr (mem_pool.mp hr_f) (fun z hz ↦ ht''_wf (hmt_vj hz))
      have hwf_next : restrict w_f (C.κ \ apply x (insert n n)) ∈
          C.tails (apply x (insert n n)) :=
        show restrict w_f (C.κ \ apply x (insert n n)) ∈ (C.sys.tail J_n.mem).P from
          restrict_tail_mem J_n.mem I_n.mem hw_f
      have hWg_f : ZFSet.pair (insert n n)
          (ZFSet.pair (ZFSet.pair b_f r_f') (restrict w_f (C.κ \ apply x (insert n n)))) ∈
          W_good :=
        hWg_down (next_nat hn) hWg_next
          (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb_f, mem_pool.mpr hrf'_val⟩,
            hwf_next⟩) rfl
          (ZFSet.pair_mem_prod.mpr ⟨hb_f, mem_pool.mpr (hrf'_val.mono
            (I₀.ord.isTransitive _ hhi_d))⟩)
          (tails_sub_plr I_empty.mem J_n.mem (ZFSet.empty_subset _) hwf_next)
          (J_n.augLe_iff.mpr (prodPoset_le_iff.mpr
            ⟨J_n.le_iff.mpr ⟨hb_f, mem_pool.mpr hrf'_val, hd_j, hv_j, hbf_dj, hrf'_ext⟩,
             (tail_le_sub J_n.mem hwf_next hw_j_next).mpr (restrict_mono_plr ht''_wf)⟩))
      obtain ⟨_, _, _, _, hpair_t, hcond⟩ := ZFSet.mem_pairSep.mp hQ_t
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpair_t
      exact (hcond _ (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb_f, hr_f⟩, hw_f⟩)
        (I_n.augLe_iff.mpr (I_n.augmented.le_refl _
          (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb_f, hr_f⟩, hw_f⟩)))
        b_f hb_f r_f hr_f w_f hw_f rfl).2
        ⟨b_f, hb_f, r_f', mem_pool.mpr hrf'_val,
          by
            rw [hrf'_res]
            exact I_n.augLe_iff.mpr (I_n.augmented.le_refl _
              (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb_f, hr_f⟩,
                System.mem_poset.mpr ⟨C.sys.empty,
                  fun _ hx ↦ (mem_dom.mp hx).elim fun _ hy ↦
                    (ZFSet.notMem_empty _ hy).elim⟩⟩)),
          hrf'_mt, hWg_f⟩
    obtain ⟨p, hp, hpeq, hpmt, hpd, hp'⟩ :=
      PairMixing.fuse (K := I₀) (e := Q_n) mix I_empty (ZFSet.empty_subset δ) H hSafe
        (singleton_mem (empty_mem M.carrier)) (ZFSet.mem_singleton.mpr rfl) hs
        hQn_mem hQn_def hQn_code
        (sdiff_mem hXm (empty_mem M.carrier))
        (fun _ hl ↦ ZFSet.mem_sdiff.mpr ⟨hX_sub (ZFSet.mem_sdiff.mp hl).1,
          (ZFSet.mem_sdiff.mp hl).2⟩)
        (isCountableIn_of_subset (sdiff_mem hXm (empty_mem M.carrier)) hXm
          (fun _ hl ↦ (ZFSet.mem_sdiff.mp hl).1) hX_cnt)
        ha' hu' h₀_sup hstep_Q
    obtain ⟨G, hG, hapG⟩ := exists_generic M I₀.poset (ZFSet.pair_mem_prod.mpr ⟨ha', hp⟩)
    let D_A := ZFSet.sep (fun w ↦ ∃ a ∈ A, I₀.poset.Le w a) I₀.poset.P
    have hD_Am : D_A ∈ M.carrier := by
      have _ := hAm
      exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def I₀.poset]) I₀.poset.P_mem
    obtain ⟨w_d, hw_dG, hw_dD⟩ := hG.meets_dense D_A hD_Am fun r hr ↦ by
      obtain ⟨a, haA, w, hw, hwr, hwa⟩ := hA_max_all.2 r hr
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, a, haA, hwa⟩, hwr⟩
    obtain ⟨-, wA, hwAA, hwdA⟩ := ZFSet.mem_sep.mp hw_dD
    have hwAG : wA ∈ G := hG.upward hw_dG (ZFSet.sep_subset (hA_sub hwAA)) hwdA
    obtain ⟨aA, haA, uA, huA, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hwAG)
    have huA_dom : dom uA ⊆ X := fun l hl ↦
      ZFSet.mem_sUnion.mpr ⟨dom uA, ZFSet.mem_sep.mpr
        ⟨(mem_powersetIn I₀.mem).mpr ⟨dom_mem (TransitiveModel.trans (C.pool_mem I₀.mem) huA),
          (mem_pool.mp huA).bound⟩, aA, haA, uA, huA, hwAA, rfl⟩, hl⟩
    have hcomp_ap : I₀.poset.Compat (ZFSet.pair a' p) (ZFSet.pair aA uA) :=
      let ⟨z, hzG, hz1, hz2⟩ := hG.directed hapG hwAG; ⟨z, hG.subset hzG, hz1, hz2⟩
    obtain ⟨n, hn, hm_n⟩ := H.eventually_matches (mem_pool.mp hp) (mem_pool.mp huA) hpmt
      (fun _ hk hki ↦ hpd (ZFSet.mem_sdiff.mpr ⟨huA_dom hk, hki⟩))
      (fun _ hk ↦ hx_cov _ (ZFSet.mem_union.mpr (.inl (huA_dom hk))))
    have hvn := H.inside n hn
    let J_n := I₀.stage _ hvn
    have hGn := I₀.projFilter_generic J_n (I₀.ord.isTransitive _ hvn) hG
    obtain ⟨q_n, hq_nG, w_n, hw_n, hw_ns, hf_n⟩ := hp' G hG hapG n hn
    have hres_n := I₀.cut_mem_projFilter J_n (I₀.ord.isTransitive _ hvn) hG haA huA hwAG
    obtain ⟨q_c, hq_cG, hqc_n, hqc_A⟩ := hGn.directed hq_nG hres_n
    obtain ⟨b_c, hb_c, r_c, hr_c, rfl⟩ := ZFSet.mem_prod.mp (hGn.subset hq_cG)
    have hsn := hs.tail I_empty.mem J_n.mem (ZFSet.empty_subset _)
    have hgu_d := (mem_pool.mp huA).countable
    have hg_res_m := restrict_mem
      (guideOn_internal C.indices_mem uA (TransitiveModel.trans (C.pool_mem I₀.mem) huA))
      (sdiff_mem I₀.mem J_n.mem)
    have hdom_all : dom w_n ∪ dom (restrict (guide uA C.indices) (δ \ apply x n)) ⊆
        C.κ \ apply x n := fun l hl ↦ by
      rcases ZFSet.mem_union.mp hl with h1 | h2
      · exact (System.mem_poset.mp hw_n).2 h1
      · obtain ⟨y, hy⟩ := mem_dom.mp h2
        obtain ⟨_, m, hm, _, heq⟩ := mem_restrict.mp hy
        rw [(ZFSet.pair_inj.mp heq).1]
        exact ZFSet.mem_sdiff.mpr ⟨I₀.sub (ZFSet.mem_sdiff.mp hm).1, (ZFSet.mem_sdiff.mp hm).2⟩
    have hcnt_all : IsCountableIn M.carrier
        (dom w_n ∪ dom (restrict (guide uA C.indices) (δ \ apply x n))) :=
      isCountableIn_union
        (dom_mem (TransitiveModel.trans (C.sys.tail J_n.mem).P_mem hw_n))
        (dom_mem hg_res_m)
        (C.sys.countable (System.mem_poset.mp hw_n).1)
        (isCountableIn_of_subset (dom_mem hg_res_m)
          (dom_mem (TransitiveModel.trans (C.pool_mem I₀.mem) huA))
          (fun l hl ↦ by
            obtain ⟨y, hy⟩ := mem_dom.mp hl
            obtain ⟨_, ξ, hξ⟩ := pair_mem_guide.mp (mem_restrict.mp hy).1
            exact mem_dom.mpr ⟨_, hξ⟩) hgu_d)
    obtain ⟨w_c, hw_c, hw_cs, hw_cd⟩ := hsn.covers _
      (union_mem (dom_mem (TransitiveModel.trans (C.sys.tail J_n.mem).P_mem hw_n))
        (dom_mem hg_res_m)) hdom_all hcnt_all
    have hwn_wc : w_n ⊆ w_c :=
      sub_of_cover hs.fn hw_ns hw_cs (fun _ h ↦ hw_cd (ZFSet.mem_union.mpr (.inl h)))
    have hgu_wc : CaptureIteration.Plan.Matches (apply x n) δ w_c uA C.indices :=
      sub_of_cover hs.fn hm_n hw_cs (fun _ h ↦ hw_cd (ZFSet.mem_union.mpr (.inr h)))
    obtain ⟨q_f, hq_f, hqf_le, hQ_c⟩ := hf_n (ZFSet.pair (ZFSet.pair b_c r_c) w_c)
      (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb_c, hr_c⟩, hw_c⟩)
      (prodPoset_le_iff.mpr ⟨hqc_n, (tail_le_sub J_n.mem hw_c hw_n).mpr hwn_wc⟩)
    obtain ⟨qf_p, hqf_p, w_f, hw_f, rfl⟩ := ZFSet.mem_prod.mp hq_f
    obtain ⟨b_f, hb_f, r_f, hr_f, rfl⟩ := ZFSet.mem_prod.mp hqf_p
    have hqf_A : J_n.poset.Le (ZFSet.pair b_f r_f) (ZFSet.pair aA (restrict uA (apply x n))) :=
      (prodPoset_le_iff.mp hqf_le).1.trans hqc_A
    have hwc_wf : w_c ⊆ w_f := (System.le_iff.mp (prodPoset_le_iff.mp hqf_le).2).2.2
    obtain ⟨_, _, _, _, hpair_c, hcond⟩ := ZFSet.mem_pairSep.mp hQ_c
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpair_c
    exact (hcond _ (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb_f, hr_f⟩, hw_f⟩)
      (J_n.augLe_iff.mpr (J_n.augmented.le_refl _
        (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb_f, hr_f⟩, hw_f⟩)))
      b_f hb_f r_f hr_f w_f hw_f rfl).1
      ⟨aA, haA, uA, huA, hwAA,
       (pairPoset_le_iff_augLe
         (ZFSet.pair_mem_prod.mpr ⟨hb_f, hr_f⟩)
         (ZFSet.pair_mem_prod.mpr ⟨haA, mem_pool.mpr ((mem_pool.mp huA).cut J_n.mem)⟩)).mp hqf_A,
       fun z hz ↦ hwc_wf (hgu_wc hz)⟩

end RemapLimitRed

end TopologyByExample.Forcing.CaptureWideModels
