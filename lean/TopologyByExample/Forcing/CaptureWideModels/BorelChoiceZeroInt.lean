/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceFinClose

/-!
# Internal `m = 0` Borel choice preserving `BorelReqFIP`

Upgrades `borel_choice_zero_fip` to an **internal** `ω`-recursion inside `V`
(`Forcing.exists_recursion_of_definable`), producing:

- an internal function `Φ ∈ V` (`ZFSet.IsFunc 𝒜 (borel V X (zfNat r)) Φ`),
- an internal countable family
  `𝒞_new = 𝒞 ∪ { (zfNat 0, signedFiber V X r ext A (apply Φ A)) | A ∈ 𝒜 }`,
- proof of `BorelReqFIP alg r 𝒞_new`!

This exact shape is the base case (`m = 0`) and the inductive-step closure
needed for `borel_choice_m` (`notes/forcing/eight-models/guides.md` lines 40–116).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_V10 (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-! ### 1. Definability of `signedFiber` and single-step `m = 0` choice -/

/-- `signedFiber` in `V` for `R ∈ V` and `Φ ∈ V`. -/
theorem signedFiber_mem (hx : X ∈ V) (r ext : ℕ) {R Φ : ZFSet.{u}} (hRm : R ∈ V) (hΦm : Φ ∈ V) :
    signedFiber V X r ext R Φ ∈ V := by
  have hTm := tuples_mem _ hx _ (zfNat_mem_V10 (r + ext))
  have hlm : liftParam V X r ext Φ ∈ V := by
    have hre : Definable2 V fun y t ↦
        t ∈ tuples V X (zfNat (r + ext)) ∧ y = reindexTuple (r + ext) r (takePrefix r ext) t := by
      have _ := hTm
      have h : Definable2 V fun y t ↦ t ∈ tuples V X (zfNat (r + ext)) ∧
          y ∈ tuples V X (zfNat r) ∧ ∀ i ∈ zfNat r, apply y i = apply t i := by
        have _ : zfNat.{u} r ∈ V := zfNat_mem_V10 r
        have _ := tuples_mem _ hx _ (zfNat_mem_V10 r)
        zfdef [def_app, app_mem]
      exact h.of_iff fun ρ _ ↦ and_congr_right fun ht ↦ by
        have hrm := reindexTuple_mem_tuples hx (takePrefix r ext) ht
        constructor
        · rintro ⟨hy, hall⟩
          have hf1 := (mem_tuples hx (zfNat_mem_omega r)).mp hy
          have hf2 := (mem_tuples hx (zfNat_mem_omega r)).mp hrm
          refine func_ext hf1 hf2 fun i hi ↦ ?_
          obtain ⟨s, rfl⟩ := index_cases hi
          rw [hall (zfNat s.val) hi, apply_reindexTuple (takePrefix r ext) _ s]; rfl
        · rintro he; rw [he]
          exact ⟨hrm, fun i hi ↦ by
            obtain ⟨s, rfl⟩ := index_cases hi
            exact apply_reindexTuple (takePrefix r ext) _ s⟩
    have hre' : DefinablePred V fun ρ ↦
        ρ 1 ∈ tuples V X (zfNat (r + ext)) ∧
        ρ 0 = reindexTuple (r + ext) r (takePrefix r ext) (ρ 1) :=
      (hre.reindex fun | 0 => 0 | _ => 1).of_iff fun _ _ ↦ Iff.rfl
    have hlm_eq : liftParam V X r ext Φ = ZFSet.sep (fun t ↦ t ∈ tuples V X (zfNat (r + ext)) ∧
        ∃ y ∈ V, (t ∈ tuples V X (zfNat (r + ext)) ∧
          y = reindexTuple (r + ext) r (takePrefix r ext) t) ∧ y ∈ Φ)
        (tuples V X (zfNat (r + ext))) := ZFSet.ext fun t ↦ by
      simp only [liftParam, ZFSet.mem_sep]
      refine and_congr_right fun ht ↦ ⟨fun hm ↦ ⟨ht, _,
        TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V10 r))
          (reindexTuple_mem_tuples hx (takePrefix r ext) ht), ⟨ht, rfl⟩, hm⟩,
        fun ⟨_, _, _, ⟨_, he⟩, hm⟩ ↦ he ▸ hm⟩
    rw [hlm_eq]
    exact sep_mem_of_definable (by have _ := hΦm; have _ := hTm; zfdef [hre']) hTm
  refine union_mem (inter_mem hRm hlm) (inter_mem ?_ ?_)
  · exact sep_mem_of_definable (by have _ := hRm; zfdef) hTm
  · exact sep_mem_of_definable (by have _ := hlm; zfdef) hTm

/-- First-order definability of `S = signedFiber V X r ext A Φ ∩ Sprev`. -/
theorem def_signedFiber_inter (hx : X ∈ V) (r ext : ℕ) :
    DefinablePred V fun ρ ↦
      ρ 0 = signedFiber V X r ext (ρ 1) (ρ 2) ∩ ρ 3 := by
  have _ : zfNat.{u} r ∈ V := zfNat_mem_V10 r
  have _ : tuples V X (zfNat (r + ext)) ∈ V := tuples_mem _ hx _ (zfNat_mem_V10 (r + ext))
  have _ : tuples V X (zfNat r) ∈ V := tuples_mem _ hx _ (zfNat_mem_V10 r)
  have hre_iff : ∀ t, t ∈ tuples V X (zfNat (r + ext)) → ∀ Φ : ZFSet.{u},
      (reindexTuple (r + ext) r (takePrefix r ext) t ∈ Φ) ↔
      ∃ y ∈ tuples V X (zfNat r), (∀ i ∈ zfNat r, apply y i = apply t i) ∧ y ∈ Φ := by
    intro t ht Φ
    have hrm := reindexTuple_mem_tuples hx (takePrefix r ext) ht
    constructor
    · intro hm
      exact ⟨reindexTuple (r + ext) r (takePrefix r ext) t, hrm, fun i hi ↦ by
        obtain ⟨s, rfl⟩ := index_cases hi
        exact apply_reindexTuple (takePrefix r ext) t s, hm⟩
    · rintro ⟨y, hy, hall, hym⟩
      have hf1 := (mem_tuples hx (zfNat_mem_omega r)).mp hy
      have hf2 := (mem_tuples hx (zfNat_mem_omega r)).mp hrm
      have he : y = reindexTuple (r + ext) r (takePrefix r ext) t :=
        func_ext hf1 hf2 fun i hi ↦ by
          obtain ⟨s, rfl⟩ := index_cases hi
          rw [hall (zfNat s.val) hi, apply_reindexTuple (takePrefix r ext) t s]; rfl
      rwa [← he]
  have hdef : DefinablePred V fun ρ ↦
      ∀ t ∈ V, t ∈ ρ 0 ↔ t ∈ tuples V X (zfNat (r + ext)) ∧ t ∈ ρ 3 ∧
        ((t ∈ ρ 1 ∧ ∃ y ∈ tuples V X (zfNat r), (∀ i ∈ zfNat r, apply y i = apply t i) ∧
            y ∈ ρ 2) ∨
         (t ∉ ρ 1 ∧ ¬ (∃ y ∈ tuples V X (zfNat r), (∀ i ∈ zfNat r, apply y i = apply t i) ∧
            y ∈ ρ 2))) := by
    zfdef [def_app, app_mem]
  exact hdef.of_iff fun ρ hρ ↦ by
    have hsm := inter_mem (signedFiber_mem hx r ext (hρ 1) (hρ 2)) (hρ 3)
    have hmem_iff : ∀ t, t ∈ signedFiber V X r ext (ρ 1) (ρ 2) ∩ ρ 3 ↔
        t ∈ tuples V X (zfNat (r + ext)) ∧ t ∈ ρ 3 ∧
        ((t ∈ ρ 1 ∧ ∃ y ∈ tuples V X (zfNat r), (∀ i ∈ zfNat r, apply y i = apply t i) ∧
            y ∈ ρ 2) ∨
         (t ∉ ρ 1 ∧ ¬ (∃ y ∈ tuples V X (zfNat r), (∀ i ∈ zfNat r, apply y i = apply t i) ∧
            y ∈ ρ 2))) := fun t ↦ by
      simp only [ZFSet.mem_inter, signedFiber, ZFSet.mem_union, mem_neg, liftParam, ZFSet.mem_sep]
      constructor
      · rintro ⟨(⟨hA, ht, hl⟩ | ⟨⟨ht, hnA⟩, ⟨_, hnl⟩⟩), hS⟩
        · exact ⟨ht, hS, .inl ⟨hA, (hre_iff t ht (ρ 2)).mp hl⟩⟩
        · exact ⟨ht, hS, .inr ⟨hnA, fun hh ↦ hnl ⟨ht, (hre_iff t ht (ρ 2)).mpr hh⟩⟩⟩
      · rintro ⟨ht, hS, (⟨hA, hl⟩ | ⟨hnA, hnl⟩)⟩
        · exact ⟨.inl ⟨hA, ht, (hre_iff t ht (ρ 2)).mpr hl⟩, hS⟩
        · exact ⟨.inr ⟨⟨ht, hnA⟩, ht, fun hh ↦ hnl ((hre_iff t ht (ρ 2)).mp hh.2)⟩, hS⟩
    constructor
    · intro hall; refine ZFSet.ext fun t ↦ ?_
      by_cases ht : t ∈ V
      · rw [hall t ht, hmem_iff t]
      · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (hρ 0) h1)).elim,
          fun h1 ↦ (ht (TransitiveModel.trans hsm h1)).elim⟩
    · intro he t _; rw [he, hmem_iff t]

/-- `badForMeet` for `liftOuter A ∩ (liftOuter Sprev ∩ M)` is definable uniformly
in `(T, N, M, A, Sprev)` whenever `alg.PosDef`. -/
theorem def_badForMeet_param_of_posDef (hx : X ∈ V) {ext : ℕ}
    (alg : BorelChoiceAlg V X ext) (hpd : alg.PosDef) (r : ℕ) :
    DefinablePred V fun ρ ↦
      ρ 1 ∈ ZFSet.omega.{u} ∧ ∃ k : ℕ, ρ 1 = zfNat k ∧
        ρ 0 = badForMeet alg r k (liftOuter V X r k ext (ρ 3 ∩ ρ 4) ∩ ρ 2) := by
  have _ : zfNat.{u} r ∈ V := zfNat_mem_V10 r
  have _ : ZFSet.omega.{u} ∈ V := omega_mem
  have _ := tuples_mem _ hx _ (zfNat_mem_V10 r)
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have hlo := def_liftOuterZF hx r ext
  have hT := def_tuples_eq hx
  have hlo' : DefinablePred V fun ρ ↦
      ρ 0 = liftOuterZF V X (zfNat r) (ρ 5) (zfNat ext) (ρ 1) :=
    (hlo.reindex fun | 0 => 0 | 1 => 5 | _ => 1).of_iff fun _ _ ↦ Iff.rfl
  have hpd' : DefinablePred V fun ρ ↦
      ∃ m : ℕ, ρ 7 = zfNat m ∧ ρ 0 ∈ tuples V X (zfNat m) ∧ alg.pos m (ρ 3) (ρ 0) :=
    (hpd.reindex fun | 0 => 7 | 1 => 3 | _ => 0).of_iff fun _ _ ↦ Iff.rfl
  have hdef : DefinablePred V fun ρ ↦
      ρ 1 ∈ ZFSet.omega.{u} ∧
      ∃ rN ∈ V, rN = ordAdd (zfNat r) (ρ 1) ∧
      ∃ UN ∈ V, UN = tuples V X (ρ 1) ∧
      ∃ AS ∈ V, (∀ z ∈ V, z ∈ AS ↔ z ∈ ρ 3 ∧ z ∈ ρ 4) ∧
      ∃ LO ∈ V, LO = liftOuterZF V X (zfNat r) (ρ 1) (zfNat ext) AS ∧
      ∃ Q ∈ V, (∀ t ∈ V, t ∈ Q ↔ t ∈ LO ∧ t ∈ ρ 2) ∧
      ∀ a ∈ V, a ∈ ρ 0 ↔ a ∈ tuples V X (zfNat r) ∧
        ∃ u ∈ UN, ∃ au ∈ V,
          (∃ TrN ∈ V, TrN = tuples V X rN ∧ au ∈ TrN) ∧
          (∀ i ∈ zfNat r, apply au i = apply a i) ∧
          (∀ j ∈ ρ 1, ∃ w ∈ V, w = ordAdd (zfNat r) j ∧ apply au w = apply u j) ∧
          ¬ (∃ m : ℕ, rN = zfNat m ∧ au ∈ tuples V X (zfNat m) ∧ alg.pos m Q au) := by
    zfdef [hadd, hadd_m, hlo', hT, hpd', def_app (V := V), app_mem (V := V)]
  exact hdef.of_iff fun ρ hρ ↦ by
    have hconc_iff : ∀ (N a u au : ZFSet.{u}), N ∈ V → a ∈ V → u ∈ V → au ∈ V →
        (((∃ TrN ∈ V, TrN = tuples V X (ordAdd (zfNat r) N) ∧ au ∈ TrN) ∧
          (∀ i ∈ zfNat r, apply au i = apply a i) ∧
          (∀ j ∈ N, ∃ w ∈ V, w = ordAdd (zfNat r) j ∧ apply au w = apply u j)) ↔
        IsConcatZF V X (zfNat r) N a u au) := fun N a u au hN _ _ _ ↦ by
      refine and_congr ?_ (and_congr Iff.rfl (forall_congr' fun j ↦ imp_congr_right fun hj ↦ ?_))
      · exact ⟨fun ⟨_, _, rfl, ht⟩ ↦ ht,
          fun ht ↦ ⟨_, tuples_mem _ hx _ (hadd_m _ (zfNat_mem_V10 r) _ hN), rfl, ht⟩⟩
      · exact ⟨fun ⟨_, _, rfl, he⟩ ↦ he,
          fun he ↦ ⟨_, hadd_m _ (zfNat_mem_V10 r) _ (TransitiveModel.trans hN hj), rfl, he⟩⟩
    have hASeq_of : ∀ AS ∈ V, (∀ z ∈ V, z ∈ AS ↔ z ∈ ρ 3 ∧ z ∈ ρ 4) → AS = ρ 3 ∩ ρ 4 :=
      fun AS hASm hall ↦ ZFSet.ext fun z ↦ by
        by_cases hzm : z ∈ V
        · rw [hall z hzm, ZFSet.mem_inter]
        · exact ⟨fun h1 ↦ (hzm (TransitiveModel.trans hASm h1)).elim,
            fun h1 ↦ (hzm (TransitiveModel.trans (hρ 3) (ZFSet.mem_inter.mp h1).1)).elim⟩
    constructor
    · rintro ⟨hNω, _, _, rfl, _, _, rfl, AS, hASm, hASiff, _, _, rfl, Q, hQm, hQiff, hall⟩
      have hASeq := hASeq_of AS hASm hASiff; subst hASeq
      obtain ⟨k, hk⟩ := mem_omega_iff.mp hNω
      refine ⟨hNω, k, hk, ?_⟩
      have hQeq : Q = liftOuter V X r k ext (ρ 3 ∩ ρ 4) ∩ ρ 2 := ZFSet.ext fun t ↦ by
        rw [hk] at hQiff
        by_cases htm : t ∈ V
        · rw [hQiff t htm, liftOuterZF_eq_zfNat hx r k ext (ρ 3 ∩ ρ 4), ZFSet.mem_inter]
        · have hLm := liftOuterZF_mem hx (zfNat_mem_V10 r) (zfNat_mem_V10 k) (zfNat_mem_V10 ext)
            (inter_mem (hρ 3) (hρ 4))
          rw [liftOuterZF_eq_zfNat hx r k ext (ρ 3 ∩ ρ 4)] at hLm
          exact ⟨fun h1 ↦ (htm (TransitiveModel.trans hQm h1)).elim,
            fun h1 ↦ (htm (TransitiveModel.trans hLm (ZFSet.mem_inter.mp h1).1)).elim⟩
      refine ZFSet.ext fun a ↦ ?_
      by_cases ham : a ∈ V
      · rw [hall a ham, mem_badForMeet hx alg]
        refine and_congr_right fun hat ↦ ?_
        rw [hk]
        refine exists_congr fun u ↦ and_congr_right fun hut ↦ ?_
        have hum := TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V10 k)) hut
        have hctm := TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V10 (r + k)))
          (concatTuple_mem_tuples hx hat hut)
        have hau_iff : ∀ au ∈ V,
            ((∃ TrN ∈ V, TrN = tuples V X (ordAdd (zfNat r) (zfNat k)) ∧ au ∈ TrN) ∧
             (∀ i ∈ zfNat r, apply au i = apply a i) ∧
             (∀ j ∈ zfNat k, ∃ w ∈ V, w = ordAdd (zfNat r) j ∧ apply au w = apply u j)) ↔
            au = concatTuple r k a u := fun au haum ↦
          (hconc_iff _ a u au (zfNat_mem_V10 k) ham hum haum).trans (isConcatZF_iff hx hat hut)
        constructor
        · rintro ⟨au, haum, hc1, hc2, hc3, hn⟩
          have he := (hau_iff au haum).mp ⟨hc1, hc2, hc3⟩; subst he
          rw [ordAdd_zfNat] at hn; rw [← hQeq]
          exact fun hp ↦ hn ⟨r + k, rfl, concatTuple_mem_tuples hx hat hut, hp⟩
        · intro hn
          have hc := (hau_iff _ hctm).mpr rfl
          refine ⟨concatTuple r k a u, hctm, hc.1, hc.2.1, hc.2.2, ?_⟩
          rintro ⟨m, hm, -, hp⟩
          rw [ordAdd_zfNat] at hm
          have hme : m = r + k := zfNat_injective hm.symm
          subst hme; rw [hQeq] at hp; exact hn hp
      · exact ⟨fun h1 ↦ (ham (TransitiveModel.trans (hρ 0) h1)).elim,
          fun h1 ↦ (ham (TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V10 r))
            ((mem_badForMeet hx alg).mp h1).1)).elim⟩
    · rintro ⟨hNω, k, hk, hTeq⟩
      have hASm : ρ 3 ∩ ρ 4 ∈ V := inter_mem (hρ 3) (hρ 4)
      have hLm := liftOuterZF_mem hx (zfNat_mem_V10 r) (hρ 1) (zfNat_mem_V10 ext) hASm
      have hQm := inter_mem hLm (hρ 2)
      refine ⟨hNω, _, hadd_m _ (zfNat_mem_V10 r) _ (hρ 1), rfl,
        _, tuples_mem _ hx _ (hρ 1), rfl, _, hASm, fun _ _ ↦ ZFSet.mem_inter,
        _, hLm, rfl, _, hQm, fun _ _ ↦ ZFSet.mem_inter, fun a ham ↦ ?_⟩
      rw [hTeq, mem_badForMeet hx alg, hk]
      refine and_congr_right fun hat ↦ exists_congr fun u ↦ and_congr_right fun hut ↦ ?_
      rw [liftOuterZF_eq_zfNat hx r k ext (ρ 3 ∩ ρ 4)]
      have hum := TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V10 k)) hut
      have hctm := TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V10 (r + k)))
        (concatTuple_mem_tuples hx hat hut)
      constructor
      · intro hn
        have hc := (hconc_iff _ a u _ (zfNat_mem_V10 k) ham hum hctm).mpr
          ((isConcatZF_iff hx hat hut).mpr rfl)
        refine ⟨concatTuple r k a u, hctm, hc.1, hc.2.1, hc.2.2, ?_⟩
        rintro ⟨m, hm, -, hp⟩
        rw [ordAdd_zfNat] at hm
        have hme : m = r + k := zfNat_injective hm.symm
        subst hme; exact hn hp
      · rintro ⟨au, haum, hc1, hc2, hc3, hn⟩
        have hc := (hconc_iff _ a u au (zfNat_mem_V10 k) ham hum haum).mp ⟨hc1, hc2, hc3⟩
        have he := (isConcatZF_iff hx hat hut).mp hc; subst he
        exact fun hp ↦ hn ⟨r + k, ordAdd_zfNat r k, concatTuple_mem_tuples hx hat hut, hp⟩

/-! ### 2. Internal `m = 0` Borel choice preserving `BorelReqFIP` -/

/-- Helper: `concatTuple r 0 a v = a`. -/
theorem concatTuple_zero_right (hx : X ∈ V) {r : ℕ} {a v : ZFSet.{u}}
    (ha : a ∈ tuples V X (zfNat r)) :
    concatTuple r 0 a v = a := by
  have hv0 : v ∈ tuples V X (zfNat 0) → True := fun _ ↦ trivial
  have _ := hv0
  have hf1 := tuple_func (m := r + 0) (A := X) (f := fun t : Fin (r + 0) ↦ apply a (zfNat t.val))
    fun t ↦ apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega r)).mp ha)
      (index_mem (⟨t.val, by omega⟩ : Fin r))
  have hf2 := (mem_tuples hx (zfNat_mem_omega r)).mp ha
  have hf1' : ZFSet.IsFunc (zfNat (r + 0)) X (concatTuple r 0 a v) := by
    change ZFSet.IsFunc (zfNat (r + 0)) X (zfFinSeq (r + 0) fun t ↦
      if t.val < r then apply a (zfNat t.val) else apply v (zfNat (t.val - r)))
    convert hf1 using 2
    funext t; exact ite_eq_left (by omega)
  refine func_ext hf1' hf2 fun i hi ↦ ?_
  obtain ⟨s, rfl⟩ := index_cases hi
  change apply (zfFinSeq (r + 0) fun t ↦
    if t.val < r then apply a (zfNat t.val) else apply v (zfNat (t.val - r)))
    (zfNat s.val) = apply a (zfNat s.val)
  rw [tuple_apply (i := ⟨s.val, by omega⟩)]
  exact ite_eq_left s.isLt

/-- Helper: `liftOuter V X r N ext S` on concatenated tuples checks membership
of `concatTuple r ext a z` in `S`. -/
theorem mem_liftOuter_concat (hx : X ∈ V) {r N ext : ℕ} {S a u z : ZFSet.{u}}
    (ha : a ∈ tuples V X (zfNat r)) (hu : u ∈ tuples V X (zfNat N))
    (hz : z ∈ tuples V X (zfNat ext)) :
    concatTuple (r + N) ext (concatTuple r N a u) z ∈ liftOuter V X r N ext S ↔
      concatTuple r ext a z ∈ S := by
  have hct := concatTuple_mem_tuples hx (concatTuple_mem_tuples hx ha hu) hz
  have hre : reindexTuple (r + N + ext) (r + 0 + ext) (slotMap r 0 0 N ext (Nat.zero_le N))
      (concatTuple (r + N) ext (concatTuple r N a u) z) = concatTuple r ext a z := by
    have hf1 := (mem_tuples hx (zfNat_mem_omega (r + 0 + ext))).mp
      (reindexTuple_mem_tuples hx (slotMap r 0 0 N ext (Nat.zero_le N)) hct)
    have hf2 := (mem_tuples hx (zfNat_mem_omega (r + ext))).mp (concatTuple_mem_tuples hx ha hz)
    refine func_ext hf1 hf2 fun i hi ↦ ?_
    obtain ⟨s, rfl⟩ := index_cases hi
    rw [apply_reindexTuple (slotMap r 0 0 N ext (Nat.zero_le N)) _ s]
    dsimp only [slotMap]
    by_cases hlt : s.val < r
    · rw [dite_eq_left hlt]
      change apply (zfFinSeq (r + N + ext) fun t ↦
        if t.val < r + N then apply (concatTuple r N a u) (zfNat t.val)
        else apply z (zfNat (t.val - (r + N)))) (zfNat s.val) =
        apply (zfFinSeq (r + ext) fun t ↦
          if t.val < r then apply a (zfNat t.val) else apply z (zfNat (t.val - r))) (zfNat s.val)
      rw [tuple_apply (i := ⟨s.val, by omega⟩), ite_eq_left (by dsimp; omega),
        tuple_apply (i := ⟨s.val, by omega⟩), ite_eq_left hlt]
      change apply (zfFinSeq (r + N) fun t ↦
        if t.val < r then apply a (zfNat t.val) else apply u (zfNat (t.val - r)))
        (zfNat s.val) = _
      rw [tuple_apply (i := ⟨s.val, by omega⟩), ite_eq_left hlt]
    · rw [dite_eq_right hlt, dite_eq_right (by omega : ¬ s.val < r + 0)]
      change apply (zfFinSeq (r + N + ext) fun t ↦
        if t.val < r + N then apply (concatTuple r N a u) (zfNat t.val)
        else apply z (zfNat (t.val - (r + N)))) (zfNat (r + N + (s.val - (r + 0)))) =
        apply (zfFinSeq (r + ext) fun t ↦
          if t.val < r then apply a (zfNat t.val) else apply z (zfNat (t.val - r))) (zfNat s.val)
      rw [tuple_apply (i := ⟨r + N + (s.val - (r + 0)), by omega⟩), ite_eq_right (by dsimp; omega),
        tuple_apply (i := ⟨s.val, by omega⟩), ite_eq_right hlt]
      congr 1; congr 1; dsimp; omega
  simp only [liftOuter, liftReq, ZFSet.mem_sep, hct, true_and, hre]

/-- Helper: combine a list of requests from `𝒞` into a single entry of a
`pairMeet`-closed superset `𝒞'`. -/
private theorem combine_old_list (hx : X ∈ V) {r ext : ℕ} {𝒞 𝒞' : ZFSet.{u}}
    (h𝒞_sub : 𝒞 ⊆ 𝒞')
    (h𝒞'_pair : ∀ p₁ ∈ 𝒞', ∀ p₂ ∈ 𝒞', ∀ N₁ M₁ N₂ M₂,
      p₁ = ZFSet.pair (zfNat N₁) M₁ → p₂ = ZFSet.pair (zfNat N₂) M₂ →
      ZFSet.pair (zfNat (N₁ + N₂)) (pairMeet V X r N₁ N₂ ext M₁ M₂) ∈ 𝒞')
    (htop_mem : ZFSet.pair (zfNat 0) (tuples V X (zfNat (r + 0 + ext))) ∈ 𝒞')
    (s : List (Σ _ : ℕ, ZFSet.{u} × ZFSet.{u}))
    (hs : ∀ e ∈ s, ZFSet.pair (zfNat e.1) e.2.1 ∈ 𝒞 ∧ e.2.2 ∈ tuples V X (zfNat e.1)) :
    ∃ N : ℕ, ∃ M u, ZFSet.pair (zfNat N) M ∈ 𝒞' ∧ u ∈ tuples V X (zfNat N) ∧
      ∀ a ∈ tuples V X (zfNat r), ∀ z ∈ tuples V X (zfNat ext),
        concatTuple (r + N) ext (concatTuple r N a u) z ∈ M ↔
          ∀ e ∈ s, concatTuple (r + e.1) ext (concatTuple r e.1 a e.2.2) z ∈ e.2.1 := by
  induction s with
  | nil =>
    refine ⟨0, tuples V X (zfNat (r + 0 + ext)), ∅, htop_mem,
      (mem_tuples hx (zfNat_mem_omega 0)).mpr
        ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
         fun i hi ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim⟩,
      fun a ha z hz ↦ ?_⟩
    simp only [List.not_mem_nil, false_implies, implies_true, iff_true]
    exact concatTuple_mem_tuples hx
      (concatTuple_mem_tuples hx ha ((mem_tuples hx (zfNat_mem_omega 0)).mpr
        ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
         fun i hi ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim⟩)) hz
  | cons hd rest ih =>
    obtain ⟨hp, hu⟩ := hs hd List.mem_cons_self
    obtain ⟨N₂, M₂, u₂, h2m, hu₂, hiff₂⟩ := ih fun e he ↦ hs e (List.mem_cons_of_mem _ he)
    refine ⟨hd.1 + N₂, pairMeet V X r hd.1 N₂ ext hd.2.1 M₂, concatTuple hd.1 N₂ hd.2.2 u₂,
      h𝒞'_pair _ (h𝒞_sub hp) _ h2m hd.1 hd.2.1 N₂ M₂ rfl rfl,
      concatTuple_mem_tuples hx hu hu₂, fun a ha z hz ↦ ?_⟩
    rw [mem_pairMeet_concat hx ha hu hu₂ hz, hiff₂ a ha z hz, List.forall_mem_cons]

/-- Helper: `borelReqFIP_augment_zero`: prove `BorelReqFIP` on `𝒞 ∪ New`. -/
private theorem borelReqFIP_augment_zero (hx : X ∈ V) {ext : ℕ}
    (alg : BorelChoiceAlg V X ext) (r : ℕ)
    {𝒞 𝒞' 𝒜 Φfn : ZFSet.{u}}
    (h𝒞_sub_b : ∀ p ∈ 𝒞, ∃ k : ℕ, ∃ Q ∈ borel V X (zfNat (r + k + ext)),
      p = ZFSet.pair (zfNat k) Q)
    (h𝒞_sub : 𝒞 ⊆ 𝒞')
    (h𝒞'_pair : ∀ p₁ ∈ 𝒞', ∀ p₂ ∈ 𝒞', ∀ N₁ M₁ N₂ M₂,
      p₁ = ZFSet.pair (zfNat N₁) M₁ → p₂ = ZFSet.pair (zfNat N₂) M₂ →
      ZFSet.pair (zfNat (N₁ + N₂)) (pairMeet V X r N₁ N₂ ext M₁ M₂) ∈ 𝒞')
    (htop_mem : ZFSet.pair (zfNat 0) (tuples V X (zfNat (r + 0 + ext))) ∈ 𝒞')
    (h𝒜sub : 𝒜 ⊆ borel V X (zfNat (r + ext)))
    (hΦf : ZFSet.IsFunc 𝒜 (borel V X (zfNat r)) Φfn)
    (S : ℕ → ZFSet.{u})
    (hS_pos : ∀ k, ∀ p ∈ 𝒞', ∀ N M, p = ZFSet.pair (zfNat N) M →
      ∀ a ∈ tuples V X (zfNat r), ∀ u ∈ tuples V X (zfNat N),
        alg.pos (r + N) (liftOuter V X r N ext (S k) ∩ M) (concatTuple r N a u))
    (hS_mono : ∀ {j k : ℕ}, j ≤ k → S k ⊆ S j)
    (hS_cov : ∀ A ∈ 𝒜, ∃ k : ℕ, S k ⊆ signedFiber V X r ext A (apply Φfn A)) :
    BorelReqFIP alg r (𝒞 ∪ ZFSet.sep (fun p ↦ ∃ A ∈ 𝒜,
      p = ZFSet.pair (zfNat 0) (signedFiber V X r ext A (apply Φfn A)))
      (ZFSet.prod ZFSet.omega.{u} (borel V X (zfNat (r + 0 + ext))))) := by
  let New := ZFSet.sep (fun p ↦ ∃ A ∈ 𝒜,
    p = ZFSet.pair (zfNat 0) (signedFiber V X r ext A (apply Φfn A)))
    (ZFSet.prod ZFSet.omega.{u} (borel V X (zfNat (r + 0 + ext))))
  refine ⟨fun p hp ↦ ?_, fun s hs a ha ↦ ?_⟩
  · rcases ZFSet.mem_union.mp hp with h1 | h2
    · exact h𝒞_sub_b p h1
    · obtain ⟨_, A, hA, rfl⟩ := ZFSet.mem_sep.mp h2
      exact ⟨0, signedFiber V X r ext A (apply Φfn A),
        signedFiber_borel hx r ext (h𝒜sub hA) (apply_mem_codomain hΦf hA), rfl⟩
  · classical
    have hsplit : ∀ (l : List (Σ _ : ℕ, ZFSet.{u} × ZFSet.{u})),
        (∀ e ∈ l, ZFSet.pair (zfNat e.1) e.2.1 ∈ 𝒞 ∪ New ∧ e.2.2 ∈ tuples V X (zfNat e.1)) →
        ∃ (lO lN : List (Σ _ : ℕ, ZFSet.{u} × ZFSet.{u})),
          (∀ e ∈ lO, ZFSet.pair (zfNat e.1) e.2.1 ∈ 𝒞 ∧ e.2.2 ∈ tuples V X (zfNat e.1)) ∧
          (∀ e ∈ lN, ZFSet.pair (zfNat e.1) e.2.1 ∈ New ∧ e.2.2 ∈ tuples V X (zfNat e.1)) ∧
          (∀ e ∈ l, e ∈ lO ∨ e ∈ lN) := by
      intro l hl
      induction l with
      | nil => exact ⟨[], [], fun _ h ↦ (List.not_mem_nil h).elim,
          fun _ h ↦ (List.not_mem_nil h).elim, fun _ h ↦ (List.not_mem_nil h).elim⟩
      | cons hd rest ih =>
        obtain ⟨lO, lN, hO, hN, hcov⟩ := ih fun e he ↦ hl e (List.mem_cons_of_mem _ he)
        obtain ⟨hhd, hu⟩ := hl hd List.mem_cons_self
        rcases ZFSet.mem_union.mp hhd with h1 | h2
        · exact ⟨hd :: lO, lN,
            fun e he ↦ (List.mem_cons.mp he).elim (fun h ↦ h ▸ ⟨h1, hu⟩) (hO e),
            hN, fun e he ↦ (List.mem_cons.mp he).elim
              (fun h ↦ .inl (h ▸ List.mem_cons_self))
              (fun hr ↦ (hcov e hr).imp (List.mem_cons_of_mem hd) id)⟩
        · exact ⟨lO, hd :: lN, hO,
            fun e he ↦ (List.mem_cons.mp he).elim (fun h ↦ h ▸ ⟨h2, hu⟩) (hN e),
            fun e he ↦ (List.mem_cons.mp he).elim
              (fun h ↦ .inr (h ▸ List.mem_cons_self))
              (fun hr ↦ (hcov e hr).imp id (List.mem_cons_of_mem hd))⟩
    obtain ⟨sOld, sNew, hsOld, hsNew, hscov⟩ := hsplit s hs
    obtain ⟨N, M, u, hNm, hu, hiff⟩ := combine_old_list hx h𝒞_sub h𝒞'_pair htop_mem sOld hsOld
    have hK_ex : ∀ (l : List (Σ _ : ℕ, ZFSet.{u} × ZFSet.{u})),
        (∀ e ∈ l, ZFSet.pair (zfNat e.1) e.2.1 ∈ New ∧ e.2.2 ∈ tuples V X (zfNat e.1)) →
        ∃ K : ℕ, ∀ e ∈ l, e.1 = 0 ∧ S K ⊆ e.2.1 := by
      intro l hl
      induction l with
      | nil => exact ⟨0, fun _ h ↦ (List.not_mem_nil h).elim⟩
      | cons hd rest ih =>
        obtain ⟨K₂, hK₂⟩ := ih fun e he ↦ hl e (List.mem_cons_of_mem _ he)
        obtain ⟨-, A, hA, hpair⟩ := ZFSet.mem_sep.mp (hl hd List.mem_cons_self).1
        obtain ⟨hNe, hMe⟩ := ZFSet.pair_inj.mp hpair
        have h0 : hd.1 = 0 := zfNat_injective hNe
        obtain ⟨K₁, hK₁⟩ := hS_cov A hA
        refine ⟨max K₁ K₂, fun e he ↦ ?_⟩
        rcases List.mem_cons.mp he with rfl | hre
        · exact ⟨h0, fun t ht ↦ hMe ▸ hK₁ (hS_mono (le_max_left K₁ K₂) ht)⟩
        · obtain ⟨he0, hsub⟩ := hK₂ e hre
          exact ⟨he0, fun t ht ↦ hsub (hS_mono (le_max_right K₁ K₂) ht)⟩
    obtain ⟨K, hK⟩ := hK_ex sNew hsNew
    have hpos := hS_pos K _ hNm N M rfl a ha u hu
    let σ : Fin r → Fin (r + N) := fun i ↦ ⟨i.val, by omega⟩
    let σ' : Fin (r + ext) → Fin (r + N + ext) := fun i ↦
      if h : i.val < r then ⟨(σ ⟨i.val, h⟩).val, by omega⟩ else ⟨r + N + (i.val - r), by omega⟩
    have hσ_eq : reindexTuple (r + N) r σ (concatTuple r N a u) = a := by
      have hau := concatTuple_mem_tuples hx ha hu
      have hf1 := (mem_tuples hx (zfNat_mem_omega r)).mp (reindexTuple_mem_tuples hx σ hau)
      have hf2 := (mem_tuples hx (zfNat_mem_omega r)).mp ha
      refine func_ext hf1 hf2 fun i hi ↦ ?_
      obtain ⟨s', rfl⟩ := index_cases hi
      rw [apply_reindexTuple σ _ s']
      change apply (zfFinSeq (r + N) fun t ↦
        if t.val < r then apply a (zfNat t.val) else apply u (zfNat (t.val - r)))
        (zfNat s'.val) = apply a (zfNat s'.val)
      rw [tuple_apply (i := ⟨s'.val, by omega⟩), ite_eq_left s'.isLt]
    rw [← hσ_eq]
    refine (alg.pos_reindex σ _ (concatTuple r N a u) (concatTuple_mem_tuples hx ha hu)).mpr ?_
    have hpos_sub : alg.pos (r + N)
        ((liftOuter V X r N ext (S K) ∩ M) ∩
          ZFSet.sep (fun t ↦ reindexTuple (r + N + ext) (r + ext) σ' t ∈
            ZFSet.sep (fun t' ↦ ∀ e ∈ s,
              concatTuple (r + e.1) ext (concatTuple r e.1 a e.2.2)
                (zfFinSeq ext fun i ↦ apply t' (zfNat (r + i.val))) ∈ e.2.1)
              (tuples V X (zfNat (r + ext))))
            (tuples V X (zfNat (r + N + ext))))
        (concatTuple r N a u) := by
      refine (alg.pos_congr (r + N) (liftOuter V X r N ext (S K) ∩ M) _
        (concatTuple r N a u) (concatTuple_mem_tuples hx ha hu) fun z hz ↦ ?_).mp hpos
      have hct := concatTuple_mem_tuples hx (concatTuple_mem_tuples hx ha hu) hz
      have hσ'_eq : reindexTuple (r + N + ext) (r + ext) σ'
          (concatTuple (r + N) ext (concatTuple r N a u) z) = concatTuple r ext a z := by
        have hf1 := (mem_tuples hx (zfNat_mem_omega (r + ext))).mp
          (reindexTuple_mem_tuples hx σ' hct)
        have hf2 := (mem_tuples hx (zfNat_mem_omega (r + ext))).mp (concatTuple_mem_tuples hx ha hz)
        refine func_ext hf1 hf2 fun i hi ↦ ?_
        obtain ⟨s', rfl⟩ := index_cases hi
        rw [apply_reindexTuple σ' _ s']
        dsimp only [σ', σ]
        by_cases hlt : s'.val < r
        · rw [dite_eq_left hlt]
          change apply (zfFinSeq (r + N + ext) fun t ↦
            if t.val < r + N then apply (concatTuple r N a u) (zfNat t.val)
            else apply z (zfNat (t.val - (r + N)))) (zfNat s'.val) =
            apply (zfFinSeq (r + ext) fun t ↦
              if t.val < r then apply a (zfNat t.val) else apply z (zfNat (t.val - r)))
              (zfNat s'.val)
          rw [tuple_apply (i := ⟨s'.val, by omega⟩), ite_eq_left (by dsimp; omega),
            tuple_apply (i := s'), ite_eq_left hlt]
          change apply (zfFinSeq (r + N) fun t ↦
            if t.val < r then apply a (zfNat t.val) else apply u (zfNat (t.val - r)))
            (zfNat s'.val) = _
          rw [tuple_apply (i := ⟨s'.val, by omega⟩), ite_eq_left hlt]
        · rw [dite_eq_right hlt]
          change apply (zfFinSeq (r + N + ext) fun t ↦
            if t.val < r + N then apply (concatTuple r N a u) (zfNat t.val)
            else apply z (zfNat (t.val - (r + N)))) (zfNat (r + N + (s'.val - r))) =
            apply (zfFinSeq (r + ext) fun t ↦
              if t.val < r then apply a (zfNat t.val) else apply z (zfNat (t.val - r)))
              (zfNat s'.val)
          rw [tuple_apply (i := ⟨r + N + (s'.val - r), by omega⟩), ite_eq_right (by dsimp; omega),
            tuple_apply (i := s'), ite_eq_right hlt]
          congr 1; congr 1; dsimp; omega
      refine ⟨fun h1 ↦ ZFSet.mem_inter.mpr ⟨h1, ZFSet.mem_sep.mpr ⟨hct, ?_⟩⟩,
        fun h1 ↦ (ZFSet.mem_inter.mp h1).1⟩
      obtain ⟨hSK, hM⟩ := ZFSet.mem_inter.mp h1
      have hSK' := (mem_liftOuter_concat hx ha hu hz).mp hSK
      have hOld := (hiff a ha z hz).mp hM
      rw [hσ'_eq]
      refine ZFSet.mem_sep.mpr ⟨concatTuple_mem_tuples hx ha hz, fun e he ↦ ?_⟩
      rw [reindex_tail_concat hx ha hz]
      rcases hscov e he with hO | hN
      · exact hOld e hO
      · obtain ⟨he0, hsub⟩ := hK e hN
        rcases e with ⟨k, Q, v⟩; dsimp only at he0 hsub ⊢; subst he0
        rw [concatTuple_zero_right hx ha]
        exact hsub hSK'
    refine alg.pos_mono (r + N) _ _ _ (fun _ h ↦ ?_) hpos_sub
    have h2 := (ZFSet.mem_inter.mp h).2
    simpa only [hσ_eq, σ'] using h2

/-- Helper: prove `alg.pos` cannot fail for both `A` and `neg A` against `𝒞'`
(pairMeet-closed family with `BorelReqFIP`). -/
private theorem no_both_fail_pairClosed (hx : X ∈ V) {ext : ℕ}
    (alg : BorelChoiceAlg V X ext) (r : ℕ)
    {𝒞' : ZFSet.{u}} {A Sprev : ZFSet.{u}}
    (hAm : A ∈ V) (hSpm : Sprev ∈ V)
    (h𝒞'_pair : ∀ p₁ ∈ 𝒞', ∀ p₂ ∈ 𝒞', ∀ N₁ M₁ N₂ M₂,
      p₁ = ZFSet.pair (zfNat N₁) M₁ → p₂ = ZFSet.pair (zfNat N₂) M₂ →
      ZFSet.pair (zfNat (N₁ + N₂)) (pairMeet V X r N₁ N₂ ext M₁ M₂) ∈ 𝒞')
    (hS_pos : ∀ p ∈ 𝒞', ∀ N M, p = ZFSet.pair (zfNat N) M →
      ∀ a ∈ tuples V X (zfNat r), ∀ u ∈ tuples V X (zfNat N),
        alg.pos (r + N) (liftOuter V X r N ext Sprev ∩ M) (concatTuple r N a u))
    {p₁ p₂ M₁ M₂ a u₁ u₂ : ZFSet.{u}} {N₁ N₂ : ℕ}
    (hp₁ : p₁ ∈ 𝒞') (hp₂ : p₂ ∈ 𝒞')
    (e1 : p₁ = ZFSet.pair (zfNat N₁) M₁) (e2 : p₂ = ZFSet.pair (zfNat N₂) M₂)
    (hM₁m : M₁ ∈ V) (hM₂m : M₂ ∈ V)
    (ha : a ∈ tuples V X (zfNat r))
    (hu₁ : u₁ ∈ tuples V X (zfNat N₁)) (hu₂ : u₂ ∈ tuples V X (zfNat N₂))
    (h1 : ¬ alg.pos (r + N₁) (liftOuter V X r N₁ ext (A ∩ Sprev) ∩ M₁) (concatTuple r N₁ a u₁))
    (h2 : ¬ alg.pos (r + N₂)
      (liftOuter V X r N₂ ext (neg (tuples V X (zfNat (r + ext))) A ∩ Sprev) ∩ M₂)
      (concatTuple r N₂ a u₂)) : False := by
  have hp12 := h𝒞'_pair p₁ hp₁ p₂ hp₂ N₁ M₁ N₂ M₂ e1 e2
  have hpos := hS_pos _ hp12 (N₁ + N₂) _ rfl a ha (concatTuple N₁ N₂ u₁ u₂)
    (concatTuple_mem_tuples hx hu₁ hu₂)
  let A_big := liftOuter V X r (N₁ + N₂) ext A
  let N_big := liftOuter V X r (N₁ + N₂) ext (neg (tuples V X (zfNat (r + ext))) A)
  let Base := liftOuter V X r (N₁ + N₂) ext Sprev ∩ pairMeet V X r N₁ N₂ ext M₁ M₂
  have hlo_m : ∀ B ∈ V, liftOuter V X r (N₁ + N₂) ext B ∈ V := fun B hB ↦ by
    have := liftOuterZF_mem hx (zfNat_mem_V10 r) (zfNat_mem_V10 (N₁ + N₂)) (zfNat_mem_V10 ext) hB
    rwa [liftOuterZF_eq_zfNat hx r (N₁ + N₂) ext B] at this
  have hneg_m : neg (tuples V X (zfNat (r + ext))) A ∈ V :=
    sep_mem_of_definable (by have _ := hAm; zfdef) (tuples_mem _ hx _ (zfNat_mem_V10 (r + ext)))
  have hBase_m : Base ∈ V := by
    have hloS := hlo_m Sprev hSpm
    have hpm_m := pairMeetZF_mem hx (zfNat_mem_V10 r) (zfNat_mem_V10 N₁) (zfNat_mem_V10 N₂)
      (zfNat_mem_V10 ext) hM₁m hM₂m
    exact inter_mem hloS (by rwa [pairMeetZF_eq_zfNat hx r N₁ N₂ ext M₁ M₂] at hpm_m)
  have hsub : Base ⊆ (A_big ∩ Base) ∪ (N_big ∩ Base) := fun t ht ↦ by
    obtain ⟨hS, hPM⟩ := ZFSet.mem_inter.mp ht
    have htT : t ∈ tuples V X (zfNat (r + (N₁ + N₂) + ext)) := by
      unfold liftOuter liftReq at hS; exact (ZFSet.mem_sep.mp hS).1
    let r' := reindexTuple (r + (N₁ + N₂) + ext) (r + 0 + ext)
      (slotMap r 0 0 (N₁ + N₂) ext (Nat.zero_le _)) t
    have hr'T : r' ∈ tuples V X (zfNat (r + ext)) :=
      reindexTuple_mem_tuples hx (slotMap r 0 0 (N₁ + N₂) ext (Nat.zero_le _)) htT
    by_cases hA : r' ∈ A
    · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_inter.mpr
        ⟨by unfold A_big liftOuter liftReq; exact ZFSet.mem_sep.mpr ⟨htT, hA⟩, ht⟩))
    · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_inter.mpr
        ⟨by unfold N_big liftOuter liftReq
            exact ZFSet.mem_sep.mpr ⟨htT, mem_neg.mpr ⟨hr'T, hA⟩⟩, ht⟩))
  have hposU := alg.pos_mono (r + (N₁ + N₂)) _ _ _ hsub hpos
  have hA_m := inter_mem (hlo_m A hAm) hBase_m
  have hN_m := inter_mem (hlo_m _ hneg_m) hBase_m
  have hxm := TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V10 (r + (N₁ + N₂))))
    (concatTuple_mem_tuples hx ha (concatTuple_mem_tuples hx hu₁ hu₂))
  rcases alg.pos_union (r + (N₁ + N₂)) _ _ _ hA_m hN_m hxm hposU with hL | hR
  · have hproj := (pairMeet_proj_pos hx alg ha hu₁ hu₂
      (alg.pos_mono _ _ _ _ (fun t ht ↦ by
        obtain ⟨hA', hB'⟩ := ZFSet.mem_inter.mp ht
        obtain ⟨hS', hPM⟩ := ZFSet.mem_inter.mp hB'
        have hA't : t ∈ tuples V X (zfNat (r + (N₁ + N₂) + ext)) ∧
            reindexTuple (r + (N₁ + N₂) + ext) (r + 0 + ext)
              (slotMap r 0 0 (N₁ + N₂) ext (Nat.zero_le _)) t ∈ A := by
          unfold liftOuter liftReq at hA'; exact ZFSet.mem_sep.mp hA'
        have hS't : t ∈ tuples V X (zfNat (r + (N₁ + N₂) + ext)) ∧
            reindexTuple (r + (N₁ + N₂) + ext) (r + 0 + ext)
              (slotMap r 0 0 (N₁ + N₂) ext (Nat.zero_le _)) t ∈ Sprev := by
          unfold liftOuter liftReq at hS'; exact ZFSet.mem_sep.mp hS'
        unfold liftOuter liftReq
        exact ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr ⟨hA't.1,
          ZFSet.mem_inter.mpr ⟨hA't.2, hS't.2⟩⟩, hPM⟩)
        hL)).1
    exact h1 hproj
  · have hproj := (pairMeet_proj_pos hx alg ha hu₁ hu₂
      (alg.pos_mono _ _ _ _ (fun t ht ↦ by
        obtain ⟨hN', hB'⟩ := ZFSet.mem_inter.mp ht
        obtain ⟨hS', hPM⟩ := ZFSet.mem_inter.mp hB'
        have hN't : t ∈ tuples V X (zfNat (r + (N₁ + N₂) + ext)) ∧
            reindexTuple (r + (N₁ + N₂) + ext) (r + 0 + ext)
              (slotMap r 0 0 (N₁ + N₂) ext (Nat.zero_le _)) t ∈
              neg (tuples V X (zfNat (r + ext))) A := by
          unfold liftOuter liftReq at hN'; exact ZFSet.mem_sep.mp hN'
        have hS't : t ∈ tuples V X (zfNat (r + (N₁ + N₂) + ext)) ∧
            reindexTuple (r + (N₁ + N₂) + ext) (r + 0 + ext)
              (slotMap r 0 0 (N₁ + N₂) ext (Nat.zero_le _)) t ∈ Sprev := by
          unfold liftOuter liftReq at hS'; exact ZFSet.mem_sep.mp hS'
        unfold liftOuter liftReq
        exact ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr ⟨hN't.1,
          ZFSet.mem_inter.mpr ⟨hN't.2, hS't.2⟩⟩, hPM⟩)
        hR)).2
    exact h2 hproj

set_option linter.longDeclaration false in
/-- **Internal `m = 0` Borel choice theorem** (`guides.md` lines 59–69):
given a countable `BorelReqFIP` family `𝒞` and a countable family
`𝒜 ⊆ borel V X (zfNat (r + ext))` (both inside `V`), builds an internal
function `Φfn ∈ V` assigning to each `A ∈ 𝒜` a decision set
`apply Φfn A ∈ borel V X (zfNat r)` such that
`𝒞 ∪ { (zfNat 0, signedFiber V X r ext A (apply Φfn A)) | A ∈ 𝒜 }`
is an internal countable family in `V` still satisfying `BorelReqFIP alg r`. -/
theorem borel_choice_zero_internal (hx : X ∈ V) (hsec : Sections V X)
    {ext : ℕ} (alg : BorelChoiceAlg V X ext) (hpd : alg.PosDef) (r : ℕ)
    {𝒞 𝒜 : ZFSet.{u}}
    (h𝒞m : 𝒞 ∈ V) (h𝒞cnt : IsCountableIn V 𝒞) (hfip : BorelReqFIP alg r 𝒞)
    (h𝒜m : 𝒜 ∈ V) (h𝒜cnt : IsCountableIn V 𝒜) (h𝒜sub : 𝒜 ⊆ borel V X (zfNat (r + ext))) :
    ∃ Φfn ∈ V, ZFSet.IsFunc 𝒜 (borel V X (zfNat r)) Φfn ∧
      ∃ 𝒞' ∈ V, IsCountableIn V 𝒞' ∧ 𝒞 ⊆ 𝒞' ∧ BorelReqFIP alg r 𝒞' ∧
        ∀ A ∈ 𝒜, ZFSet.pair (zfNat 0) (signedFiber V X r ext A (apply Φfn A)) ∈ 𝒞' := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hBm_r := borel_mem _ hx _ (zfNat_mem_V10 r)
  have hBm_re := borel_mem _ hx _ (zfNat_mem_V10 (r + ext))
  -- Empty 𝒜 is trivial.
  by_cases hne : ∃ A₀, A₀ ∈ 𝒜
  · obtain ⟨A₀, hA₀⟩ := hne
    -- Include top element `(0, tuples (r + ext))` so `𝒞'` is always nonempty.
    let topPair := ZFSet.pair (zfNat 0) (tuples V X (zfNat (r + 0 + ext)))
    have htop_b : tuples V X (zfNat (r + 0 + ext)) ∈ borel V X (zfNat (r + 0 + ext)) :=
      tuples_mem_borel' hx (r + 0 + ext)
    have htop_m : topPair ∈ V :=
      pair_mem (zfNat_mem_V10 0) (tuples_mem _ hx _ (zfNat_mem_V10 (r + 0 + ext)))
    let 𝒞₀ := insert topPair 𝒞
    have h𝒞₀m : 𝒞₀ ∈ V := insert_mem htop_m h𝒞m
    have h𝒞₀cnt : IsCountableIn V 𝒞₀ := by
      have hsing : IsCountableIn V {topPair} := by
        let g := ZFSet.pairSep (fun _ y ↦ y = zfNat 0) {topPair} ZFSet.omega.{u}
        refine ⟨g, pairSep_mem (by have _ : zfNat.{u} 0 ∈ V := zfNat_mem_V10 0; zfdef)
          (insert_mem htop_m (empty_mem V))
          hω, ⟨Filling.pairSep_subset, fun z hz ↦ ⟨zfNat 0,
            Filling.pair_mem_pairSep.mpr ⟨hz, zfNat_mem_omega 0, rfl⟩,
            fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩, fun z₁ hz₁ z₂ hz₂ _ _ _ _ ↦ by
              rw [ZFSet.mem_singleton.mp hz₁, ZFSet.mem_singleton.mp hz₂]⟩
      have hEq : 𝒞₀ = {topPair} ∪ 𝒞 := ZFSet.ext fun z ↦ by
        simp [𝒞₀, ZFSet.mem_insert_iff, ZFSet.mem_union, ZFSet.mem_singleton]
      rw [hEq]; exact isCountableIn_union (insert_mem htop_m (empty_mem V)) h𝒞m hsing h𝒞cnt
    have h𝒞₀_sub : ∀ p ∈ 𝒞₀, ∃ N : ℕ, ∃ M ∈ borel V X (zfNat (r + N + ext)),
        p = ZFSet.pair (zfNat N) M := fun p hp ↦ by
      rcases ZFSet.mem_insert_iff.mp hp with rfl | h
      · exact ⟨0, tuples V X (zfNat (r + 0 + ext)), htop_b, rfl⟩
      · exact hfip.1 p h
    obtain ⟨𝒞cl, h𝒞clm, h𝒞clcnt, h𝒞₀cl, h𝒞cl_sub, h𝒞cl_pair, h𝒞cl_ind⟩ :=
      reqFinClosure_exists hx r ext h𝒞₀m h𝒞₀cnt h𝒞₀_sub
    have h𝒞cl_fip : ∀ p ∈ 𝒞cl, ∀ N M, p = ZFSet.pair (zfNat N) M →
        M ∈ borel V X (zfNat (r + N + ext)) ∧
        ∀ a ∈ tuples V X (zfNat r), ∀ u ∈ tuples V X (zfNat N),
          alg.pos (r + N) M (concatTuple r N a u) := by
      have h𝒞₀_fip : BorelReqFIP alg r 𝒞₀ := by
        classical
        refine ⟨h𝒞₀_sub, fun s hs a ha ↦ ?_⟩
        let s' := s.filter fun e ↦ decide (ZFSet.pair (zfNat e.1) e.2.1 ∈ 𝒞)
        have hpos := hfip.2 s' (fun e he ↦ by
          obtain ⟨hes, hfc⟩ := List.mem_filter.mp he
          exact ⟨of_decide_eq_true hfc, (hs e hes).2⟩) a ha
        refine alg.pos_mono r _ _ _ (fun t ht ↦ ?_) hpos
        obtain ⟨htT, hall⟩ := ZFSet.mem_sep.mp ht
        refine ZFSet.mem_sep.mpr ⟨htT, fun e he ↦ ?_⟩
        by_cases hC : ZFSet.pair (zfNat e.1) e.2.1 ∈ 𝒞
        · exact hall e (List.mem_filter.mpr ⟨he, decide_eq_true hC⟩)
        · rcases ZFSet.mem_insert_iff.mp (hs e he).1 with htp | hC'
          · obtain ⟨hNe, hMe⟩ := ZFSet.pair_inj.mp htp
            have h0 : e.1 = 0 := zfNat_injective hNe
            rcases e with ⟨k, Q, v⟩; dsimp only at h0 hMe ⊢; subst h0 hMe
            rw [concatTuple_zero_right hx ha]
            have hzt : (zfFinSeq ext fun i ↦ apply t (zfNat (r + i.val))) ∈
                tuples V X (zfNat ext) :=
              (mem_tuples hx (zfNat_mem_omega ext)).mpr (tuple_func fun i ↦
                apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega (r + ext))).mp htT)
                  (index_mem ⟨r + i.val, by omega⟩))
            exact concatTuple_mem_tuples hx ha hzt
          · exact (hC hC').elim
      -- Show every `p ∈ 𝒞cl` is positive for all `(a, u)` via `h𝒞cl_ind` on `ExpandsTo`:
      have hpos_of_exp : ∀ {N : ℕ} {M : ZFSet.{u}}, ExpandsTo V X r ext 𝒞₀ N M →
          ∀ a ∈ tuples V X (zfNat r), ∀ u ∈ tuples V X (zfNat N),
            alg.pos (r + N) M (concatTuple r N a u) := by
        intro N M ⟨l, hl, hiff⟩ a ha u hu
        let s := l.map fun e ↦ (⟨e.1, e.2.1, reindexTuple N e.1 e.2.2 u⟩ :
          Σ _ : ℕ, ZFSet.{u} × ZFSet.{u})
        have hpos_r := h𝒞₀_fip.2 s (fun e he ↦ by
          obtain ⟨e', he', rfl⟩ := List.mem_map.mp he
          exact ⟨hl e' he', reindexTuple_mem_tuples hx e'.2.2 hu⟩) a ha
        let σ : Fin r → Fin (r + N) := fun i ↦ ⟨i.val, by omega⟩
        let σ' : Fin (r + ext) → Fin (r + N + ext) := fun i ↦
          if h : i.val < r then ⟨(σ ⟨i.val, h⟩).val, by omega⟩
          else ⟨r + N + (i.val - r), by omega⟩
        have hσ_eq : reindexTuple (r + N) r σ (concatTuple r N a u) = a := by
          have hau := concatTuple_mem_tuples hx ha hu
          have hf1 := (mem_tuples hx (zfNat_mem_omega r)).mp (reindexTuple_mem_tuples hx σ hau)
          have hf2 := (mem_tuples hx (zfNat_mem_omega r)).mp ha
          refine func_ext hf1 hf2 fun i hi ↦ ?_
          obtain ⟨s', rfl⟩ := index_cases hi
          rw [apply_reindexTuple σ _ s']
          change apply (zfFinSeq (r + N) fun t ↦
            if t.val < r then apply a (zfNat t.val) else apply u (zfNat (t.val - r)))
            (zfNat s'.val) = apply a (zfNat s'.val)
          rw [tuple_apply (i := ⟨s'.val, by omega⟩), ite_eq_left s'.isLt]
        have hre := (alg.pos_reindex σ _ (concatTuple r N a u) (concatTuple_mem_tuples hx ha hu)).mp
          (by rwa [hσ_eq])
        refine (alg.pos_congr (r + N) _ M (concatTuple r N a u) (concatTuple_mem_tuples hx ha hu)
          fun z hz ↦ ?_).mp hre
        have hct := concatTuple_mem_tuples hx (concatTuple_mem_tuples hx ha hu) hz
        have hσ'_eq : reindexTuple (r + N + ext) (r + ext) σ'
            (concatTuple (r + N) ext (concatTuple r N a u) z) = concatTuple r ext a z := by
          have hf1 := (mem_tuples hx (zfNat_mem_omega (r + ext))).mp
            (reindexTuple_mem_tuples hx σ' hct)
          have hf2 := (mem_tuples hx (zfNat_mem_omega (r + ext))).mp
            (concatTuple_mem_tuples hx ha hz)
          refine func_ext hf1 hf2 fun i hi ↦ ?_
          obtain ⟨s', rfl⟩ := index_cases hi
          rw [apply_reindexTuple σ' _ s']
          dsimp only [σ', σ]
          by_cases hlt : s'.val < r
          · rw [dite_eq_left hlt]
            change apply (zfFinSeq (r + N + ext) fun t ↦
              if t.val < r + N then apply (concatTuple r N a u) (zfNat t.val)
              else apply z (zfNat (t.val - (r + N)))) (zfNat s'.val) =
              apply (zfFinSeq (r + ext) fun t ↦
                if t.val < r then apply a (zfNat t.val) else apply z (zfNat (t.val - r)))
                (zfNat s'.val)
            rw [tuple_apply (i := ⟨s'.val, by omega⟩), ite_eq_left (by dsimp; omega),
              tuple_apply (i := s'), ite_eq_left hlt]
            change apply (zfFinSeq (r + N) fun t ↦
              if t.val < r then apply a (zfNat t.val) else apply u (zfNat (t.val - r)))
              (zfNat s'.val) = _
            rw [tuple_apply (i := ⟨s'.val, by omega⟩), ite_eq_left hlt]
          · rw [dite_eq_right hlt]
            change apply (zfFinSeq (r + N + ext) fun t ↦
              if t.val < r + N then apply (concatTuple r N a u) (zfNat t.val)
              else apply z (zfNat (t.val - (r + N)))) (zfNat (r + N + (s'.val - r))) =
              apply (zfFinSeq (r + ext) fun t ↦
                if t.val < r then apply a (zfNat t.val) else apply z (zfNat (t.val - r)))
                (zfNat s'.val)
            rw [tuple_apply (i := ⟨r + N + (s'.val - r), by omega⟩), ite_eq_right (by dsimp; omega),
              tuple_apply (i := s'), ite_eq_right hlt]
            congr 1; congr 1; dsimp; omega
        have htail := reindex_tail_concat hx ha hz
        simp only [ZFSet.mem_sep, hct, true_and, s, List.mem_map, forall_exists_index, and_imp,
          forall_apply_eq_imp_iff₂]
        rw [hσ'_eq, htail]
        simp only [concatTuple_mem_tuples hx ha hz, true_and]
        exact (hiff a ha u hu z hz).symm
      have hexp : ∀ p ∈ 𝒞cl, ∀ N M, p = ZFSet.pair (zfNat N) M → ExpandsTo V X r ext 𝒞₀ N M := by
        refine h𝒞cl_ind (fun p ↦ ∀ N M, p = ZFSet.pair (zfNat N) M → ExpandsTo V X r ext 𝒞₀ N M)
          (fun p hp N M hpEq ↦ ?_) (fun W hW p hp N M hpEq ↦ ?_)
        · rw [hpEq] at hp
          refine ⟨[⟨N, M, id⟩], fun e he ↦ by rw [List.mem_singleton.mp he]; exact hp,
            fun a _ u hu z _ ↦ ?_⟩
          have hid : reindexTuple N N id u = u := func_ext
            ((mem_tuples hx (zfNat_mem_omega N)).mp (reindexTuple_mem_tuples hx id hu))
            ((mem_tuples hx (zfNat_mem_omega N)).mp hu)
            fun i hi ↦ by obtain ⟨s', rfl⟩ := index_cases hi; exact apply_reindexTuple id u s'
          simp only [List.mem_singleton, forall_eq, hid]
        · rcases ZFSet.mem_union.mp hp with h1 | h2
          · exact hW p h1 N M hpEq
          · obtain ⟨-, p₁, hp₁, p₂, hp₂, N₁, hN₁ω, N₂, hN₂ω, M₁, -, M₂, -, e1, e2, he⟩ :=
              ZFSet.mem_sep.mp h2
            obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hN₁ω
            obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hN₂ω
            rw [ordAdd_zfNat, pairMeetZF_eq_zfNat hx r n₁ n₂ ext M₁ M₂] at he
            obtain ⟨hNe, hMe⟩ := ZFSet.pair_inj.mp (hpEq.symm.trans he)
            have hN : N = n₁ + n₂ := zfNat_injective hNe
            subst hN hMe
            obtain ⟨l₁, hl₁, hiff₁⟩ := hW p₁ hp₁ n₁ M₁ e1
            obtain ⟨l₂, hl₂, hiff₂⟩ := hW p₂ hp₂ n₂ M₂ e2
            let ι₁ : Fin n₁ → Fin (n₁ + n₂) := fun i ↦ ⟨i.val, by omega⟩
            let ι₂ : Fin n₂ → Fin (n₁ + n₂) := fun i ↦ ⟨n₁ + i.val, by omega⟩
            let l : List (Σ k : ℕ, ZFSet.{u} × (Fin k → Fin (n₁ + n₂))) :=
              l₁.map (fun e ↦ ⟨e.1, e.2.1, ι₁ ∘ e.2.2⟩) ++
              l₂.map (fun e ↦ ⟨e.1, e.2.1, ι₂ ∘ e.2.2⟩)
            refine ⟨l, fun e he ↦ ?_, fun a ha u hu z hz ↦ ?_⟩
            · rcases List.mem_append.mp he with h | h
              · obtain ⟨e', he', rfl⟩ := List.mem_map.mp h; exact hl₁ e' he'
              · obtain ⟨e', he', rfl⟩ := List.mem_map.mp h; exact hl₂ e' he'
            · let u₁ := reindexTuple (n₁ + n₂) n₁ ι₁ u
              let u₂ := reindexTuple (n₁ + n₂) n₂ ι₂ u
              have hu₁ : u₁ ∈ tuples V X (zfNat n₁) := reindexTuple_mem_tuples hx ι₁ hu
              have hu₂ : u₂ ∈ tuples V X (zfNat n₂) := reindexTuple_mem_tuples hx ι₂ hu
              have huc : concatTuple n₁ n₂ u₁ u₂ = u := func_ext
                ((mem_tuples hx (zfNat_mem_omega (n₁ + n₂))).mp (concatTuple_mem_tuples hx hu₁ hu₂))
                ((mem_tuples hx (zfNat_mem_omega (n₁ + n₂))).mp hu)
                fun i hi ↦ by
                  obtain ⟨s', rfl⟩ := index_cases hi
                  change apply (zfFinSeq (n₁ + n₂) fun t ↦
                    if t.val < n₁ then apply u₁ (zfNat t.val)
                    else apply u₂ (zfNat (t.val - n₁))) (zfNat s'.val) = _
                  rw [tuple_apply (i := s')]
                  by_cases hlt : s'.val < n₁
                  · rw [ite_eq_left hlt]; exact apply_reindexTuple ι₁ u ⟨s'.val, hlt⟩
                  · rw [ite_eq_right hlt]
                    have h := apply_reindexTuple ι₂ u ⟨s'.val - n₁, by omega⟩
                    rw [h]; congr 1; congr 1; dsimp [ι₂]; omega
              have hcomp : ∀ {k m : ℕ} (f : Fin m → Fin (n₁ + n₂)) (g : Fin k → Fin m),
                  reindexTuple m k g (reindexTuple (n₁ + n₂) m f u) =
                    reindexTuple (n₁ + n₂) k (f ∘ g) u := fun f g ↦ func_ext
                ((mem_tuples hx (zfNat_mem_omega _)).mp
                  (reindexTuple_mem_tuples hx g (reindexTuple_mem_tuples hx f hu)))
                ((mem_tuples hx (zfNat_mem_omega _)).mp (reindexTuple_mem_tuples hx (f ∘ g) hu))
                fun i hi ↦ by
                  obtain ⟨s', rfl⟩ := index_cases hi
                  rw [apply_reindexTuple g _ s', apply_reindexTuple f u (g s'),
                    apply_reindexTuple (f ∘ g) u s']; rfl
              conv_lhs => rw [← huc]
              rw [mem_pairMeet_concat hx ha hu₁ hu₂ hz,
                hiff₁ a ha u₁ hu₁ z hz, hiff₂ a ha u₂ hu₂ z hz]
              constructor
              · rintro ⟨H1, H2⟩ e he
                rcases List.mem_append.mp he with h | h
                · obtain ⟨e', he', rfl⟩ := List.mem_map.mp h
                  rw [← hcomp ι₁ e'.2.2]; exact H1 e' he'
                · obtain ⟨e', he', rfl⟩ := List.mem_map.mp h
                  rw [← hcomp ι₂ e'.2.2]; exact H2 e' he'
              · intro H
                refine ⟨fun e' he' ↦ ?_, fun e' he' ↦ ?_⟩
                · have := H ⟨e'.1, e'.2.1, ι₁ ∘ e'.2.2⟩
                    (List.mem_append_left _ (List.mem_map.mpr ⟨e', he', rfl⟩))
                  rwa [← hcomp ι₁ e'.2.2] at this
                · have := H ⟨e'.1, e'.2.1, ι₂ ∘ e'.2.2⟩
                    (List.mem_append_right _ (List.mem_map.mpr ⟨e', he', rfl⟩))
                  rwa [← hcomp ι₂ e'.2.2] at this
      intro p hp N M hpEq
      obtain ⟨N', M', hM'b, hpEq'⟩ := h𝒞cl_sub p hp
      obtain ⟨hNe, hMe⟩ := ZFSet.pair_inj.mp (hpEq.symm.trans hpEq')
      subst hMe; have hN := zfNat_injective hNe; subst hN
      exact ⟨hM'b, hpos_of_exp (hexp p hp N M hpEq)⟩
    -- Enumerate 𝒜 by `e : ω → 𝒜`.
    obtain ⟨e, he_in, he_ran⟩ :=
      exists_funsIn_ran_eq_of_isCountableIn h𝒜m h𝒜m (fun _ h ↦ h) h𝒜cnt hA₀
    obtain ⟨hem, hef⟩ := (mem_funsIn hω h𝒜m).mp he_in
    -- Build `(Φ_k, S_k)` internally via `exists_recursion_of_definable`.
    let Bpair := ZFSet.prod (borel V X (zfNat r)) (borel V X (zfNat (r + ext)))
    have hBpm : Bpair ∈ V := prod_mem hBm_r hBm_re
    let b0 := ZFSet.pair (tuples V X (zfNat r)) (tuples V X (zfNat (r + ext)))
    have hb0 : b0 ∈ Bpair :=
      ZFSet.pair_mem_prod.mpr ⟨tuples_mem_borel' hx r, tuples_mem_borel' hx (r + ext)⟩
    have hbad := def_badForMeet_param_of_posDef hx alg hpd r
    have hsfi := def_signedFiber_inter hx r ext
    let stepR (n g y : ZFSet.{u}) : Prop :=
      ∃ A ∈ V, A = apply e n ∧
      ∃ Sp ∈ V,
        ((n = ∅ ∧ Sp = tuples V X (zfNat (r + ext))) ∨
         (∃ m ∈ n, n = insert m m ∧ ∃ Φp ∈ V, ZFSet.pair m (ZFSet.pair Φp Sp) ∈ g)) ∧
      ∃ Φ ∈ V, ∃ S ∈ V, y = ZFSet.pair Φ S ∧
        (∀ a ∈ V, a ∈ Φ ↔ a ∈ tuples V X (zfNat r) ∧
          ¬ ∃ p ∈ 𝒞cl, ∃ N ∈ ZFSet.omega.{u}, ∃ M ∈ V, p = ZFSet.pair N M ∧
            ∃ Q ∈ V, (N ∈ ZFSet.omega.{u} ∧ ∃ k : ℕ, N = zfNat k ∧
              Q = badForMeet alg r k (liftOuter V X r k ext (A ∩ Sp) ∩ M)) ∧ a ∈ Q) ∧
        S = signedFiber V X r ext A Φ ∩ Sp
    have hR_def : Definable3 V stepR := by
      have _ := hem; have _ := h𝒞clm; have _ := hω
      have _ : (∅ : ZFSet.{u}) ∈ V := empty_mem V
      have _ := tuples_mem _ hx _ (zfNat_mem_V10 r)
      have _ := tuples_mem _ hx _ (zfNat_mem_V10 (r + ext))
      have hhasBad : Definable3 V fun a A Sp ↦
          ∃ p ∈ 𝒞cl, ∃ N ∈ ZFSet.omega.{u}, ∃ M ∈ V, p = ZFSet.pair N M ∧
            ∃ Q ∈ V, (N ∈ ZFSet.omega.{u} ∧ ∃ k : ℕ, N = zfNat k ∧
              Q = badForMeet alg r k (liftOuter V X r k ext (A ∩ Sp) ∩ M)) ∧ a ∈ Q := by
        have hbad' : DefinablePred V fun ρ ↦
            ρ 2 ∈ ZFSet.omega.{u} ∧ ∃ k : ℕ, ρ 2 = zfNat k ∧
              ρ 0 = badForMeet alg r k (liftOuter V X r k ext (ρ 5 ∩ ρ 6) ∩ ρ 1) :=
          (hbad.reindex fun | 0 => 0 | 1 => 2 | 2 => 1 | 3 => 5 | _ => 6).of_iff fun _ _ ↦ Iff.rfl
        have hQ : DefinablePred V fun ρ ↦
            ∃ Q ∈ V, (ρ 1 ∈ ZFSet.omega.{u} ∧ ∃ k : ℕ, ρ 1 = zfNat k ∧
              Q = badForMeet alg r k (liftOuter V X r k ext (ρ 4 ∩ ρ 5) ∩ ρ 0)) ∧ ρ 3 ∈ Q := by
          have hmem : DefinablePred V fun ρ ↦ ρ 4 ∈ ρ 0 := by zfdef
          exact (hbad'.and hmem).ex.of_iff fun _ _ ↦ Iff.rfl
        zfdef [hQ]
      have hφ_def : DefinablePred V fun ρ ↦
          ∃ p ∈ 𝒞cl, ∃ N ∈ ZFSet.omega.{u}, ∃ M ∈ V, p = ZFSet.pair N M ∧
            ∃ Q ∈ V, (N ∈ ZFSet.omega.{u} ∧ ∃ k : ℕ, N = zfNat k ∧
              Q = badForMeet alg r k (liftOuter V X r k ext (ρ 4 ∩ ρ 3) ∩ M)) ∧ ρ 0 ∈ Q :=
        (hhasBad.reindex fun | 0 => 0 | 1 => 4 | _ => 3).of_iff fun _ _ ↦ Iff.rfl
      have hsfi' : DefinablePred V fun ρ ↦
          ρ 0 = signedFiber V X r ext (ρ 3) (ρ 1) ∩ ρ 2 :=
        (hsfi.reindex fun | 0 => 0 | 1 => 3 | 2 => 1 | _ => 2).of_iff fun _ _ ↦ Iff.rfl
      zfdef [def_app (V := V), app_mem (V := V), hφ_def, hsfi']
    obtain ⟨T, hTm, hTf, hTspec⟩ :=
      exists_recursion_of_definable hω isOrdinal_omega hBpm hb0 hR_def
    have hstep_good : ∀ (k : ℕ) (Sp : ZFSet.{u}), Sp ∈ borel V X (zfNat (r + ext)) →
        (∀ p ∈ 𝒞cl, ∀ N M, p = ZFSet.pair (zfNat N) M →
          ∀ a ∈ tuples V X (zfNat r), ∀ u ∈ tuples V X (zfNat N),
            alg.pos (r + N) (liftOuter V X r N ext Sp ∩ M) (concatTuple r N a u)) →
        let Ak := apply e (zfNat k)
        let Φk := ZFSet.sep (fun a ↦
          ¬ ∃ p ∈ 𝒞cl, ∃ N ∈ ZFSet.omega.{u}, ∃ M ∈ V, p = ZFSet.pair N M ∧
            ∃ Q ∈ V, (N ∈ ZFSet.omega.{u} ∧ ∃ j : ℕ, N = zfNat j ∧
              Q = badForMeet alg r j (liftOuter V X r j ext (Ak ∩ Sp) ∩ M)) ∧ a ∈ Q)
          (tuples V X (zfNat r))
        let Sk := signedFiber V X r ext Ak Φk ∩ Sp
        Ak ∈ borel V X (zfNat (r + ext)) ∧
        Φk ∈ borel V X (zfNat r) ∧
        Sk ∈ borel V X (zfNat (r + ext)) ∧
        (∀ p ∈ 𝒞cl, ∀ N M, p = ZFSet.pair (zfNat N) M →
          ∀ a ∈ tuples V X (zfNat r), ∀ u ∈ tuples V X (zfNat N),
            alg.pos (r + N) (liftOuter V X r N ext Sk ∩ M) (concatTuple r N a u)) := by
      intro k Sp hSpb hSpp Ak Φk Sk
      have hAk_mem : Ak ∈ 𝒜 :=
        he_ran ▸ mem_ran.mpr ⟨zfNat k, CaptureVertices.graph hef (zfNat_mem_omega k)⟩
      have hAkb : Ak ∈ borel V X (zfNat (r + ext)) := h𝒜sub hAk_mem
      have hAkm : Ak ∈ V := TransitiveModel.trans hBm_re hAkb
      have hSpm : Sp ∈ V := TransitiveModel.trans hBm_re hSpb
      have hASm : Ak ∩ Sp ∈ V := inter_mem hAkm hSpm
      have hbad0 := def_badForMeet_of_posDef hx alg hpd r hASm
      have hRdef : Definable2 V fun p Q ↦
          ∃ N ∈ ZFSet.omega.{u}, ∃ M ∈ V, p = ZFSet.pair N M ∧
            (N ∈ ZFSet.omega.{u} ∧ ∃ j : ℕ, N = zfNat j ∧
              Q = badForMeet alg r j (liftOuter V X r j ext (Ak ∩ Sp) ∩ M)) := by
        zfdef [hbad0]
      let 𝒟 := ZFSet.sep (fun Q ↦ ∃ p ∈ 𝒞cl, ∃ N ∈ ZFSet.omega.{u}, ∃ M ∈ V,
        p = ZFSet.pair N M ∧ (N ∈ ZFSet.omega.{u} ∧ ∃ j : ℕ, N = zfNat j ∧
          Q = badForMeet alg r j (liftOuter V X r j ext (Ak ∩ Sp) ∩ M)))
        (borel V X (zfNat r))
      have h𝒟m : 𝒟 ∈ V := sep_mem_of_definable (by have _ := h𝒞clm; zfdef [hbad0]) hBm_r
      have h𝒟cnt : IsCountableIn V 𝒟 := by
        let g := ZFSet.pairSep (fun p Q ↦
          ∃ N ∈ ZFSet.omega.{u}, ∃ M ∈ V, p = ZFSet.pair N M ∧
            (N ∈ ZFSet.omega.{u} ∧ ∃ j : ℕ, N = zfNat j ∧
              Q = badForMeet alg r j (liftOuter V X r j ext (Ak ∩ Sp) ∩ M))) 𝒞cl 𝒟
        have hgm : g ∈ V := pairSep_mem hRdef h𝒞clm h𝒟m
        have hgf : ZFSet.IsFunc 𝒞cl 𝒟 g := ⟨Filling.pairSep_subset, fun p hp ↦ by
          obtain ⟨j, M, hMb, hpEq⟩ := h𝒞cl_sub p hp
          have hMm := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_V10 (r + j + ext))) hMb
          have hQb := badForMeet_borel hx hsec alg r j
            (borel_inter hx (zfNat_mem_V10 (r + j + ext))
              (liftOuter_borel hx r j ext (borel_inter hx (zfNat_mem_V10 (r + ext)) hAkb hSpb)) hMb)
          have hQm : badForMeet alg r j (liftOuter V X r j ext (Ak ∩ Sp) ∩ M) ∈ 𝒟 :=
            ZFSet.mem_sep.mpr ⟨hQb, p, hp, zfNat j, zfNat_mem_omega j, M, hMm, hpEq,
              zfNat_mem_omega j, j, rfl, rfl⟩
          exact ⟨_, Filling.pair_mem_pairSep.mpr ⟨hp, hQm, zfNat j, zfNat_mem_omega j, M, hMm, hpEq,
            zfNat_mem_omega j, j, rfl, rfl⟩, fun Q hQ ↦ by
              obtain ⟨N₁, -, M₁, -, hp₁, -, j₁, hj₁, rfl⟩ := (Filling.pair_mem_pairSep.mp hQ).2.2
              obtain ⟨hNe, hMe⟩ := ZFSet.pair_inj.mp (hpEq.symm.trans hp₁)
              subst hMe; have hje : j = j₁ := zfNat_injective (hNe.trans hj₁); subst hje; rfl⟩⟩
        have hran : ran g = 𝒟 := ZFSet.ext fun Q ↦ by
          rw [mem_ran]
          exact ⟨fun ⟨_, h⟩ ↦ (ZFSet.pair_mem_prod.mp (hgf.1 h)).2, fun hQ ↦ by
            obtain ⟨-, p, hp, N, hN, M, hM, hpEq, hN', j, hj, rfl⟩ := ZFSet.mem_sep.mp hQ
            exact ⟨p, Filling.pair_mem_pairSep.mpr ⟨hp, hQ, N, hN, M, hM, hpEq, hN', j, hj, rfl⟩⟩⟩
        rw [← hran]; exact countable_range h𝒞clm h𝒞clcnt hgm hgf
      have hΦeq : Φk = neg (tuples V X (zfNat r)) (ZFSet.sUnion 𝒟) := by
        ext a; simp only [Φk, ZFSet.mem_sep, mem_neg, ZFSet.mem_sUnion, 𝒟]
        refine and_congr_right fun _ ↦ not_congr ⟨?_, ?_⟩
        · rintro ⟨p, hp, N, hN, M, hM, hpEq, Q, _, ⟨hN', j, hj, rfl⟩, haQ⟩
          have hMb : M ∈ borel V X (zfNat (r + j + ext)) := (h𝒞cl_fip p hp j M (hj ▸ hpEq)).1
          have hQb := badForMeet_borel hx hsec alg r j
            (borel_inter hx (zfNat_mem_V10 (r + j + ext))
              (liftOuter_borel hx r j ext (borel_inter hx (zfNat_mem_V10 (r + ext)) hAkb hSpb)) hMb)
          exact ⟨_, ⟨hQb, p, hp, N, hN, M, hM, hpEq, hN', j, hj, rfl⟩, haQ⟩
        · rintro ⟨Q, ⟨hQb, p, hp, N, hN, M, hM, hpEq, hN', j, hj, rfl⟩, haQ⟩
          exact ⟨p, hp, N, hN, M, hM, hpEq, _, TransitiveModel.trans hBm_r hQb,
            ⟨hN', j, hj, rfl⟩, haQ⟩
      have hΦb : Φk ∈ borel V X (zfNat r) := by
        rw [hΦeq]
        exact (borel_closed hx (zfNat_mem_V10 r)).compl _
          ((borel_closed hx (zfNat_mem_V10 r)).join 𝒟 h𝒟m ZFSet.sep_subset h𝒟cnt)
      have hSkb : Sk ∈ borel V X (zfNat (r + ext)) :=
        borel_inter hx (zfNat_mem_V10 (r + ext)) (signedFiber_borel hx r ext hAkb hΦb) hSpb
      refine ⟨hAkb, hΦb, hSkb, fun p hp N M hpEq a ha u hu ↦ ?_⟩
      have hlo_inter : ∀ B₁ B₂, liftOuter V X r N ext (B₁ ∩ B₂) =
          liftOuter V X r N ext B₁ ∩ liftOuter V X r N ext B₂ := fun B₁ B₂ ↦ by
        ext t; simp only [liftOuter, liftReq, ZFSet.mem_sep, ZFSet.mem_inter]; tauto
      have hMm := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_V10 (r + N + ext)))
        (h𝒞cl_fip p hp N M hpEq).1
      by_cases haΦ : a ∈ Φk
      · have hno := (ZFSet.mem_sep.mp haΦ).2
        have hposA : alg.pos (r + N) (liftOuter V X r N ext (Ak ∩ Sp) ∩ M)
            (concatTuple r N a u) := by
          by_contra hn
          have hQb := badForMeet_borel hx hsec alg r N
            (borel_inter hx (zfNat_mem_V10 (r + N + ext))
              (liftOuter_borel hx r N ext (borel_inter hx (zfNat_mem_V10 (r + ext)) hAkb hSpb))
              (h𝒞cl_fip p hp N M hpEq).1)
          exact hno ⟨p, hp, zfNat N, zfNat_mem_omega N, M, hMm, hpEq, _,
            TransitiveModel.trans hBm_r hQb, ⟨zfNat_mem_omega N, N, rfl, rfl⟩,
            (mem_badForMeet hx alg).mpr ⟨ha, u, hu, hn⟩⟩
        refine (alg.pos_congr (r + N) _ _ (concatTuple r N a u)
          (concatTuple_mem_tuples hx ha hu) fun z hz ↦ ?_).mp hposA
        simp only [ZFSet.mem_inter, mem_liftOuter_concat hx ha hu hz, Sk,
          signedFiber_pos_iff hx ha hz haΦ]
      · have hfa : a ∈ ZFSet.sUnion 𝒟 := by
          by_contra hnf; exact haΦ (by rw [hΦeq]; exact mem_neg.mpr ⟨ha, hnf⟩)
        obtain ⟨Q, hQ, haQ⟩ := ZFSet.mem_sUnion.mp hfa
        obtain ⟨-, p₁, hp₁, N₁', -, M₁, hM₁m, hp₁Eq, -, N₁, hN₁e, rfl⟩ := ZFSet.mem_sep.mp hQ
        rw [hN₁e] at hp₁Eq
        obtain ⟨-, u₁, hu₁, h1⟩ := (mem_badForMeet hx alg).mp haQ
        have hposN : alg.pos (r + N)
            (liftOuter V X r N ext (neg (tuples V X (zfNat (r + ext))) Ak ∩ Sp) ∩ M)
            (concatTuple r N a u) := by
          by_contra h2
          exact no_both_fail_pairClosed hx alg r hAkm hSpm h𝒞cl_pair hSpp hp₁ hp hp₁Eq hpEq
            hM₁m hMm ha hu₁ hu h1 h2
        refine (alg.pos_congr (r + N) _ _ (concatTuple r N a u)
          (concatTuple_mem_tuples hx ha hu) fun z hz ↦ ?_).mp hposN
        simp only [ZFSet.mem_inter, mem_liftOuter_concat hx ha hu hz, Sk,
          signedFiber_neg_iff hx ha hz haΦ]
    let Φ (k : ℕ) :=
      @dite _ (∃ x y, apply T (zfNat k) = ZFSet.pair x y) (Classical.propDecidable _)
        (fun h ↦ h.choose) (fun _ ↦ ∅)
    let S (k : ℕ) :=
      @dite _ (∃ x y, apply T (zfNat k) = ZFSet.pair x y) (Classical.propDecidable _)
        (fun h ↦ h.choose_spec.choose) (fun _ ↦ ∅)
    have hfst_pair : ∀ x y,
        @dite _ (∃ a b, ZFSet.pair x y = ZFSet.pair a b) (Classical.propDecidable _)
          (fun h ↦ h.choose) (fun _ ↦ ∅) = x := fun x y ↦ by
      have hex : ∃ a b, ZFSet.pair x y = ZFSet.pair a b := ⟨x, y, rfl⟩
      rw [dite_eq_left hex]
      exact (ZFSet.pair_inj.mp hex.choose_spec.choose_spec).1.symm
    have hsnd_pair : ∀ x y,
        @dite _ (∃ a b, ZFSet.pair x y = ZFSet.pair a b) (Classical.propDecidable _)
          (fun h ↦ h.choose_spec.choose) (fun _ ↦ ∅) = y := fun x y ↦ by
      have hex : ∃ a b, ZFSet.pair x y = ZFSet.pair a b := ⟨x, y, rfl⟩
      rw [dite_eq_left hex]
      exact (ZFSet.pair_inj.mp hex.choose_spec.choose_spec).2.symm
    have hT_ind : ∀ k : ℕ,
        Φ k ∈ borel V X (zfNat r) ∧ S k ∈ borel V X (zfNat (r + ext)) ∧
        (∀ p ∈ 𝒞cl, ∀ N M, p = ZFSet.pair (zfNat N) M →
          ∀ a ∈ tuples V X (zfNat r), ∀ u ∈ tuples V X (zfNat N),
            alg.pos (r + N) (liftOuter V X r N ext (S k) ∩ M) (concatTuple r N a u)) ∧
        S k ⊆ signedFiber V X r ext (apply e (zfNat k)) (Φ k) ∧
        (∀ j, j ≤ k → S k ⊆ S j) := by
      intro k
      induction k with
      | zero =>
        have hSp_b := tuples_mem_borel' hx (r + ext)
        have hSp_p : ∀ p ∈ 𝒞cl, ∀ N M, p = ZFSet.pair (zfNat N) M →
            ∀ a ∈ tuples V X (zfNat r), ∀ u ∈ tuples V X (zfNat N),
              alg.pos (r + N) (liftOuter V X r N ext (tuples V X (zfNat (r + ext))) ∩ M)
                (concatTuple r N a u) := fun p hp N M hpEq a ha u hu ↦ by
          refine (alg.pos_congr (r + N) M _ (concatTuple r N a u)
            (concatTuple_mem_tuples hx ha hu) fun z hz ↦ ?_).mp
            ((h𝒞cl_fip p hp N M hpEq).2 a ha u hu)
          simp only [ZFSet.mem_inter, mem_liftOuter_concat hx ha hu hz,
            concatTuple_mem_tuples hx ha hz, true_and]
        obtain ⟨_, hΦb, hSb, hSp⟩ := hstep_good 0 _ hSp_b hSp_p
        let Φ₀ := ZFSet.sep (fun a ↦
          ¬ ∃ p ∈ 𝒞cl, ∃ N ∈ ZFSet.omega.{u}, ∃ M ∈ V, p = ZFSet.pair N M ∧
            ∃ Q ∈ V, (N ∈ ZFSet.omega.{u} ∧ ∃ j : ℕ, N = zfNat j ∧
              Q = badForMeet alg r j
                (liftOuter V X r j ext (apply e (zfNat 0) ∩ tuples V X (zfNat (r + ext))) ∩ M)) ∧
              a ∈ Q) (tuples V X (zfNat r))
        let S₀ := signedFiber V X r ext (apply e (zfNat 0)) Φ₀ ∩ tuples V X (zfNat (r + ext))
        have hR0 := hTspec (zfNat 0) (zfNat_mem_omega 0)
          ⟨ZFSet.pair Φ₀ S₀, ZFSet.pair_mem_prod.mpr ⟨hΦb, hSb⟩,
            apply e (zfNat 0),
            TransitiveModel.trans h𝒜m (apply_mem_codomain hef (zfNat_mem_omega 0)),
            rfl, _, tuples_mem _ hx _ (zfNat_mem_V10 (r + ext)), .inl ⟨rfl, rfl⟩,
            Φ₀, TransitiveModel.trans hBm_r hΦb, S₀, TransitiveModel.trans hBm_re hSb, rfl,
            fun a _ ↦ ZFSet.mem_sep, rfl⟩
        obtain ⟨A', -, hA', Sp', -, hSp_c, Φ', -, S', -, hyeq, hΦ'iff, hS'eq⟩ := hR0
        have hSp_eq : Sp' = tuples V X (zfNat (r + ext)) := by
          rcases hSp_c with ⟨_, h⟩ | ⟨m, hm, _⟩
          · exact h
          · exact (ZFSet.notMem_empty m hm).elim
        subst hA' hSp_eq
        have hΦ'_eq : Φ' = Φ₀ := ZFSet.ext fun a ↦ by
          by_cases ham : a ∈ V
          · rw [hΦ'iff a ham, ZFSet.mem_sep]
          · exact ⟨fun h1 ↦ (ham (TransitiveModel.trans
              (TransitiveModel.trans hBm_r
                (ZFSet.pair_mem_prod.mp (by
                  rw [← hyeq]; exact apply_mem_codomain hTf (zfNat_mem_omega 0))).1)
              h1)).elim, fun h1 ↦
              (ham (TransitiveModel.trans (TransitiveModel.trans hBm_r hΦb) h1)).elim⟩
        subst hΦ'_eq
        have hT0 : apply T (zfNat 0) = ZFSet.pair Φ₀ S₀ := by rw [hyeq, hS'eq]
        have hF0 : Φ 0 = Φ₀ := by dsimp only [Φ]; rw [hT0]; exact hfst_pair Φ₀ S₀
        have hS0 : S 0 = S₀ := by dsimp only [S]; rw [hT0]; exact hsnd_pair Φ₀ S₀
        rw [hF0, hS0]
        refine ⟨hΦb, hSb, hSp, fun _ h ↦ (ZFSet.mem_inter.mp h).1, fun j hj ↦ ?_⟩
        have hj0 : j = 0 := Nat.eq_zero_of_le_zero hj; subst hj0
        exact hS0.symm ▸ fun _ h ↦ h
      | succ k ih =>
        obtain ⟨hΦpk, hSpk, hSppk, -, hmonok⟩ := ih
        obtain ⟨_, hΦb, hSb, hSp⟩ := hstep_good (k + 1) (S k) hSpk hSppk
        let Φ₁ := ZFSet.sep (fun a ↦
          ¬ ∃ p ∈ 𝒞cl, ∃ N ∈ ZFSet.omega.{u}, ∃ M ∈ V, p = ZFSet.pair N M ∧
            ∃ Q ∈ V, (N ∈ ZFSet.omega.{u} ∧ ∃ j : ℕ, N = zfNat j ∧
              Q = badForMeet alg r j (liftOuter V X r j ext (apply e (zfNat (k + 1)) ∩ S k) ∩ M)) ∧
              a ∈ Q) (tuples V X (zfNat r))
        let S₁ := signedFiber V X r ext (apply e (zfNat (k + 1))) Φ₁ ∩ S k
        have hkm : zfNat.{u} k ∈ zfNat.{u} (k + 1) := zfNat_mem_iff.mpr (Nat.lt_succ_self k)
        have hprev_eq : apply T (zfNat k) = ZFSet.pair (Φ k) (S k) := by
          obtain ⟨x, -, y, -, he⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hTf (zfNat_mem_omega k))
          dsimp only [Φ, S]; rw [he, hfst_pair, hsnd_pair]
        have hprev_pair : ZFSet.pair (zfNat k) (ZFSet.pair (Φ k) (S k)) ∈
            restrict T (zfNat (k + 1)) :=
          mem_restrict.mpr ⟨hprev_eq ▸ CaptureVertices.graph hTf (zfNat_mem_omega k),
            ⟨zfNat k, hkm, _, rfl⟩⟩
        have hR1 := hTspec (zfNat (k + 1)) (zfNat_mem_omega (k + 1))
          ⟨ZFSet.pair Φ₁ S₁, ZFSet.pair_mem_prod.mpr ⟨hΦb, hSb⟩,
            apply e (zfNat (k + 1)),
            TransitiveModel.trans h𝒜m (apply_mem_codomain hef (zfNat_mem_omega (k + 1))), rfl,
            S k, TransitiveModel.trans hBm_re hSpk,
            .inr ⟨zfNat k, hkm, rfl, Φ k, TransitiveModel.trans hBm_r hΦpk, hprev_pair⟩,
            Φ₁, TransitiveModel.trans hBm_r hΦb, S₁, TransitiveModel.trans hBm_re hSb, rfl,
            fun a _ ↦ ZFSet.mem_sep, rfl⟩
        obtain ⟨A', -, hA', Sp', -, hSp_c, Φ', -, S', -, hyeq, hΦ'iff, hS'eq⟩ := hR1
        have hSp_eq : Sp' = S k := by
          rcases hSp_c with ⟨he, _⟩ | ⟨m, hm, hme, Φp, -, hmp⟩
          · exact (ZFSet.notMem_empty (zfNat k) (he ▸ hkm)).elim
          · have hmr : m.rank = (k : Ordinal.{u}) := by
              have h2 := congrArg ZFSet.rank hme
              rw [rank_zfNat, ZFSet.rank_insert, max_eq_left (Order.le_succ m.rank)] at h2
              rw [Nat.cast_succ, ← Order.succ_eq_add_one] at h2
              exact Order.succ_injective h2.symm
            have hmeq : m = zfNat k := by
              rw [← ((isOrdinal_zfNat (k + 1)).mem hm).toZFSet_rank_eq, hmr, zfNat_eq_toZFSet]
            subst hmeq
            have hpe := (apply_eq_of_mem (isFunction_of_isFunc hTf)
              (mem_restrict.mp hmp).1).symm.trans hprev_eq
            exact (ZFSet.pair_inj.mp hpe).2
        subst hA' hSp_eq
        have hΦ'_eq : Φ' = Φ₁ := ZFSet.ext fun a ↦ by
          by_cases ham : a ∈ V
          · rw [hΦ'iff a ham, ZFSet.mem_sep]
          · exact ⟨fun h1 ↦ (ham (TransitiveModel.trans
              (TransitiveModel.trans hBm_r
                (ZFSet.pair_mem_prod.mp (by
                  rw [← hyeq]; exact apply_mem_codomain hTf (zfNat_mem_omega (k + 1)))).1)
              h1)).elim, fun h1 ↦
              (ham (TransitiveModel.trans (TransitiveModel.trans hBm_r hΦb) h1)).elim⟩
        subst hΦ'_eq
        have hT1 : apply T (zfNat (k + 1)) = ZFSet.pair Φ₁ S₁ := by rw [hyeq, hS'eq]
        have hF1 : Φ (k + 1) = Φ₁ := by dsimp only [Φ]; rw [hT1]; exact hfst_pair Φ₁ S₁
        have hS1 : S (k + 1) = S₁ := by dsimp only [S]; rw [hT1]; exact hsnd_pair Φ₁ S₁
        rw [hF1, hS1]
        refine ⟨hΦb, hSb, hSp, fun _ h ↦ (ZFSet.mem_inter.mp h).1, fun j hj ↦ ?_⟩
        rcases Nat.eq_or_lt_of_le hj with rfl | hlt
        · exact hS1.symm ▸ fun _ h ↦ h
        · exact fun t ht ↦ hmonok j (Nat.lt_succ_iff.mp hlt) ((ZFSet.mem_inter.mp ht).2)
    -- Define Φfn on 𝒜 assigning the Φ at the least n ∈ ω with apply e n = A.
    have hΦfn_rel : Definable2 V fun A P ↦
        ∃ n ∈ ZFSet.omega.{u}, apply e n = A ∧
          (∀ m ∈ n, apply e m ≠ A) ∧
          ∃ Q ∈ V, ZFSet.pair n (ZFSet.pair P Q) ∈ T := by
      have _ := hem; have _ := hTm; have _ := hω
      zfdef [def_app (V := V), app_mem (V := V)]
    let Φfn := ZFSet.pairSep (fun A P ↦
      ∃ n ∈ ZFSet.omega.{u}, apply e n = A ∧
        (∀ m ∈ n, apply e m ≠ A) ∧
        ∃ Q ∈ V, ZFSet.pair n (ZFSet.pair P Q) ∈ T) 𝒜 (borel V X (zfNat r))
    have hΦfn_m : Φfn ∈ V := pairSep_mem hΦfn_rel h𝒜m hBm_r
    have hΦfn_f : ZFSet.IsFunc 𝒜 (borel V X (zfNat r)) Φfn := ⟨Filling.pairSep_subset, fun A hA ↦ by
      have hex : ∃ k : ℕ, apply e (zfNat k) = A := by
        obtain ⟨n, hn⟩ := mem_ran.mp (he_ran.symm ▸ hA)
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hef.1 hn)).1
        exact ⟨k, apply_eq_of_mem (isFunction_of_isFunc hef) hn⟩
      classical
      let k₀ := Nat.find hex
      have hk₀ : apply e (zfNat k₀) = A := Nat.find_spec hex
      have hmin : ∀ m ∈ zfNat k₀, apply e m ≠ A := fun m hm ↦ by
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k₀) hm)
        exact Nat.find_min hex (zfNat_mem_iff.mp hm)
      have hprev_eq : apply T (zfNat k₀) = ZFSet.pair (Φ k₀) (S k₀) := by
        obtain ⟨x, -, y, -, he⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hTf (zfNat_mem_omega k₀))
        dsimp only [Φ, S]; rw [he, hfst_pair, hsnd_pair]
      refine ⟨Φ k₀, Filling.pair_mem_pairSep.mpr ⟨hA, (hT_ind k₀).1, zfNat k₀, zfNat_mem_omega k₀,
        hk₀, hmin, S k₀, TransitiveModel.trans hBm_re (hT_ind k₀).2.1,
        hprev_eq ▸ CaptureVertices.graph hTf (zfNat_mem_omega k₀)⟩, fun P hP ↦ ?_⟩
      obtain ⟨n, hnw, hne, hmn, Q, -, hnp⟩ := (Filling.pair_mem_pairSep.mp hP).2.2
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnw
      have hkk : k = k₀ := by
        rcases lt_trichotomy k k₀ with h | h | h
        · exact (hmin (zfNat k) (zfNat_mem_iff.mpr h) hne).elim
        · exact h
        · exact (hmn (zfNat k₀) (zfNat_mem_iff.mpr h) hk₀).elim
      subst hkk
      exact (ZFSet.pair_inj.mp ((apply_eq_of_mem (isFunction_of_isFunc hTf) hnp).symm.trans
        hprev_eq)).1⟩
    let New := ZFSet.sep (fun p ↦ ∃ A ∈ 𝒜,
      p = ZFSet.pair (zfNat 0) (signedFiber V X r ext A (apply Φfn A)))
      (ZFSet.prod ZFSet.omega.{u} (borel V X (zfNat (r + 0 + ext))))
    have hNew_m : New ∈ V := by
      have _ := h𝒜m; have _ := hΦfn_m; have _ : zfNat.{u} 0 ∈ V := zfNat_mem_V10 0
      refine sep_mem_of_definable ?_ (prod_mem hω (borel_mem _ hx _ (zfNat_mem_V10 (r + 0 + ext))))
      have hdef_n : Definable1 V fun p ↦
          ∃ A ∈ 𝒜, ∃ P ∈ V, P = apply Φfn A ∧
            ∃ T ∈ V, T = tuples V X (zfNat (r + ext)) ∧
            ∃ S ∈ V, S = signedFiber V X r ext A P ∩ T ∧
            p = ZFSet.pair (zfNat 0) S := by
        have _ := tuples_mem _ hx _ (zfNat_mem_V10 (r + ext))
        have hsfi' : DefinablePred V fun ρ ↦
            ρ 0 = signedFiber V X r ext (ρ 3) (ρ 2) ∩ ρ 1 :=
          (hsfi.reindex fun | 0 => 0 | 1 => 3 | 2 => 2 | _ => 1).of_iff fun _ _ ↦ Iff.rfl
        zfdef [def_app (V := V), app_mem (V := V), hsfi']
      exact hdef_n.of_iff fun ρ _ ↦ exists_congr fun A ↦ and_congr_right fun hA ↦ by
        have hPm : apply Φfn A ∈ V := TransitiveModel.trans hBm_r (apply_mem_codomain hΦfn_f hA)
        have hAm := TransitiveModel.trans hBm_re (h𝒜sub hA)
        have hSF_sub : signedFiber V X r ext A (apply Φfn A) ∩ tuples V X (zfNat (r + ext)) =
            signedFiber V X r ext A (apply Φfn A) :=
          ZFSet.ext fun t ↦ ⟨fun h ↦ (ZFSet.mem_inter.mp h).1, fun h ↦
            ZFSet.mem_inter.mpr ⟨h, borel_sub hx (zfNat_mem_V10 (r + ext))
              (signedFiber_borel hx r ext (h𝒜sub hA) (apply_mem_codomain hΦfn_f hA)) h⟩⟩
        exact ⟨fun ⟨_, _, rfl, _, _, rfl, _, _, rfl, he⟩ ↦ by rwa [hSF_sub] at he,
          fun he ↦ ⟨_, hPm, rfl, _, tuples_mem _ hx _ (zfNat_mem_V10 (r + ext)), rfl,
            _, inter_mem (signedFiber_mem hx r ext hAm hPm)
              (tuples_mem _ hx _ (zfNat_mem_V10 (r + ext))), rfl, by rwa [hSF_sub]⟩⟩
    have hNew_cnt : IsCountableIn V New := by
      let g := ZFSet.pairSep (fun A p ↦
        ∃ P ∈ V, P = apply Φfn A ∧
          ∃ T ∈ V, T = tuples V X (zfNat (r + ext)) ∧
          ∃ S ∈ V, S = signedFiber V X r ext A P ∩ T ∧
          p = ZFSet.pair (zfNat 0) S) 𝒜 New
      have _ := hΦfn_m; have _ : zfNat.{u} 0 ∈ V := zfNat_mem_V10 0
      have _ := tuples_mem _ hx _ (zfNat_mem_V10 (r + ext))
      have hsfi' : DefinablePred V fun ρ ↦
          ρ 0 = signedFiber V X r ext (ρ 3) (ρ 2) ∩ ρ 1 :=
        (hsfi.reindex fun | 0 => 0 | 1 => 3 | 2 => 2 | _ => 1).of_iff fun _ _ ↦ Iff.rfl
      have hgm : g ∈ V :=
        pairSep_mem (by zfdef [def_app (V := V), app_mem (V := V), hsfi']) h𝒜m hNew_m
      have hgf : ZFSet.IsFunc 𝒜 New g := ⟨Filling.pairSep_subset, fun A hA ↦ by
        have hPm := TransitiveModel.trans hBm_r (apply_mem_codomain hΦfn_f hA)
        have hAm := TransitiveModel.trans hBm_re (h𝒜sub hA)
        have hSFb := signedFiber_borel hx r ext (h𝒜sub hA) (apply_mem_codomain hΦfn_f hA)
        have hSF_eq : signedFiber V X r ext A (apply Φfn A) ∩ tuples V X (zfNat (r + ext)) =
            signedFiber V X r ext A (apply Φfn A) :=
          ZFSet.ext fun t ↦ ⟨fun h ↦ (ZFSet.mem_inter.mp h).1, fun h ↦
            ZFSet.mem_inter.mpr ⟨h, borel_sub hx (zfNat_mem_V10 (r + ext)) hSFb h⟩⟩
        have hmem_p : ZFSet.pair (zfNat 0) (signedFiber V X r ext A (apply Φfn A)) ∈ New :=
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, hSFb⟩, A, hA, rfl⟩
        exact ⟨_, Filling.pair_mem_pairSep.mpr ⟨hA, hmem_p, apply Φfn A, hPm, rfl,
          tuples V X (zfNat (r + ext)), tuples_mem _ hx _ (zfNat_mem_V10 (r + ext)), rfl,
          _, inter_mem (signedFiber_mem hx r ext hAm hPm)
            (tuples_mem _ hx _ (zfNat_mem_V10 (r + ext))),
          rfl, by rw [hSF_eq]⟩, fun p hp ↦ by
            obtain ⟨_, -, rfl, _, -, rfl, _, -, rfl, rfl⟩ := (Filling.pair_mem_pairSep.mp hp).2.2
            rw [hSF_eq]⟩⟩
      have hran : ran g = New := ZFSet.ext fun p ↦ by
        rw [mem_ran]
        exact ⟨fun ⟨_, h⟩ ↦ (ZFSet.pair_mem_prod.mp (hgf.1 h)).2, fun hp ↦ by
          obtain ⟨-, A, hA, rfl⟩ := ZFSet.mem_sep.mp hp
          have hPm := TransitiveModel.trans hBm_r (apply_mem_codomain hΦfn_f hA)
          have hAm := TransitiveModel.trans hBm_re (h𝒜sub hA)
          have hSFb := signedFiber_borel hx r ext (h𝒜sub hA) (apply_mem_codomain hΦfn_f hA)
          have hSF_eq : signedFiber V X r ext A (apply Φfn A) ∩ tuples V X (zfNat (r + ext)) =
              signedFiber V X r ext A (apply Φfn A) :=
            ZFSet.ext fun t ↦ ⟨fun h ↦ (ZFSet.mem_inter.mp h).1, fun h ↦
              ZFSet.mem_inter.mpr ⟨h, borel_sub hx (zfNat_mem_V10 (r + ext)) hSFb h⟩⟩
          exact ⟨A, Filling.pair_mem_pairSep.mpr ⟨hA, hp, apply Φfn A, hPm, rfl,
            tuples V X (zfNat (r + ext)), tuples_mem _ hx _ (zfNat_mem_V10 (r + ext)), rfl,
            _, inter_mem (signedFiber_mem hx r ext hAm hPm)
              (tuples_mem _ hx _ (zfNat_mem_V10 (r + ext))),
            rfl, by rw [hSF_eq]⟩⟩⟩
      rw [← hran]; exact countable_range h𝒜m h𝒜cnt hgm hgf
    have hfip_new : BorelReqFIP alg r (𝒞 ∪ New) :=
      borelReqFIP_augment_zero hx alg r hfip.1 (fun _ h ↦ h𝒞₀cl (ZFSet.mem_insert_of_mem _ h))
        h𝒞cl_pair (h𝒞₀cl (ZFSet.mem_insert _ _)) h𝒜sub hΦfn_f S
        (fun k ↦ (hT_ind k).2.2.1) (fun hjk ↦ (hT_ind _).2.2.2.2 _ hjk) fun A hA ↦ by
          have hex : ∃ k : ℕ, apply e (zfNat k) = A := by
            obtain ⟨n, hn⟩ := mem_ran.mp (he_ran.symm ▸ hA)
            obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hef.1 hn)).1
            exact ⟨k, apply_eq_of_mem (isFunction_of_isFunc hef) hn⟩
          classical
          let k₀ := Nat.find hex
          have hk₀ : apply e (zfNat k₀) = A := Nat.find_spec hex
          have hmin : ∀ m ∈ zfNat k₀, apply e m ≠ A := fun m hm ↦ by
            obtain ⟨j, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k₀) hm)
            exact Nat.find_min hex (zfNat_mem_iff.mp hm)
          have hprev_eq : apply T (zfNat k₀) = ZFSet.pair (Φ k₀) (S k₀) := by
            obtain ⟨x, -, y, -, he⟩ :=
              ZFSet.mem_prod.mp (apply_mem_codomain hTf (zfNat_mem_omega k₀))
            simp [Φ, S, he]
          have hΦeq : apply Φfn A = Φ k₀ := apply_eq_of_mem (isFunction_of_isFunc hΦfn_f)
            (Filling.pair_mem_pairSep.mpr ⟨hA, (hT_ind k₀).1, zfNat k₀, zfNat_mem_omega k₀,
              hk₀, hmin, S k₀, TransitiveModel.trans hBm_re (hT_ind k₀).2.1,
              hprev_eq ▸ CaptureVertices.graph hTf (zfNat_mem_omega k₀)⟩)
          exact ⟨k₀, by rw [hΦeq, ← hk₀]; exact (hT_ind k₀).2.2.2.1⟩
    refine ⟨Φfn, hΦfn_m, hΦfn_f, 𝒞 ∪ New, union_mem h𝒞m hNew_m,
      isCountableIn_union h𝒞m hNew_m h𝒞cnt hNew_cnt, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
      hfip_new,
      fun A hA ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0,
          signedFiber_borel hx r ext (h𝒜sub hA) (apply_mem_codomain hΦfn_f hA)⟩, A, hA, rfl⟩))⟩
  · -- Empty 𝒜.
    push Not at hne
    refine ⟨∅, empty_mem V, ⟨ZFSet.empty_subset _, fun A hA ↦ (hne A hA).elim⟩,
      𝒞, h𝒞m, h𝒞cnt, fun _ h ↦ h, hfip, fun A hA ↦ (hne A hA).elim⟩

end TopologyByExample.Forcing.CaptureWideModels
