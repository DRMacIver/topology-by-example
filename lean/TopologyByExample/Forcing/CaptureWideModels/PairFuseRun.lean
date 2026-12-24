/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.PairLimitAnswers

/-!
# Segment fusion and `limit_answers` for `PairIter`

Using `PairIter.span_family` from `PairLimitAnswers`, we keep all deciding
antichain and witness choices purely inside `M.carrier` (independent of the
external tail pattern `s`):

1. `PairIter.PairMixing.fuse`: fuses an `ω`-sequence of propagating events
   along any `H : Cuts M.carrier i δ x` into a single matching condition
   `(a, p) ∈ K.poset.P` extending `(a, u)` and covering a prescribed countable
   subset `X ⊆ δ \ i`.
2. `PairIter.PairMixing.limit_answers`: at any limit ordinal `δ`, if every
   proper segment satisfies `Answers`, then `Answers I K` holds for every
   proper prefix `I = K.stage i hi`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureEvents CaptureVertices CaptureStart
open CaptureIteration CaptureIteration.Plan CaptureTheta

variable {M : CTM.{u}} {C : Plan M.carrier true} {B : ForcingPoset M.carrier}
  {i j k δ f p q r a b u v w s t T E F X A x : ZFSet.{u}} {G : Set ZFSet.{u}}
  {e : ZFSet.{u} → ZFSet.{u}}

namespace PairIter

/-! ### 1. Helpers -/

private theorem tails_sub_pfr {lo hi : ZFSet.{u}} (hlo : lo ∈ M.carrier) (hhi : hi ∈ M.carrier)
    (hsub : lo ⊆ hi) {w' : ZFSet.{u}} (hw' : w' ∈ C.tails hi) : w' ∈ C.tails lo := by
  have hp : w' ∈ (C.sys.tail hhi).P := hw'
  exact show w' ∈ (C.sys.tail hlo).P from
    System.mem_poset.mpr ⟨(System.mem_poset.mp hp).1, fun l hl ↦
      ZFSet.mem_sdiff.mpr ⟨(ZFSet.mem_sdiff.mp ((System.mem_poset.mp hp).2 hl)).1,
        fun hll ↦ (ZFSet.mem_sdiff.mp ((System.mem_poset.mp hp).2 hl)).2 (hsub hll)⟩⟩

private theorem restrict_idemp_pfr {lo hi : ZFSet.{u}} (h : lo ⊆ hi) (u' : ZFSet.{u}) :
    restrict (restrict u' hi) lo = restrict u' lo := by
  ext z; simp only [mem_restrict]
  exact ⟨fun ⟨⟨hz, _⟩, l, hl, y', he⟩ ↦ ⟨hz, l, hl, y', he⟩,
    fun ⟨hz, l, hl, y', he⟩ ↦ ⟨⟨hz, l, h hl, y', he⟩, l, hl, y', he⟩⟩

private theorem splice_mem_projFilter_pfr (K : PairIter C B f δ)
    {lo hi : ZFSet.{u}} (hlo : lo ∈ δ) (hhi : hi ∈ δ) (hlohi : lo ⊆ hi)
    (hG : IsGeneric K.poset G)
    {a c p r : ZFSet.{u}} (ha : a ∈ B.P) (hc : c ∈ B.P)
    (hp : p ∈ C.pool δ) (hr : r ∈ C.pool lo)
    (hapG : ZFSet.pair a p ∈ G)
    (hcrG : ZFSet.pair c r ∈ K.projFilter (K.stage lo hlo) G) :
    ZFSet.pair c (splice hi lo (restrict p hi) r) ∈ K.projFilter (K.stage hi hhi) G := by
  let I := K.stage lo hlo
  let J := K.stage hi hhi
  have hp_hi : restrict p hi ∈ C.pool hi := mem_pool.mpr ((mem_pool.mp hp).cut J.mem)
  have hap_hi : ZFSet.pair a (restrict p hi) ∈ K.projFilter J G :=
    K.cut_mem_projFilter J (K.ord.isTransitive hi hhi) hG ha hp hapG
  have hGJ : IsGeneric J.poset (K.projFilter J G) :=
    K.projFilter_generic J (K.ord.isTransitive hi hhi) hG
  have hcr_JI : ZFSet.pair c r ∈ J.projFilter I (K.projFilter J G) := by
    rwa [K.projFilter_comp J I hlohi (K.ord.isTransitive hi hhi) hG]
  obtain ⟨_, x', hx'J, hx'eq⟩ := hcr_JI
  obtain ⟨c₁, hc₁, r₁, hr₁, rfl⟩ := ZFSet.mem_prod.mp (hGJ.subset hx'J)
  rw [PairIter.apply_cutGraph J I hlohi hc₁ hr₁] at hx'eq
  obtain ⟨w₁, hw₁J, hw₁x, hw₁a⟩ := hGJ.directed hx'J hap_hi
  obtain ⟨d₁, hd₁, s₁, hs₁, rfl⟩ := ZFSet.mem_prod.mp (hGJ.subset hw₁J)
  have h1 := J.le_iff.mp hw₁x
  have h2 := J.le_iff.mp hw₁a
  have hsd : I.poset.Le (ZFSet.pair d₁ (restrict s₁ lo)) (ZFSet.pair c r) :=
    I.le_iff.mpr ⟨hd₁, mem_pool.mpr ((mem_pool.mp hs₁).cut I.mem),
      hc, hr, h1.2.2.2.2.1.trans (I.le_iff.mp hx'eq).2.2.2.2.1,
      I.extends_trans h1.2.2.2.2.1
        ((mem_pool.mp hs₁).cut I.mem) ((mem_pool.mp hr₁).cut I.mem) (mem_pool.mp hr)
        (h1.2.2.2.2.2.cut (mem_pool.mp hs₁).fn (mem_pool.mp hr₁).fn I.ord)
        (I.le_iff.mp hx'eq).2.2.2.2.2⟩
  have hsp_v : C.Valid hi (splice hi lo (restrict p hi) r) :=
    (mem_pool.mp hp_hi).splice (mem_pool.mp hr) J.mem I.mem hlohi
  have hd₁_sp : J.poset.Le (ZFSet.pair d₁ s₁)
      (ZFSet.pair c (splice hi lo (restrict p hi) r)) := by
    refine J.le_iff.mpr ⟨hd₁, hs₁, hc, mem_pool.mpr hsp_v,
      (I.le_iff.mp hsd).2.2.2.2.1, fun l hl ↦ ?_, fun l hl ↦ ?_⟩
    · by_cases hli : l ∈ lo
      · have hrl : l ∈ dom r := by
          obtain ⟨y, hy⟩ := mem_dom.mp hl
          rcases ZFSet.mem_union.mp hy with hyr | hys'
          · exact mem_dom.mpr ⟨y, hyr⟩
          · obtain ⟨_, m, hm, _, he⟩ := mem_restrict.mp hys'
            exact ((ZFSet.mem_sdiff.mp hm).2 ((ZFSet.pair_inj.mp he).1 ▸ hli)).elim
        exact (mem_dom.mp ((I.le_iff.mp hsd).2.2.2.2.2.1 hrl)).elim fun y hy ↦
          mem_dom.mpr ⟨y, (mem_restrict.mp hy).1⟩
      · have hql : l ∈ dom (restrict p hi) := by
          obtain ⟨y, hy⟩ := mem_dom.mp hl
          rcases ZFSet.mem_union.mp hy with hyr | hys'
          · exact (hli ((mem_pool.mp hr).bound (mem_dom.mpr ⟨y, hyr⟩))).elim
          · exact mem_dom.mpr ⟨y, (mem_restrict.mp hys').1⟩
        exact h2.2.2.2.2.2.1 hql
    · by_cases hli : l ∈ lo
      · have hrl : l ∈ dom r := by
          obtain ⟨y, hy⟩ := mem_dom.mp hl
          rcases ZFSet.mem_union.mp hy with hyr | hys'
          · exact mem_dom.mpr ⟨y, hyr⟩
          · obtain ⟨_, m, hm, _, he⟩ := mem_restrict.mp hys'
            exact ((ZFSet.mem_sdiff.mp hm).2 ((ZFSet.pair_inj.mp he).1 ▸ hli)).elim
        have happ : apply (splice hi lo (restrict p hi) r) l = apply r l :=
          apply_eq_of_mem hsp_v.fn
            (ZFSet.mem_union.mpr (.inl (pair_apply_mem (mem_pool.mp hr).fn hrl)))
        rw [happ, (restrict_idemp_pfr (I.ord.isTransitive l hli) s₁).symm]
        have hs1_l : l ∈ dom s₁ :=
          (mem_dom.mp ((I.le_iff.mp hsd).2.2.2.2.2.1 hrl)).elim fun y hy ↦
            mem_dom.mpr ⟨y, (mem_restrict.mp hy).1⟩
        rw [← apply_restrict (mem_pool.mp hs₁).fn hs1_l hli]
        exact (I.le_iff.mp hsd).2.2.2.2.2.2 l hrl
      · have hql : l ∈ dom (restrict p hi) := by
          obtain ⟨y, hy⟩ := mem_dom.mp hl
          rcases ZFSet.mem_union.mp hy with hyr | hys'
          · exact (hli ((mem_pool.mp hr).bound (mem_dom.mpr ⟨y, hyr⟩))).elim
          · exact mem_dom.mpr ⟨y, (mem_restrict.mp hys').1⟩
        have happ : apply (splice hi lo (restrict p hi) r) l = apply (restrict p hi) l :=
          apply_eq_of_mem hsp_v.fn (ZFSet.mem_union.mpr (.inr
            (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hp_hi).fn hql,
              ZFSet.mem_sdiff.mpr ⟨(mem_pool.mp hp_hi).bound hql, hli⟩⟩)))
        rw [happ]; exact h2.2.2.2.2.2.2 l hql
  exact hGJ.upward hw₁J (ZFSet.pair_mem_prod.mpr ⟨hc, mem_pool.mpr hsp_v⟩) hd₁_sp

/-! ### 2. Ground selector for deciding antichains and witness choices -/

private theorem def_matches_pfr (C : Plan M.carrier true) :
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

private theorem def_pairLe_res_pfr (C : Plan M.carrier true) (B : ForcingPoset M.carrier)
    (hf : f ∈ M.carrier) :
    Def4 M.carrier fun lo p' c v' ↦
      augLe C B f lo (ZFSet.pair p' ∅) (ZFSet.pair (ZFSet.pair c (restrict v' lo)) ∅) := by
  have _ : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
  have h : Def4 M.carrier fun lo p' c v' ↦
      ∃ rr ∈ M.carrier, (∀ z ∈ M.carrier, z ∈ rr ↔
        z ∈ v' ∧ ∃ l ∈ lo, ∃ y' ∈ M.carrier, z = ZFSet.pair l y') ∧
      augLe C B f lo (ZFSet.pair p' ∅) (ZFSet.pair (ZFSet.pair c rr) ∅) := by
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

private theorem def_res_pairLe_pfr (C : Plan M.carrier true) (B : ForcingPoset M.carrier)
    (hf : f ∈ M.carrier) :
    Def4 M.carrier fun lo b r' p₀ ↦
      augLe C B f lo (ZFSet.pair (ZFSet.pair b (restrict r' lo)) ∅) (ZFSet.pair p₀ ∅) := by
  have _ : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
  have h : Def4 M.carrier fun lo b r' p₀ ↦
      ∃ rr ∈ M.carrier, (∀ z ∈ M.carrier, z ∈ rr ↔
        z ∈ r' ∧ ∃ l ∈ lo, ∃ y' ∈ M.carrier, z = ZFSet.pair l y') ∧
      augLe C B f lo (ZFSet.pair (ZFSet.pair b rr) ∅) (ZFSet.pair p₀ ∅) := by
    bookdef [def_augLe hf]
  refine h.of_iff fun ρ hρ ↦ ?_
  have hrm := restrict_mem (hρ 2) (hρ 0)
  have hiff : ∀ rr ∈ M.carrier,
      (∀ z ∈ M.carrier, z ∈ rr ↔ z ∈ ρ 2 ∧ ∃ l ∈ ρ 0, ∃ y' ∈ M.carrier, z = ZFSet.pair l y') ↔
      rr = restrict (ρ 2) (ρ 0) := fun rr hrr ↦ by
    constructor
    · intro hall; refine ZFSet.ext fun z ↦ ?_
      by_cases hz : z ∈ M.carrier
      · refine (hall z hz).trans ?_; rw [mem_restrict]
        exact and_congr_right fun hzv ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
          exists_congr fun y' ↦ ⟨fun ⟨_, he⟩ ↦ he, fun he ↦
            ⟨TransitiveModel.trans (ran_mem (hρ 2)) (mem_ran.mpr ⟨l, he ▸ hzv⟩), he⟩⟩
      · exact ⟨fun hx ↦ (hz (TransitiveModel.trans hrr hx)).elim,
          fun hx ↦ (hz (TransitiveModel.trans hrm hx)).elim⟩
    · intro he z _; rw [he, mem_restrict]
      exact and_congr_right fun hzv ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
        exists_congr fun y' ↦ ⟨fun he' ↦
          ⟨TransitiveModel.trans (ran_mem (hρ 2)) (mem_ran.mpr ⟨l, he' ▸ hzv⟩), he'⟩,
          And.right⟩
  constructor
  · rintro ⟨rr, hrr, hri, hle⟩; rwa [← (hiff rr hrr).mp hri]
  · intro hle; exact ⟨restrict (ρ 2) (ρ 0), hrm, (hiff _ hrm).mpr rfl, hle⟩

set_option linter.longDeclaration false in
private theorem exists_seg_tables {K : PairIter C B f δ}
    (I : PairIter C B f i) (H : Cuts M.carrier i δ x)
    (hT : T ∈ M.carrier) (ht : t ∈ T)
    (_he_mem : ∀ n ∈ M.carrier, e n ∈ M.carrier)
    (he_def : Definable2 M.carrier fun y n ↦ y = e n)
    (he_code : ∀ n, ∀ hn : n ∈ ZFSet.omega.{u},
      Code (K.stage _ (H.inside n hn)).augmented T (e n)) :
    ∃ Afn Lfn, Afn ∈ M.carrier ∧ IsFunction Afn ∧ ZFSet.omega.{u} ⊆ dom Afn ∧
      Lfn ∈ M.carrier ∧
      (∀ n, ∀ hn : n ∈ ZFSet.omega.{u},
        (K.stage _ (H.inside n hn)).augmented.IsMaxAntichain (apply Afn n) ∧
        (∀ z ∈ apply Afn n,
          let lo := apply x n; let hi := apply x (insert n n)
          let P_r := rho C B f lo hi T (e (insert n n))
          At P_r z t ∨
            Refutes (K.stage _ (H.inside n hn)).augmented P_r z t) ∧
        (∀ b₀ ∈ B.P, ∀ r₀ ∈ C.pool (apply x n), ∀ w₀ ∈ C.tails (apply x n),
          let lo := apply x n; let hi := apply x (insert n n)
          let P_r := rho C B f lo hi T (e (insert n n))
          At P_r (ZFSet.pair (ZFSet.pair b₀ r₀) w₀) t →
          let v₁ := apply (apply Lfn n) (ZFSet.pair (ZFSet.pair b₀ r₀) w₀)
          ∃ c₀ ∈ B.P, ∃ w₁ ∈ C.tails hi, v₁ ∈ C.pool hi ∧
            CaptureEvents.Forces (K.stage _ (H.inside _ (next_nat hn))).augmented
              (e (insert n n)) (ZFSet.pair (ZFSet.pair c₀ v₁) w₁) t ∧
            (K.stage _ (H.inside n hn)).poset.Le (ZFSet.pair b₀ r₀)
              (ZFSet.pair c₀ (restrict v₁ lo)) ∧
            w₁ ⊆ w₀ ∧ CaptureIteration.Plan.Matches lo hi w₀ v₁ C.indices)) := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have haug_amb := prod_mem K.poset.P_mem (C.tails_internal i I.mem)
  have hAamb := powersetIn_mem haug_amb
  have hLamb := powersetIn_mem (prod_mem haug_amb (C.pool_mem K.mem))
  have _ : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
  have h_augl : Definable3 M.carrier fun lo q1 q2 ↦ augLe C B f lo q1 q2 := def_augLe K.book
  have h_augc : Definable3 M.carrier fun lo q1 q2 ↦ augCompat C B f lo q1 q2 := by
    unfold augCompat
    zfdef [def_augP C B, fun j hj ↦ augP_mem (C := C) (B := B) hj, h_augl]
  have h_isF : Definable3 M.carrier fun D1 D2 L' ↦ ZFSet.IsFunc D1 D2 L' := by
    have h' : Definable3 M.carrier fun D1 D2 L' ↦
        (∀ z ∈ L', ∃ x ∈ D1, ∃ y ∈ D2, z = ZFSet.pair x y) ∧
        ∀ x ∈ D1, ∃ y ∈ D2, ZFSet.pair x y ∈ L' ∧ ∀ y' ∈ D2, ZFSet.pair x y' ∈ L' → y' = y := by
      zfdef
    refine h'.of_iff fun ρ _ ↦ ⟨fun ⟨hsub, hall⟩ ↦ ⟨fun z hz ↦ ?_, fun x hx ↦ ?_⟩,
      fun ⟨hsub, hall⟩ ↦ ⟨fun z hz ↦ ?_, fun x hx ↦ ?_⟩⟩
    · obtain ⟨x, hx, y, hy, rfl⟩ := hsub z hz; exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
    · obtain ⟨y, hy, hxy, huniq⟩ := hall x hx
      exact ⟨y, hxy, fun y' hy' ↦ huniq y' (ZFSet.pair_mem_prod.mp (by
        obtain ⟨x', hx', y'', hy'', he⟩ := hsub _ hy'
        exact he ▸ ZFSet.pair_mem_prod.mpr ⟨hx', hy''⟩)).2 hy'⟩
    · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
      exact ⟨x, hx, y, hy, rfl⟩
    · obtain ⟨y, hxy, huniq⟩ := hall x hx
      exact ⟨y, (ZFSet.pair_mem_prod.mp (hsub hxy)).2, hxy, fun y' _ hy' ↦ huniq y' hy'⟩
  have hrho4 : Def4 M.carrier fun P_r lo hi En ↦ P_r = rho C B f lo hi T En :=
    Def5.app (rho_def (C := C) (B := B) K.book) (.var 0) (.var 1) (.var 2) (.const hT) (.var 3)
  let IsA (n A' : ZFSet.{u}) : Prop :=
    ∃ lo ∈ M.carrier, lo = apply x n ∧
    ∃ hi ∈ M.carrier, hi = apply x (insert n n) ∧
    ∃ En ∈ M.carrier, En = e (insert n n) ∧
    ∃ P_r ∈ M.carrier, (P_r = rho C B f lo hi T En) ∧
      A' ⊆ augP C B lo ∧
      (∀ z₁ ∈ A', ∀ z₂ ∈ A', z₁ ≠ z₂ → ¬ augCompat C B f lo z₁ z₂) ∧
      (∀ z ∈ augP C B lo, ∃ z' ∈ A', augCompat C B f lo z z') ∧
      (∀ z ∈ A', At P_r z t ∨ ∀ z' ∈ augP C B lo, augLe C B f lo z' z → ¬ At P_r z' t)
  have hIsA_def : Definable2 M.carrier IsA := by
    have _ := H.mem; have _ := hT; have _ := TransitiveModel.trans hT ht
    have h_app_d := CaptureVertices.def_app (V := M.carrier)
    have h_app_m := @CaptureVertices.app_mem M.carrier _
    have h_next_m : ∀ n ∈ M.carrier, insert n n ∈ M.carrier := next_mem
    unfold IsA
    have h' : Definable2 M.carrier fun n A' ↦
        ∃ lo ∈ M.carrier, lo = apply x n ∧
        ∃ hi ∈ M.carrier, hi = apply x (insert n n) ∧
        ∃ En ∈ M.carrier, En = e (insert n n) ∧
        ∃ P_r ∈ M.carrier, (P_r = rho C B f lo hi T En) ∧
          A' ⊆ augP C B lo ∧
          (∀ z₁ ∈ A', ∀ z₂ ∈ A', z₁ ≠ z₂ → ¬ augCompat C B f lo z₁ z₂) ∧
          (∀ z ∈ augP C B lo, ∃ z' ∈ A', augCompat C B f lo z z') ∧
          (∀ z ∈ A', At P_r z t ∨ ∀ z' ∈ augP C B lo, augLe C B f lo z' z → ¬ At P_r z' t) := by
      have _ := hrho4
      have hr : Definable2 M.carrier fun n A' ↦
          ∃ lo ∈ M.carrier, lo = apply x n ∧
          ∃ hi ∈ M.carrier, hi = apply x (insert n n) ∧
          ∃ En ∈ M.carrier, En = e (insert n n) ∧
          ∃ P_r ∈ M.carrier,
            ((fun a b c d ↦ a = rho C B f b c T d) P_r lo hi En) ∧
            A' ⊆ augP C B lo ∧
            (∀ z₁ ∈ A', ∀ z₂ ∈ A', z₁ ≠ z₂ → ¬ augCompat C B f lo z₁ z₂) ∧
            (∀ z ∈ augP C B lo, ∃ z' ∈ A', augCompat C B f lo z z') ∧
            (∀ z ∈ A', At P_r z t ∨ ∀ z' ∈ augP C B lo, augLe C B f lo z' z → ¬ At P_r z' t) := by
        have hbody : Def5 M.carrier fun A' lo hi En P_r ↦
            P_r = rho C B f lo hi T En ∧
            A' ⊆ augP C B lo ∧
            (∀ z₁ ∈ A', ∀ z₂ ∈ A', z₁ ≠ z₂ → ¬ augCompat C B f lo z₁ z₂) ∧
            (∀ z ∈ augP C B lo, ∃ z' ∈ A', augCompat C B f lo z z') ∧
            (∀ z ∈ A', At P_r z t ∨
              ∀ z' ∈ augP C B lo, augLe C B f lo z' z → ¬ At P_r z' t) := by
          have hrest : Def4 M.carrier fun A' lo P_r z ↦
              A' ⊆ augP C B lo := by
            unfold Def4
            exact ((by zfdef [def_augP C B, fun j hj ↦ augP_mem (C := C) (B := B) hj] :
              Definable2 M.carrier fun A' lo ↦ A' ⊆ augP C B lo).reindex
              fun | 0 => 0 | _ => 1).of_iff fun _ _ ↦ Iff.rfl
          have hr1 : Def4 M.carrier fun A' lo P_r _ ↦
              A' ⊆ augP C B lo ∧
              (∀ z₁ ∈ A', ∀ z₂ ∈ A', z₁ ≠ z₂ → ¬ augCompat C B f lo z₁ z₂) ∧
              (∀ z ∈ augP C B lo, ∃ z' ∈ A', augCompat C B f lo z z') ∧
              (∀ z ∈ A', At P_r z t ∨
                ∀ z' ∈ augP C B lo, augLe C B f lo z' z → ¬ At P_r z' t) := by
            have h3 : Definable3 M.carrier fun A' lo P_r ↦
                A' ⊆ augP C B lo ∧
                (∀ z₁ ∈ A', ∀ z₂ ∈ A', z₁ ≠ z₂ → ¬ augCompat C B f lo z₁ z₂) ∧
                (∀ z ∈ augP C B lo, ∃ z' ∈ A', augCompat C B f lo z z') ∧
                (∀ z ∈ A', At P_r z t ∨
                  ∀ z' ∈ augP C B lo, augLe C B f lo z' z → ¬ At P_r z' t) := by
              zfdef [def_augP C B, fun j hj ↦ augP_mem (C := C) (B := B) hj,
                h_augl, h_augc, def_at]
            exact (h3.reindex fun | 0 => 0 | 1 => 1 | _ => 2).of_iff fun _ _ ↦ Iff.rfl
          exact DefinablePred.and (hrho4.reindex fun | 0 => 4 | 1 => 1 | 2 => 2 | _ => 3)
            (hr1.reindex fun | 0 => 0 | 1 => 1 | 2 => 4 | _ => 0)
        have hlo : Definable2 M.carrier fun lo n ↦ lo = apply x n := by
          zfdef [h_app_d, h_app_m]
        have hhi : Definable2 M.carrier fun hi n ↦ hi = apply x (insert n n) := by
          zfdef [h_app_d, h_app_m, next_def (V := M.carrier), h_next_m]
        have hEn : Definable2 M.carrier fun En n ↦ En = e (insert n n) := by
          zfdef [he_def, he_mem, next_def (V := M.carrier), h_next_m]
        exact (DefinablePred.ex (DefinablePred.and (hlo.reindex fun | 0 => 0 | _ => 1)
          (DefinablePred.ex (DefinablePred.and (hhi.reindex fun | 0 => 0 | _ => 2)
            (DefinablePred.ex (DefinablePred.and (hEn.reindex fun | 0 => 0 | _ => 3)
              (DefinablePred.ex (hbody.reindex
                fun | 0 => 5 | 1 => 3 | 2 => 2 | 3 => 1 | _ => 0)))))))).of_iff
          fun _ _ ↦ Iff.rfl
      exact hr
    exact h'
  have hAtot : ∀ n ∈ ZFSet.omega.{u}, ∃ A' ∈ powersetIn M.carrier
      (ZFSet.prod K.poset.P (C.tails i)), IsA n A' := by
    intro n hn
    have hlo_d := H.inside n hn
    have hhi_d := H.inside _ (next_nat hn)
    let I_n := K.stage _ hlo_d
    let J_n := K.stage _ hhi_d
    have hE' := he_code _ (next_nat hn)
    let P_r := rho C B f (apply x n) (apply x (insert n n)) T (e (insert n n))
    have hP_code := I_n.rho_code J_n hT hE'.mem
    obtain ⟨A', D⟩ := I_n.decision hP_code.mem (TransitiveModel.trans hT ht)
    have hA'_sub : A' ⊆ ZFSet.prod K.poset.P (C.tails i) := fun z hz ↦ by
      obtain ⟨p', hp', w', hw', rfl⟩ := ZFSet.mem_prod.mp (D.max.1.1 hz)
      obtain ⟨b', hb', r', hr', rfl⟩ := ZFSet.mem_prod.mp hp'
      exact ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hb', mem_pool.mpr ((mem_pool.mp hr').mono
          (K.ord.isTransitive _ hlo_d))⟩,
         tails_sub_pfr I.mem I_n.mem (H.lower hn) hw'⟩
    refine ⟨A', (mem_powersetIn haug_amb).mpr ⟨D.mem, hA'_sub⟩,
      _, I_n.mem, rfl, _, J_n.mem, rfl, _, hE'.mem, rfl, _, hP_code.mem, rfl,
      I_n.augP_eq ▸ D.max.1.1,
      fun z₁ hz₁ z₂ hz₂ hne hc ↦ D.max.1.2 z₁ hz₁ z₂ hz₂ hne (I_n.augCompat_iff.mp hc),
      fun z hz ↦ let ⟨z', hz', hcz⟩ := D.max.2 z (I_n.augP_eq ▸ hz);
        ⟨z', hz', I_n.augCompat_iff.mpr hcz⟩,
      fun z hz ↦ (D.verdict z hz).imp id fun h2 z' hz' hle ↦
        h2 z' (I_n.augP_eq ▸ hz') (I_n.augLe_iff.mp hle)⟩
  obtain ⟨Afn, hAfn_m, hAfn_f, hAfn_spec⟩ :=
    exists_selector_of_definable hω hAamb hIsA_def hAtot
  let IsL (n L' : ZFSet.{u}) : Prop :=
    ∃ lo ∈ M.carrier, lo = apply x n ∧
    ∃ hi ∈ M.carrier, hi = apply x (insert n n) ∧
    ∃ En ∈ M.carrier, En = e (insert n n) ∧
    ∃ P_r ∈ M.carrier, (P_r = rho C B f lo hi T En) ∧
      ZFSet.IsFunc (augP C B lo) (C.pool hi) L' ∧
      ∀ b' ∈ B.P, ∀ r' ∈ C.pool lo, ∀ w' ∈ C.tails lo,
        At P_r (ZFSet.pair (ZFSet.pair b' r') w') t →
        ∃ c' ∈ B.P, ∃ w'' ∈ C.tails hi,
          apply L' (ZFSet.pair (ZFSet.pair b' r') w') ∈ C.pool hi ∧
          augForces C B f hi En
            (ZFSet.pair (ZFSet.pair c' (apply L' (ZFSet.pair (ZFSet.pair b' r') w'))) w'') t ∧
          augLe C B f lo (ZFSet.pair (ZFSet.pair b' r') ∅)
            (ZFSet.pair (ZFSet.pair c'
              (restrict (apply L' (ZFSet.pair (ZFSet.pair b' r') w')) lo)) ∅) ∧
          w'' ⊆ w' ∧
          CaptureIteration.Plan.Matches lo hi w'
            (apply L' (ZFSet.pair (ZFSet.pair b' r') w')) C.indices
  have hIsL_def : Definable2 M.carrier IsL := by
    have _ := H.mem; have _ := B.P_mem; have _ := hT; have _ := TransitiveModel.trans hT ht
    have h_app_d := CaptureVertices.def_app (V := M.carrier)
    have h_app_m := @CaptureVertices.app_mem M.carrier _
    have h_next_m : ∀ n ∈ M.carrier, insert n n ∈ M.carrier := next_mem
    have hbody : Def5 M.carrier fun L' lo hi En P_r ↦
        P_r = rho C B f lo hi T En ∧
        ZFSet.IsFunc (augP C B lo) (C.pool hi) L' ∧
        ∀ b' ∈ B.P, ∀ r' ∈ C.pool lo, ∀ w' ∈ C.tails lo,
          At P_r (ZFSet.pair (ZFSet.pair b' r') w') t →
          ∃ c' ∈ B.P, ∃ w'' ∈ C.tails hi,
            apply L' (ZFSet.pair (ZFSet.pair b' r') w') ∈ C.pool hi ∧
            augForces C B f hi En
              (ZFSet.pair (ZFSet.pair c' (apply L' (ZFSet.pair (ZFSet.pair b' r') w'))) w'') t ∧
            augLe C B f lo (ZFSet.pair (ZFSet.pair b' r') ∅)
              (ZFSet.pair (ZFSet.pair c'
                (restrict (apply L' (ZFSet.pair (ZFSet.pair b' r') w')) lo)) ∅) ∧
            w'' ⊆ w' ∧
            CaptureIteration.Plan.Matches lo hi w'
              (apply L' (ZFSet.pair (ZFSet.pair b' r') w')) C.indices := by
      have hrest : Def5 M.carrier fun L' lo hi En P_r ↦
          ZFSet.IsFunc (augP C B lo) (C.pool hi) L' ∧
          ∀ b' ∈ B.P, ∀ r' ∈ C.pool lo, ∀ w' ∈ C.tails lo,
            At P_r (ZFSet.pair (ZFSet.pair b' r') w') t →
            ∃ c' ∈ B.P, ∃ w'' ∈ C.tails hi,
              ∃ v' ∈ C.pool hi, v' = apply L' (ZFSet.pair (ZFSet.pair b' r') w') ∧
              augForces C B f hi En (ZFSet.pair (ZFSet.pair c' v') w'') t ∧
              augLe C B f lo (ZFSet.pair (ZFSet.pair b' r') ∅)
                (ZFSet.pair (ZFSet.pair c' (restrict v' lo)) ∅) ∧
              w'' ⊆ w' ∧ CaptureIteration.Plan.Matches lo hi w' v' C.indices := by
        bookdef [h_isF, def_augP C B, fun j hj ↦ augP_mem (C := C) (B := B) hj,
          C.pool_def, C.pool_internal, C.tails_def, C.tails_internal, def_at,
          h_app_d, h_app_m, def_augForces K.book, def_pairLe_res_pfr C B K.book,
          def_matches_pfr C]
      have hrest' : Def5 M.carrier fun L' lo hi En P_r ↦
          ZFSet.IsFunc (augP C B lo) (C.pool hi) L' ∧
          ∀ b' ∈ B.P, ∀ r' ∈ C.pool lo, ∀ w' ∈ C.tails lo,
            At P_r (ZFSet.pair (ZFSet.pair b' r') w') t →
            ∃ c' ∈ B.P, ∃ w'' ∈ C.tails hi,
              apply L' (ZFSet.pair (ZFSet.pair b' r') w') ∈ C.pool hi ∧
              augForces C B f hi En
                (ZFSet.pair (ZFSet.pair c' (apply L' (ZFSet.pair (ZFSet.pair b' r') w'))) w'') t ∧
              augLe C B f lo (ZFSet.pair (ZFSet.pair b' r') ∅)
                (ZFSet.pair (ZFSet.pair c'
                  (restrict (apply L' (ZFSet.pair (ZFSet.pair b' r') w')) lo)) ∅) ∧
              w'' ⊆ w' ∧
              CaptureIteration.Plan.Matches lo hi w'
                (apply L' (ZFSet.pair (ZFSet.pair b' r') w')) C.indices :=
        hrest.of_iff fun ρ hρ ↦ and_congr_right fun _ ↦
          forall₂_congr fun b' hb' ↦ forall₂_congr fun r' hr' ↦ forall₂_congr fun w' hw' ↦
          imp_congr Iff.rfl <| exists_congr fun c' ↦ and_congr_right fun _ ↦
          exists_congr fun w'' ↦ and_congr_right fun _ ↦
            ⟨fun ⟨_, hvp, rfl, hf, hl, hs, hm⟩ ↦ ⟨hvp, hf, hl, hs, hm⟩,
             fun ⟨hvp, hf, hl, hs, hm⟩ ↦ ⟨_, hvp, rfl, hf, hl, hs, hm⟩⟩
      exact DefinablePred.and (hrho4.reindex fun | 0 => 4 | 1 => 1 | 2 => 2 | _ => 3) hrest'
    have hlo : Definable2 M.carrier fun lo n ↦ lo = apply x n := by
      zfdef [h_app_d, h_app_m]
    have hhi : Definable2 M.carrier fun hi n ↦ hi = apply x (insert n n) := by
      zfdef [h_app_d, h_app_m, next_def (V := M.carrier), h_next_m]
    have hEn : Definable2 M.carrier fun En n ↦ En = e (insert n n) := by
      zfdef [he_def, he_mem, next_def (V := M.carrier), h_next_m]
    exact (DefinablePred.ex (DefinablePred.and (hlo.reindex fun | 0 => 0 | _ => 1)
      (DefinablePred.ex (DefinablePred.and (hhi.reindex fun | 0 => 0 | _ => 2)
        (DefinablePred.ex (DefinablePred.and (hEn.reindex fun | 0 => 0 | _ => 3)
          (DefinablePred.ex (hbody.reindex
            fun | 0 => 5 | 1 => 3 | 2 => 2 | 3 => 1 | _ => 0)))))))).of_iff
      fun _ _ ↦ Iff.rfl
  have hLtot : ∀ n ∈ ZFSet.omega.{u},
      ∃ L' ∈ powersetIn M.carrier
        (ZFSet.prod (ZFSet.prod K.poset.P (C.tails i)) (C.pool δ)), IsL n L' := by
    intro n hn
    have hlo_d := H.inside n hn
    have hhi_d := H.inside _ (next_nat hn)
    let I_n := K.stage _ hlo_d
    let J_n := K.stage _ hhi_d
    have hE' := he_code _ (next_nat hn)
    let P_r := rho C B f (apply x n) (apply x (insert n n)) T (e (insert n n))
    have hP_code := I_n.rho_code J_n hT hE'.mem
    let Pick (z v' : ZFSet.{u}) : Prop :=
      ∃ b' ∈ B.P, ∃ r' ∈ C.pool (apply x n), ∃ w' ∈ C.tails (apply x n),
        z = ZFSet.pair (ZFSet.pair b' r') w' ∧
        (At P_r (ZFSet.pair (ZFSet.pair b' r') w') t →
          ∃ c' ∈ B.P, ∃ w'' ∈ C.tails (apply x (insert n n)),
            v' ∈ C.pool (apply x (insert n n)) ∧
            augForces C B f (apply x (insert n n)) (e (insert n n))
              (ZFSet.pair (ZFSet.pair c' v') w'') t ∧
            augLe C B f (apply x n) (ZFSet.pair (ZFSet.pair b' r') ∅)
              (ZFSet.pair (ZFSet.pair c' (restrict v' (apply x n))) ∅) ∧
            w'' ⊆ w' ∧
            CaptureIteration.Plan.Matches (apply x n) (apply x (insert n n)) w' v' C.indices)
    have hPick_def : Definable2 M.carrier Pick := by
      have _ := B.P_mem; have _ := C.pool_mem I_n.mem; have _ := C.pool_mem J_n.mem
      have _ := C.tails_internal _ I_n.mem; have _ := C.tails_internal _ J_n.mem
      have _ := hP_code.mem; have _ := hE'.mem; have _ := TransitiveModel.trans hT ht
      have _ := I_n.mem; have _ := J_n.mem; have _ := K.book
      unfold Pick
      bookdef [def_at, def_augForces K.book, def_pairLe_res_pfr C B K.book, def_matches_pfr C]
    obtain ⟨L', hL'_m, hL'_f, hL'_spec⟩ :=
      exists_selector_of_definable (augP_mem I_n.mem) (C.pool_mem J_n.mem) hPick_def fun z hz ↦ by
        rw [I_n.augP_eq] at hz
        obtain ⟨p', hp', w', hw', rfl⟩ := ZFSet.mem_prod.mp hz
        obtain ⟨b', hb', r', hr', rfl⟩ := ZFSet.mem_prod.mp hp'
        by_cases hat : At P_r (ZFSet.pair (ZFSet.pair b' r') w') t
        · obtain ⟨c', hc', v', hv', w'', hw'', hf'', hle'', hsub'', hgd''⟩ :=
            (I_n.at_rho J_n hz ht).mp hat
          refine ⟨v', hv', b', hb', r', hr', w', hw', rfl,
            fun _ ↦ ⟨c', hc', w'', hw'', hv', J_n.augForces_iff.mpr hf'', ?_, hsub'', hgd''⟩⟩
          exact I_n.augLe_iff.mpr (prodPoset_le_iff.mpr
            ⟨hle'', (C.sys.tail I_n.mem).le_refl ∅
              (System.mem_poset.mpr ⟨C.sys.empty,
                fun _ hx ↦ (mem_dom.mp hx).elim fun _ hy ↦ (ZFSet.notMem_empty _ hy).elim⟩)⟩)
        · exact ⟨∅, mem_pool.mpr (C.empty_valid _), b', hb', r', hr', w', hw', rfl,
            fun ha' ↦ (hat ha').elim⟩
    have hL'_mem : L' ∈ powersetIn M.carrier
        (ZFSet.prod (ZFSet.prod K.poset.P (C.tails i)) (C.pool δ)) :=
      (mem_powersetIn (prod_mem haug_amb (C.pool_mem K.mem))).mpr ⟨hL'_m, fun z hz ↦ by
        obtain ⟨q', hq', v', hv', rfl⟩ := ZFSet.mem_prod.mp (hL'_f.1 hz)
        obtain ⟨p', hp', w', hw', rfl⟩ := ZFSet.mem_prod.mp hq'
        obtain ⟨b', hb', r', hr', rfl⟩ := ZFSet.mem_prod.mp hp'
        exact ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
              ⟨hb', mem_pool.mpr ((mem_pool.mp hr').mono (K.ord.isTransitive _ hlo_d))⟩,
            tails_sub_pfr I.mem I_n.mem (H.lower hn) hw'⟩,
           mem_pool.mpr ((mem_pool.mp hv').mono (K.ord.isTransitive _ hhi_d))⟩⟩
    refine ⟨L', hL'_mem, _, I_n.mem, rfl, _, J_n.mem, rfl, _, hE'.mem, rfl, _, hP_code.mem, rfl,
      hL'_f, fun b' hb' r' hr' w' hw' hat ↦ ?_⟩
    have hqz : ZFSet.pair (ZFSet.pair b' r') w' ∈ augP C B (apply x n) :=
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb', hr'⟩, hw'⟩
    obtain ⟨b₁, -, r₁, -, w₁, -, heq, hspec⟩ := hL'_spec _ hqz
    obtain ⟨hbr, rfl⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hbr
    exact hspec hat
  obtain ⟨Lfn, hLfn_m, hLfn_f, hLfn_spec⟩ :=
    exists_selector_of_definable hω hLamb hIsL_def hLtot
  refine ⟨Afn, Lfn, hAfn_m, isFunction_of_isFunc hAfn_f,
    (dom_eq_of_isFunc hAfn_f).symm.subset, hLfn_m, fun n hn ↦ ?_⟩
  have hlo_d := H.inside n hn
  have hhi_d := H.inside _ (next_nat hn)
  let I_n := K.stage _ hlo_d
  let J_n := K.stage _ hhi_d
  obtain ⟨_, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, hsub, hanti, hmax, hdec⟩ := hAfn_spec n hn
  obtain ⟨_, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, _, hLs⟩ := hLfn_spec n hn
  refine ⟨⟨⟨I_n.augP_eq.symm ▸ hsub, fun z₁ hz₁ z₂ hz₂ hne hc ↦
      hanti z₁ hz₁ z₂ hz₂ hne (I_n.augCompat_iff.mpr hc)⟩,
      fun z hz ↦ let ⟨z', hz', hc⟩ := hmax z (I_n.augP_eq.symm ▸ hz);
        ⟨z', hz', I_n.augCompat_iff.mp hc⟩⟩,
    fun z hz ↦ (hdec z hz).imp id fun h2 z' hz' hle ↦
      h2 z' (I_n.augP_eq.symm ▸ hz') (I_n.augLe_iff.mpr hle),
    fun b₀ hb₀ r₀ hr₀ w₀ hw₀ hat ↦ ?_⟩
  obtain ⟨c₀, hc₀, w₁, hw₁, hvp, hf₁, hle₁, hw1w, hmt₁⟩ := hLs b₀ hb₀ r₀ hr₀ w₀ hw₀ hat
  exact ⟨c₀, hc₀, w₁, hw₁, hvp, J_n.augForces_iff.mp hf₁,
    (prodPoset_le_iff.mp (I_n.augLe_iff.mp hle₁)).1, hw1w, hmt₁⟩

/-! ### 3. `PairMixing.fuse` and `PairMixing.limit_answers` -/

private theorem seen_stage_zero_pfr {K : PairIter C B f δ}
    (I : PairIter C B f i) {j' rseg : ZFSet.{u}} (_hj' : j' ∈ δ) (he : j' = i)
    (J' : PairIter C B f j') {ev : ZFSet.{u}}
    (hsup : I.Supported s ev (ZFSet.pair a u) t)
    (hmem' : ZFSet.pair a (restrict (splice δ i rseg u) j') ∈ K.projFilter J' G)
    (hu : u ∈ C.pool i) :
    J'.Seen s ev (K.projFilter J' G) t := by
  subst he
  have hJI : J' = I := Subsingleton.elim _ _
  subst hJI
  rw [splice_cut (mem_pool.mp hu)] at hmem'
  obtain ⟨w₀, hw₀, hw0s, hf₀⟩ := hsup
  exact ⟨ZFSet.pair a u, hmem', w₀, hw₀, hw0s, hf₀⟩

private theorem def_failure_cut_pfr (K₀ : PairIter C B f δ)
    (hT : T ∈ M.carrier) (hE : E ∈ M.carrier) (hx : x ∈ M.carrier) :
    Definable2 M.carrier fun y n ↦ y = failure C B f δ T E (apply x n) := by
  have _ := hx
  have hfd := failure_def (C := C) (B := B) K₀.book K₀.mem hT hE
  have h_app_d : Definable2 M.carrier fun y n ↦ y = apply x n := by
    zfdef [CaptureVertices.def_app (V := M.carrier), @CaptureVertices.app_mem M.carrier _]
  exact (DefinablePred.ex (DefinablePred.and
    (h_app_d.reindex fun | 0 => 0 | _ => 2)
    (hfd.reindex fun | 0 => 1 | _ => 0))).of_iff fun ρ hρ ↦
    ⟨fun ⟨w, _, he, hfe⟩ ↦ by
        change w = apply x (ρ 1) at he
        change ρ 0 = failure C B f δ T E w at hfe
        exact he ▸ hfe,
     fun hfe ↦ ⟨apply x (ρ 1), CaptureVertices.app_mem _ hx _ (hρ 1), rfl, hfe⟩⟩

set_option linter.longDeclaration false in
/-- Simultaneous multi-segment fusion for `PairIter` along `H : Cuts M.carrier i δ x`. -/
theorem PairMixing.fuse {K : PairIter C B f δ} (mix : PairMixing K)
    (I : PairIter C B f i) (h : i ⊆ δ) (H : Cuts M.carrier i δ x)
    (hSafe : ∀ k, ∀ hk : k ∈ δ, (K.stage k hk).Safe)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hs : C.Pattern i s)
    (he_mem : ∀ n ∈ M.carrier, e n ∈ M.carrier)
    (he_def : Definable2 M.carrier fun y n ↦ y = e n)
    (he_code : ∀ n, ∀ hn : n ∈ ZFSet.omega.{u},
      Code (K.stage _ (H.inside n hn)).augmented T (e n))
    (hX : X ∈ M.carrier) (hsub : X ⊆ δ \ i) (hcnt : IsCountableIn M.carrier X)
    (ha : a ∈ B.P) (hu : u ∈ C.pool i)
    (h₀ : I.Supported s (e ∅) (ZFSet.pair a u) t)
    (hstep : ∀ n, ∀ hn : n ∈ ZFSet.omega.{u},
      ∀ G, IsGeneric (K.stage _ (H.inside n hn)).poset G →
        (K.stage _ (H.inside n hn)).Seen s (e n) G t →
        (K.stage _ (H.inside n hn)).Seen s
          (rho C B f (apply x n) (apply x (insert n n)) T (e (insert n n))) G t) :
    ∃ p ∈ C.pool δ, restrict p i = u ∧
      CaptureIteration.Plan.Matches i δ s p C.indices ∧ X ⊆ dom p ∧
      ∀ G, IsGeneric K.poset G → ZFSet.pair a p ∈ G →
        ∀ n, ∀ hn : n ∈ ZFSet.omega.{u},
          (K.stage _ (H.inside n hn)).Seen s (e n)
            (K.projFilter (K.stage _ (H.inside n hn)) G) t := by
  obtain ⟨Afn, Lfn, hAfn_m, hAfn_fn, hAfn_dom, hLfn_m, hseg⟩ :=
    exists_seg_tables (K := K) I H hT ht he_mem he_def he_code
  obtain ⟨y, hy, hys, hXy, hsp⟩ :=
    span_family (K := K) I H (hSafe i (H.inside ∅ (zfNat_mem_omega 0) |>
      fun _ ↦ by
        exact (show i ∈ δ by rw [← H.first]; exact H.inside ∅ (zfNat_mem_omega 0))) |>
      fun h0 ↦ by exact h0)
    hSafe hs hAfn_m hAfn_fn hAfn_dom (fun n hn ↦ (hseg n hn).1)
    hX (fun l hl ↦ ZFSet.mem_sdiff.mpr ⟨K.sub (ZFSet.mem_sdiff.mp (hsub hl)).1,
      (ZFSet.mem_sdiff.mp (hsub hl)).2⟩) hcnt
  let s_use := restrict y δ
  have hs_use_p : s_use ∈ (C.sys.poset K.mem).P :=
    C.sys.restriction (E := C.κ) (F := δ) (hE := C.sys.coords) (hF := K.mem)
      (System.mem_poset.mpr ⟨(System.mem_poset.mp hy).1,
        fun l hl ↦ C.sys.dom_subset (System.mem_poset.mp hy).1 hl⟩)
  have hs_use_s : s_use ⊆ s := fun _ hz ↦ hys (mem_restrict.mp hz).1
  let Tasks (l p' e' : ZFSet.{u}) : Prop :=
    ∃ n ∈ ZFSet.omega.{u}, l ∈ apply x (insert n n) \ apply x n ∧
      ∃ b' ∈ B.P, ∃ r' ∈ C.pool l, p' = ZFSet.pair b' r' ∧
      ∃ b₀ ∈ B.P, ∃ r₀ ∈ C.pool (apply x n), ∃ w₀ ∈ C.tails (apply x n),
        ZFSet.pair (ZFSet.pair b₀ r₀) w₀ ∈ apply Afn n ∧ w₀ ⊆ y ∧
        At (rho C B f (apply x n) (apply x (insert n n)) T (e (insert n n)))
          (ZFSet.pair (ZFSet.pair b₀ r₀) w₀) t ∧
        augLe C B f (apply x n)
          (ZFSet.pair (ZFSet.pair b' (restrict r' (apply x n))) ∅)
          (ZFSet.pair (ZFSet.pair b₀ r₀) ∅) ∧
        ZFSet.pair l e' ∈ apply (apply Lfn n) (ZFSet.pair (ZFSet.pair b₀ r₀) w₀)
  have hTasks_def : Definable3 M.carrier Tasks := by
    have _ := H.mem; have _ := hAfn_m; have _ := hLfn_m; have _ := B.P_mem
    have _ := hT; have _ := TransitiveModel.trans hT ht; have _ := K.book
    have _ := TransitiveModel.trans (C.sys.tail I.mem).P_mem hy
    have _ : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
    have h_app_d := CaptureVertices.def_app (V := M.carrier)
    have h_app_m := @CaptureVertices.app_mem M.carrier _
    have h_next_m : ∀ n ∈ M.carrier, insert n n ∈ M.carrier := next_mem
    have hrho4 : Def4 M.carrier fun P_r lo hi En ↦ P_r = rho C B f lo hi T En :=
      Def5.app (rho_def (C := C) (B := B) K.book) (.var 0) (.var 1) (.var 2) (.const hT) (.var 3)
    have hAtRho : Def4 M.carrier fun lo hi En q' ↦ At (rho C B f lo hi T En) q' t :=
      (DefinablePred.ex (DefinablePred.and
        (hrho4.reindex fun | 0 => 0 | 1 => 1 | 2 => 2 | _ => 3)
        ((by zfdef [def_at] : Definable2 M.carrier fun P_r q' ↦ At P_r q' t).reindex
          fun | 0 => 0 | _ => 4))).of_iff fun ρ hρ ↦
        ⟨fun ⟨_, _, he, ha'⟩ ↦ by
            dsimp only [Function.comp_apply, envCons] at he ha' ⊢
            exact he ▸ ha',
         fun ha' ↦ ⟨_, rho_mem K.book (hρ 0) (hρ 1) hT (hρ 2), rfl, ha'⟩⟩
    unfold Tasks
    bookdef [h_app_d, h_app_m, next_def (V := M.carrier), h_next_m,
      diff_def (V := M.carrier), diff_internal (V := M.carrier),
      C.pool_def, C.pool_internal, C.tails_def, C.tails_internal,
      he_def, he_mem, hAtRho, def_res_pairLe_pfr C B K.book]
  have hInst : PairInstructions K s_use Tasks := by
    refine ⟨hTasks_def, ?_, ?_⟩
    · intro l m hlm b' _ r' _ e' _
        ⟨n, hn, hlseg, b'', _, r'', _, hpe,
          b₀, hb₀, r₀, hr₀, w₀, hw₀, _, hwy, hat, _, hle⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
      obtain ⟨_, _, _, _, hvp, _, _, _, hmg⟩ := (hseg n hn).2.2 b₀ hb₀ r₀ hr₀ w₀ hw₀ hat
      have hvv := mem_pool.mp hvp
      obtain ⟨m', _, ξ, hξ, hlm', hve⟩ := hvv.parts (mem_dom.mpr ⟨_, hle⟩)
      have hms : ZFSet.pair l m ∈ y := (mem_restrict.mp hlm).1
      have hms' : ZFSet.pair l m' ∈ y := hwy (hmg (pair_mem_restrict.mpr ⟨hlm', hlseg⟩))
      have hmm : m' = m := (C.sys.function (System.mem_poset.mp hy).1).2 l m' m hms' hms
      exact ⟨ξ, hξ, hmm ▸ (apply_eq_of_mem hvv.fn hle).symm.trans hve⟩
    · intro l hld _ b₁ hb₁ r₁ hr₁ b₂ hb₂ r₂ hr₂ hcomp e₁ _ e₂ _
        ⟨n₁, hn₁, hls₁, b₁', _, r₁', _, hpe₁,
          b₀₁, hb₀₁, r₀₁, hr₀₁, w₀₁, hw₀₁, hA₁, hw₁y, hat₁, hle₁, hmem₁⟩
        ⟨n₂, hn₂, hls₂, b₂', _, r₂', _, hpe₂,
          b₀₂, hb₀₂, r₀₂, hr₀₂, w₀₂, hw₀₂, hA₂, hw₂y, _, hle₂, hmem₂⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe₂
      have hneq : n₁ = n₂ := H.apart hn₁ hn₂ hls₁ hls₂
      subst hneq
      have hlo_d := H.inside n₁ hn₁
      have hI₁ := K.stage _ hlo_d
      have hsub_ll : apply x n₁ ⊆ l := by
        by_contra hnl
        rcases (K.ord.mem hld).mem_trichotomous hI₁.ord with hlt | heq | hgt
        · exact (ZFSet.mem_sdiff.mp hls₁).2 hlt
        · exact hnl (heq ▸ fun _ hx ↦ hx)
        · exact hnl ((K.ord.mem hld).isTransitive _ hgt)
      have hle_r₁ : hI₁.poset.Le (ZFSet.pair b₁ (restrict r₁ (apply x n₁)))
          (ZFSet.pair b₀₁ r₀₁) :=
        (prodPoset_le_iff.mp (hI₁.augLe_iff.mp hle₁)).1
      have hle_r₂ : hI₁.poset.Le (ZFSet.pair b₂ (restrict r₂ (apply x n₁)))
          (ZFSet.pair b₀₂ r₀₂) :=
        (prodPoset_le_iff.mp (hI₁.augLe_iff.mp hle₂)).1
      have hcomp_i : hI₁.poset.Compat (ZFSet.pair b₀₁ r₀₁) (ZFSet.pair b₀₂ r₀₂) := by
        obtain ⟨z, hz, h1, h2⟩ := hcomp
        obtain ⟨c, hc, s', hs', rfl⟩ := ZFSet.mem_prod.mp hz
        have h1' := (K.stage l hld).le_iff.mp h1
        have h2' := (K.stage l hld).le_iff.mp h2
        have hsi : restrict s' (apply x n₁) ∈ C.pool (apply x n₁) :=
          mem_pool.mpr ((mem_pool.mp hs').cut hI₁.mem)
        have hce1 := h1'.2.2.2.2.2.cut (mem_pool.mp hs').fn (mem_pool.mp hr₁).fn hI₁.ord
        have hce2 := h2'.2.2.2.2.2.cut (mem_pool.mp hs').fn (mem_pool.mp hr₂).fn hI₁.ord
        exact ⟨ZFSet.pair c (restrict s' (apply x n₁)), ZFSet.pair_mem_prod.mpr ⟨hc, hsi⟩,
          (hI₁.le_iff.mpr ⟨hc, hsi, hb₁, mem_pool.mpr ((mem_pool.mp hr₁).cut hI₁.mem),
            h1'.2.2.2.2.1, hce1⟩).trans hle_r₁,
          (hI₁.le_iff.mpr ⟨hc, hsi, hb₂, mem_pool.mpr ((mem_pool.mp hr₂).cut hI₁.mem),
            h2'.2.2.2.2.1, hce2⟩).trans hle_r₂⟩
      obtain ⟨w₀, hw₀, hw01, hw02⟩ :=
        tail_compat_of_sub (C.sys.function (System.mem_poset.mp hy).1) hw₀₁ hw₀₂ hw₁y hw₂y
      obtain ⟨z₀, hz₀, hz01, hz02⟩ := hcomp_i
      have haug_c : hI₁.augmented.Compat
          (ZFSet.pair (ZFSet.pair b₀₁ r₀₁) w₀₁) (ZFSet.pair (ZFSet.pair b₀₂ r₀₂) w₀₂) :=
        ⟨ZFSet.pair z₀ w₀, ZFSet.pair_mem_prod.mpr ⟨hz₀, hw₀⟩,
          prodPoset_le_iff.mpr ⟨hz01, hw01⟩, prodPoset_le_iff.mpr ⟨hz02, hw02⟩⟩
      have heqA : ZFSet.pair (ZFSet.pair b₀₁ r₀₁) w₀₁ = ZFSet.pair (ZFSet.pair b₀₂ r₀₂) w₀₂ := by
        by_contra hne
        exact (hseg n₁ hn₁).1.1.2 _ hA₁ _ hA₂ hne haug_c
      obtain ⟨hbr, rfl⟩ := ZFSet.pair_inj.mp heqA
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hbr
      obtain ⟨_, _, _, _, hvp, _, _, _, _⟩ := (hseg n₁ hn₁).2.2 b₀₁ hb₀₁ r₀₁ hr₀₁ w₀₁ hw₀₁ hat₁
      exact (mem_pool.mp hvp).fn.2 l e₁ e₂ hmem₁ hmem₂
  obtain ⟨rseg, hrseg_v, hgrseg, hful⟩ := mix.mix_guide hs_use_p hInst
  have hp_v : C.Valid δ (splice δ i rseg u) := hrseg_v.splice (mem_pool.mp hu) K.mem I.mem h
  refine ⟨splice δ i rseg u, mem_pool.mpr hp_v, splice_cut (mem_pool.mp hu), ?_, ?_, ?_⟩
  · intro z hz
    obtain ⟨hz1, l, hl, m, he⟩ := mem_restrict.mp hz
    obtain ⟨hm, ξ, hξ⟩ := pair_mem_guide.mp (he ▸ hz1)
    change ZFSet.pair l (ZFSet.pair m ξ) ∈ u ∪ restrict rseg (δ \ i) at hξ
    have hgr_eq : ZFSet.pair l m ∈ guide rseg C.indices := by
      rcases ZFSet.mem_union.mp hξ with h1 | h2
      · exact ((ZFSet.mem_sdiff.mp hl).2 ((mem_pool.mp hu).bound (mem_dom.mpr ⟨_, h1⟩))).elim
      · exact pair_mem_guide.mpr ⟨hm, ξ, (mem_restrict.mp h2).1⟩
    rw [hgrseg] at hgr_eq
    exact hs_use_s (he ▸ hgr_eq)
  · intro l hl
    have hld : l ∈ dom s_use := by
      obtain ⟨m, hm⟩ := mem_dom.mp (hXy hl)
      exact mem_dom.mpr ⟨m, pair_mem_restrict.mpr ⟨hm, (ZFSet.mem_sdiff.mp (hsub hl)).1⟩⟩
    rw [← hgrseg, hrseg_v.dom_eq] at hld
    obtain ⟨e', he'⟩ := mem_dom.mp hld
    exact mem_dom.mpr ⟨e', ZFSet.mem_union.mpr (.inr (pair_mem_restrict.mpr ⟨he', hsub hl⟩))⟩
  · intro G hG hapG n hn
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    induction m with
    | zero =>
      have h0d := H.inside ∅ hn
      have hcut : ZFSet.pair a (restrict (splice δ i rseg u) (apply x ∅)) ∈
          K.projFilter (K.stage (apply x ∅) h0d) G :=
        K.cut_mem_projFilter (K.stage (apply x ∅) h0d)
          (K.ord.isTransitive _ h0d) hG ha (mem_pool.mpr hp_v) hapG
      exact seen_stage_zero_pfr I h0d H.first (K.stage (apply x ∅) h0d) h₀ hcut hu
    | succ m ih =>
      have hm := zfNat_mem_omega.{u} m
      have hlo_d := H.inside (zfNat m) hm
      have hhi_d := H.inside (zfNat (m + 1)) hn
      have hlo_hi := H.step (zfNat m) hm
      let I_m := K.stage (apply x (zfNat m)) hlo_d
      let J_m := K.stage (apply x (zfNat (m + 1))) hhi_d
      have hGm := K.projFilter_generic I_m (K.ord.isTransitive _ hlo_d) hG
      obtain ⟨q_m, hq_mG, w_m, hw_m, hwm_s, hfm⟩ := hstep (zfNat m) hm _ hGm (ih hm)
      have hsm := hseg (zfNat m) hm
      have hmax' : I_m.augmented.IsMaxAntichain (apply Afn (zfNat m)) := hsm.1
      have hdec' := hsm.2.1
      have hLs' := hsm.2.2
      let P_r := rho C B f (apply x (zfNat m)) (apply x (zfNat (m + 1))) T (e (zfNat (m + 1)))
      let y_m := restrict y (C.κ \ apply x (zfNat m))
      have hy_m : y_m ∈ (C.sys.tail I_m.mem).P :=
        C.sys.restriction (E := C.κ) (F := C.κ \ apply x (zfNat m))
          (hE := C.sys.coords) (hF := sdiff_mem C.sys.coords I_m.mem)
          (System.mem_poset.mpr ⟨(System.mem_poset.mp hy).1,
            fun l hl ↦ C.sys.dom_subset (System.mem_poset.mp hy).1 hl⟩)
      have hym_s : y_m ⊆ s := fun _ hz ↦ hys (mem_restrict.mp hz).1
      have hpred : ∀ q' ∈ I_m.poset.P, ∃ r' ∈ I_m.poset.P, I_m.poset.Le r' q' ∧
          ∃ p₀ ∈ I_m.poset.P, ∃ w₀ ∈ (C.sys.tail I_m.mem).P,
            ZFSet.pair p₀ w₀ ∈ apply Afn (zfNat m) ∧ w₀ ⊆ y ∧ I_m.poset.Le r' p₀ := by
        intro q' hq'
        obtain ⟨z₁, hz₁, z₂, hz₂, h1, h2⟩ :=
          hmax'.2 (ZFSet.pair q' y_m) (ZFSet.pair_mem_prod.mpr ⟨hq', hy_m⟩)
        obtain ⟨p₀, hp₀, w₀, hw₀, rfl⟩ := ZFSet.mem_prod.mp (hmax'.1.1 hz₁)
        obtain ⟨r', hr', v', hv', rfl⟩ := ZFSet.mem_prod.mp hz₂
        obtain ⟨hr'q, hv'y⟩ := prodPoset_le_iff.mp h1
        obtain ⟨hr'p, hv'w⟩ := prodPoset_le_iff.mp h2
        have hagree_yw : Agree y w₀ := fun l y1 y2 hy1 hy2 ↦ by
          have hl2 : l ∈ dom w₀ := mem_dom.mpr ⟨y2, hy2⟩
          have hl_not : l ∉ apply x (zfNat m) :=
            (ZFSet.mem_sdiff.mp ((System.mem_poset.mp hw₀).2 hl2)).2
          have hl_k : l ∈ C.κ := (ZFSet.mem_sdiff.mp ((System.mem_poset.mp hw₀).2 hl2)).1
          have h1v : ZFSet.pair l y1 ∈ v' :=
            (System.le_iff.mp hv'y).2.2 (pair_mem_restrict.mpr
              ⟨hy1, ZFSet.mem_sdiff.mpr ⟨hl_k, hl_not⟩⟩)
          have h2v : ZFSet.pair l y2 ∈ v' := (System.le_iff.mp hv'w).2.2 hy2
          exact (C.sys.function (System.mem_poset.mp hv').1).2 l y1 y2 h1v h2v
        exact ⟨r', hr', hr'q, p₀, hp₀, w₀, hw₀, hz₁,
          hsp (zfNat m) hm w₀ (mem_ran.mpr ⟨p₀, hz₁⟩) hagree_yw, hr'p⟩
      have hA'm : apply Afn (zfNat m) ∈ M.carrier :=
        apply_mem hAfn_m (TransitiveModel.trans omega_mem hm)
      have hDm : ZFSet.sep (fun q' ↦ ∃ p₀ ∈ I_m.poset.P, ∃ w₀ ∈ (C.sys.tail I_m.mem).P,
          ZFSet.pair p₀ w₀ ∈ apply Afn (zfNat m) ∧ w₀ ⊆ y ∧ I_m.poset.Le q' p₀)
          I_m.poset.P ∈ M.carrier := by
        have _ := I_m.poset.P_mem; have _ := (C.sys.tail I_m.mem).P_mem
        have _ := hA'm; have _ := TransitiveModel.trans (C.sys.tail I.mem).P_mem hy
        exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def I_m.poset]) I_m.poset.P_mem
      obtain ⟨q', hq'G, hq'D⟩ := hGm.meets_dense _ hDm fun r' hr' ↦ by
        obtain ⟨r'', hr'', hr''r, h1⟩ := hpred r' hr'
        exact ⟨r'', ZFSet.mem_sep.mpr ⟨hr'', h1⟩, hr''r⟩
      obtain ⟨p₀, hp₀, w₀, hw₀, hpwA, hwy, hq'p⟩ := (ZFSet.mem_sep.mp hq'D).2
      have hp₀G := hGm.upward hq'G hp₀ hq'p
      have hcomp_qp : I_m.poset.Compat q_m p₀ :=
        let ⟨z', hz'G, hz'q, hz'p⟩ := hGm.directed hq_mG hp₀G
        ⟨z', hGm.subset hz'G, hz'q, hz'p⟩
      have hpos_rho : At P_r (ZFSet.pair p₀ w₀) t :=
        (hdec' _ hpwA).resolve_right (Supported.not_refuted ⟨w_m, hw_m, hwm_s, hfm⟩
          (hs.tail I.mem I_m.mem (H.lower hm)).fn hcomp_qp hw₀ (hwy.trans hys))
      obtain ⟨b₀, hb₀, r₀, hr₀, rfl⟩ := ZFSet.mem_prod.mp hp₀
      obtain ⟨c₀, hc₀, w₁, hw₁, hvp, hf₁, hle₁, hw1w, hmt₁⟩ :=
        hLs' b₀ hb₀ r₀ hr₀ w₀ hw₀ hpos_rho
      let v₁ := apply (apply Lfn (zfNat m)) (ZFSet.pair (ZFSet.pair b₀ r₀) w₀)
      have hap_mG := K.cut_mem_projFilter I_m (K.ord.isTransitive _ hlo_d)
        hG ha (mem_pool.mpr hp_v) hapG
      obtain ⟨z', hz'G, hz'p, hz'a⟩ := hGm.directed hp₀G hap_mG
      obtain ⟨c, hc, r, hr, rfl⟩ := ZFSet.mem_prod.mp (hGm.subset hz'G)
      have hsp_J := splice_mem_projFilter_pfr K hlo_d hhi_d hlo_hi hG ha hc
        (mem_pool.mpr hp_v) hr hapG hz'G
      have hsp_v : C.Valid (apply x (zfNat (m + 1)))
          (splice (apply x (zfNat (m + 1))) (apply x (zfNat m))
            (restrict (splice δ i rseg u) (apply x (zfNat (m + 1)))) r) :=
        (hp_v.cut J_m.mem).splice (mem_pool.mp hr) J_m.mem I_m.mem hlo_hi
      have hcr_v : PairExtends f c r (restrict v₁ (apply x (zfNat m))) :=
        (I_m.le_iff.mp (hz'p.trans hle₁)).2.2.2.2.2
      have hcb : B.Le c c₀ := (I_m.le_iff.mp (hz'p.trans hle₁)).2.2.2.2.1
      have hsp_to_v : J_m.poset.Le
          (ZFSet.pair c (splice (apply x (zfNat (m + 1))) (apply x (zfNat m))
            (restrict (splice δ i rseg u) (apply x (zfNat (m + 1)))) r))
          (ZFSet.pair c₀ v₁) := by
        refine J_m.le_iff.mpr ⟨hc, mem_pool.mpr hsp_v, hc₀, hvp, hcb, fun l hl ↦ ?_, fun l hl ↦ ?_⟩
        · by_cases hli : l ∈ apply x (zfNat m)
          · have hl' : l ∈ dom (restrict v₁ (apply x (zfNat m))) := by
              rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hl, hli⟩
            obtain ⟨e', he'⟩ := mem_dom.mp (hcr_v.1 hl')
            exact mem_dom.mpr ⟨e', ZFSet.mem_union.mpr (.inl he')⟩
          · have hlji : l ∈ apply x (zfNat (m + 1)) \ apply x (zfNat m) :=
              ZFSet.mem_sdiff.mpr ⟨(mem_pool.mp hvp).bound hl, hli⟩
            obtain ⟨m', _, ξ, _, hlm, _⟩ := (mem_pool.mp hvp).parts hl
            have hmy : ZFSet.pair l m' ∈ y := hwy (hmt₁ (pair_mem_restrict.mpr ⟨hlm, hlji⟩))
            have hld : l ∈ dom s_use :=
              mem_dom.mpr ⟨m', pair_mem_restrict.mpr ⟨hmy, K.ord.isTransitive _ hhi_d
                (ZFSet.mem_sdiff.mp hlji).1⟩⟩
            rw [← hgrseg, hrseg_v.dom_eq] at hld
            obtain ⟨e', he'⟩ := mem_dom.mp hld
            have hldi : l ∈ δ \ i := ZFSet.mem_sdiff.mpr
              ⟨K.ord.isTransitive _ hhi_d (ZFSet.mem_sdiff.mp hlji).1,
               fun hli' ↦ (ZFSet.mem_sdiff.mp hlji).2 (H.lower hm hli')⟩
            exact mem_dom.mpr ⟨e', ZFSet.mem_union.mpr (.inr
              (pair_mem_restrict.mpr ⟨pair_mem_restrict.mpr
                ⟨ZFSet.mem_union.mpr (.inr (pair_mem_restrict.mpr ⟨he', hldi⟩)),
                 (mem_pool.mp hvp).bound hl⟩, hlji⟩))⟩
        · by_cases hli : l ∈ apply x (zfNat m)
          · have hl' : l ∈ dom (restrict v₁ (apply x (zfNat m))) := by
              rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hl, hli⟩
            have hcut : restrict (splice (apply x (zfNat (m + 1))) (apply x (zfNat m))
                (restrict (splice δ i rseg u) (apply x (zfNat (m + 1)))) r) l = restrict r l := by
              ext z; simp only [mem_restrict]
              refine ⟨fun ⟨hz, m', hm', y'', he⟩ ↦ ?_, fun ⟨hz, m', hm', y'', he⟩ ↦
                ⟨ZFSet.mem_union.mpr (.inl hz), m', hm', y'', he⟩⟩
              rcases ZFSet.mem_union.mp hz with hzr | hzq
              · exact ⟨hzr, m', hm', y'', he⟩
              · obtain ⟨_, m'', hm'', _, he'⟩ := mem_restrict.mp hzq
                obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (he.symm.trans he')
                exact ((ZFSet.mem_sdiff.mp hm'').2 (I_m.ord.isTransitive l hli hm')).elim
            have happ := apply_eq_of_mem hsp_v.fn
              (ZFSet.mem_union.mpr (.inl (pair_apply_mem (mem_pool.mp hr).fn (hcr_v.1 hl'))))
            rw [hcut, happ]
            have h1 := hcr_v.2 l hl'
            rwa [apply_restrict (mem_pool.mp hvp).fn hl hli] at h1
          · have hlji : l ∈ apply x (zfNat (m + 1)) \ apply x (zfNat m) :=
              ZFSet.mem_sdiff.mpr ⟨(mem_pool.mp hvp).bound hl, hli⟩
            obtain ⟨m', _, ξ, _, hlm, _⟩ := (mem_pool.mp hvp).parts hl
            have hmy : ZFSet.pair l m' ∈ y := hwy (hmt₁ (pair_mem_restrict.mpr ⟨hlm, hlji⟩))
            have hld : l ∈ dom s_use :=
              mem_dom.mpr ⟨m', pair_mem_restrict.mpr ⟨hmy, K.ord.isTransitive _ hhi_d
                (ZFSet.mem_sdiff.mp hlji).1⟩⟩
            have hldi : l ∈ δ \ i := ZFSet.mem_sdiff.mpr
              ⟨K.ord.isTransitive _ hhi_d (ZFSet.mem_sdiff.mp hlji).1,
               fun hli' ↦ (ZFSet.mem_sdiff.mp hlji).2 (H.lower hm hli')⟩
            have hsub_il : apply x (zfNat m) ⊆ l := by
              by_contra hnl
              rcases (J_m.ord.mem ((mem_pool.mp hvp).bound hl)).mem_trichotomous I_m.ord
                with hlt | heq | hgt
              · exact hli hlt
              · exact hnl (heq ▸ fun _ hx ↦ hx)
              · exact hnl ((J_m.ord.mem ((mem_pool.mp hvp).bound hl)).isTransitive _ hgt)
            have hres_m : restrict (restrict (splice (apply x (zfNat (m + 1))) (apply x (zfNat m))
                (restrict (splice δ i rseg u) (apply x (zfNat (m + 1)))) r) l)
                (apply x (zfNat m)) = r := by
              ext z; simp only [mem_restrict]
              constructor
              · rintro ⟨⟨hz, _⟩, m'', hm'', y'', he''⟩
                rcases ZFSet.mem_union.mp hz with hzr | hzq
                · exact hzr
                · obtain ⟨_, m''', hm''', _, he'''⟩ := mem_restrict.mp hzq
                  obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (he''.symm.trans he''')
                  exact ((ZFSet.mem_sdiff.mp hm''').2 hm'').elim
              · intro hzr
                obtain ⟨m'', y'', rfl⟩ := (mem_pool.mp hr).fn.1 z hzr
                have hm'' := (mem_pool.mp hr).bound (mem_dom.mpr ⟨y'', hzr⟩)
                exact ⟨⟨ZFSet.mem_union.mpr (.inl hzr), m'', hsub_il hm'', y'', rfl⟩,
                  m'', hm'', y'', rfl⟩
            have htask : Tasks l (ZFSet.pair c
                (restrict (splice (apply x (zfNat (m + 1))) (apply x (zfNat m))
                  (restrict (splice δ i rseg u) (apply x (zfNat (m + 1)))) r) l))
                (apply v₁ l) := by
              refine ⟨zfNat m, hm, hlji, c, hc, _, mem_pool.mpr (hsp_v.cut
                  (TransitiveModel.trans J_m.mem ((mem_pool.mp hvp).bound hl))), rfl,
                b₀, hb₀, r₀, hr₀, w₀, hw₀, hpwA, hwy, hpos_rho,
                ?_, pair_apply_mem (mem_pool.mp hvp).fn hl⟩
              rw [hres_m]
              exact I_m.augLe_iff.mpr (prodPoset_le_iff.mpr
                ⟨hz'p, (C.sys.tail I_m.mem).le_refl ∅
                  (System.mem_poset.mpr ⟨C.sys.empty,
                    fun _ hx ↦ (mem_dom.mp hx).elim fun _ hy ↦ (ZFSet.notMem_empty _ hy).elim⟩)⟩)
            have hrseg_l : l ∈ dom rseg := by
              rw [← hgrseg, hrseg_v.dom_eq] at hld; exact hld
            have happ_eq : apply (splice (apply x (zfNat (m + 1))) (apply x (zfNat m))
                (restrict (splice δ i rseg u) (apply x (zfNat (m + 1)))) r) l =
                apply rseg l :=
              apply_eq_of_mem hsp_v.fn (ZFSet.mem_union.mpr (.inr
                (pair_mem_restrict.mpr ⟨pair_mem_restrict.mpr
                  ⟨ZFSet.mem_union.mpr (.inr (pair_mem_restrict.mpr
                    ⟨pair_apply_mem hrseg_v.fn hrseg_l, hldi⟩)),
                   (mem_pool.mp hvp).bound hl⟩, hlji⟩)))
            rw [happ_eq]
            exact (hful l hld c hc _ (mem_pool.mpr (hsp_v.cut
                (TransitiveModel.trans J_m.mem ((mem_pool.mp hvp).bound hl))))
              (apply v₁ l) ((mem_pool.mp hvp).entry hl) htask).1
      have hGJ := K.projFilter_generic J_m (K.ord.isTransitive _ hhi_d) hG
      exact ⟨ZFSet.pair c₀ v₁, hGJ.upward hsp_J (ZFSet.pair_mem_prod.mpr ⟨hc₀, hvp⟩) hsp_to_v,
        w₁, hw₁, hw1w.trans (hwy.trans hys), hf₁⟩

/-- Pure answers at any limit ordinal `δ` from `Answers` on all proper segments. -/
theorem PairMixing.limit_answers {K₀ : PairIter C B f δ} (mix : PairMixing K₀)
    (hl : ∀ j ∈ δ, insert j j ∈ δ) (I : PairIter C B f i) (hi : i ∈ δ)
    (hSafeK : K₀.Safe) (hSafe : ∀ j, ∀ hj : j ∈ δ, (K₀.stage j hj).Safe)
    (ha : ∀ j, ∀ hj : j ∈ δ, ∀ k, ∀ J : PairIter C B f k, k ⊆ j →
      Answers J (K₀.stage j hj)) :
    Answers I K₀ := by
  intro s hs G hG T E t hT ht hE
  by_cases hpos : K₀.Witness i G s E t
  · exact .inl hpos
  right
  have h := K₀.ord.isTransitive i hi
  obtain ⟨q, hq, hf⟩ := (I.seen_failure K₀ h (hSafe i hi) hG hs hT ht hE.mem).mpr hpos
  obtain ⟨a, haP, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hq)
  obtain ⟨A, D⟩ := K₀.decision hE.mem (TransitiveModel.trans hT ht)
  obtain ⟨X, hX, hXsub, hXcnt, hu_cov⟩ := D.active_support hSafeK (hs.tail I.mem K₀.mem h)
  obtain ⟨x, H, hx⟩ := exists_cuts K₀.mem K₀.ord hl hi hX hXsub hXcnt
  have h₀ : I.Supported s (failure C B f δ T E (apply x ∅)) (ZFSet.pair a u) t := by
    rw [H.first]; exact hf
  have hX' := sdiff_mem hX I.mem
  have hsub' : X \ i ⊆ δ \ i := fun _ hz ↦
    ZFSet.mem_sdiff.mpr ⟨hXsub (ZFSet.mem_sdiff.mp hz).1, (ZFSet.mem_sdiff.mp hz).2⟩
  have hcnt' := isCountableIn_of_subset hX' hX (fun _ hz ↦ (ZFSet.mem_sdiff.mp hz).1) hXcnt
  obtain ⟨p, hp, hpeq, hpmt, hpd, hp'⟩ :=
    PairMixing.fuse (K := K₀) (e := fun j ↦ failure C B f δ T E (apply x j))
      mix I h H hSafe hT ht hs
      (fun _ hn ↦ failure_mem K₀.book K₀.mem hT hE.mem _ (CaptureVertices.app_mem _ H.mem _ hn))
    (def_failure_cut_pfr K₀ hT hE.mem H.mem)
    (fun n hn ↦ (K₀.stage _ (H.inside n hn)).failure_code K₀ hT hE.mem)
    hX' hsub' hcnt' haP hu h₀
    (PairMixing.failure_propagates mix H I hSafeK hSafe ha hs hT ht hE)
  have hs' := hs.tail I.mem K₀.mem h
  refine ⟨a, haP, p, hp, hpeq.symm ▸ hq, hpmt,
    (K₀.supported_iff hSafeK (ZFSet.pair_mem_prod.mpr ⟨haP, hp⟩) hs' (TransitiveModel.trans hT ht)
      (opposite_code _ hT hE.mem)).mpr ?_⟩
  intro L hL hapL
  refine (K₀.seen_opposite_of_not_seen hSafeK hL hs' hT ht hE).mpr ?_
  intro he
  obtain ⟨y, hy, hys, hd'⟩ := hSafeK.spans hs' D
  have hpred : ∀ q' ∈ K₀.poset.P, ∃ r' ∈ K₀.poset.P, K₀.poset.Le r' q' ∧
      ∃ p₀ ∈ K₀.poset.P, ∃ w₀ ∈ (C.sys.tail K₀.mem).P,
        ZFSet.pair p₀ w₀ ∈ A ∧ w₀ ⊆ y ∧ K₀.poset.Le r' p₀ := by
    intro q' hq'
    obtain ⟨z₁, hz₁, z₂, hz₂, h1, h2⟩ := D.max.2 (ZFSet.pair q' y)
      (ZFSet.pair_mem_prod.mpr ⟨hq', hy⟩)
    obtain ⟨p₀, hp₀, w₀, hw₀, rfl⟩ := ZFSet.mem_prod.mp (D.max.1.1 hz₁)
    obtain ⟨r', hr', v', hv', rfl⟩ := ZFSet.mem_prod.mp hz₂
    obtain ⟨hr'q, hv'y⟩ := prodPoset_le_iff.mp h1
    obtain ⟨hr'p, hv'w⟩ := prodPoset_le_iff.mp h2
    exact ⟨r', hr', hr'q, p₀, hp₀, w₀, hw₀, hz₁,
      hd' w₀ (mem_ran.mpr ⟨p₀, hz₁⟩) ((System.compat_iff hy hw₀).mp ⟨v', hv', hv'y, hv'w⟩), hr'p⟩
  have hDm : ZFSet.sep (fun q' ↦ ∃ p₀ ∈ K₀.poset.P, ∃ w₀ ∈ (C.sys.tail K₀.mem).P,
      ZFSet.pair p₀ w₀ ∈ A ∧ w₀ ⊆ y ∧ K₀.poset.Le q' p₀) K₀.poset.P ∈ M.carrier := by
    have _ := K₀.poset.P_mem; have _ := (C.sys.tail K₀.mem).P_mem
    have _ := D.mem; have _ := TransitiveModel.trans (C.sys.tail K₀.mem).P_mem hy
    exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def K₀.poset]) K₀.poset.P_mem
  obtain ⟨q', hq'L, hq'D⟩ := hL.meets_dense _ hDm fun r' hr' ↦ by
    obtain ⟨r'', hr'', hr''r, h1⟩ := hpred r' hr'
    exact ⟨r'', ZFSet.mem_sep.mpr ⟨hr'', h1⟩, hr''r⟩
  obtain ⟨p₀, hp₀, w₀, hw₀, hpwA, hwy, hq'p⟩ := (ZFSet.mem_sep.mp hq'D).2
  have hp₀L := hL.upward hq'L hp₀ hq'p
  obtain ⟨u₀, hu₀L, w₁, hw₁, hw1s, hf₁⟩ := he
  have hpos_E : At E (ZFSet.pair p₀ w₀) t :=
    (D.verdict _ hpwA).resolve_right (Supported.not_refuted ⟨w₁, hw₁, hw1s, hf₁⟩ hs'.fn
      (let ⟨z', hz'L, hz'1, hz'2⟩ := hL.directed hu₀L hp₀L
       ⟨z', hL.subset hz'L, hz'1, hz'2⟩) hw₀ (hwy.trans hys))
  obtain ⟨a₀, ha₀, v₀, hv₀, rfl⟩ := ZFSet.mem_prod.mp hp₀
  have hv₀_dom : dom v₀ ⊆ X := hu_cov a₀ v₀ w₀ hpwA (hwy.trans hys)
  obtain ⟨n, hn, hm_n⟩ := H.eventually_matches (mem_pool.mp hp) (mem_pool.mp hv₀) hpmt
    (fun _ hk hki ↦ hpd (ZFSet.mem_sdiff.mpr ⟨hv₀_dom hk, hki⟩))
    (fun _ hk ↦ hx _ (hv₀_dom hk))
  have hvn := H.inside n hn
  let J_n := K₀.stage _ hvn
  have hGn := K₀.projFilter_generic J_n (K₀.ord.isTransitive _ hvn) hL
  have hres_n := K₀.cut_mem_projFilter J_n (K₀.ord.isTransitive _ hvn) hL ha₀ hv₀ hp₀L
  have hw_n : K₀.Witness (apply x n) (K₀.projFilter J_n L) s E t → False :=
    (J_n.seen_failure K₀ (K₀.ord.isTransitive _ hvn) (hSafe _ hvn) hGn
      (hs.tail I.mem J_n.mem (H.lower hn)) hT ht hE.mem).mp (hp' L hL hapL n hn)
  exact hw_n ⟨a₀, ha₀, v₀, hv₀, hres_n, hm_n, w₀, hw₀, hwy.trans hys, hE.forces hpos_E⟩

end PairIter

end TopologyByExample.Forcing.CaptureWideModels
