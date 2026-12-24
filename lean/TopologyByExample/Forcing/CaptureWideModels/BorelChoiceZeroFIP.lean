/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceClosure

/-!
# Uniform `ZFSet` tuple operations and `BorelChoiceAlg.PosDef`

Uses `Layer006.ordAdd` (`ordAdd_zfNat`, `ordAdd_mem`, `definable3_ordAdd`) to
express `concatTuple`, `liftOuter`, `pairMeet`, and `BorelChoiceAlg.pos`
uniformly in `N ∈ ZFSet.omega`, eliminating manual induction on `ℕ` for
definability:

1. `IsConcatZF`, `liftOuterZF`, `pairMeetZF`: ordinal-indexed versions
   agreeing with `concatTuple`, `liftOuter`, and `pairMeet` on `zfNat`, with
   definability lemmas `def_isConcatZF` and `def_pairMeetZF`.
2. `BorelChoiceAlg.PosDef`: uniform definability of `alg.pos` in `(N, M, x)`
   for `N ∈ ZFSet.omega`, with instances `powersetAlg_posDef` and
   `borelConeAlg_posDef`.
3. `def_badForMeet_of_posDef`: uniform definability of `badForMeet` in `(N, M)`
   for `N ∈ ZFSet.omega`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_V7 (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-- Helper: membership in `tuples V X k` for arbitrary `k ∈ V`. -/
private theorem mem_tuples_of_mem_bc (hx : X ∈ V) {k t : ZFSet.{u}} (hk : k ∈ V) :
    t ∈ tuples V X k ↔ t ∈ V ∧ ZFSet.IsFunc k X t := by
  unfold tuples
  exact mem_funsIn hk hx

/-- Helper: uniform definability of `y = tuples V X k`. -/
theorem def_tuples_eq (hx : X ∈ V) :
    Definable2 V fun y k ↦ y = tuples V X k := by
  have _ := hx
  have h : Definable2 V fun y k ↦ ∀ t ∈ V, t ∈ y ↔ ZFSet.IsFunc k X t := by zfdef
  exact h.of_iff fun ρ hρ ↦ by
    have hTm := tuples_mem _ hx _ (hρ 1)
    constructor
    · intro hall; refine ZFSet.ext fun t ↦ ?_
      by_cases htm : t ∈ V
      · rw [hall t htm, mem_tuples_of_mem_bc hx (hρ 1)]; exact ⟨fun hf ↦ ⟨htm, hf⟩, And.right⟩
      · exact ⟨fun h1 ↦ (htm (TransitiveModel.trans (hρ 0) h1)).elim,
          fun h1 ↦ (htm (TransitiveModel.trans hTm h1)).elim⟩
    · intro he t htm; rw [he, mem_tuples_of_mem_bc hx (hρ 1)]
      exact ⟨And.right, fun hf ↦ ⟨htm, hf⟩⟩

/-! ### 1. Ordinal-indexed tuple concatenation, `liftOuter`, and `pairMeet` -/

/-- Exact relation `t = concatTuple n m x z` expressed uniformly for `n, m ∈ ω`. -/
def IsConcatZF (V : Set ZFSet.{u}) [TransitiveModel V] (X n m x z t : ZFSet.{u}) : Prop :=
  t ∈ tuples V X (ordAdd n m) ∧
  (∀ i ∈ n, apply t i = apply x i) ∧
  (∀ j ∈ m, apply t (ordAdd n j) = apply z j)

/-- On `zfNat n, zfNat m`, `IsConcatZF` holds iff `t = concatTuple n m x z`. -/
theorem isConcatZF_iff (hx : X ∈ V) {n m : ℕ} {x z t : ZFSet.{u}}
    (hxt : x ∈ tuples V X (zfNat n)) (hzt : z ∈ tuples V X (zfNat m)) :
    IsConcatZF V X (zfNat n) (zfNat m) x z t ↔ t = concatTuple n m x z := by
  constructor
  · rintro ⟨htT, h1, h2⟩
    rw [ordAdd_zfNat] at htT
    have htf := (mem_tuples hx (zfNat_mem_omega (n + m))).mp htT
    have hcf := (mem_tuples hx (zfNat_mem_omega (n + m))).mp (concatTuple_mem_tuples hx hxt hzt)
    refine func_ext htf hcf fun i hi ↦ ?_
    obtain ⟨s, rfl⟩ := index_cases hi
    change apply t (zfNat s.val) = apply (zfFinSeq (n + m) fun u ↦
      if u.val < n then apply x (zfNat u.val) else apply z (zfNat (u.val - n))) (zfNat s.val)
    rw [tuple_apply (i := s)]
    by_cases hlt : s.val < n
    · rw [ite_eq_left hlt]; exact h1 (zfNat s.val) (zfNat_mem_iff.mpr hlt)
    · rw [ite_eq_right hlt]
      have hres := h2 (zfNat (s.val - n)) (zfNat_mem_iff.mpr (by omega))
      rw [ordAdd_zfNat, show n + (s.val - n) = s.val by omega] at hres
      exact hres
  · rintro rfl
    refine ⟨by rw [ordAdd_zfNat]; exact concatTuple_mem_tuples hx hxt hzt, ?_, ?_⟩
    · intro i hi; obtain ⟨s, rfl⟩ := index_cases hi
      change apply (zfFinSeq (n + m) fun u ↦
        if u.val < n then apply x (zfNat u.val) else apply z (zfNat (u.val - n)))
        (zfNat s.val) = _
      rw [tuple_apply (i := (⟨s.val, by omega⟩ : Fin (n + m))),
        ite_eq_left (show s.val < n from s.isLt)]
    · intro j hj; obtain ⟨s, rfl⟩ := index_cases hj
      rw [ordAdd_zfNat]
      change apply (zfFinSeq (n + m) fun u ↦
        if u.val < n then apply x (zfNat u.val) else apply z (zfNat (u.val - n)))
        (zfNat (n + s.val)) = _
      rw [tuple_apply (i := (⟨n + s.val, by omega⟩ : Fin (n + m))),
        ite_eq_right (show ¬ n + s.val < n by omega)]
      congr 1; exact congrArg zfNat (by change n + s.val - n = s.val; omega)

/-- Uniform definability of `IsConcatZF` in all 5 variables `(n, m, x, z, t)`. -/
theorem def_isConcatZF (hx : X ∈ V) :
    DefinablePred V fun ρ ↦ IsConcatZF V X (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have hT := def_tuples_eq hx
  have hpred : DefinablePred V fun ρ ↦
      (∃ s ∈ V, s = ordAdd (ρ 0) (ρ 1) ∧ ∃ T ∈ V, T = tuples V X s ∧ ρ 4 ∈ T) ∧
      (∀ i ∈ ρ 0, apply (ρ 4) i = apply (ρ 2) i) ∧
      (∀ j ∈ ρ 1, ∃ w ∈ V, w = ordAdd (ρ 0) j ∧ apply (ρ 4) w = apply (ρ 3) j) := by
    zfdef [hadd, hadd_m, hT, def_app (V := V), app_mem (V := V)]
  exact hpred.of_iff fun ρ hρ ↦ by
    refine and_congr ?_ (and_congr Iff.rfl (forall_congr' fun j ↦ imp_congr_right fun hj ↦ ?_))
    · exact ⟨fun ⟨_, _, rfl, _, _, rfl, ht⟩ ↦ ht,
        fun ht ↦ ⟨_, hadd_m _ (hρ 0) _ (hρ 1), rfl, _, tuples_mem _ hx _ (hadd_m _ (hρ 0) _ (hρ 1)),
          rfl, ht⟩⟩
    · exact ⟨fun ⟨_, _, rfl, he⟩ ↦ he,
        fun he ↦ ⟨_, hadd_m _ (hρ 0) _ (TransitiveModel.trans (hρ 1) hj), rfl, he⟩⟩

/-- Uniform `liftOuter` for arbitrary `N ∈ ZFSet.omega`. -/
def liftOuterZF (V : Set ZFSet.{u}) [TransitiveModel V] (X r N ext S : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ u ∈ tuples V X (ordAdd r ext),
    (∀ i ∈ r, apply u i = apply t i) ∧
    (∀ j ∈ ext, apply u (ordAdd r j) = apply t (ordAdd (ordAdd r N) j)) ∧
    u ∈ S) (tuples V X (ordAdd (ordAdd r N) ext))

/-- On `zfNat`, `liftOuterZF` equals `liftOuter`. -/
theorem liftOuterZF_eq_zfNat (hx : X ∈ V) (r N ext : ℕ) (S : ZFSet.{u}) :
    liftOuterZF V X (zfNat r) (zfNat N) (zfNat ext) S = liftOuter V X r N ext S := by
  ext t
  simp only [liftOuterZF, liftOuter, liftReq, ZFSet.mem_sep, ordAdd_zfNat]
  refine and_congr_right fun ht ↦ ?_
  have hr_eq : reindexTuple (r + N + ext) (r + 0 + ext) (slotMap r 0 0 N ext (Nat.zero_le N)) t ∈
      tuples V X (zfNat (r + ext)) := by
    simpa using reindexTuple_mem_tuples hx (slotMap r 0 0 N ext (Nat.zero_le N)) ht
  constructor
  · rintro ⟨u, huT, h1, h2, huS⟩
    have huf := (mem_tuples hx (zfNat_mem_omega (r + ext))).mp huT
    have hrf := (mem_tuples hx (zfNat_mem_omega (r + 0 + ext))).mp
      (reindexTuple_mem_tuples hx (slotMap r 0 0 N ext (Nat.zero_le N)) ht)
    have hueq : reindexTuple (r + N + ext) (r + 0 + ext) (slotMap r 0 0 N ext (Nat.zero_le N)) t =
        u := func_ext hrf huf fun i hi ↦ by
      obtain ⟨s, rfl⟩ := index_cases hi
      rw [apply_reindexTuple (slotMap r 0 0 N ext (Nat.zero_le N)) t s]
      dsimp only [slotMap]
      by_cases hlt : s.val < r
      · rw [dite_eq_left hlt]; exact (h1 (zfNat s.val) (zfNat_mem_iff.mpr hlt)).symm
      · rw [dite_eq_right hlt, dite_eq_right (by omega : ¬ s.val < r + 0)]
        have hres := h2 (zfNat (s.val - r)) (zfNat_mem_iff.mpr (by omega))
        rw [ordAdd_zfNat, ordAdd_zfNat] at hres
        rw [show r + (s.val - r) = s.val by omega] at hres
        have hidx : (⟨r + N + (s.val - (r + 0)), by omega⟩ : Fin (r + N + ext)).val =
            r + N + (s.val - r) := by
          change r + N + (s.val - (r + 0)) = r + N + (s.val - r); omega
        rw [hidx]; exact hres.symm
    rw [hueq]; exact huS
  · intro hS
    refine ⟨reindexTuple (r + N + ext) (r + 0 + ext) (slotMap r 0 0 N ext (Nat.zero_le N)) t,
      hr_eq, ?_, ?_, hS⟩
    · intro i hi; obtain ⟨s, rfl⟩ := index_cases hi
      rw [apply_reindexTuple (slotMap r 0 0 N ext (Nat.zero_le N)) t
        (⟨s.val, by omega⟩ : Fin (r + 0 + ext))]
      dsimp only [slotMap]; rw [dite_eq_left s.isLt]
    · intro j hj; obtain ⟨s, rfl⟩ := index_cases hj
      rw [ordAdd_zfNat, ordAdd_zfNat,
        apply_reindexTuple (slotMap r 0 0 N ext (Nat.zero_le N)) t
          (⟨r + s.val, by omega⟩ : Fin (r + 0 + ext))]
      dsimp only [slotMap]
      rw [dite_eq_right (by omega : ¬ r + s.val < r),
        dite_eq_right (by omega : ¬ r + s.val < r + 0)]
      congr 1; exact congrArg zfNat (by
        change r + N + (r + s.val - (r + 0)) = r + N + s.val; omega)

/-- Uniform `liftOuterZF` membership in `V`. -/
theorem liftOuterZF_mem (hx : X ∈ V) {r N ext S : ZFSet.{u}}
    (hr : r ∈ V) (hN : N ∈ V) (he : ext ∈ V) (hS : S ∈ V) :
    liftOuterZF V X r N ext S ∈ V := by
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have hT0 := tuples_mem _ hx _ (hadd_m _ (hadd_m _ hr _ hN) _ he)
  have _ := tuples_mem _ hx _ (hadd_m _ hr _ he)
  have _ := hadd_m _ hr _ hN
  have _ := hS; have _ := hr; have _ := he
  have hd : Definable1 V fun t ↦ ∃ u ∈ tuples V X (ordAdd r ext),
      (∀ i ∈ r, apply u i = apply t i) ∧
      (∀ j ∈ ext, ∃ w₁ ∈ V, w₁ = ordAdd r j ∧
        ∃ w₂ ∈ V, w₂ = ordAdd (ordAdd r N) j ∧ apply u w₁ = apply t w₂) ∧ u ∈ S := by
    zfdef [hadd, hadd_m, def_app (V := V), app_mem (V := V)]
  have hEq : liftOuterZF V X r N ext S =
      ZFSet.sep (fun t ↦ ∃ u ∈ tuples V X (ordAdd r ext),
        (∀ i ∈ r, apply u i = apply t i) ∧
        (∀ j ∈ ext, ∃ w₁ ∈ V, w₁ = ordAdd r j ∧
          ∃ w₂ ∈ V, w₂ = ordAdd (ordAdd r N) j ∧ apply u w₁ = apply t w₂) ∧ u ∈ S)
        (tuples V X (ordAdd (ordAdd r N) ext)) :=
    ZFSet.ext fun t ↦ by
      simp only [liftOuterZF, ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ exists_congr fun u ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ and_congr_left fun _ ↦ forall_congr' fun j ↦
          imp_congr_right fun hj ↦
            ⟨fun h ↦ ⟨_, hadd_m _ hr _ (TransitiveModel.trans he hj), rfl,
              _, hadd_m _ (hadd_m _ hr _ hN) _ (TransitiveModel.trans he hj), rfl, h⟩,
             fun ⟨_, _, h1, _, _, h2, h⟩ ↦ by rwa [← h1, ← h2]⟩
  rw [hEq]; exact sep_mem_of_definable hd hT0

/-- Uniform definability of `y = liftOuterZF V X r N ext S` in `(N, S, y)`. -/
theorem def_liftOuterZF (hx : X ∈ V) (r ext : ℕ) :
    Definable3 V fun y N S ↦ y = liftOuterZF V X (zfNat r) N (zfNat ext) S := by
  have _ : zfNat.{u} r ∈ V := zfNat_mem_V7 r
  have _ : zfNat.{u} ext ∈ V := zfNat_mem_V7 ext
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have hT := def_tuples_eq hx
  have h : Definable3 V fun y N S ↦
      ∃ rN ∈ V, rN = ordAdd (zfNat r) N ∧
      ∃ rNe ∈ V, rNe = ordAdd rN (zfNat ext) ∧
      ∃ T0 ∈ V, T0 = tuples V X rNe ∧
      ∃ re ∈ V, re = ordAdd (zfNat r) (zfNat ext) ∧
      ∃ T1 ∈ V, T1 = tuples V X re ∧
      ∀ t ∈ V, t ∈ y ↔ t ∈ T0 ∧ ∃ u ∈ T1,
        (∀ i ∈ zfNat r, apply u i = apply t i) ∧
        (∀ j ∈ zfNat ext, ∃ w₁ ∈ V, w₁ = ordAdd (zfNat r) j ∧
          ∃ w₂ ∈ V, w₂ = ordAdd rN j ∧ apply u w₁ = apply t w₂) ∧ u ∈ S := by
    zfdef [hadd, hadd_m, hT, def_app (V := V), app_mem (V := V)]
  exact h.of_iff fun ρ hρ ↦ by
    have hsm := liftOuterZF_mem hx (zfNat_mem_V7 r) (hρ 1) (zfNat_mem_V7 ext) (hρ 2)
    have h1 := hadd_m _ (zfNat_mem_V7 r) _ (hρ 1)
    have h1e := hadd_m _ h1 _ (zfNat_mem_V7 ext)
    have hre := hadd_m _ (zfNat_mem_V7 r) _ (zfNat_mem_V7 ext)
    have ht0 := tuples_mem _ hx _ h1e
    have ht1 := tuples_mem _ hx _ hre
    have hiff : ∀ t, (∃ u ∈ tuples V X (ordAdd (zfNat r) (zfNat ext)),
          (∀ i ∈ zfNat r, apply u i = apply t i) ∧
          (∀ j ∈ zfNat ext, ∃ w₁ ∈ V, w₁ = ordAdd (zfNat r) j ∧
            ∃ w₂ ∈ V, w₂ = ordAdd (ordAdd (zfNat r) (ρ 1)) j ∧ apply u w₁ = apply t w₂) ∧
          u ∈ ρ 2) ↔
        (∃ u ∈ tuples V X (ordAdd (zfNat r) (zfNat ext)),
          (∀ i ∈ zfNat r, apply u i = apply t i) ∧
          (∀ j ∈ zfNat ext, apply u (ordAdd (zfNat r) j) =
            apply t (ordAdd (ordAdd (zfNat r) (ρ 1)) j)) ∧ u ∈ ρ 2) := fun t ↦
      exists_congr fun u ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        and_congr_left fun _ ↦ forall_congr' fun j ↦ imp_congr_right fun hj ↦
          ⟨fun ⟨_, _, e1, _, _, e2, he⟩ ↦ by rwa [← e1, ← e2],
           fun he ↦ ⟨_, hadd_m _ (zfNat_mem_V7 r) _ (TransitiveModel.trans (zfNat_mem_V7 ext) hj),
             rfl, _, hadd_m _ h1 _ (TransitiveModel.trans (zfNat_mem_V7 ext) hj), rfl, he⟩⟩
    constructor
    · rintro ⟨_, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, hall⟩
      refine ZFSet.ext fun t ↦ ?_
      by_cases htm : t ∈ V
      · rw [hall t htm, hiff t, liftOuterZF, ZFSet.mem_sep]
      · exact ⟨fun h' ↦ (htm (TransitiveModel.trans (hρ 0) h')).elim,
          fun h' ↦ (htm (TransitiveModel.trans hsm h')).elim⟩
    · intro he
      exact ⟨_, h1, rfl, _, h1e, rfl, _, ht0, rfl, _, hre, rfl, _, ht1, rfl, fun t _ ↦ by
        rw [he, liftOuterZF, ZFSet.mem_sep, hiff t]⟩

/-- Uniform `pairMeet` for arbitrary `N₁, N₂ ∈ ZFSet.omega`. -/
def pairMeetZF (V : Set ZFSet.{u}) [TransitiveModel V]
    (X r N₁ N₂ ext M₁ M₂ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦
    (∃ u₁ ∈ tuples V X (ordAdd (ordAdd r N₁) ext),
      (∀ i ∈ ordAdd r N₁, apply u₁ i = apply t i) ∧
      (∀ j ∈ ext, apply u₁ (ordAdd (ordAdd r N₁) j) =
        apply t (ordAdd (ordAdd r (ordAdd N₁ N₂)) j)) ∧ u₁ ∈ M₁) ∧
    (∃ u₂ ∈ tuples V X (ordAdd (ordAdd r N₂) ext),
      (∀ i ∈ r, apply u₂ i = apply t i) ∧
      (∀ j ∈ N₂, apply u₂ (ordAdd r j) = apply t (ordAdd (ordAdd r N₁) j)) ∧
      (∀ j ∈ ext, apply u₂ (ordAdd (ordAdd r N₂) j) =
        apply t (ordAdd (ordAdd r (ordAdd N₁ N₂)) j)) ∧ u₂ ∈ M₂))
    (tuples V X (ordAdd (ordAdd r (ordAdd N₁ N₂)) ext))

/-- On `zfNat`, `pairMeetZF` equals `pairMeet`. -/
theorem pairMeetZF_eq_zfNat (hx : X ∈ V) (r N₁ N₂ ext : ℕ) (M₁ M₂ : ZFSet.{u}) :
    pairMeetZF V X (zfNat r) (zfNat N₁) (zfNat N₂) (zfNat ext) M₁ M₂ =
      pairMeet V X r N₁ N₂ ext M₁ M₂ := by
  ext t
  simp only [pairMeetZF, pairMeet, liftReq, ZFSet.mem_sep, ZFSet.mem_inter, ordAdd_zfNat]
  constructor
  · rintro ⟨ht, ⟨u₁, hu₁T, h1a, h1b, hu₁M⟩, ⟨u₂, hu₂T, h2a, h2b, h2c, hu₂M⟩⟩
    have hEq1 : reindexTuple (r + (N₁ + N₂) + ext) (r + N₁ + ext)
        (slotMap r N₁ 0 (N₁ + N₂) ext (by omega)) t = u₁ := by
      refine func_ext
        ((mem_tuples hx (zfNat_mem_omega (r + N₁ + ext))).mp (reindexTuple_mem_tuples hx _ ht))
        ((mem_tuples hx (zfNat_mem_omega (r + N₁ + ext))).mp hu₁T) fun i hi ↦ ?_
      obtain ⟨s, rfl⟩ := index_cases hi
      rw [apply_reindexTuple]; dsimp only [slotMap]
      by_cases h1 : s.val < r
      · rw [dite_eq_left h1]; exact (h1a (zfNat s.val) (zfNat_mem_iff.mpr (by omega))).symm
      · by_cases h2 : s.val < r + N₁
        · rw [dite_eq_right h1, dite_eq_left h2]
          have he := h1a (zfNat s.val) (zfNat_mem_iff.mpr h2)
          exact (show apply t (zfNat (r + 0 + (s.val - r))) = apply u₁ (zfNat s.val) by
            rw [show r + 0 + (s.val - r) = s.val by omega]; exact he.symm)
        · rw [dite_eq_right h1, dite_eq_right h2]
          have he := h1b (zfNat (s.val - (r + N₁))) (zfNat_mem_iff.mpr (by omega))
          rw [ordAdd_zfNat, ordAdd_zfNat, show r + N₁ + (s.val - (r + N₁)) = s.val by omega] at he
          exact he.symm
    have hEq2 : reindexTuple (r + (N₁ + N₂) + ext) (r + N₂ + ext)
        (slotMap r N₂ N₁ (N₁ + N₂) ext (by omega)) t = u₂ := by
      refine func_ext
        ((mem_tuples hx (zfNat_mem_omega (r + N₂ + ext))).mp (reindexTuple_mem_tuples hx _ ht))
        ((mem_tuples hx (zfNat_mem_omega (r + N₂ + ext))).mp hu₂T) fun i hi ↦ ?_
      obtain ⟨s, rfl⟩ := index_cases hi
      rw [apply_reindexTuple]; dsimp only [slotMap]
      by_cases h1 : s.val < r
      · rw [dite_eq_left h1]; exact (h2a (zfNat s.val) (zfNat_mem_iff.mpr h1)).symm
      · by_cases h2 : s.val < r + N₂
        · rw [dite_eq_right h1, dite_eq_left h2]
          have he := h2b (zfNat (s.val - r)) (zfNat_mem_iff.mpr (by omega))
          rw [ordAdd_zfNat, ordAdd_zfNat, show r + (s.val - r) = s.val by omega] at he
          exact he.symm
        · rw [dite_eq_right h1, dite_eq_right h2]
          have he := h2c (zfNat (s.val - (r + N₂))) (zfNat_mem_iff.mpr (by omega))
          rw [ordAdd_zfNat, ordAdd_zfNat, show r + N₂ + (s.val - (r + N₂)) = s.val by omega] at he
          exact he.symm
    exact ⟨⟨ht, hEq1.symm ▸ hu₁M⟩, ⟨ht, hEq2.symm ▸ hu₂M⟩⟩
  · rintro ⟨⟨ht, hm1⟩, ⟨-, hm2⟩⟩
    refine ⟨ht, ⟨_, reindexTuple_mem_tuples hx _ ht, ?_, ?_, hm1⟩,
      ⟨_, reindexTuple_mem_tuples hx _ ht, ?_, ?_, ?_, hm2⟩⟩
    · intro i hi; obtain ⟨s, rfl⟩ := index_cases hi
      rw [apply_reindexTuple (slotMap r N₁ 0 (N₁ + N₂) ext (by omega)) t
        (⟨s.val, by omega⟩ : Fin (r + N₁ + ext))]
      dsimp only [slotMap]
      by_cases h1 : s.val < r
      · rw [dite_eq_left h1]
      · rw [dite_eq_right h1, dite_eq_left s.isLt]
        congr 1; exact congrArg zfNat (by change r + 0 + (s.val - r) = s.val; omega)
    · intro j hj; obtain ⟨s, rfl⟩ := index_cases hj
      rw [ordAdd_zfNat, ordAdd_zfNat,
        apply_reindexTuple (slotMap r N₁ 0 (N₁ + N₂) ext (by omega)) t
          (⟨r + N₁ + s.val, by omega⟩ : Fin (r + N₁ + ext))]
      dsimp only [slotMap]
      rw [dite_eq_right (by omega), dite_eq_right (by omega)]
      congr 1; exact congrArg zfNat (by dsimp; omega)
    · intro i hi; obtain ⟨s, rfl⟩ := index_cases hi
      rw [apply_reindexTuple (slotMap r N₂ N₁ (N₁ + N₂) ext (by omega)) t
        (⟨s.val, by omega⟩ : Fin (r + N₂ + ext))]
      dsimp only [slotMap]; rw [dite_eq_left s.isLt]
    · intro j hj; obtain ⟨s, rfl⟩ := index_cases hj
      rw [ordAdd_zfNat, ordAdd_zfNat,
        apply_reindexTuple (slotMap r N₂ N₁ (N₁ + N₂) ext (by omega)) t
          (⟨r + s.val, by omega⟩ : Fin (r + N₂ + ext))]
      dsimp only [slotMap]
      rw [dite_eq_right (by omega), dite_eq_left (by omega)]
      congr 1; exact congrArg zfNat (by dsimp; omega)
    · intro j hj; obtain ⟨s, rfl⟩ := index_cases hj
      rw [ordAdd_zfNat, ordAdd_zfNat,
        apply_reindexTuple (slotMap r N₂ N₁ (N₁ + N₂) ext (by omega)) t
          (⟨r + N₂ + s.val, by omega⟩ : Fin (r + N₂ + ext))]
      dsimp only [slotMap]
      rw [dite_eq_right (by omega), dite_eq_right (by omega)]
      congr 1; exact congrArg zfNat (by dsimp; omega)

/-! ### 2. Definability of `BorelChoiceAlg.pos` -/

/-- Definability witness for a `BorelChoiceAlg`: `alg.pos` is uniformly
definable on valid tuples `(N, M, x)` with `N ∈ ZFSet.omega`. -/
def BorelChoiceAlg.PosDef {ext : ℕ} (alg : BorelChoiceAlg V X ext) : Prop :=
  Definable3 V fun N M x ↦ ∃ k : ℕ, N = zfNat k ∧ x ∈ tuples V X (zfNat k) ∧ alg.pos k M x

/-- `powersetAlg` satisfies `PosDef`. -/
theorem powersetAlg_posDef (hx : X ∈ V) {D : ZFSet.{u}}
    (hDm : D ∈ V) (hDX : D ⊆ X) (hDc : IsCountableIn V D) :
    (powersetAlg hx hDm hDX hDc).PosDef := by
  have _ := hDm; have _ : ZFSet.omega.{u} ∈ V := omega_mem
  have hT := def_tuples_eq hx
  have hdef : Definable3 V fun N M x ↦
      N ∈ ZFSet.omega.{u} ∧ (∃ T ∈ V, T = tuples V X N ∧ x ∈ T) ∧
      ∃ d ∈ D, ∃ y ∈ V, (∀ z ∈ V, z ∈ y ↔ z = ZFSet.pair N d ∨ z ∈ x) ∧ y ∈ M := by
    zfdef [hT]
  exact hdef.of_iff fun ρ hρ ↦ by
    dsimp only
    constructor
    · rintro ⟨hNω, ⟨_, _, rfl, hxt⟩, d, hd, y, hyV, hy, hM⟩
      obtain ⟨k, hk⟩ := mem_omega_iff.mp hNω
      refine ⟨k, hk, hk ▸ hxt, d, hd, ?_⟩
      have hsm := insert_mem (pair_mem (hρ 0) (TransitiveModel.trans hDm hd)) (hρ 2)
      have hye : y = snocTuple k (ρ 2) d := ZFSet.ext fun z ↦ by
        rw [snocTuple, ZFSet.mem_insert_iff, ← hk]
        by_cases hz : z ∈ V
        · exact hy z hz
        · exact ⟨fun h1 ↦ (hz (TransitiveModel.trans hyV h1)).elim,
            fun h1 ↦ (hz (TransitiveModel.trans hsm (ZFSet.mem_insert_iff.mpr h1))).elim⟩
      exact hye ▸ hM
    · rintro ⟨k, hk, hxt, d, hd, hM⟩
      rw [hk]
      exact ⟨zfNat_mem_omega k,
        ⟨tuples V X (zfNat k), tuples_mem _ hx _ (zfNat_mem_V7 k), rfl, hxt⟩,
        d, hd, snocTuple k (ρ 2) d,
        insert_mem (pair_mem (zfNat_mem_V7 k) (TransitiveModel.trans hDm hd)) (hρ 2),
        fun z _ ↦ by rw [snocTuple, ZFSet.mem_insert_iff], hM⟩

/-- `borelConeAlg` satisfies `PosDef`. -/
theorem borelConeAlg_posDef (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V) (hsec : Sections V X)
    {l : ℕ} {B : ZFSet.{u}} (hBm : B ∈ V) (hBsub : B ⊆ tuples V X (zfNat l))
    (hpos_ext : ∀ (m : ℕ) (R : ZFSet.{u}), R ∈ borel V X (zfNat (m + l)) →
      ∃ D₀ ∈ V, D₀ ⊆ X ∧ IsCountableIn V D₀ ∧
        ∀ x ∈ tuples V X (zfNat m),
          Positive V X (zfNat l) (ZFSet.sep (fun z ↦ concatTuple m l x z ∈ R) B) ↔
            ∃ y ∈ B, Distinct (zfNat l) y ∧
              CaptureVertices.Avoids (zfNat l) y D₀ ∧
              (∀ i ∈ zfNat m, ∀ j ∈ zfNat l, apply x i ≠ apply y j) ∧
              concatTuple m l x y ∈ R)
    (hBb : B ∈ borel V X (zfNat l) := by assumption) :
    (borelConeAlg hx hreals hsec hBm hBsub hpos_ext hBb).PosDef := by
  have _ := hx; have _ := hBm
  have _ : ZFSet.omega.{u} ∈ V := omega_mem
  have _ : zfNat.{u} l ∈ V := zfNat_mem_V7 l
  have _ : tuples V X (zfNat l) ∈ V := tuples_mem _ hx _ (zfNat_mem_V7 l)
  have _ : powersetIn V X ∈ V := powersetIn_mem hx
  have hcnt := definable1_isCountableIn (M := V)
  have hT := def_tuples_eq hx
  have hdist : Definable1 V (Distinct (zfNat l)) := by
    unfold Distinct; zfdef [def_app (V := V), app_mem (V := V)]
  have hav : Definable2 V (CaptureVertices.Avoids (zfNat l)) := by
    unfold CaptureVertices.Avoids; zfdef [def_app (V := V), app_mem (V := V)]
  have hdef : Definable3 V fun N M x ↦
      N ∈ ZFSet.omega.{u} ∧ (∃ T ∈ V, T = tuples V X N ∧ x ∈ T) ∧
      ∀ D ∈ powersetIn V X, IsCountableIn V D →
        ∃ z ∈ tuples V X (zfNat l),
          Distinct (zfNat l) z ∧ CaptureVertices.Avoids (zfNat l) z D ∧
          z ∈ B ∧ ∃ t ∈ V,
            (∃ s ∈ V, s = ordAdd N (zfNat l) ∧ ∃ Ts ∈ V, Ts = tuples V X s ∧ t ∈ Ts) ∧
            (∀ i ∈ N, apply t i = apply x i) ∧
            (∀ j ∈ zfNat l, ∃ w ∈ V, w = ordAdd N j ∧ apply t w = apply z j) ∧
            t ∈ M := by
    have hadd := definable3_ordAdd (M := V)
    have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
    zfdef [hcnt, hadd, hadd_m, hT, hdist, hav, def_app (V := V), app_mem (V := V)]
  exact hdef.of_iff fun ρ hρ ↦ by
    have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
    have hconc_iff : ∀ (N z t : ZFSet.{u}), N ∈ V → z ∈ V → t ∈ V →
        (((∃ s ∈ V, s = ordAdd N (zfNat l) ∧ ∃ Ts ∈ V, Ts = tuples V X s ∧ t ∈ Ts) ∧
          (∀ i ∈ N, apply t i = apply (ρ 2) i) ∧
          (∀ j ∈ zfNat l, ∃ w ∈ V, w = ordAdd N j ∧ apply t w = apply z j)) ↔
        IsConcatZF V X N (zfNat l) (ρ 2) z t) := fun N z t hN _ _ ↦ by
      refine and_congr ?_ (and_congr Iff.rfl (forall_congr' fun j ↦ imp_congr_right fun hj ↦ ?_))
      · exact ⟨fun ⟨_, _, rfl, _, _, rfl, ht⟩ ↦ ht,
          fun ht ↦ ⟨_, hadd_m _ hN _ (zfNat_mem_V7 l), rfl,
            _, tuples_mem _ hx _ (hadd_m _ hN _ (zfNat_mem_V7 l)), rfl, ht⟩⟩
      · exact ⟨fun ⟨_, _, rfl, he⟩ ↦ he,
          fun he ↦ ⟨_, hadd_m _ hN _ (TransitiveModel.trans (zfNat_mem_V7 l) hj), rfl, he⟩⟩
    have hD_iff : ∀ (Q : ZFSet.{u} → Prop),
        (∀ D ∈ powersetIn V X, IsCountableIn V D → Q D) ↔
        (∀ D ∈ V, D ⊆ X → IsCountableIn V D → Q D) := fun _ ↦ by
      constructor
      · intro h D hDm hDX hDc; exact h D ((mem_powersetIn hx).mpr ⟨hDm, hDX⟩) hDc
      · intro h D hDP hDc
        exact h D ((mem_powersetIn hx).mp hDP).1 ((mem_powersetIn hx).mp hDP).2 hDc
    constructor
    · rintro ⟨hNω, ⟨_, _, rfl, hxt⟩, hall⟩
      obtain ⟨k, hk⟩ := mem_omega_iff.mp hNω
      rw [hk] at hxt hall ⊢
      refine ⟨k, rfl, hxt, fun D hDm hDX hDc ↦ ?_⟩
      obtain ⟨z, hzt, hzd, hza, hzB, t, htm, h1, h2, h3, htM⟩ :=
        (hD_iff _).mp hall D hDm hDX hDc
      have hzm := TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V7 l)) hzt
      have hconc := (hconc_iff _ z t (zfNat_mem_V7 k) hzm htm).mp ⟨h1, h2, h3⟩
      exact ⟨z, hzt, hzd, hza, ZFSet.mem_sep.mpr ⟨hzB, (isConcatZF_iff hx hxt hzt).mp hconc ▸ htM⟩⟩
    · rintro ⟨k, hk, hxt, hpos⟩
      rw [hk]
      refine ⟨zfNat_mem_omega k,
        ⟨tuples V X (zfNat k), tuples_mem _ hx _ (zfNat_mem_V7 k), rfl, hxt⟩,
        (hD_iff _).mpr fun D hDm hDX hDc ↦ ?_⟩
      obtain ⟨z, hzt, hzd, hza, hzsep⟩ := hpos D hDm hDX hDc
      obtain ⟨hzB, htM⟩ := ZFSet.mem_sep.mp hzsep
      have hzm := TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V7 l)) hzt
      have htm := TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V7 (k + l)))
        (concatTuple_mem_tuples hx hxt hzt)
      have hc := (hconc_iff _ z _ (zfNat_mem_V7 k) hzm htm).mpr
        ((isConcatZF_iff hx hxt hzt).mpr rfl)
      exact ⟨z, hzt, hzd, hza, hzB, concatTuple k l (ρ 2) z, htm, hc.1, hc.2.1, hc.2.2, htM⟩

end TopologyByExample.Forcing.CaptureWideModels
