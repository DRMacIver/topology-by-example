/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceZeroFIP

/-!
# Internal `pairMeetZF` closure and `m = 0` Borel choices with `PosDef`

Completes the uniform `m = 0` Borel choice theorem (`guides.md` lines 59–69)
for any `BorelChoiceAlg` carrying `PosDef` (both `powersetAlg` and
`borelConeAlg`):

1. `pairMeetZF_mem` and `def_pairMeetZF`: uniform membership and definability
   of `pairMeetZF` in `(N₁, N₂, M₁, M₂, out)`.
2. `badForMeetZF`, `def_badForMeetZF`: uniform definability of
   `badForMeet alg r N (liftOuter A ∩ (liftOuter S ∩ M))` in `(N, M, T)` via
   `alg.PosDef` and `def_liftOuterZF`.
3. `reqFinStep` and `reqFinClosure`: internal countable closure of
   `𝒞 ∪ {(0, top)}` under `pairMeetZF` (by `ω`-recursion inside `V`).
4. `borel_choice_zero_of_pairClosed`: runs `borel_choice_zero_seq` directly
   using `def_badForMeetZF` and `pairMeet_proj_pos` to construct `Φ : ℕ → ZFSet`
   in `borel V X (zfNat r)` preserving positivity against all of `𝒞`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_V8 (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-! ### 1. Membership and definability of `pairMeetZF` -/

/-- `pairMeetZF` belongs to `V`. -/
theorem pairMeetZF_mem (hx : X ∈ V) {r N₁ N₂ ext M₁ M₂ : ZFSet.{u}}
    (hr : r ∈ V) (h1 : N₁ ∈ V) (h2 : N₂ ∈ V) (he : ext ∈ V) (hM₁ : M₁ ∈ V) (hM₂ : M₂ ∈ V) :
    pairMeetZF V X r N₁ N₂ ext M₁ M₂ ∈ V := by
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have hrN12m := hadd_m _ hr _ (hadd_m _ h1 _ h2)
  have hrN1m := hadd_m _ hr _ h1
  have hrN2m := hadd_m _ hr _ h2
  have hT0 := tuples_mem _ hx _ (hadd_m _ hrN12m _ he)
  have _ := tuples_mem _ hx _ (hadd_m _ hrN1m _ he)
  have _ := tuples_mem _ hx _ (hadd_m _ hrN2m _ he)
  have _ := hM₁; have _ := hM₂; have _ := hr; have _ := h2; have _ := he
  let P (t : ZFSet.{u}) : Prop :=
    (∃ u₁ ∈ tuples V X (ordAdd (ordAdd r N₁) ext),
      (∀ i ∈ ordAdd r N₁, apply u₁ i = apply t i) ∧
      (∀ j ∈ ext, ∃ w₁ ∈ V, w₁ = ordAdd (ordAdd r N₁) j ∧
        ∃ w₂ ∈ V, w₂ = ordAdd (ordAdd r (ordAdd N₁ N₂)) j ∧ apply u₁ w₁ = apply t w₂) ∧
      u₁ ∈ M₁) ∧
    (∃ u₂ ∈ tuples V X (ordAdd (ordAdd r N₂) ext),
      (∀ i ∈ r, apply u₂ i = apply t i) ∧
      (∀ j ∈ N₂, ∃ w₁ ∈ V, w₁ = ordAdd r j ∧
        ∃ w₂ ∈ V, w₂ = ordAdd (ordAdd r N₁) j ∧ apply u₂ w₁ = apply t w₂) ∧
      (∀ j ∈ ext, ∃ w₁ ∈ V, w₁ = ordAdd (ordAdd r N₂) j ∧
        ∃ w₂ ∈ V, w₂ = ordAdd (ordAdd r (ordAdd N₁ N₂)) j ∧ apply u₂ w₁ = apply t w₂) ∧
      u₂ ∈ M₂)
  have hEq : pairMeetZF V X r N₁ N₂ ext M₁ M₂ =
      ZFSet.sep P (tuples V X (ordAdd (ordAdd r (ordAdd N₁ N₂)) ext)) := ZFSet.ext fun t ↦ by
    simp only [pairMeetZF, P, ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ and_congr ?_ ?_
    · refine exists_congr fun u₁ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        and_congr_left fun _ ↦ forall_congr' fun j ↦ imp_congr_right fun hj ↦
          ⟨fun h ↦ ⟨_, hadd_m _ hrN1m _ (TransitiveModel.trans he hj), rfl,
            _, hadd_m _ hrN12m _ (TransitiveModel.trans he hj), rfl, h⟩,
           fun ⟨_, _, e1, _, _, e2, h⟩ ↦ by rwa [← e1, ← e2]⟩
    · refine exists_congr fun u₂ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        and_congr ?_ (and_congr_left fun _ ↦ forall_congr' fun j ↦ imp_congr_right fun hj ↦
          ⟨fun h ↦ ⟨_, hadd_m _ hrN2m _ (TransitiveModel.trans he hj), rfl,
            _, hadd_m _ hrN12m _ (TransitiveModel.trans he hj), rfl, h⟩,
           fun ⟨_, _, e1, _, _, e2, h⟩ ↦ by rwa [← e1, ← e2]⟩)
      exact forall_congr' fun j ↦ imp_congr_right fun hj ↦
        ⟨fun h ↦ ⟨_, hadd_m _ hr _ (TransitiveModel.trans h2 hj), rfl,
          _, hadd_m _ hrN1m _ (TransitiveModel.trans h2 hj), rfl, h⟩,
         fun ⟨_, _, e1, _, _, e2, h⟩ ↦ by rwa [← e1, ← e2]⟩
  have hPdef : Definable1 V P := by
    change Definable1 V fun t ↦
      (∃ u₁ ∈ tuples V X (ordAdd (ordAdd r N₁) ext),
        (∀ i ∈ ordAdd r N₁, apply u₁ i = apply t i) ∧
        (∀ j ∈ ext, ∃ w₁ ∈ V, w₁ = ordAdd (ordAdd r N₁) j ∧
          ∃ w₂ ∈ V, w₂ = ordAdd (ordAdd r (ordAdd N₁ N₂)) j ∧ apply u₁ w₁ = apply t w₂) ∧
        u₁ ∈ M₁) ∧
      (∃ u₂ ∈ tuples V X (ordAdd (ordAdd r N₂) ext),
        (∀ i ∈ r, apply u₂ i = apply t i) ∧
        (∀ j ∈ N₂, ∃ w₁ ∈ V, w₁ = ordAdd r j ∧
          ∃ w₂ ∈ V, w₂ = ordAdd (ordAdd r N₁) j ∧ apply u₂ w₁ = apply t w₂) ∧
        (∀ j ∈ ext, ∃ w₁ ∈ V, w₁ = ordAdd (ordAdd r N₂) j ∧
          ∃ w₂ ∈ V, w₂ = ordAdd (ordAdd r (ordAdd N₁ N₂)) j ∧ apply u₂ w₁ = apply t w₂) ∧
        u₂ ∈ M₂)
    zfdef [hadd, hadd_m, def_app (V := V), app_mem (V := V)]
  rw [hEq]; exact sep_mem_of_definable hPdef hT0

/-- Uniform definability of `out = pairMeetZF V X r N₁ N₂ ext M₁ M₂`. -/
theorem def_pairMeetZF (hx : X ∈ V) (r ext : ℕ) :
    DefinablePred V fun ρ ↦
      ρ 4 = pairMeetZF V X (zfNat r) (ρ 0) (ρ 1) (zfNat ext) (ρ 2) (ρ 3) := by
  have _ : zfNat.{u} r ∈ V := zfNat_mem_V8 r
  have _ : zfNat.{u} ext ∈ V := zfNat_mem_V8 ext
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have hT := def_tuples_eq hx
  have h : DefinablePred V fun ρ ↦
      ∃ N12 ∈ V, N12 = ordAdd (ρ 0) (ρ 1) ∧
      ∃ rN12 ∈ V, rN12 = ordAdd (zfNat r) N12 ∧
      ∃ rN1 ∈ V, rN1 = ordAdd (zfNat r) (ρ 0) ∧
      ∃ rN2 ∈ V, rN2 = ordAdd (zfNat r) (ρ 1) ∧
      ∃ rN12e ∈ V, rN12e = ordAdd rN12 (zfNat ext) ∧
      ∃ rN1e ∈ V, rN1e = ordAdd rN1 (zfNat ext) ∧
      ∃ rN2e ∈ V, rN2e = ordAdd rN2 (zfNat ext) ∧
      ∃ T0 ∈ V, T0 = tuples V X rN12e ∧
      ∃ T1 ∈ V, T1 = tuples V X rN1e ∧
      ∃ T2 ∈ V, T2 = tuples V X rN2e ∧
      ∀ t ∈ V, t ∈ ρ 4 ↔ t ∈ T0 ∧
        (∃ u₁ ∈ T1, (∀ i ∈ rN1, apply u₁ i = apply t i) ∧
          (∀ j ∈ zfNat ext, ∃ w₁ ∈ V, w₁ = ordAdd rN1 j ∧
            ∃ w₂ ∈ V, w₂ = ordAdd rN12 j ∧ apply u₁ w₁ = apply t w₂) ∧ u₁ ∈ ρ 2) ∧
        (∃ u₂ ∈ T2, (∀ i ∈ zfNat r, apply u₂ i = apply t i) ∧
          (∀ j ∈ ρ 1, ∃ w₁ ∈ V, w₁ = ordAdd (zfNat r) j ∧
            ∃ w₂ ∈ V, w₂ = ordAdd rN1 j ∧ apply u₂ w₁ = apply t w₂) ∧
          (∀ j ∈ zfNat ext, ∃ w₁ ∈ V, w₁ = ordAdd rN2 j ∧
            ∃ w₂ ∈ V, w₂ = ordAdd rN12 j ∧ apply u₂ w₁ = apply t w₂) ∧ u₂ ∈ ρ 3) := by
    zfdef [hadd, hadd_m, hT, def_app (V := V), app_mem (V := V)]
  exact h.of_iff fun ρ hρ ↦ by
    have hsm := pairMeetZF_mem hx (zfNat_mem_V8 r) (hρ 0) (hρ 1) (zfNat_mem_V8 ext) (hρ 2) (hρ 3)
    have h1 := hadd_m _ (hρ 0) _ (hρ 1)
    have h2 := hadd_m _ (zfNat_mem_V8 r) _ h1
    have h3 := hadd_m _ (zfNat_mem_V8 r) _ (hρ 0)
    have h4 := hadd_m _ (zfNat_mem_V8 r) _ (hρ 1)
    have h2e := hadd_m _ h2 _ (zfNat_mem_V8 ext)
    have h3e := hadd_m _ h3 _ (zfNat_mem_V8 ext)
    have h4e := hadd_m _ h4 _ (zfNat_mem_V8 ext)
    have hiff : ∀ t,
        ((∃ u₁ ∈ tuples V X (ordAdd (ordAdd (zfNat r) (ρ 0)) (zfNat ext)),
            (∀ i ∈ ordAdd (zfNat r) (ρ 0), apply u₁ i = apply t i) ∧
            (∀ j ∈ zfNat ext, ∃ w₁ ∈ V, w₁ = ordAdd (ordAdd (zfNat r) (ρ 0)) j ∧
              ∃ w₂ ∈ V, w₂ = ordAdd (ordAdd (zfNat r) (ordAdd (ρ 0) (ρ 1))) j ∧
                apply u₁ w₁ = apply t w₂) ∧ u₁ ∈ ρ 2) ∧
         (∃ u₂ ∈ tuples V X (ordAdd (ordAdd (zfNat r) (ρ 1)) (zfNat ext)),
            (∀ i ∈ zfNat r, apply u₂ i = apply t i) ∧
            (∀ j ∈ ρ 1, ∃ w₁ ∈ V, w₁ = ordAdd (zfNat r) j ∧
              ∃ w₂ ∈ V, w₂ = ordAdd (ordAdd (zfNat r) (ρ 0)) j ∧ apply u₂ w₁ = apply t w₂) ∧
            (∀ j ∈ zfNat ext, ∃ w₁ ∈ V, w₁ = ordAdd (ordAdd (zfNat r) (ρ 1)) j ∧
              ∃ w₂ ∈ V, w₂ = ordAdd (ordAdd (zfNat r) (ordAdd (ρ 0) (ρ 1))) j ∧
                apply u₂ w₁ = apply t w₂) ∧ u₂ ∈ ρ 3)) ↔
        ((∃ u₁ ∈ tuples V X (ordAdd (ordAdd (zfNat r) (ρ 0)) (zfNat ext)),
            (∀ i ∈ ordAdd (zfNat r) (ρ 0), apply u₁ i = apply t i) ∧
            (∀ j ∈ zfNat ext, apply u₁ (ordAdd (ordAdd (zfNat r) (ρ 0)) j) =
              apply t (ordAdd (ordAdd (zfNat r) (ordAdd (ρ 0) (ρ 1))) j)) ∧ u₁ ∈ ρ 2) ∧
         (∃ u₂ ∈ tuples V X (ordAdd (ordAdd (zfNat r) (ρ 1)) (zfNat ext)),
            (∀ i ∈ zfNat r, apply u₂ i = apply t i) ∧
            (∀ j ∈ ρ 1, apply u₂ (ordAdd (zfNat r) j) =
              apply t (ordAdd (ordAdd (zfNat r) (ρ 0)) j)) ∧
            (∀ j ∈ zfNat ext, apply u₂ (ordAdd (ordAdd (zfNat r) (ρ 1)) j) =
              apply t (ordAdd (ordAdd (zfNat r) (ordAdd (ρ 0) (ρ 1))) j)) ∧ u₂ ∈ ρ 3)) :=
      fun _ ↦ and_congr
        (exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          and_congr_left fun _ ↦ forall_congr' fun j ↦ imp_congr_right fun hj ↦
            ⟨fun ⟨_, _, e1, _, _, e2, he⟩ ↦ by rwa [← e1, ← e2],
             fun he ↦ ⟨_, hadd_m _ h3 _ (TransitiveModel.trans (zfNat_mem_V8 ext) hj), rfl,
               _, hadd_m _ h2 _ (TransitiveModel.trans (zfNat_mem_V8 ext) hj), rfl, he⟩⟩)
        (exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          and_congr
            (forall_congr' fun j ↦ imp_congr_right fun hj ↦
              ⟨fun ⟨_, _, e1, _, _, e2, he⟩ ↦ by rwa [← e1, ← e2],
               fun he ↦ ⟨_, hadd_m _ (zfNat_mem_V8 r) _ (TransitiveModel.trans (hρ 1) hj), rfl,
                 _, hadd_m _ h3 _ (TransitiveModel.trans (hρ 1) hj), rfl, he⟩⟩)
            (and_congr_left fun _ ↦ forall_congr' fun j ↦ imp_congr_right fun hj ↦
              ⟨fun ⟨_, _, e1, _, _, e2, he⟩ ↦ by rwa [← e1, ← e2],
               fun he ↦ ⟨_, hadd_m _ h4 _ (TransitiveModel.trans (zfNat_mem_V8 ext) hj), rfl,
                 _, hadd_m _ h2 _ (TransitiveModel.trans (zfNat_mem_V8 ext) hj), rfl, he⟩⟩))
    constructor
    · rintro ⟨_, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl,
        _, _, rfl, _, _, rfl, _, _, rfl, hall⟩
      refine ZFSet.ext fun t ↦ ?_
      by_cases htm : t ∈ V
      · rw [hall t htm, hiff t, pairMeetZF, ZFSet.mem_sep]
      · exact ⟨fun h' ↦ (htm (TransitiveModel.trans (hρ 4) h')).elim,
          fun h' ↦ (htm (TransitiveModel.trans hsm h')).elim⟩
    · intro he
      exact ⟨_, h1, rfl, _, h2, rfl, _, h3, rfl, _, h4, rfl, _, h2e, rfl, _, h3e, rfl, _, h4e, rfl,
        _, tuples_mem _ hx _ h2e, rfl, _, tuples_mem _ hx _ h3e, rfl, _, tuples_mem _ hx _ h4e, rfl,
        fun t _ ↦ by rw [he, pairMeetZF, ZFSet.mem_sep, hiff t]⟩

/-! ### 2. `def_badForMeetZF` and `borel_choice_zero_of_pairClosed` -/

/-- `badForMeet` for `liftOuter A ∩ (liftOuter S ∩ M)` is definable uniformly
in `(N, M, T)` for `N ∈ ZFSet.omega` whenever `alg.PosDef`. -/
theorem def_badForMeet_of_posDef (hx : X ∈ V) {ext : ℕ}
    (alg : BorelChoiceAlg V X ext) (hpd : alg.PosDef) (r : ℕ)
    {AS : ZFSet.{u}} (hASm : AS ∈ V) :
    Definable3 V fun T N M ↦
      N ∈ ZFSet.omega.{u} ∧ ∃ k : ℕ, N = zfNat k ∧
        T = badForMeet alg r k (liftOuter V X r k ext AS ∩ M) := by
  have _ : zfNat.{u} r ∈ V := zfNat_mem_V8 r
  have _ : ZFSet.omega.{u} ∈ V := omega_mem
  have _ : tuples V X (zfNat r) ∈ V := tuples_mem _ hx _ (zfNat_mem_V8 r)
  have _ := hASm
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have hlo := def_liftOuterZF hx r ext
  have hT := def_tuples_eq hx
  have hdef : Definable3 V fun T N M ↦
      N ∈ ZFSet.omega.{u} ∧
      ∃ rN ∈ V, rN = ordAdd (zfNat r) N ∧
      ∃ UN ∈ V, UN = tuples V X N ∧
      ∃ LO ∈ V, LO = liftOuterZF V X (zfNat r) N (zfNat ext) AS ∧
      ∃ Q ∈ V, (∀ t ∈ V, t ∈ Q ↔ t ∈ LO ∧ t ∈ M) ∧
      ∀ a ∈ V, a ∈ T ↔ a ∈ tuples V X (zfNat r) ∧
        ∃ u ∈ UN, ∃ au ∈ V,
          (∃ TrN ∈ V, TrN = tuples V X rN ∧ au ∈ TrN) ∧
          (∀ i ∈ zfNat r, apply au i = apply a i) ∧
          (∀ j ∈ N, ∃ w ∈ V, w = ordAdd (zfNat r) j ∧ apply au w = apply u j) ∧
          ¬ (∃ m : ℕ, rN = zfNat m ∧ au ∈ tuples V X (zfNat m) ∧ alg.pos m Q au) := by
    have hpd' : DefinablePred V fun ρ ↦
        ∃ m : ℕ, ρ 6 = zfNat m ∧ ρ 0 ∈ tuples V X (zfNat m) ∧ alg.pos m (ρ 3) (ρ 0) :=
      (hpd.reindex fun | 0 => 6 | 1 => 3 | _ => 0).of_iff fun _ _ ↦ Iff.rfl
    zfdef [hadd, hadd_m, hlo, hT, hpd', def_app (V := V), app_mem (V := V)]
  exact hdef.of_iff fun ρ hρ ↦ by
    have hconc_iff : ∀ (N a u au : ZFSet.{u}), N ∈ V → a ∈ V → u ∈ V → au ∈ V →
        (((∃ TrN ∈ V, TrN = tuples V X (ordAdd (zfNat r) N) ∧ au ∈ TrN) ∧
          (∀ i ∈ zfNat r, apply au i = apply a i) ∧
          (∀ j ∈ N, ∃ w ∈ V, w = ordAdd (zfNat r) j ∧ apply au w = apply u j)) ↔
        IsConcatZF V X (zfNat r) N a u au) := fun N a u au hN _ _ _ ↦ by
      refine and_congr ?_ (and_congr Iff.rfl (forall_congr' fun j ↦ imp_congr_right fun hj ↦ ?_))
      · exact ⟨fun ⟨_, _, rfl, ht⟩ ↦ ht,
          fun ht ↦ ⟨_, tuples_mem _ hx _ (hadd_m _ (zfNat_mem_V8 r) _ hN), rfl, ht⟩⟩
      · exact ⟨fun ⟨_, _, rfl, he⟩ ↦ he,
          fun he ↦ ⟨_, hadd_m _ (zfNat_mem_V8 r) _ (TransitiveModel.trans hN hj), rfl, he⟩⟩
    constructor
    · rintro ⟨hNω, _, _, rfl, _, _, rfl, _, _, rfl, Q, hQm, hQiff, hall⟩
      obtain ⟨k, hk⟩ := mem_omega_iff.mp hNω
      refine ⟨hNω, k, hk, ?_⟩
      have hQeq : Q = liftOuter V X r k ext AS ∩ ρ 2 := ZFSet.ext fun t ↦ by
        rw [hk] at hQiff
        by_cases htm : t ∈ V
        · rw [hQiff t htm, liftOuterZF_eq_zfNat hx r k ext AS, ZFSet.mem_inter]
        · have hLm := liftOuterZF_mem hx (zfNat_mem_V8 r) (zfNat_mem_V8 k) (zfNat_mem_V8 ext) hASm
          rw [liftOuterZF_eq_zfNat hx r k ext AS] at hLm
          exact ⟨fun h1 ↦ (htm (TransitiveModel.trans hQm h1)).elim,
            fun h1 ↦ (htm (TransitiveModel.trans hLm (ZFSet.mem_inter.mp h1).1)).elim⟩
      refine ZFSet.ext fun a ↦ ?_
      by_cases ham : a ∈ V
      · rw [hall a ham, mem_badForMeet hx alg]
        refine and_congr_right fun hat ↦ ?_
        rw [hk]
        refine exists_congr fun u ↦ and_congr_right fun hut ↦ ?_
        have hum := TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V8 k)) hut
        have hctm := TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V8 (r + k)))
          (concatTuple_mem_tuples hx hat hut)
        have hau_iff : ∀ au ∈ V,
            ((∃ TrN ∈ V, TrN = tuples V X (ordAdd (zfNat r) (zfNat k)) ∧ au ∈ TrN) ∧
             (∀ i ∈ zfNat r, apply au i = apply a i) ∧
             (∀ j ∈ zfNat k, ∃ w ∈ V, w = ordAdd (zfNat r) j ∧ apply au w = apply u j)) ↔
            au = concatTuple r k a u := fun au haum ↦
          (hconc_iff _ a u au (zfNat_mem_V8 k) ham hum haum).trans (isConcatZF_iff hx hat hut)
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
          fun h1 ↦ (ham (TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V8 r))
            ((mem_badForMeet hx alg).mp h1).1)).elim⟩
    · rintro ⟨hNω, k, hk, hTeq⟩
      have hLm := liftOuterZF_mem hx (zfNat_mem_V8 r) (hρ 1) (zfNat_mem_V8 ext) hASm
      have hQm : liftOuterZF V X (zfNat r) (ρ 1) (zfNat ext) AS ∩ ρ 2 ∈ V :=
        inter_mem hLm (hρ 2)
      refine ⟨hNω, _, hadd_m _ (zfNat_mem_V8 r) _ (hρ 1), rfl,
        _, tuples_mem _ hx _ (hρ 1), rfl, _, hLm, rfl, _, hQm,
        fun _ _ ↦ ZFSet.mem_inter, fun a ham ↦ ?_⟩
      rw [hTeq, mem_badForMeet hx alg, hk]
      refine and_congr_right fun hat ↦ exists_congr fun u ↦ and_congr_right fun hut ↦ ?_
      rw [liftOuterZF_eq_zfNat hx r k ext AS]
      have hum := TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V8 k)) hut
      have hctm := TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V8 (r + k)))
        (concatTuple_mem_tuples hx hat hut)
      constructor
      · intro hn
        have hc := (hconc_iff _ a u _ (zfNat_mem_V8 k) ham hum hctm).mpr
          ((isConcatZF_iff hx hat hut).mpr rfl)
        refine ⟨concatTuple r k a u, hctm, hc.1, hc.2.1, hc.2.2, ?_⟩
        rintro ⟨m, hm, -, hp⟩
        rw [ordAdd_zfNat] at hm
        have hme : m = r + k := zfNat_injective hm.symm
        subst hme; exact hn hp
      · rintro ⟨au, haum, hc1, hc2, hc3, hn⟩
        have hc := (hconc_iff _ a u au (zfNat_mem_V8 k) ham hum haum).mp ⟨hc1, hc2, hc3⟩
        have he := (isConcatZF_iff hx hat hut).mp hc; subst he
        exact fun hp ↦ hn ⟨r + k, ordAdd_zfNat r k, concatTuple_mem_tuples hx hat hut, hp⟩

/-- `borel_choice_zero_of_pairClosed`: runs `borel_choice_zero_seq` directly
for any internal countable `pairMeet`-closed request family `𝒞` with
`alg.PosDef`. -/
theorem borel_choice_zero_of_pairClosed (hx : X ∈ V) (hsec : Sections V X)
    {ext : ℕ} (alg : BorelChoiceAlg V X ext) (hpd : alg.PosDef) (r : ℕ)
    {𝒞 : ZFSet.{u}} (h𝒞m : 𝒞 ∈ V) (h𝒞cnt : IsCountableIn V 𝒞)
    (h𝒞_shape : ∀ p ∈ 𝒞, ∃ N : ℕ, ∃ M, p = ZFSet.pair (zfNat N) M)
    (h𝒞fip : ∀ p ∈ 𝒞, ∀ N M, p = ZFSet.pair (zfNat N) M →
      M ∈ borel V X (zfNat (r + N + ext)) ∧
      ∀ a ∈ tuples V X (zfNat r), ∀ u ∈ tuples V X (zfNat N),
        alg.pos (r + N) M (concatTuple r N a u))
    (h𝒞_pair_mem : ∀ p₁ ∈ 𝒞, ∀ p₂ ∈ 𝒞,
      ∀ N₁ M₁ N₂ M₂, p₁ = ZFSet.pair (zfNat N₁) M₁ → p₂ = ZFSet.pair (zfNat N₂) M₂ →
        ZFSet.pair (zfNat (N₁ + N₂)) (pairMeet V X r N₁ N₂ ext M₁ M₂) ∈ 𝒞)
    (A : ℕ → ZFSet.{u}) (hA : ∀ k, A k ∈ borel V X (zfNat (r + ext))) :
    ∃ Φ : ℕ → ZFSet.{u}, (∀ k, Φ k ∈ borel V X (zfNat r)) ∧
      ∃ S : ℕ → ZFSet.{u},
        S 0 = tuples V X (zfNat (r + ext)) ∧
        (∀ k, S (k + 1) = signedFiber V X r ext (A k) (Φ k) ∩ S k) ∧
        ∀ k, S k ∈ borel V X (zfNat (r + ext)) ∧
          ∀ p ∈ 𝒞, ∀ N M, p = ZFSet.pair (zfNat N) M →
            ∀ a ∈ tuples V X (zfNat r), ∀ u ∈ tuples V X (zfNat N),
              alg.pos (r + N) (liftOuter V X r N ext (S k) ∩ M) (concatTuple r N a u) := by
  refine borel_choice_zero_seq hx alg r A hA h𝒞fip ?_ ?_
  · intro p₁ hp₁ p₂ hp₂ N₁ M₁ N₂ M₂ hp₁Eq hp₂Eq a ha u₁ hu₁ u₂ hu₂
    exact ⟨ZFSet.pair (zfNat (N₁ + N₂)) (pairMeet V X r N₁ N₂ ext M₁ M₂),
      h𝒞_pair_mem p₁ hp₁ p₂ hp₂ N₁ M₁ N₂ M₂ hp₁Eq hp₂Eq,
      N₁ + N₂, pairMeet V X r N₁ N₂ ext M₁ M₂, rfl,
      concatTuple N₁ N₂ u₁ u₂, concatTuple_mem_tuples hx hu₁ hu₂,
      fun _ _ hpos ↦ pairMeet_proj_pos hx alg ha hu₁ hu₂ hpos⟩
  · intro k Sk hSk
    have hBm_re := borel_mem _ hx _ (zfNat_mem_V8 (r + ext))
    have hBr := borel_mem _ hx _ (zfNat_mem_V8 r)
    have hASm : A k ∩ Sk ∈ V :=
      inter_mem (TransitiveModel.trans hBm_re (hA k)) (TransitiveModel.trans hBm_re hSk)
    have hbad := def_badForMeet_of_posDef hx alg hpd r hASm
    have hRdef : Definable2 V fun p T ↦
        ∃ N ∈ ZFSet.omega.{u}, ∃ M ∈ V, p = ZFSet.pair N M ∧
          (N ∈ ZFSet.omega.{u} ∧ ∃ k' : ℕ, N = zfNat k' ∧
            T = badForMeet alg r k' (liftOuter V X r k' ext (A k ∩ Sk) ∩ M)) := by
      zfdef [hbad]
    let 𝒟 := ZFSet.sep (fun T ↦ ∃ p ∈ 𝒞, ∃ N ∈ ZFSet.omega.{u}, ∃ M ∈ V,
      p = ZFSet.pair N M ∧ (N ∈ ZFSet.omega.{u} ∧ ∃ k' : ℕ, N = zfNat k' ∧
        T = badForMeet alg r k' (liftOuter V X r k' ext (A k ∩ Sk) ∩ M)))
      (borel V X (zfNat r))
    have h𝒟m : 𝒟 ∈ V := sep_mem_of_definable (by have _ := h𝒞m; zfdef [hbad]) hBr
    have h𝒟cnt : IsCountableIn V 𝒟 := by
      let g := ZFSet.pairSep (fun p T ↦
        ∃ N ∈ ZFSet.omega.{u}, ∃ M ∈ V, p = ZFSet.pair N M ∧
          (N ∈ ZFSet.omega.{u} ∧ ∃ k' : ℕ, N = zfNat k' ∧
            T = badForMeet alg r k' (liftOuter V X r k' ext (A k ∩ Sk) ∩ M))) 𝒞 𝒟
      have hgm : g ∈ V := pairSep_mem hRdef h𝒞m h𝒟m
      have hgf : ZFSet.IsFunc 𝒞 𝒟 g := ⟨Filling.pairSep_subset, fun p hp ↦ by
        obtain ⟨N', M', hpEq⟩ := h𝒞_shape p hp
        have hM'b := (h𝒞fip p hp N' M' hpEq).1
        have hlo_b := liftOuter_borel hx r N' ext
          (borel_inter hx (zfNat_mem_V8 (r + ext)) (hA k) hSk)
        have hTb := badForMeet_borel hx hsec alg r N' (borel_inter hx (zfNat_mem_V8 (r + N' + ext))
          hlo_b hM'b)
        have hTmem : badForMeet alg r N' (liftOuter V X r N' ext (A k ∩ Sk) ∩ M') ∈ 𝒟 :=
          ZFSet.mem_sep.mpr ⟨hTb, p, hp, zfNat N', zfNat_mem_omega N', M',
            TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_V8 (r + N' + ext))) hM'b,
            hpEq, zfNat_mem_omega N', N', rfl, rfl⟩
        exact ⟨_, Filling.pair_mem_pairSep.mpr ⟨hp, hTmem, zfNat N', zfNat_mem_omega N', M',
          TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_V8 (r + N' + ext))) hM'b,
          hpEq, zfNat_mem_omega N', N', rfl, rfl⟩, fun T hT ↦ by
            obtain ⟨N₁, -, M₁, -, hp₁, -, k₁, hk₁, rfl⟩ := (Filling.pair_mem_pairSep.mp hT).2.2
            obtain ⟨hNe, hMe⟩ := ZFSet.pair_inj.mp (hpEq.symm.trans hp₁)
            subst hMe
            have hke : N' = k₁ := zfNat_injective (hNe.trans hk₁)
            subst hke; rfl⟩⟩
      have hran : ran g = 𝒟 := ZFSet.ext fun T ↦ by
        rw [mem_ran]
        constructor
        · rintro ⟨p, hpT⟩; exact (ZFSet.pair_mem_prod.mp (hgf.1 hpT)).2
        · intro hT
          obtain ⟨-, p, hp, N, hN, M, hM, hpEq, hN', k', hk', rfl⟩ := ZFSet.mem_sep.mp hT
          exact ⟨p, Filling.pair_mem_pairSep.mpr ⟨hp, hT, N, hN, M, hM, hpEq, hN', k', hk', rfl⟩⟩
      rw [← hran]; exact countable_range h𝒞m h𝒞cnt hgm hgf
    have hlo_inter : ∀ N, liftOuter V X r N ext (A k ∩ Sk) =
        liftOuter V X r N ext (A k) ∩ liftOuter V X r N ext Sk := fun N ↦ by
      ext t; simp only [liftOuter, liftReq, ZFSet.mem_sep, ZFSet.mem_inter]; tauto
    refine ⟨𝒟, h𝒟m, h𝒟cnt, ZFSet.sep_subset, ?_, ?_⟩
    · intro p hp N M hpEq
      have hM'b := (h𝒞fip p hp N M hpEq).1
      have hlo_b := liftOuter_borel hx r N ext
        (borel_inter hx (zfNat_mem_V8 (r + ext)) (hA k) hSk)
      have hTb := badForMeet_borel hx hsec alg r N
        (borel_inter hx (zfNat_mem_V8 (r + N + ext)) hlo_b hM'b)
      have hEq : liftOuter V X r N ext (A k) ∩ (liftOuter V X r N ext Sk ∩ M) =
          liftOuter V X r N ext (A k ∩ Sk) ∩ M := by
        rw [hlo_inter]; ext t; simp only [ZFSet.mem_inter]; tauto
      rw [hEq]
      exact ZFSet.mem_sep.mpr ⟨hTb, p, hp, zfNat N, zfNat_mem_omega N, M,
        TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_V8 (r + N + ext))) hM'b,
        hpEq, zfNat_mem_omega N, N, rfl, rfl⟩
    · intro T hT
      obtain ⟨-, p, hp, N, -, M, -, hpEq, -, k', hk', rfl⟩ := ZFSet.mem_sep.mp hT
      rw [hk'] at hpEq
      have hEq : liftOuter V X r k' ext (A k) ∩ (liftOuter V X r k' ext Sk ∩ M) =
          liftOuter V X r k' ext (A k ∩ Sk) ∩ M := by
        rw [hlo_inter]; ext t; simp only [ZFSet.mem_inter]; tauto
      exact ⟨p, hp, k', M, hpEq, by rw [hEq]⟩

end TopologyByExample.Forcing.CaptureWideModels
