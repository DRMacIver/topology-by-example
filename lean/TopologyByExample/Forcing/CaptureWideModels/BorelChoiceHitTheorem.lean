/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceAuxBase

/-!
# The hitting-set and auxiliary `BorelReqFIP` theorem

Proves `exists_hit_set_and_aux_base` (`notes/forcing/eight-models/guides.md`
lines 77–91) by combining:

1. `def_preservePosSetZF`: uniform definability of
   `k ∈ ω ∧ Q = preservePosSetZF alg r k len seq`.
2. `𝒯` = range of `evalPosTestZF` on `posTestPool V X r 𝒞𝒜` (countable in `V`),
   passed to `exists_hits_countable_set` to obtain `D ⊆ X` countable in `V`.
3. `𝒞_D = avoidSet ∪ presSet` (countable in `V`), verified to satisfy
   `BorelReqFIP (powersetAlg hx hDm hDX hDc) (r + 1) 𝒞_D` by collecting all
   vertices `≠ y` of active requests into one tuple `w`, applying
   `exists_fresh_hit_of_ne` to the conjunction of all active signed positivity
   tests, and transferring positivity via `alg.pos_reindex` and `alg.pos_congr`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_V18 (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-- Helper: `zfFinSeq m f ∈ V` whenever every `f i ∈ V`. -/
private theorem zfFinSeq_mem_V18 {m : ℕ} {f : Fin m → ZFSet.{u}} (hf : ∀ i, f i ∈ V) :
    zfFinSeq m f ∈ V := by
  induction m with
  | zero => exact empty_mem V
  | succ m ih =>
    exact insert_mem (pair_mem (zfNat_mem_V18 m) (hf (Fin.last m)))
      (ih fun i ↦ hf i.castSucc)

/-- Helper: `zfFinSeq m f ∈ funsIn V (zfNat m) A` when `f i ∈ A` and `A ∈ V`. -/
private theorem zfFinSeq_mem_funsIn {m : ℕ} {A : ZFSet.{u}} (hAm : A ∈ V)
    {f : Fin m → ZFSet.{u}} (hf : ∀ i, f i ∈ A) :
    zfFinSeq m f ∈ funsIn V (zfNat m) A :=
  (mem_funsIn (zfNat_mem_V18 m) hAm).mpr
    ⟨zfFinSeq_mem_V18 fun i ↦ TransitiveModel.trans hAm (hf i), tuple_func hf⟩

/-! ### 1. Definability of `preservePosSetZF` -/

/-- Uniform definability of `k ∈ ω ∧ Q = preservePosSetZF alg r k len seq`. -/
theorem def_preservePosSetZF (hx : X ∈ V) {ext : ℕ}
    (alg : BorelChoiceAlg V X ext) (hpd : alg.PosDef) (r : ℕ) :
    DefinablePred V fun ρ ↦
      ρ 1 ∈ ZFSet.omega.{u} ∧ ρ 0 = preservePosSetZF alg r (ρ 1) (ρ 2) (ρ 3) := by
  have _ : zfNat.{u} r ∈ V := zfNat_mem_V18 r
  have _ : zfNat.{u} (r + 1) ∈ V := zfNat_mem_V18 (r + 1)
  have _ : zfNat.{u} 1 ∈ V := zfNat_mem_V18 1
  have _ : ZFSet.omega.{u} ∈ V := omega_mem
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have hT := def_tuples_eq hx
  have hec := def_evalConjZF hx r ext
  have hpd_at : Definable3 V fun N C s ↦
      ∃ m : ℕ, N = zfNat m ∧ s ∈ tuples V X (zfNat m) ∧ alg.pos m C s :=
    (hpd.reindex fun | 0 => 0 | 1 => 1 | _ => 2).of_iff fun _ _ ↦ Iff.rfl
  have hdef : DefinablePred V fun ρ ↦
      ρ 1 ∈ ZFSet.omega.{u} ∧
      ∃ N ∈ V, N = ordAdd (zfNat (r + 1)) (ρ 1) ∧
      ∃ N1 ∈ V, N1 = ordAdd N (zfNat 1) ∧
      ∃ TN ∈ V, TN = tuples V X N ∧
      ∃ TN1 ∈ V, TN1 = tuples V X N1 ∧
      ∃ C ∈ V, C = evalConjZF V X r ext N (ρ 2) (ρ 3) ∧
      ∀ t ∈ V, t ∈ ρ 0 ↔ t ∈ TN1 ∧
        (((∀ i ∈ zfNat.{u} r, apply t (zfNat r) ≠ apply t i) ∧
          (∀ j ∈ ρ 1, ∃ w ∈ V, w = ordAdd (zfNat (r + 1)) j ∧ apply t (zfNat r) ≠ apply t w)) →
         ∀ t₁ ∈ TN, (∀ i ∈ N, apply t₁ i = apply t i) →
         ∀ t₂ ∈ TN,
           (∀ i ∈ N, (i = zfNat r → apply t₂ i = apply t N) ∧
             (i ≠ zfNat r → apply t₂ i = apply t i)) →
           ((∃ m : ℕ, N = zfNat m ∧ t₁ ∈ tuples V X (zfNat m) ∧ alg.pos m C t₁) ↔
            (∃ m : ℕ, N = zfNat m ∧ t₂ ∈ tuples V X (zfNat m) ∧ alg.pos m C t₂))) := by
    have hec' : DefinablePred V fun ρ ↦
        ρ 0 = evalConjZF V X r ext (ρ 4) (ρ 7) (ρ 8) :=
      (hec.reindex fun | 0 => 0 | 1 => 4 | 2 => 7 | _ => 8).of_iff fun _ _ ↦ Iff.rfl
    have hpd1 : DefinablePred V fun ρ ↦
        ∃ m : ℕ, ρ 7 = zfNat m ∧ ρ 1 ∈ tuples V X (zfNat m) ∧ alg.pos m (ρ 3) (ρ 1) :=
      (hpd_at.reindex fun | 0 => 7 | 1 => 3 | _ => 1).of_iff fun _ _ ↦ Iff.rfl
    have hpd2 : DefinablePred V fun ρ ↦
        ∃ m : ℕ, ρ 7 = zfNat m ∧ ρ 0 ∈ tuples V X (zfNat m) ∧ alg.pos m (ρ 3) (ρ 0) :=
      (hpd_at.reindex fun | 0 => 7 | 1 => 3 | _ => 0).of_iff fun _ _ ↦ Iff.rfl
    zfdef [hadd, hadd_m, hT, hec', def_app (V := V), app_mem (V := V), hpd1, hpd2]
  exact hdef.of_iff fun ρ hρ ↦ by
    have hiff_body : ∀ (hkω : ρ 1 ∈ ZFSet.omega.{u}) t,
        (((∀ i ∈ zfNat.{u} r, apply t (zfNat r) ≠ apply t i) ∧
          (∀ j ∈ ρ 1, ∃ w ∈ V, w = ordAdd (zfNat (r + 1)) j ∧ apply t (zfNat r) ≠ apply t w)) →
         ∀ t₁ ∈ tuples V X (ordAdd (zfNat (r + 1)) (ρ 1)),
           (∀ i ∈ ordAdd (zfNat (r + 1)) (ρ 1), apply t₁ i = apply t i) →
         ∀ t₂ ∈ tuples V X (ordAdd (zfNat (r + 1)) (ρ 1)),
           (∀ i ∈ ordAdd (zfNat (r + 1)) (ρ 1),
             (i = zfNat r → apply t₂ i = apply t (ordAdd (zfNat (r + 1)) (ρ 1))) ∧
             (i ≠ zfNat r → apply t₂ i = apply t i)) →
           ((∃ m : ℕ, ordAdd (zfNat (r + 1)) (ρ 1) = zfNat m ∧
               t₁ ∈ tuples V X (zfNat m) ∧ alg.pos m
                 (evalConjZF V X r ext (ordAdd (zfNat (r + 1)) (ρ 1)) (ρ 2) (ρ 3)) t₁) ↔
            (∃ m : ℕ, ordAdd (zfNat (r + 1)) (ρ 1) = zfNat m ∧
               t₂ ∈ tuples V X (zfNat m) ∧ alg.pos m
                 (evalConjZF V X r ext (ordAdd (zfNat (r + 1)) (ρ 1)) (ρ 2) (ρ 3)) t₂))) ↔
        (((∀ i ∈ zfNat.{u} r, apply t (zfNat r) ≠ apply t i) ∧
          (∀ j ∈ ρ 1, apply t (zfNat r) ≠ apply t (ordAdd (zfNat (r + 1)) j))) →
         ∃ m : ℕ, ordAdd (zfNat (r + 1)) (ρ 1) = zfNat m ∧
           ∀ t₁ ∈ tuples V X (ordAdd (zfNat (r + 1)) (ρ 1)),
             (∀ i ∈ ordAdd (zfNat (r + 1)) (ρ 1), apply t₁ i = apply t i) →
           ∀ t₂ ∈ tuples V X (ordAdd (zfNat (r + 1)) (ρ 1)),
             (∀ i ∈ ordAdd (zfNat (r + 1)) (ρ 1),
               (i = zfNat r → apply t₂ i = apply t (ordAdd (zfNat (r + 1)) (ρ 1))) ∧
               (i ≠ zfNat r → apply t₂ i = apply t i)) →
             (alg.pos m (evalConjZF V X r ext (ordAdd (zfNat (r + 1)) (ρ 1)) (ρ 2) (ρ 3)) t₁ ↔
              alg.pos m (evalConjZF V X r ext (ordAdd (zfNat (r + 1)) (ρ 1)) (ρ 2) (ρ 3)) t₂)) := by
      intro hkω t
      refine imp_congr
        (and_congr_right fun _ ↦ forall_congr' fun j ↦ imp_congr_right fun hj ↦
          ⟨fun ⟨_, _, rfl, h⟩ ↦ h,
           fun h ↦ ⟨_, hadd_m _ (zfNat_mem_V18 (r + 1)) _ (TransitiveModel.trans (hρ 1) hj),
             rfl, h⟩⟩) ?_
      constructor
      · intro hall
        obtain ⟨kn, hkn⟩ := mem_omega_iff.mp hkω
        have hm : ordAdd (zfNat (r + 1)) (ρ 1) = zfNat (r + 1 + kn) := by rw [hkn, ordAdd_zfNat]
        refine ⟨r + 1 + kn, hm, fun t₁ ht₁ h1 t₂ ht₂ h2 ↦ ?_⟩
        have hh := hall t₁ ht₁ h1 t₂ ht₂ h2
        constructor
        · intro hp1
          obtain ⟨m', hm', -, hp2⟩ := hh.mp ⟨r + 1 + kn, hm, hm ▸ ht₁, hp1⟩
          have : m' = r + 1 + kn := zfNat_injective (hm'.symm.trans hm); subst this; exact hp2
        · intro hp2
          obtain ⟨m', hm', -, hp1⟩ := hh.mpr ⟨r + 1 + kn, hm, hm ▸ ht₂, hp2⟩
          have : m' = r + 1 + kn := zfNat_injective (hm'.symm.trans hm); subst this; exact hp1
      · rintro ⟨m, hm, hall⟩ t₁ ht₁ h1 t₂ ht₂ h2
        constructor
        · rintro ⟨m', hm', -, hp1⟩
          have hme : m' = m := zfNat_injective (hm'.symm.trans hm); subst hme
          exact ⟨m', hm, hm ▸ ht₂, (hall t₁ ht₁ h1 t₂ ht₂ h2).mp hp1⟩
        · rintro ⟨m', hm', -, hp2⟩
          have hme : m' = m := zfNat_injective (hm'.symm.trans hm); subst hme
          exact ⟨m', hm, hm ▸ ht₁, (hall t₁ ht₁ h1 t₂ ht₂ h2).mpr hp2⟩
    constructor
    · rintro ⟨hkω, _, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, hall⟩
      refine ⟨hkω, ?_⟩
      have hQm := preservePosSetZF_mem hx alg hpd r hkω (hρ 2) (hρ 3)
      refine ZFSet.ext fun t ↦ ?_
      by_cases htm : t ∈ V
      · rw [hall t htm, preservePosSetZF, ZFSet.mem_sep]
        exact and_congr_right fun _ ↦ hiff_body hkω t
      · exact ⟨fun h1 ↦ (htm (TransitiveModel.trans (hρ 0) h1)).elim,
          fun h1 ↦ (htm (TransitiveModel.trans hQm h1)).elim⟩
    · rintro ⟨hkω, hEq⟩
      have hNm := hadd_m _ (zfNat_mem_V18 (r + 1)) _ (hρ 1)
      have hN1m := hadd_m _ hNm _ (zfNat_mem_V18 1)
      exact ⟨hkω, _, hNm, rfl, _, hN1m, rfl, _, tuples_mem _ hx _ hNm, rfl,
        _, tuples_mem _ hx _ hN1m, rfl, _, evalConjZF_mem hx r ext hNm (hρ 2) (hρ 3), rfl,
        fun t _ ↦ by
          rw [hEq, preservePosSetZF, ZFSet.mem_sep]
          exact and_congr_right fun _ ↦ (hiff_body hkω t).symm⟩

/-! ### 2. Encoding literal lists, reindexing, and positivity tests -/

/-- Helper: encode a Lean list of literal codes into `(zfNat lits.length, seq)`
inside `testPool V X r 𝒞𝒜 (zfNat N)`. -/
private theorem encode_lits_to_testPool (hx : X ∈ V) (r ext : ℕ) {𝒞𝒜 : ZFSet.{u}}
    (h𝒞𝒜m : 𝒞𝒜 ∈ V) (h𝒞𝒜cnt : IsCountableIn V 𝒞𝒜)
    (h𝒞𝒜b : ∀ p ∈ 𝒞𝒜, ∃ m : ℕ, ∃ R ∈ borel V X (zfNat (r + m + ext)),
      p = ZFSet.pair (zfNat m) R)
    {N : ℕ}
    (lits : List (Σ m : ℕ, Bool × ZFSet.{u} × (Fin (r + m) → Fin N)))
    (hl : ∀ e ∈ lits, ZFSet.pair (zfNat e.1) e.2.2.1 ∈ 𝒞𝒜) :
    ∃ seq ∈ funsIn V (zfNat lits.length) (litPool V X r 𝒞𝒜 (zfNat N)),
      ZFSet.pair (zfNat lits.length) seq ∈ testPool V X r 𝒞𝒜 (zfNat N) ∧
      evalConjZF V X r ext (zfNat N) (zfNat lits.length) seq = evalLits V X r ext N lits := by
  have h𝒞𝒜amb : ∀ p ∈ 𝒞𝒜, ∃ m : ℕ, ∃ R ∈
      powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)), p = ZFSet.pair (zfNat m) R :=
    fun p hp ↦ let ⟨m, R, hRb, he⟩ := h𝒞𝒜b p hp; ⟨m, R, borel_sub_amb hx _ hRb, he⟩
  have hLm := (litPool_mem_countable hx r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜amb (zfNat_mem_omega N)).1
  let enc : Fin lits.length → ZFSet.{u} := fun j ↦
    let e := lits[j.val]
    ZFSet.pair (zfNat (if e.2.1 then 1 else 0))
      (ZFSet.pair (zfNat e.1) (ZFSet.pair e.2.2.1
        (zfFinSeq (r + e.1) fun i ↦ zfNat (e.2.2.2 i).val)))
  have henc_mem : ∀ j : Fin lits.length, enc j ∈ litPool V X r 𝒞𝒜 (zfNat N) := fun j ↦ by
    let e := lits[j.val]
    have hp : ZFSet.pair (zfNat e.1) e.2.2.1 ∈ 𝒞𝒜 := hl e (List.getElem_mem j.isLt)
    obtain ⟨m', R', hR'b, hpe'⟩ := h𝒞𝒜b _ hp
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hpe'
    have hme : e.1 = m' := zfNat_injective h1; subst hme; subst h2
    have hRm : e.2.2.1 ∈ V :=
      TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_V18 (r + e.1 + ext))) hR'b
    have hRamb := borel_sub_amb hx _ hR'b
    have hσf : (zfFinSeq (r + e.1) fun i ↦ zfNat (e.2.2.2 i).val) ∈
        funsIn V (ordAdd (zfNat r) (zfNat e.1)) (zfNat N) := by
      rw [ordAdd_zfNat]; exact zfFinSeq_mem_funsIn (zfNat_mem_V18 N) fun i ↦ index_mem (e.2.2.2 i)
    have hfl : zfNat.{u} (if e.2.1 then 1 else 0) ∈ zfNat.{u} 2 :=
      zfNat_mem_iff.mpr (by split_ifs <;> omega)
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hfl,
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega e.1,
        ZFSet.pair_mem_prod.mpr ⟨hRamb, (mem_powersetIn (prod_mem omega_mem omega_mem)).mpr
          ⟨zfFinSeq_mem_V18 fun i ↦ zfNat_mem_V18 (e.2.2.2 i).val, fun z hz ↦ by
            obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp
              ((tuple_func fun i ↦ index_mem (e.2.2.2 i)).1 hz)
            exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hi,
              isOrdinal_omega.isTransitive _ (zfNat_mem_omega N) hv⟩⟩⟩⟩⟩,
      zfNat (if e.2.1 then 1 else 0), hfl,
      ZFSet.pair (zfNat e.1) e.2.2.1, hp,
      zfNat e.1, zfNat_mem_omega e.1, e.2.2.1, hRm, rfl,
      zfFinSeq (r + e.1) fun i ↦ zfNat (e.2.2.2 i).val, hσf, rfl⟩
  let seq := zfFinSeq lits.length enc
  have hseq : seq ∈ funsIn V (zfNat lits.length) (litPool V X r 𝒞𝒜 (zfNat N)) :=
    zfFinSeq_mem_funsIn hLm henc_mem
  have hseq_m := ((mem_funsIn (zfNat_mem_V18 lits.length) hLm).mp hseq).1
  have hsf := ((mem_funsIn (zfNat_mem_V18 lits.length) hLm).mp hseq).2
  have htp : ZFSet.pair (zfNat lits.length) seq ∈ testPool V X r 𝒞𝒜 (zfNat N) :=
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega lits.length,
      (mem_powersetIn (prod_mem omega_mem (litAmb_mem hx))).mpr ⟨hseq_m, fun z hz ↦ by
        obtain ⟨i, hi, x, hxL, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hi,
          (ZFSet.mem_sep.mp hxL).1⟩⟩⟩,
      zfNat lits.length, zfNat_mem_omega lits.length, seq, hseq, rfl⟩
  refine ⟨seq, hseq, htp, ?_⟩
  ext t; simp only [evalConjZF, evalLits, ordAdd_zfNat, ZFSet.mem_sep]
  refine and_congr_right fun ht ↦ ⟨fun h e he ↦ ?_, fun h j hj ↦ ?_⟩
  · obtain ⟨j, hj, rfl⟩ := List.getElem_of_mem he
    have h1 := h (zfNat j) (zfNat_mem_iff.mpr hj)
    have happ : apply seq (zfNat j) = enc ⟨j, hj⟩ := tuple_apply enc ⟨j, hj⟩
    have hp := hl lits[j] he
    obtain ⟨m', R', hR'b, hpe'⟩ := h𝒞𝒜b _ hp
    obtain ⟨_, h2'⟩ := ZFSet.pair_inj.mp hpe'
    have hRm : lits[j].2.2.1 ∈ V := by
      rw [h2']; exact TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_V18 _)) hR'b
    rw [happ, evalLitZF_eq_liftLiteral hx (by split_ifs <;> omega) hRm _] at h1
    cases hb : lits[j].2.1
    · simp only [hb, Bool.false_eq_true, ↓reduceIte] at h1 ⊢; exact h1
    · simp only [hb, ↓reduceIte, one_ne_zero] at h1 ⊢; exact h1
  · obtain ⟨j, rfl⟩ := index_cases hj
    have happ : apply seq (zfNat j.val) = enc j := tuple_apply enc j
    have he := List.getElem_mem j.isLt
    have hp := hl lits[j.val] he
    obtain ⟨m', R', hR'b, hpe'⟩ := h𝒞𝒜b _ hp
    obtain ⟨_, h2'⟩ := ZFSet.pair_inj.mp hpe'
    have hRm : lits[j.val].2.2.1 ∈ V := by
      rw [h2']; exact TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_V18 _)) hR'b
    rw [happ, evalLitZF_eq_liftLiteral hx (by split_ifs <;> omega) hRm _]
    have h1 := h lits[j.val] he
    cases hb : lits[j.val].2.1
    · simp only [hb, Bool.false_eq_true, ↓reduceIte] at h1 ⊢; exact h1
    · simp only [hb, ↓reduceIte, one_ne_zero] at h1 ⊢; exact h1

/-- Helper: reindex a list of literals along `φ : Fin N₁ → Fin N₂`. -/
private def mapLits {r N₁ N₂ : ℕ} (φ : Fin N₁ → Fin N₂)
    (lits : List (Σ m : ℕ, Bool × ZFSet.{u} × (Fin (r + m) → Fin N₁))) :
    List (Σ m : ℕ, Bool × ZFSet.{u} × (Fin (r + m) → Fin N₂)) :=
  lits.map fun e ↦ ⟨e.1, e.2.1, e.2.2.1, φ ∘ e.2.2.2⟩

/-- `evalLits` pulls back cleanly along `reindexTuple`. -/
private theorem evalLits_mapLits (hx : X ∈ V) (r ext N₁ N₂ : ℕ) (φ : Fin N₁ → Fin N₂)
    (lits : List (Σ m : ℕ, Bool × ZFSet.{u} × (Fin (r + m) → Fin N₁)))
    {t : ZFSet.{u}} (ht : t ∈ tuples V X (zfNat (N₂ + ext))) :
    let φ' : Fin (N₁ + ext) → Fin (N₂ + ext) := fun i ↦
      if h : i.val < N₁ then ⟨(φ ⟨i.val, h⟩).val, by omega⟩ else ⟨N₂ + (i.val - N₁), by omega⟩
    t ∈ evalLits V X r ext N₂ (mapLits φ lits) ↔
      reindexTuple (N₂ + ext) (N₁ + ext) φ' t ∈ evalLits V X r ext N₁ lits := by
  intro φ'
  have htr := reindexTuple_mem_tuples hx φ' ht
  simp only [evalLits, mapLits, ZFSet.mem_sep, ht, htr, true_and, List.mem_map, forall_exists_index,
    and_imp, forall_apply_eq_imp_iff₂]
  refine forall_congr' fun e ↦ imp_congr_right fun _ ↦ ?_
  have hlift : ∀ R : ZFSet.{u},
      t ∈ liftLiteral V X (r + e.1) N₂ ext (φ ∘ e.2.2.2) R ↔
        reindexTuple (N₂ + ext) (N₁ + ext) φ' t ∈
          liftLiteral V X (r + e.1) N₁ ext e.2.2.2 R := fun R ↦ by
    simp only [liftLiteral, ZFSet.mem_sep, ht, htr, true_and]
    have hteq :
        reindexTuple (N₂ + ext) (r + e.1 + ext) (extSubst (r + e.1) N₂ ext (φ ∘ e.2.2.2)) t =
        reindexTuple (N₁ + ext) (r + e.1 + ext) (extSubst (r + e.1) N₁ ext e.2.2.2)
          (reindexTuple (N₂ + ext) (N₁ + ext) φ' t) :=
      func_ext
        ((mem_tuples hx (zfNat_mem_omega _)).mp (reindexTuple_mem_tuples hx _ ht))
        ((mem_tuples hx (zfNat_mem_omega _)).mp (reindexTuple_mem_tuples hx _ htr)) fun i hi ↦ by
      obtain ⟨s, rfl⟩ := index_cases hi
      rw [apply_reindexTuple _ t s, apply_reindexTuple _ _ s, apply_reindexTuple φ' t]
      dsimp only [φ', Function.comp_apply, extSubst]
      by_cases hs : s.val < r + e.1
      · simp only [hs, ↓reduceDIte, (e.2.2.2 ⟨s.val, hs⟩).isLt]
      · simp only [hs, ↓reduceDIte,
          show ¬ N₁ + (s.val - (r + e.1)) < N₁ by omega]
        congr 1; congr 1; omega
    exact hteq ▸ Iff.rfl
  cases e.2.1
  · simp only [Bool.false_eq_true, ↓reduceIte]; exact hlift e.2.2.1
  · simp only [↓reduceIte, mem_neg, ht, htr, true_and]; exact not_congr (hlift e.2.2.1)

/-- `alg.pos` pulls back cleanly along `mapLits`. -/
private theorem pos_evalLits_mapLits (hx : X ∈ V) {ext : ℕ}
    (alg : BorelChoiceAlg V X ext) (r N₁ N₂ : ℕ) (φ : Fin N₁ → Fin N₂)
    (lits : List (Σ m : ℕ, Bool × ZFSet.{u} × (Fin (r + m) → Fin N₁)))
    {x : ZFSet.{u}} (hxt : x ∈ tuples V X (zfNat N₂)) :
    alg.pos N₁ (evalLits V X r ext N₁ lits) (reindexTuple N₂ N₁ φ x) ↔
      alg.pos N₂ (evalLits V X r ext N₂ (mapLits φ lits)) x := by
  refine (alg.pos_reindex φ _ x hxt).trans ?_
  refine alg.pos_congr N₂ _ _ x hxt fun z hzt ↦ ?_
  have hct := concatTuple_mem_tuples hx hxt hzt
  simp only [ZFSet.mem_sep, hct, true_and]
  exact (evalLits_mapLits hx r ext N₁ N₂ φ lits hct).symm

/-- Total length after concatenating a list of tuples after `r`. -/
private def catTuples : ℕ → List (Σ _ : ℕ, ZFSet.{u}) → ℕ
  | r, [] => r
  | r, e :: rest => catTuples (r + e.1) rest

/-- Concatenate `a` followed by every tuple in `zs`. -/
private def buildCatTuple (r : ℕ) (a : ZFSet.{u}) :
    (zs : List (Σ _ : ℕ, ZFSet.{u})) → ZFSet.{u}
  | [] => a
  | e :: rest => buildCatTuple (r + e.1) (concatTuple r e.1 a e.2) rest

/-- `buildCatTuple` lies in `tuples V X (zfNat (catTuples r zs))`. -/
private theorem buildCatTuple_mem (hx : X ∈ V) :
    ∀ (r : ℕ) {a : ZFSet.{u}}, a ∈ tuples V X (zfNat r) →
      ∀ (zs : List (Σ _ : ℕ, ZFSet.{u})),
      (∀ e ∈ zs, e.2 ∈ tuples V X (zfNat e.1)) →
      buildCatTuple r a zs ∈ tuples V X (zfNat (catTuples r zs))
  | _, _, ha, [], _ => ha
  | r, _, ha, e :: rest, hz =>
    buildCatTuple_mem hx (r + e.1)
      (concatTuple_mem_tuples hx ha (hz e List.mem_cons_self))
      rest (fun e' he' ↦ hz e' (List.mem_cons_of_mem _ he'))

/-- `buildCatTuple` preserves the first `r` coordinates. -/
private theorem apply_buildCatTuple_lt (hx : X ∈ V) :
    ∀ (r : ℕ) {a : ZFSet.{u}}, a ∈ tuples V X (zfNat r) →
      ∀ (zs : List (Σ _ : ℕ, ZFSet.{u})),
      (∀ e ∈ zs, e.2 ∈ tuples V X (zfNat e.1)) →
      ∀ (i : Fin r),
      apply (buildCatTuple r a zs) (zfNat i.val) = apply a (zfNat i.val)
  | _, _, _, [], _, _ => rfl
  | r, a, ha, e :: rest, hz, i => by
    have hct := concatTuple_mem_tuples hx ha (hz e List.mem_cons_self)
    rw [buildCatTuple, apply_buildCatTuple_lt hx (r + e.1) hct rest
      (fun e' he' ↦ hz e' (List.mem_cons_of_mem _ he')) ⟨i.val, by omega⟩]
    change apply (zfFinSeq (r + e.1) fun t : Fin (r + e.1) ↦
      if t.val < r then apply a (zfNat t.val) else apply e.2 (zfNat (t.val - r)))
      (zfNat i.val) = _
    rw [tuple_apply (i := ⟨i.val, by omega⟩), ite_eq_left i.isLt]

/-- `catTuples r zs ≥ r`. -/
private theorem le_catTuples : ∀ (r : ℕ) (zs : List (Σ _ : ℕ, ZFSet.{u})), r ≤ catTuples r zs
  | _, [] => le_rfl
  | r, e :: rest => le_trans (Nat.le_add_right r e.1) (le_catTuples (r + e.1) rest)

/-- `buildCatTuple` preserves every entry `e ∈ zs` at some offset `off`. -/
private theorem exists_offset_in_buildCatTuple (hx : X ∈ V) :
    ∀ (r : ℕ) {a : ZFSet.{u}} (_ : a ∈ tuples V X (zfNat r))
      (zs : List (Σ _ : ℕ, ZFSet.{u}))
      (_ : ∀ e ∈ zs, e.2 ∈ tuples V X (zfNat e.1))
      {e : Σ _ : ℕ, ZFSet.{u}} (_ : e ∈ zs),
      ∃ off : ℕ, r ≤ off ∧ off + e.1 ≤ catTuples r zs ∧
        ∀ j : Fin e.1, apply (buildCatTuple r a zs) (zfNat (off + j.val)) =
          apply e.2 (zfNat j.val)
  | r, a, ha, hd :: rest, hz, e, he => by
    have hct := concatTuple_mem_tuples hx ha (hz hd List.mem_cons_self)
    have hrest := fun e' he' ↦ hz e' (List.mem_cons_of_mem _ he')
    rcases List.mem_cons.mp he with rfl | hmem
    · refine ⟨r, le_rfl, le_catTuples (r + e.1) rest, fun j ↦ ?_⟩
      rw [buildCatTuple, apply_buildCatTuple_lt hx (r + e.1) hct rest hrest ⟨r + j.val, by omega⟩]
      change apply (zfFinSeq (r + e.1) fun t : Fin (r + e.1) ↦
        if t.val < r then apply a (zfNat t.val) else apply e.2 (zfNat (t.val - r)))
        (zfNat (r + j.val)) = _
      rw [tuple_apply (i := ⟨r + j.val, by omega⟩), ite_eq_right (by omega : ¬ r + j.val < r)]
      congr 1; congr 1; dsimp; omega
    · obtain ⟨off, hlo, hhi, hval⟩ :=
        exists_offset_in_buildCatTuple hx (r + hd.1) hct rest hrest hmem
      exact ⟨off, by omega, hhi, hval⟩

/-- Every coordinate of `buildCatTuple r a zs` comes from `a` or from some `e ∈ zs`. -/
private theorem buildCatTuple_coord_mem (hx : X ∈ V) :
    ∀ (r : ℕ) {a : ZFSet.{u}} (_ : a ∈ tuples V X (zfNat r))
      (zs : List (Σ _ : ℕ, ZFSet.{u}))
      (_ : ∀ e ∈ zs, e.2 ∈ tuples V X (zfNat e.1))
      (i : Fin (catTuples r zs)),
      (∃ s : Fin r, apply (buildCatTuple r a zs) (zfNat i.val) = apply a (zfNat s.val)) ∨
      (∃ e ∈ zs, ∃ j : Fin e.1,
        apply (buildCatTuple r a zs) (zfNat i.val) = apply e.2 (zfNat j.val))
  | _, _, _, [], _, i => .inl ⟨i, rfl⟩
  | r, a, ha, hd :: rest, hz, i => by
    have hct := concatTuple_mem_tuples hx ha (hz hd List.mem_cons_self)
    have hrest := fun e' he' ↦ hz e' (List.mem_cons_of_mem _ he')
    rw [buildCatTuple]
    rcases buildCatTuple_coord_mem hx (r + hd.1) hct rest hrest i with ⟨s, hs⟩ | ⟨e, he, j, hj⟩
    · rw [hs]
      have happ : apply (concatTuple r hd.1 a hd.2) (zfNat s.val) =
          if s.val < r then apply a (zfNat s.val) else apply hd.2 (zfNat (s.val - r)) := by
        change apply (zfFinSeq (r + hd.1) fun t : Fin (r + hd.1) ↦
          if t.val < r then apply a (zfNat t.val) else apply hd.2 (zfNat (t.val - r)))
          (zfNat s.val) = _
        rw [tuple_apply (i := s)]
      rw [happ]
      split_ifs with hlt
      · exact .inl ⟨⟨s.val, hlt⟩, rfl⟩
      · exact .inr ⟨hd, List.mem_cons_self, ⟨s.val - r, by omega⟩, rfl⟩
    · exact .inr ⟨e, List.mem_cons_of_mem _ he, j, hj⟩

/-- Helper: encode a list of signed positivity tests into `posTestPool`. -/
private theorem encode_signed_tests_to_posTestPool (hx : X ∈ V) {ext : ℕ}
    (alg : BorelChoiceAlg V X ext) (r : ℕ) {𝒞𝒜 : ZFSet.{u}}
    (h𝒞𝒜m : 𝒞𝒜 ∈ V) (h𝒞𝒜cnt : IsCountableIn V 𝒞𝒜)
    (h𝒞𝒜b : ∀ p ∈ 𝒞𝒜, ∃ m : ℕ, ∃ R ∈ borel V X (zfNat (r + m + ext)),
      p = ZFSet.pair (zfNat m) R)
    {N : ℕ}
    (tests : List (Bool × List (Σ m : ℕ, Bool × ZFSet.{u} × (Fin (r + m) → Fin (N + 1)))))
    (ht : ∀ q ∈ tests, ∀ e ∈ q.2, ZFSet.pair (zfNat e.1) e.2.2.1 ∈ 𝒞𝒜) :
    ∃ bseq ∈ funsIn V (zfNat tests.length)
        (ZFSet.prod (zfNat.{u} 2) (testPool V X r 𝒞𝒜 (zfNat (N + 1)))),
      ZFSet.pair (zfNat N) (ZFSet.pair (zfNat tests.length) bseq) ∈ posTestPool V X r 𝒞𝒜 ∧
      ∀ t ∈ tuples V X (zfNat (N + 1)),
        t ∈ evalPosTestZF alg r (zfNat N) (zfNat tests.length) bseq ↔
          (∀ i : Fin N, apply t (zfNat N) ≠ apply t (zfNat i.val)) ∧
          ∀ q ∈ tests,
            if q.1 then alg.pos (N + 1) (evalLits V X r ext (N + 1) q.2) t
            else ¬ alg.pos (N + 1) (evalLits V X r ext (N + 1) q.2) t := by
  have h𝒞𝒜amb : ∀ p ∈ 𝒞𝒜, ∃ m : ℕ, ∃ R ∈
      powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)), p = ZFSet.pair (zfNat m) R :=
    fun p hp ↦ let ⟨m, R, hRb, he⟩ := h𝒞𝒜b p hp; ⟨m, R, borel_sub_amb hx _ hRb, he⟩
  have hTm := (testPool_mem_countable hx r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜amb (zfNat_mem_omega (N + 1))).1
  have hLm := (litPool_mem_countable hx r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜amb (zfNat_mem_omega (N + 1))).1
  have hpick : ∀ j : Fin tests.length,
      ∃ seq ∈ funsIn V (zfNat tests[j.val].2.length) (litPool V X r 𝒞𝒜 (zfNat (N + 1))),
        ZFSet.pair (zfNat tests[j.val].2.length) seq ∈ testPool V X r 𝒞𝒜 (zfNat (N + 1)) ∧
        evalConjZF V X r ext (zfNat (N + 1)) (zfNat tests[j.val].2.length) seq =
          evalLits V X r ext (N + 1) tests[j.val].2 := fun j ↦
    encode_lits_to_testPool hx r ext h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜b tests[j.val].2
      (ht tests[j.val] (List.getElem_mem j.isLt))
  let enc : Fin tests.length → ZFSet.{u} := fun j ↦
    ZFSet.pair (zfNat (if tests[j.val].1 then 0 else 1))
      (ZFSet.pair (zfNat tests[j.val].2.length) (hpick j).choose)
  have henc_mem : ∀ j : Fin tests.length,
      enc j ∈ ZFSet.prod (zfNat.{u} 2) (testPool V X r 𝒞𝒜 (zfNat (N + 1))) := fun j ↦
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (by split_ifs <;> omega),
      (hpick j).choose_spec.2.1⟩
  let bseq := zfFinSeq tests.length enc
  have hbseq : bseq ∈ funsIn V (zfNat tests.length)
      (ZFSet.prod (zfNat.{u} 2) (testPool V X r 𝒞𝒜 (zfNat (N + 1)))) :=
    zfFinSeq_mem_funsIn (prod_mem (zfNat_mem_V18 2) hTm) henc_mem
  have hbs_m := ((mem_funsIn (zfNat_mem_V18 tests.length)
    (prod_mem (zfNat_mem_V18 2) hTm)).mp hbseq).1
  have hbs_f := ((mem_funsIn (zfNat_mem_V18 tests.length)
    (prod_mem (zfNat_mem_V18 2) hTm)).mp hbseq).2
  have hmem_pool : ZFSet.pair (zfNat N) (ZFSet.pair (zfNat tests.length) bseq) ∈
      posTestPool V X r 𝒞𝒜 := by
    have hN1eq : insert (zfNat.{u} N) (zfNat.{u} N) = zfNat.{u} (N + 1) := rfl
    have hsub_amb : bseq ∈ powersetIn V (ZFSet.prod ZFSet.omega.{u} (signedPosAmb V X)) :=
      (mem_powersetIn (prod_mem omega_mem (signedPosAmb_mem hx))).mpr ⟨hbs_m, fun z hz ↦ by
        obtain ⟨i, hi, x, hxS, rfl⟩ := ZFSet.mem_prod.mp (hbs_f.1 hz)
        obtain ⟨pf, hpf, tc, htc, rfl⟩ := ZFSet.mem_prod.mp hxS
        exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hi,
          ZFSet.pair_mem_prod.mpr ⟨hpf, (ZFSet.mem_sep.mp htc).1⟩⟩⟩
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega N,
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega tests.length, hsub_amb⟩⟩,
      zfNat N, zfNat_mem_omega N, ZFSet.pair (zfNat tests.length) bseq,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega tests.length, hsub_amb⟩,
        zfNat tests.length, zfNat_mem_omega tests.length, bseq, hN1eq ▸ hbseq, rfl⟩, rfl⟩
  refine ⟨bseq, hbseq, hmem_pool, fun t ht_mem ↦ ?_⟩
  have hN1eq : insert (zfNat.{u} N) (zfNat.{u} N) = zfNat.{u} (N + 1) := rfl
  simp only [evalPosTestZF, ZFSet.mem_sep]
  rw [hN1eq]
  simp only [ht_mem, true_and]
  refine and_congr
    ⟨fun h i ↦ h (zfNat i.val) (index_mem i),
     fun h i hi ↦ by obtain ⟨s, rfl⟩ := index_cases hi; exact h s⟩ ?_
  constructor
  · intro hall q hq
    obtain ⟨j, hj, rfl⟩ := List.getElem_of_mem hq
    have h1 := hall (zfNat j) (zfNat_mem_iff.mpr hj)
    have happ : apply bseq (zfNat j) = enc ⟨j, hj⟩ := tuple_apply enc ⟨j, hj⟩
    rw [happ] at h1
    obtain ⟨pf, -, len, -, seq, -, hpe, C, -, hCe, m', hm', hpos⟩ := h1
    obtain ⟨hpf_e, hrest_e⟩ := ZFSet.pair_inj.mp hpe
    obtain ⟨hl_e, hs_e⟩ := ZFSet.pair_inj.mp hrest_e
    subst hpf_e; subst hl_e; subst hs_e
    have hme : m' = N + 1 := zfNat_injective hm'.symm
    subst hme
    have hCeq : C = evalLits V X r ext (N + 1) tests[j].2 := by
      rw [hCe, (hpick ⟨j, hj⟩).choose_spec.2.2]
    rw [hCeq] at hpos
    cases hb : tests[j].1
    · simp only [hb, Bool.false_eq_true, ↓reduceIte] at hpos ⊢
      rcases hpos with ⟨h0, _⟩ | ⟨_, hnp⟩
      · exact (one_ne_zero (zfNat_injective h0)).elim
      · exact hnp
    · simp only [hb, ↓reduceIte] at hpos ⊢
      rcases hpos with ⟨_, hp⟩ | ⟨h1', _⟩
      · exact hp
      · exact (zero_ne_one (zfNat_injective h1')).elim
  · intro hall j hj
    obtain ⟨j', rfl⟩ := index_cases hj
    have happ : apply bseq (zfNat j'.val) = enc j' := tuple_apply enc j'
    have hsm := ((mem_funsIn (zfNat_mem_V18 tests[j'.val].2.length) hLm).mp
      (hpick j').choose_spec.1).1
    have hCm := evalConjZF_mem hx r ext (zfNat_mem_V18 (N + 1))
      (zfNat_mem_V18 tests[j'.val].2.length) hsm
    refine ⟨zfNat (if tests[j'.val].1 then 0 else 1),
      zfNat_mem_iff.mpr (by split_ifs <;> omega),
      zfNat tests[j'.val].2.length, zfNat_mem_omega _,
      (hpick j').choose, hsm, happ,
      _, hCm, rfl, N + 1, rfl, ?_⟩
    rw [(hpick j').choose_spec.2.2]
    have h1 := hall tests[j'.val] (List.getElem_mem j'.isLt)
    cases hb : tests[j'.val].1
    · simp only [hb, Bool.false_eq_true, ↓reduceIte] at h1 ⊢; exact .inr ⟨trivial, h1⟩
    · simp only [hb, ↓reduceIte] at h1 ⊢; exact .inl ⟨trivial, h1⟩

/-- Helper: equivalence between `preservePosSetZF` and `preservePosSet`. -/
private theorem preservePosSetZF_eq_preservePosSet (hx : X ∈ V) {ext : ℕ}
    (alg : BorelChoiceAlg V X ext) (r k len : ℕ) {seq : ZFSet.{u}}
    (lits : List (Σ m : ℕ, Bool × ZFSet.{u} × (Fin (r + m) → Fin (r + 1 + k))))
    (hCeq : evalConjZF V X r ext (zfNat (r + 1 + k)) (zfNat len) seq =
      evalLits V X r ext (r + 1 + k) lits) :
    preservePosSetZF alg r (zfNat k) (zfNat len) seq = preservePosSet alg r k lits := by
  ext t; simp only [preservePosSetZF, preservePosSet, ordAdd_zfNat, hCeq, ZFSet.mem_sep]
  refine and_congr_right fun ht ↦ imp_congr ?_ ?_
  · refine and_congr
      ⟨fun h i ↦ h (zfNat i.val) (index_mem i),
       fun h i hi ↦ by obtain ⟨s, rfl⟩ := index_cases hi; exact h s⟩
      ⟨fun h j ↦ by have := h (zfNat j.val) (index_mem j); rwa [ordAdd_zfNat] at this,
       fun h j hj ↦ by obtain ⟨s, rfl⟩ := index_cases hj; rw [ordAdd_zfNat]; exact h s⟩
  · have ht1_m := reindexTuple_mem_tuples hx (dropLastD r k) ht
    have ht2_m := reindexTuple_mem_tuples hx (replaceYWithD r k) ht
    have ht1_eq : ∀ s ∈ tuples V X (zfNat (r + 1 + k)),
        (∀ i ∈ zfNat (r + 1 + k), apply s i = apply t i) ↔
        s = reindexTuple (r + 1 + k + 1) (r + 1 + k) (dropLastD r k) t := fun s hs ↦
      ⟨fun hall ↦ func_ext ((mem_tuples hx (zfNat_mem_omega _)).mp hs)
        ((mem_tuples hx (zfNat_mem_omega _)).mp ht1_m) fun i hi ↦ by
          obtain ⟨u, rfl⟩ := index_cases hi
          rw [hall _ hi, apply_reindexTuple (dropLastD r k) t u]; rfl,
       fun he i hi ↦ by
          obtain ⟨u, rfl⟩ := index_cases hi
          rw [he, apply_reindexTuple (dropLastD r k) t u]; rfl⟩
    have ht2_eq : ∀ s ∈ tuples V X (zfNat (r + 1 + k)),
        (∀ i ∈ zfNat (r + 1 + k),
          (i = zfNat r → apply s i = apply t (zfNat (r + 1 + k))) ∧
          (i ≠ zfNat r → apply s i = apply t i)) ↔
        s = reindexTuple (r + 1 + k + 1) (r + 1 + k) (replaceYWithD r k) t := fun s hs ↦
      ⟨fun hall ↦ func_ext ((mem_tuples hx (zfNat_mem_omega _)).mp hs)
        ((mem_tuples hx (zfNat_mem_omega _)).mp ht2_m) fun i hi ↦ by
          obtain ⟨u, rfl⟩ := index_cases hi
          rw [apply_reindexTuple (replaceYWithD r k) t u]; dsimp only [replaceYWithD]
          by_cases hr : u.val = r
          · rw [dite_eq_left hr]; exact (hall _ hi).1 (congrArg zfNat hr)
          · rw [dite_eq_right hr]; exact (hall _ hi).2 (fun h ↦ hr (zfNat_injective h)),
       fun he i hi ↦ by
          obtain ⟨u, rfl⟩ := index_cases hi
          rw [he, apply_reindexTuple (replaceYWithD r k) t u]; dsimp only [replaceYWithD]
          exact ⟨fun h ↦ by rw [dite_eq_left (zfNat_injective h)],
            fun h ↦ by rw [dite_eq_right (fun hr ↦ h (congrArg zfNat hr))]⟩⟩
    constructor
    · rintro ⟨m, hm, hall⟩
      have hme : m = r + 1 + k := zfNat_injective hm.symm; subst hme
      exact hall _ ht1_m ((ht1_eq _ ht1_m).mpr rfl) _ ht2_m ((ht2_eq _ ht2_m).mpr rfl)
    · intro hiff
      refine ⟨r + 1 + k, rfl, fun t₁ ht₁ h1 t₂ ht₂ h2 ↦ ?_⟩
      rw [(ht1_eq t₁ ht₁).mp h1, (ht2_eq t₂ ht₂).mp h2]; exact hiff

/-- Helper: extract the `k + 1` coordinate value of a triple `concat (concat ay z) [d]`. -/
private theorem apply_triple_concat_lt {r k : ℕ} {ay z d : ZFSet.{u}}
    (j : Fin (r + 1 + k)) :
    apply (concatTuple (r + 1 + k) 1 (concatTuple (r + 1) k ay z)
      (zfFinSeq 1 fun _ ↦ apply (snocTuple (r + 1 + k) (concatTuple (r + 1) k ay z) d)
        (zfNat (r + 1 + k)))) (zfNat j.val) =
    if j.val < r + 1 then apply ay (zfNat j.val) else apply z (zfNat (j.val - (r + 1))) := by
  change apply (zfFinSeq (r + 1 + k + 1) fun t : Fin (r + 1 + k + 1) ↦
    if t.val < r + 1 + k then apply (concatTuple (r + 1) k ay z) (zfNat t.val) else _)
    (zfNat j.val) = _
  rw [tuple_apply (i := ⟨j.val, by omega⟩), ite_eq_left j.isLt]
  change apply (zfFinSeq (r + 1 + k) fun t : Fin (r + 1 + k) ↦
    if t.val < r + 1 then apply ay (zfNat t.val) else apply z (zfNat (t.val - (r + 1))))
    (zfNat j.val) = _
  exact tuple_apply (i := j) _

/-- Helper: the triple `concat (concat ay z) [d]` equals `snocTuple (r + 1 + k) (concat ay z) d`. -/
private theorem triple_concat_eq_snoc (hx : X ∈ V) {r k : ℕ} {ay z d : ZFSet.{u}}
    (hay : ay ∈ tuples V X (zfNat (r + 1))) (hz : z ∈ tuples V X (zfNat k)) (hd : d ∈ X) :
    concatTuple (r + 1 + k) 1 (concatTuple (r + 1) k ay z)
      (zfFinSeq 1 fun _ ↦ apply (snocTuple (r + 1 + k) (concatTuple (r + 1) k ay z) d)
        (zfNat (r + 1 + k))) =
    snocTuple (r + 1 + k) (concatTuple (r + 1) k ay z) d := by
  have hct := concatTuple_mem_tuples hx hay hz
  rw [apply_snocTuple_last hx hct hd]
  exact (snocTuple_eq_concatTuple hx hct hd).symm

/-- Helper: list of distinct vertices `≠ y` extracted from a finite list of elements of `X`. -/
private theorem exists_tuple_of_ne_list (hx : X ∈ V) {y : ZFSet.{u}} (xs : List ZFSet.{u})
    (hxs : ∀ x ∈ xs, x ∈ X) :
    ∃ (N : ℕ) (w : ZFSet.{u}), w ∈ tuples V X (zfNat N) ∧
      (∀ i : Fin N, apply w (zfNat i.val) ≠ y) ∧
      (∀ x ∈ xs, x ≠ y → ∃ i : Fin N, apply w (zfNat i.val) = x) := by
  classical
  let filtered := xs.filter fun x ↦ decide (x ≠ y)
  have hf_mem : ∀ j : Fin filtered.length, filtered[j.val] ∈ X := fun j ↦
    hxs _ (List.mem_of_mem_filter (List.getElem_mem j.isLt))
  refine ⟨filtered.length, zfFinSeq filtered.length fun j ↦ filtered[j.val],
    (mem_tuples hx (zfNat_mem_omega _)).mpr (tuple_func hf_mem),
    fun j ↦ ?_, fun x hx_in hne ↦ ?_⟩
  · rw [tuple_apply _ j]
    have := (List.mem_filter.mp (List.getElem_mem j.isLt)).2
    simpa [filtered] using this
  · have hmem : x ∈ filtered := List.mem_filter.mpr ⟨hx_in, by simp [hne]⟩
    obtain ⟨j, hj, rfl⟩ := List.getElem_of_mem hmem
    exact ⟨⟨j, hj⟩, tuple_apply _ ⟨j, hj⟩⟩

/-! ### 3. The hitting-set and auxiliary `BorelReqFIP` theorem -/

/-- Build the countable hitting set `D ⊆ X` hitting every positivity test in `posTestPool`. -/
private theorem exists_hit_set_from_pool (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    (hsec : Sections V X) {ext : ℕ}
    (alg : BorelChoiceAlg V X ext) (hpd : alg.PosDef) (r : ℕ)
    {𝒞𝒜 : ZFSet.{u}} (h𝒞𝒜m : 𝒞𝒜 ∈ V) (h𝒞𝒜cnt : IsCountableIn V 𝒞𝒜)
    (h𝒞𝒜b : ∀ p ∈ 𝒞𝒜, ∃ m : ℕ, ∃ R ∈ borel V X (zfNat (r + m + ext)),
      p = ZFSet.pair (zfNat m) R) :
    ∃ D ∈ V, D ⊆ X ∧ IsCountableIn V D ∧
      ∀ {N blen : ℕ} {bseq : ZFSet.{u}},
        ZFSet.pair (zfNat N) (ZFSet.pair (zfNat blen) bseq) ∈ posTestPool V X r 𝒞𝒜 →
        Hits (zfNat N) (evalPosTestZF alg r (zfNat N) (zfNat blen) bseq) D := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h𝒞𝒜amb : ∀ p ∈ 𝒞𝒜, ∃ m : ℕ, ∃ R ∈
      powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)), p = ZFSet.pair (zfNat m) R :=
    fun p hp ↦ let ⟨m, R, hRb, he⟩ := h𝒞𝒜b p hp; ⟨m, R, borel_sub_amb hx _ hRb, he⟩
  obtain ⟨hpool_m, hpool_c⟩ := posTestPool_mem_countable hx r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜amb
  have hdef_ev := def_evalPosTestZF hx alg hpd r
  have hdef_ev_pair : Definable2 V fun tc p ↦
      ∃ N ∈ ZFSet.omega.{u}, ∃ blen ∈ ZFSet.omega.{u}, ∃ bseq ∈ V,
        tc = ZFSet.pair N (ZFSet.pair blen bseq) ∧
        ∃ T ∈ V, (N ∈ ZFSet.omega.{u} ∧ T = evalPosTestZF alg r N blen bseq) ∧
          p = ZFSet.pair N T := by
    have hev' : DefinablePred V fun ρ ↦
        ρ 3 ∈ ZFSet.omega.{u} ∧ ρ 0 = evalPosTestZF alg r (ρ 3) (ρ 2) (ρ 1) :=
      (hdef_ev.reindex fun | 0 => 0 | 1 => 3 | 2 => 2 | _ => 1).of_iff fun _ _ ↦ Iff.rfl
    zfdef [hev']
  let cod := ZFSet.prod ZFSet.omega.{u} (powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)))
  have hcod_m : cod ∈ V := prod_mem hω (powersetIn_mem (powersetIn_mem (prod_mem hω hx)))
  have hex_𝒯 : ∃ 𝒯 ∈ V, IsCountableIn V 𝒯 ∧
      (∀ p ∈ 𝒯, ∃ N ∈ ZFSet.omega.{u}, ∃ T ∈ borel V X (more N), p = ZFSet.pair N T) ∧
      (∀ {N blen : ℕ} {bseq : ZFSet.{u}},
        ZFSet.pair (zfNat N) (ZFSet.pair (zfNat blen) bseq) ∈ posTestPool V X r 𝒞𝒜 →
        ZFSet.pair (zfNat N) (evalPosTestZF alg r (zfNat N) (zfNat blen) bseq) ∈ 𝒯) := by
    have hgen : ∀ (P : ZFSet.{u}), P ∈ V → IsCountableIn V P →
        (∀ tc ∈ P, ∃ N ∈ ZFSet.omega.{u}, ∃ blen ∈ ZFSet.omega.{u},
          ∃ bseq ∈ funsIn V blen (ZFSet.prod (zfNat.{u} 2) (testPool V X r 𝒞𝒜 (insert N N))),
            tc = ZFSet.pair N (ZFSet.pair blen bseq)) →
        ∃ 𝒯 ∈ V, IsCountableIn V 𝒯 ∧
          (∀ p ∈ 𝒯, ∃ N ∈ ZFSet.omega.{u}, ∃ T ∈ borel V X (more N), p = ZFSet.pair N T) ∧
          (∀ {N blen : ℕ} {bseq : ZFSet.{u}},
            ZFSet.pair (zfNat N) (ZFSet.pair (zfNat blen) bseq) ∈ P →
            ZFSet.pair (zfNat N) (evalPosTestZF alg r (zfNat N) (zfNat blen) bseq) ∈ 𝒯) := by
      intro P hPm hPc hPsub
      let R_ev (tc p : ZFSet.{u}) : Prop :=
        ∃ N ∈ ZFSet.omega.{u}, ∃ blen ∈ ZFSet.omega.{u}, ∃ bseq ∈ V,
          tc = ZFSet.pair N (ZFSet.pair blen bseq) ∧
          ∃ T ∈ V, (N ∈ ZFSet.omega.{u} ∧ T = evalPosTestZF alg r N blen bseq) ∧
            p = ZFSet.pair N T
      have hfun_m : ZFSet.pairSep R_ev P cod ∈ V := pairSep_mem hdef_ev_pair hPm hcod_m
      have hsub : ZFSet.pairSep R_ev P cod ⊆ ZFSet.prod P cod := Filling.pairSep_subset
      have htot : ∀ tc ∈ P, ∃! p, ZFSet.pair tc p ∈ ZFSet.pairSep R_ev P cod := by
        intro tc htc
        obtain ⟨N, hN, blen, hbl, bseq, hbs, rfl⟩ := hPsub tc htc
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hN
        obtain ⟨bl, rfl⟩ := mem_omega_iff.mp hbl
        have hN1ω : insert (zfNat.{u} n) (zfNat.{u} n) ∈ ZFSet.omega.{u} := zfNat_mem_omega (n + 1)
        have hTpm := (testPool_mem_countable hx r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜amb hN1ω).1
        have hbsm := ((mem_funsIn (zfNat_mem_V18 bl) (prod_mem (zfNat_mem_V18 2) hTpm)).mp hbs).1
        have hTm := evalPosTestZF_mem hx alg hpd r hN (zfNat_mem_V18 bl) hbsm
        have hTb : evalPosTestZF alg r (zfNat n) (zfNat bl) bseq ∈ borel V X (zfNat (n + 1)) :=
          evalPosTestZF_borel hx hreals alg r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜b hbs
        have hTamb := borel_sub_amb hx (n + 1) hTb
        refine ⟨ZFSet.pair (zfNat n) (evalPosTestZF alg r (zfNat n) (zfNat bl) bseq),
          Filling.pair_mem_pairSep.mpr ⟨htc, ZFSet.pair_mem_prod.mpr ⟨hN, hTamb⟩,
            zfNat n, hN, zfNat bl, hbl, bseq, hbsm, rfl, _, hTm, ⟨hN, rfl⟩, rfl⟩,
          fun q hq ↦ ?_⟩
        obtain ⟨-, -, N', -, bl', -, bs', -, hte, T', -, ⟨-, hTe⟩, rfl⟩ :=
          Filling.pair_mem_pairSep.mp hq
        obtain ⟨rfl, hp2⟩ := ZFSet.pair_inj.mp hte
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        rw [hTe]
      have hfun_f : ZFSet.IsFunc P cod (ZFSet.pairSep R_ev P cod) := ⟨hsub, htot⟩
      refine ⟨ran (ZFSet.pairSep R_ev P cod), ran_mem hfun_m,
        countable_range hPm hPc hfun_m hfun_f, ?_, ?_⟩
      · intro p hp
        obtain ⟨tc, htc⟩ := mem_ran.mp hp
        obtain ⟨htc_p, -, N, hN, blen, hbl, bseq, _, hte, T, _, ⟨-, rfl⟩, rfl⟩ :=
          Filling.pair_mem_pairSep.mp htc
        obtain ⟨N', -, bl', -, bs', hbs, hte'⟩ := hPsub tc htc_p
        rw [hte] at hte'; obtain ⟨rfl, hp2⟩ := ZFSet.pair_inj.mp hte'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hN
        obtain ⟨bl, rfl⟩ := mem_omega_iff.mp hbl
        exact ⟨zfNat n, hN, _, evalPosTestZF_borel hx hreals alg r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜b hbs, rfl⟩
      · intro N blen bseq hmem
        obtain ⟨N', hNω, bl', hblω, bs', hbs, hte⟩ := hPsub _ hmem
        obtain ⟨rfl, hp2⟩ := ZFSet.pair_inj.mp hte
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        have hN1ω : insert (zfNat.{u} N) (zfNat.{u} N) ∈ ZFSet.omega.{u} := zfNat_mem_omega (N + 1)
        have hTpm := (testPool_mem_countable hx r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜amb hN1ω).1
        have hbsm := ((mem_funsIn (zfNat_mem_V18 blen)
          (prod_mem (zfNat_mem_V18 2) hTpm)).mp hbs).1
        have hTm := evalPosTestZF_mem hx alg hpd r hNω (zfNat_mem_V18 blen) hbsm
        have hTb := evalPosTestZF_borel hx hreals alg r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜b hbs
        exact mem_ran.mpr ⟨_, Filling.pair_mem_pairSep.mpr
          ⟨hmem, ZFSet.pair_mem_prod.mpr ⟨hNω, borel_sub_amb hx _ hTb⟩,
            zfNat N, hNω, zfNat blen, hblω, bseq, hbsm, rfl, _, hTm, ⟨hNω, rfl⟩, rfl⟩⟩
    exact hgen (posTestPool V X r 𝒞𝒜) hpool_m hpool_c fun tc htc ↦ by
      obtain ⟨-, N, hN, p', hp', rfl⟩ := ZFSet.mem_sep.mp htc
      obtain ⟨-, blen, hbl, bseq, hbs, rfl⟩ := ZFSet.mem_sep.mp hp'
      exact ⟨N, hN, blen, hbl, bseq, hbs, rfl⟩
  obtain ⟨𝒯, h𝒯m, h𝒯c, h𝒯sub, h𝒯mem⟩ := hex_𝒯
  obtain ⟨D, hDm, hDX, hDc, hHits⟩ := exists_hits_countable_set hx hsec h𝒯m h𝒯c h𝒯sub
  exact ⟨D, hDm, hDX, hDc, fun hmem ↦ hHits _ (h𝒯mem hmem) _ _ rfl⟩

/-- Build the finite set of avoidance requests. -/
private theorem build_avoid_set (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V) (r : ℕ) :
    ∃ avoidSet ∈ V, IsCountableIn V avoidSet ∧
      (∀ p ∈ avoidSet, ∃ m : ℕ, ∃ Q ∈ borel V X (zfNat (r + 1 + m + 1)),
        p = ZFSet.pair (zfNat m) Q) ∧
      (∀ i : Fin r, ZFSet.pair (zfNat 0) (avoidOuterSet V X r i) ∈ avoidSet) ∧
      ZFSet.pair (zfNat 1) (avoidInnerSet V X r) ∈ avoidSet ∧
      (∀ p ∈ avoidSet, p = ZFSet.pair (zfNat 1) (avoidInnerSet V X r) ∨
        ∃ i : Fin r, p = ZFSet.pair (zfNat 0) (avoidOuterSet V X r i)) := by
  have havoid_build : ∀ (k : ℕ) (_ : k ≤ r),
      ∃ S ∈ V, IsCountableIn V S ∧
        (∀ p ∈ S, ∃ m : ℕ, ∃ Q ∈ borel V X (zfNat (r + 1 + m + 1)), p = ZFSet.pair (zfNat m) Q) ∧
        (∀ i : Fin k, ZFSet.pair (zfNat 0) (avoidOuterSet V X r ⟨i.val, by omega⟩) ∈ S) ∧
        ZFSet.pair (zfNat 1) (avoidInnerSet V X r) ∈ S ∧
        (∀ p ∈ S, p = ZFSet.pair (zfNat 1) (avoidInnerSet V X r) ∨
          ∃ i : Fin r, p = ZFSet.pair (zfNat 0) (avoidOuterSet V X r i)) := by
    intro k hk; induction k with
    | zero =>
      have hIb := avoidInnerSet_borel hx hreals r
      have hIm := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_V18 (r + 1 + 1 + 1))) hIb
      have hpm := pair_mem (zfNat_mem_V18 1) hIm
      refine ⟨{ZFSet.pair (zfNat 1) (avoidInnerSet V X r)},
        insert_mem hpm (empty_mem V),
        isCountableIn_insert hpm (empty_mem V) isCountableIn_empty,
        fun p hp ↦ by rw [ZFSet.mem_singleton.mp hp]; exact ⟨1, _, hIb, rfl⟩,
        fun i ↦ i.elim0, ZFSet.mem_singleton.mpr rfl,
        fun p hp ↦ .inl (ZFSet.mem_singleton.mp hp)⟩
    | succ k ih =>
      obtain ⟨S, hSm, hSc, hSb, hSi, hSinn, hSonly⟩ := ih (by omega)
      have hOb := avoidOuterSet_borel hx hreals r ⟨k, by omega⟩
      have hOm := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_V18 (r + 1 + 0 + 1))) hOb
      have hpm := pair_mem (zfNat_mem_V18 0) hOm
      refine ⟨insert (ZFSet.pair (zfNat 0) (avoidOuterSet V X r ⟨k, by omega⟩)) S,
        insert_mem hpm hSm, isCountableIn_insert hpm hSm hSc,
        fun p hp ↦ (ZFSet.mem_insert_iff.mp hp).elim
          (fun he ↦ by subst he; exact ⟨0, _, hOb, rfl⟩) (hSb p),
        fun i ↦ by
          by_cases he : i.val = k
          · have : (⟨i.val, by omega⟩ : Fin r) = ⟨k, by omega⟩ := Fin.ext he
            rw [this]; exact ZFSet.mem_insert _ _
          · exact ZFSet.mem_insert_of_mem _ (hSi ⟨i.val, by omega⟩),
        ZFSet.mem_insert_of_mem _ hSinn,
        fun p hp ↦ (ZFSet.mem_insert_iff.mp hp).elim
          (fun he ↦ .inr ⟨⟨k, by omega⟩, he⟩) (hSonly p)⟩
  exact havoid_build r le_rfl

set_option linter.longDeclaration false in
/-- Build the countable internal set of positivity-preservation requests. -/
private theorem build_pres_set (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V) {ext : ℕ}
    (alg : BorelChoiceAlg V X ext) (hpd : alg.PosDef) (r : ℕ)
    {𝒞𝒜 : ZFSet.{u}} (h𝒞𝒜m : 𝒞𝒜 ∈ V) (h𝒞𝒜cnt : IsCountableIn V 𝒞𝒜)
    (h𝒞𝒜b : ∀ p ∈ 𝒞𝒜, ∃ m : ℕ, ∃ R ∈ borel V X (zfNat (r + m + ext)),
      p = ZFSet.pair (zfNat m) R) :
    ∃ presSet ∈ V, IsCountableIn V presSet ∧
      (∀ p ∈ presSet, ∃ m : ℕ, ∃ Q ∈ borel V X (zfNat (r + 1 + m + 1)),
        p = ZFSet.pair (zfNat m) Q) ∧
      (∀ p ∈ presSet, ∃ kn : ℕ,
        ∃ (lits : List (Σ m : ℕ, Bool × ZFSet.{u} × (Fin (r + m) → Fin (r + 1 + kn)))),
          (∀ e ∈ lits, ZFSet.pair (zfNat e.1) e.2.2.1 ∈ 𝒞𝒜) ∧
          p = ZFSet.pair (zfNat kn) (preservePosSet alg r kn lits)) ∧
      (∀ k : ℕ, ∀ (lits : List (Σ m : ℕ, Bool × ZFSet.{u} × (Fin (r + m) → Fin (r + 1 + k)))),
        (∀ e ∈ lits, ZFSet.pair (zfNat e.1) e.2.2.1 ∈ 𝒞𝒜) →
        ZFSet.pair (zfNat k) (preservePosSet alg r k lits) ∈ presSet) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h𝒞𝒜amb : ∀ p ∈ 𝒞𝒜, ∃ m : ℕ, ∃ R ∈
      powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)), p = ZFSet.pair (zfNat m) R :=
    fun p hp ↦ let ⟨m, R, hRb, he⟩ := h𝒞𝒜b p hp; ⟨m, R, borel_sub_amb hx _ hRb, he⟩
  let cod := ZFSet.prod ZFSet.omega.{u} (powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)))
  have hcod_m : cod ∈ V := prod_mem hω (powersetIn_mem (powersetIn_mem (prod_mem hω hx)))
  have hdef_pres := def_preservePosSetZF hx alg hpd r
  let presPiece (k : ZFSet.{u}) : ZFSet.{u} :=
    ran (ZFSet.pairSep (fun tc p ↦
      ∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ V, tc = ZFSet.pair len seq ∧
        ∃ Q ∈ V, Q = preservePosSetZF alg r k len seq ∧ p = ZFSet.pair k Q)
      (testPool V X r 𝒞𝒜 (ordAdd (zfNat (r + 1)) k)) cod)
  have hpres_piece_mc : ∀ k ∈ ZFSet.omega.{u},
      presPiece k ∈ V ∧ IsCountableIn V (presPiece k) ∧
      (∀ p ∈ presPiece k, ∃ kn : ℕ, k = zfNat kn ∧
        ∃ (lits : List (Σ m : ℕ, Bool × ZFSet.{u} × (Fin (r + m) → Fin (r + 1 + kn)))),
          (∀ e ∈ lits, ZFSet.pair (zfNat e.1) e.2.2.1 ∈ 𝒞𝒜) ∧
          p = ZFSet.pair (zfNat kn) (preservePosSet alg r kn lits)) ∧
      (∀ p ∈ presPiece k, ∃ m : ℕ, ∃ Q ∈ borel V X (zfNat (r + 1 + m + 1)),
        p = ZFSet.pair (zfNat m) Q) := by
    intro k hkω
    have hkm := TransitiveModel.trans hω hkω
    obtain ⟨kn, rfl⟩ := mem_omega_iff.mp hkω
    have hNk : ordAdd (zfNat (r + 1)) (zfNat kn) ∈ ZFSet.omega.{u} := by
      rw [ordAdd_zfNat]; exact zfNat_mem_omega (r + 1 + kn)
    obtain ⟨htpm, htpc⟩ := testPool_mem_countable hx r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜amb hNk
    have hLm := (litPool_mem_countable hx r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜amb hNk).1
    have hdef_fk : Definable2 V fun tc p ↦
        ∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ V, tc = ZFSet.pair len seq ∧
          ∃ Q ∈ V, Q = preservePosSetZF alg r (zfNat kn) len seq ∧ p = ZFSet.pair (zfNat kn) Q := by
      have _ : zfNat.{u} kn ∈ V := zfNat_mem_V18 kn
      have hpr' : DefinablePred V fun ρ ↦
          ρ 3 ∈ ZFSet.omega.{u} ∧ ρ 0 = preservePosSetZF alg r (ρ 3) (ρ 2) (ρ 1) :=
        (hdef_pres.reindex fun | 0 => 0 | 1 => 3 | 2 => 2 | _ => 1).of_iff fun _ _ ↦ Iff.rfl
      have h1 : Definable2 V fun tc p ↦
          ∃ kv ∈ V, kv = zfNat kn ∧
          ∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ V, tc = ZFSet.pair len seq ∧
          ∃ Q ∈ V, (kv ∈ ZFSet.omega.{u} ∧ Q = preservePosSetZF alg r kv len seq) ∧
            p = ZFSet.pair kv Q := by zfdef [hpr']
      exact h1.of_iff fun _ _ ↦
        ⟨fun ⟨_, _, rfl, len, hl, seq, hs, hte, Q, hQ, ⟨_, hQe⟩, hpe⟩ ↦
          ⟨len, hl, seq, hs, hte, Q, hQ, hQe, hpe⟩,
         fun ⟨len, hl, seq, hs, hte, Q, hQ, hQe, hpe⟩ ↦
          ⟨zfNat kn, hkm, rfl, len, hl, seq, hs, hte, Q, hQ, ⟨hkω, hQe⟩, hpe⟩⟩
    let Rk (tc p : ZFSet.{u}) : Prop :=
      ∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ V, tc = ZFSet.pair len seq ∧
        ∃ Q ∈ V, Q = preservePosSetZF alg r (zfNat kn) len seq ∧ p = ZFSet.pair (zfNat kn) Q
    have hfm : ZFSet.pairSep Rk (testPool V X r 𝒞𝒜 (ordAdd (zfNat (r + 1)) (zfNat kn))) cod ∈ V :=
      pairSep_mem hdef_fk htpm hcod_m
    have hff : ZFSet.IsFunc (testPool V X r 𝒞𝒜 (ordAdd (zfNat (r + 1)) (zfNat kn))) cod
        (ZFSet.pairSep Rk (testPool V X r 𝒞𝒜 (ordAdd (zfNat (r + 1)) (zfNat kn))) cod) :=
      ⟨Filling.pairSep_subset, fun tc htc ↦ by
        obtain ⟨-, len, hbl, seq, hseq, rfl⟩ := ZFSet.mem_sep.mp htc
        have hlm := TransitiveModel.trans hω hbl
        have hsm := TransitiveModel.trans (powersetIn_mem (prod_mem hω (litAmb_mem hx)))
          (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp htc).1).2
        have hQm := preservePosSetZF_mem hx alg hpd r hkω hlm hsm
        obtain ⟨ln, rfl⟩ := mem_omega_iff.mp hbl
        have hQb : preservePosSetZF alg r (zfNat kn) (zfNat ln) seq ∈
            borel V X (zfNat (r + 1 + kn + 1)) := by
          rw [ordAdd_zfNat] at hseq
          exact preservePosSetZF_borel hx hreals alg r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜b hseq
        refine ⟨ZFSet.pair (zfNat kn) (preservePosSetZF alg r (zfNat kn) (zfNat ln) seq),
          Filling.pair_mem_pairSep.mpr ⟨htc, ZFSet.pair_mem_prod.mpr ⟨hkω, borel_sub_amb hx _ hQb⟩,
            zfNat ln, hbl, seq, hsm, rfl, _, hQm, rfl, rfl⟩,
          fun q hq ↦ ?_⟩
        obtain ⟨-, -, len', -, seq', -, hte, Q', -, hQe, rfl⟩ := Filling.pair_mem_pairSep.mp hq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hte
        rw [hQe]⟩
    have hdec : ∀ p ∈ presPiece (zfNat kn),
        ∃ (lits : List (Σ m : ℕ, Bool × ZFSet.{u} × (Fin (r + m) → Fin (r + 1 + kn)))),
          (∀ e ∈ lits, ZFSet.pair (zfNat e.1) e.2.2.1 ∈ 𝒞𝒜) ∧
          (∀ e ∈ lits, e.2.2.1 ∈ borel V X (zfNat (r + e.1 + ext))) ∧
          p = ZFSet.pair (zfNat kn) (preservePosSet alg r kn lits) := by
      intro p hp
      obtain ⟨tc, htc⟩ := mem_ran.mp hp
      obtain ⟨-, -, len, hbl, seq, _, hte, Q, _, rfl, rfl⟩ := Filling.pair_mem_pairSep.mp htc
      have htc_p := (ZFSet.pair_mem_prod.mp (hff.1 htc)).1
      obtain ⟨-, len', -, seq', hseq, hte'⟩ := ZFSet.mem_sep.mp htc_p
      rw [hte] at hte'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hte'
      obtain ⟨ln, rfl⟩ := mem_omega_iff.mp hbl
      rw [ordAdd_zfNat] at hseq hLm
      obtain ⟨lits, -, hl_mem, hl_b, hCeq⟩ := decode_lits_of_isFunc hx r ext h𝒞𝒜b hLm hseq
      exact ⟨lits, hl_mem, hl_b, congrArg (ZFSet.pair (zfNat kn))
        (preservePosSetZF_eq_preservePosSet hx alg r kn ln lits hCeq)⟩
    refine ⟨ran_mem hfm, countable_range htpm htpc hfm hff,
      fun p hp ↦ let ⟨lits, hl, _, he⟩ := hdec p hp; ⟨kn, rfl, lits, hl, he⟩,
      fun p hp ↦ by
        obtain ⟨lits, _, hl_b, he⟩ := hdec p hp
        exact ⟨kn, _, preservePosSet_borel hx hreals alg r kn lits hl_b, he⟩⟩
  have hdef_tp := def_testPool hx r h𝒞𝒜m
  have hdef_pf : Definable2 V fun k S ↦ k ∈ ZFSet.omega.{u} ∧ S = presPiece k := by
    have _ : zfNat.{u} (r + 1) ∈ V := zfNat_mem_V18 (r + 1)
    have _ := hcod_m
    have hadd := definable3_ordAdd (M := V)
    have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
    have htp' : DefinablePred V fun ρ ↦ ρ 0 = testPool V X r 𝒞𝒜 (ρ 1) :=
      (hdef_tp.reindex fun | 0 => 0 | _ => 1).of_iff fun _ _ ↦ Iff.rfl
    have hpr' : DefinablePred V fun ρ ↦
        ρ 7 ∈ ZFSet.omega.{u} ∧ ρ 0 = preservePosSetZF alg r (ρ 7) (ρ 2) (ρ 1) :=
      (hdef_pres.reindex fun | 0 => 0 | 1 => 7 | 2 => 2 | _ => 1).of_iff fun _ _ ↦ Iff.rfl
    have h1 : Definable2 V fun k S ↦
        k ∈ ZFSet.omega.{u} ∧
        ∃ N ∈ V, N = ordAdd (zfNat (r + 1)) k ∧
        ∃ tp ∈ V, tp = testPool V X r 𝒞𝒜 N ∧
        ∀ p ∈ V, p ∈ S ↔ p ∈ cod ∧ ∃ tc ∈ tp,
          ∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ V, tc = ZFSet.pair len seq ∧
          ∃ Q ∈ V, (k ∈ ZFSet.omega.{u} ∧ Q = preservePosSetZF alg r k len seq) ∧
            p = ZFSet.pair k Q := by zfdef [hadd, hadd_m, htp', hpr']
    exact h1.of_iff fun ρ hρ ↦ by
      constructor
      · rintro ⟨hkω, _, _, rfl, _, _, rfl, hall⟩
        refine ⟨hkω, ?_⟩
        have hPm := (hpres_piece_mc (ρ 0) hkω).1
        refine ZFSet.ext fun p ↦ ?_
        by_cases hpm : p ∈ V
        · rw [hall p hpm]; dsimp only [presPiece]; rw [mem_ran]
          constructor
          · rintro ⟨hc, tc, htc, len, hl, seq, hs, hte, Q, hQ, ⟨_, hQe⟩, hpe⟩
            exact ⟨tc, Filling.pair_mem_pairSep.mpr
              ⟨htc, hc, len, hl, seq, hs, hte, Q, hQ, hQe, hpe⟩⟩
          · rintro ⟨tc, htc⟩
            obtain ⟨htcp, hc, len, hl, seq, hs, hte, Q, hQ, hQe, hpe⟩ :=
              Filling.pair_mem_pairSep.mp htc
            exact ⟨hc, tc, htcp, len, hl, seq, hs, hte, Q, hQ, ⟨hkω, hQe⟩, hpe⟩
        · exact ⟨fun h1 ↦ (hpm (TransitiveModel.trans (hρ 1) h1)).elim,
            fun h1 ↦ (hpm (TransitiveModel.trans hPm h1)).elim⟩
      · rintro ⟨hkω, hEq⟩
        obtain ⟨kn, hkn⟩ := mem_omega_iff.mp hkω
        have hNk : ordAdd (zfNat (r + 1)) (ρ 0) ∈ ZFSet.omega.{u} := by
          rw [hkn, ordAdd_zfNat]; exact zfNat_mem_omega (r + 1 + kn)
        have hNm := TransitiveModel.trans hω hNk
        have htpm := (testPool_mem_countable hx r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜amb hNk).1
        refine ⟨hkω, _, hNm, rfl, _, htpm, rfl, fun p _ ↦ ?_⟩
        rw [hEq]; dsimp only [presPiece]; rw [mem_ran]
        constructor
        · rintro ⟨tc, htc⟩
          obtain ⟨htcp, hc, len, hl, seq, hs, hte, Q, hQ, hQe, hpe⟩ :=
            Filling.pair_mem_pairSep.mp htc
          exact ⟨hc, tc, htcp, len, hl, seq, hs, hte, Q, hQ, ⟨hkω, hQe⟩, hpe⟩
        · rintro ⟨hc, tc, htc, len, hl, seq, hs, hte, Q, hQ, ⟨_, hQe⟩, hpe⟩
          exact ⟨tc, Filling.pair_mem_pairSep.mpr
            ⟨htc, hc, len, hl, seq, hs, hte, Q, hQ, hQe, hpe⟩⟩
  let presFam := ZFSet.pairSep (fun k S ↦ k ∈ ZFSet.omega.{u} ∧ S = presPiece k)
    ZFSet.omega.{u} (powersetIn V cod)
  have hpf_m : presFam ∈ V := pairSep_mem hdef_pf hω (powersetIn_mem hcod_m)
  have hpf_f : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn V cod) presFam :=
    ⟨Filling.pairSep_subset, fun k hkω ↦
      ⟨presPiece k, Filling.pair_mem_pairSep.mpr ⟨hkω, (mem_powersetIn hcod_m).mpr
        ⟨(hpres_piece_mc k hkω).1, fun p hp ↦ by
          obtain ⟨tc, htc⟩ := mem_ran.mp hp
          exact (ZFSet.pair_mem_prod.mp (Filling.pairSep_subset htc)).2⟩, hkω, rfl⟩,
        fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2.2⟩⟩
  let presSet := ZFSet.sUnion (ran presFam)
  have hPr_m : presSet ∈ V := sUnion_mem (ran_mem hpf_m)
  have hPr_c : IsCountableIn V presSet :=
    hasInjectionIn_sUnion_of_indexed_countable hω hasInjectionIn_omega_prod_omega hpf_m
      (isFunction_of_isFunc hpf_f) (dom_eq_of_isFunc hpf_f) fun k hkω ↦ by
        rw [apply_eq_of_mem (isFunction_of_isFunc hpf_f)
          (Filling.pair_mem_pairSep.mpr ⟨hkω, (mem_powersetIn hcod_m).mpr
            ⟨(hpres_piece_mc k hkω).1, fun p hp ↦ by
              obtain ⟨tc, htc⟩ := mem_ran.mp hp
              exact (ZFSet.pair_mem_prod.mp (Filling.pairSep_subset htc)).2⟩, hkω, rfl⟩)]
        exact (hpres_piece_mc k hkω).2.1
  refine ⟨presSet, hPr_m, hPr_c, fun p hp ↦ ?_, fun p hp ↦ ?_, fun k lits hl ↦ ?_⟩
  · obtain ⟨S, hS, hpS⟩ := ZFSet.mem_sUnion.mp hp
    obtain ⟨k, hk⟩ := mem_ran.mp hS
    obtain ⟨hkω, _, _, rfl⟩ := Filling.pair_mem_pairSep.mp hk
    exact (hpres_piece_mc k hkω).2.2.2 p hpS
  · obtain ⟨S, hS, hpS⟩ := ZFSet.mem_sUnion.mp hp
    obtain ⟨k, hk⟩ := mem_ran.mp hS
    obtain ⟨hkω, _, _, rfl⟩ := Filling.pair_mem_pairSep.mp hk
    obtain ⟨kn, -, lits, hl, he⟩ := (hpres_piece_mc k hkω).2.2.1 p hpS
    exact ⟨kn, lits, hl, he⟩
  · obtain ⟨seq, hseq, htp, hCeq⟩ := encode_lits_to_testPool hx r ext h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜b lits hl
    have hsm := ((mem_funsIn (zfNat_mem_V18 lits.length)
      (litPool_mem_countable hx r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜amb (zfNat_mem_omega (r + 1 + k))).1).mp hseq).1
    have hQm :=
      preservePosSetZF_mem hx alg hpd r (zfNat_mem_omega k) (zfNat_mem_V18 lits.length) hsm
    have hEqQ := preservePosSetZF_eq_preservePosSet hx alg r k lits.length lits hCeq
    have hl_b : ∀ e ∈ lits, e.2.2.1 ∈ borel V X (zfNat (r + e.1 + ext)) := fun e he ↦ by
      obtain ⟨m', R', hR'b, hpe'⟩ := h𝒞𝒜b _ (hl e he)
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hpe'
      have hme : e.1 = m' := zfNat_injective h1
      cases e with | mk em ep => dsimp only at hme h2; subst hme; subst h2; exact hR'b
    have hQb : preservePosSet alg r k lits ∈ borel V X (zfNat (r + 1 + k + 1)) :=
      preservePosSet_borel hx hreals alg r k lits hl_b
    exact ZFSet.mem_sUnion.mpr ⟨presPiece (zfNat k),
      mem_ran.mpr ⟨zfNat k, Filling.pair_mem_pairSep.mpr
        ⟨zfNat_mem_omega k, (mem_powersetIn hcod_m).mpr
          ⟨(hpres_piece_mc (zfNat k) (zfNat_mem_omega k)).1, fun p hp ↦ by
            obtain ⟨tc, htc⟩ := mem_ran.mp hp
            exact (ZFSet.pair_mem_prod.mp (Filling.pairSep_subset htc)).2⟩,
          zfNat_mem_omega k, rfl⟩⟩,
      mem_ran.mpr ⟨ZFSet.pair (zfNat lits.length) seq, Filling.pair_mem_pairSep.mpr
        ⟨by rw [ordAdd_zfNat]; exact htp,
          ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, borel_sub_amb hx _ hQb⟩,
          zfNat lits.length, zfNat_mem_omega _, seq, hsm, rfl,
          _, hEqQ ▸ hQm, hEqQ.symm, rfl⟩⟩⟩

set_option linter.longDeclaration false in
/-- Simultaneous countable hitting set `D ⊆ X` and countable internal
`BorelReqFIP (powersetAlg hx hDm hDX hDc) (r + 1) 𝒞_D` family containing all
avoidance and positivity-preservation requests (`guides.md` lines 77–91). -/
theorem exists_hit_set_and_aux_base (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    (hsec : Sections V X) {ext : ℕ}
    (alg : BorelChoiceAlg V X ext) (hpd : alg.PosDef) (r : ℕ)
    {𝒞𝒜 : ZFSet.{u}} (h𝒞𝒜m : 𝒞𝒜 ∈ V) (h𝒞𝒜cnt : IsCountableIn V 𝒞𝒜)
    (h𝒞𝒜b : ∀ p ∈ 𝒞𝒜, ∃ m : ℕ, ∃ R ∈ borel V X (zfNat (r + m + ext)),
      p = ZFSet.pair (zfNat m) R) :
    ∃ D ∈ V, ∃ hDX : D ⊆ X, ∃ hDc : IsCountableIn V D,
      ∃ (hDm : D ∈ V),
      ∃ 𝒞_D ∈ V, IsCountableIn V 𝒞_D ∧
        BorelReqFIP (powersetAlg hx hDm hDX hDc) (r + 1) 𝒞_D ∧
        (∀ i : Fin r, ZFSet.pair (zfNat 0) (avoidOuterSet V X r i) ∈ 𝒞_D) ∧
        ZFSet.pair (zfNat 1) (avoidInnerSet V X r) ∈ 𝒞_D ∧
        (∀ k : ℕ, ∀ (lits : List (Σ m : ℕ, Bool × ZFSet.{u} × (Fin (r + m) → Fin (r + 1 + k)))),
          (∀ e ∈ lits, ZFSet.pair (zfNat e.1) e.2.2.1 ∈ 𝒞𝒜) →
          ZFSet.pair (zfNat k) (preservePosSet alg r k lits) ∈ 𝒞_D) := by
  obtain ⟨D, hDm, hDX, hDc, hHit_pool⟩ :=
    exists_hit_set_from_pool hx hreals hsec alg hpd r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜b
  obtain ⟨avoidSet, hAv_m, hAv_c, hAv_b, hAv_out, hAv_inn, hAv_only⟩ :=
    build_avoid_set hx hreals r
  obtain ⟨presSet, hPr_m, hPr_c, hPr_b, hPr_dec, hPr_mem⟩ :=
    build_pres_set hx hreals alg hpd r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜b
  let 𝒞_D := avoidSet ∪ presSet
  have hCD_m : 𝒞_D ∈ V := union_mem hAv_m hPr_m
  have hCD_c : IsCountableIn V 𝒞_D := isCountableIn_union hAv_m hPr_m hAv_c hPr_c
  have hCD_b : ∀ p ∈ 𝒞_D, ∃ m : ℕ, ∃ Q ∈ borel V X (zfNat (r + 1 + m + 1)),
      p = ZFSet.pair (zfNat m) Q := fun p hp ↦
    (ZFSet.mem_union.mp hp).elim (hAv_b p) (hPr_b p)
  refine ⟨D, hDm, hDX, hDc, hDm, 𝒞_D, hCD_m, hCD_c, ⟨hCD_b, fun s hs ay hay ↦ ?_⟩,
    fun i ↦ ZFSet.mem_union.mpr (.inl (hAv_out i)),
    ZFSet.mem_union.mpr (.inl hAv_inn),
    fun k lits hl ↦ ZFSet.mem_union.mpr (.inr (hPr_mem k lits hl))⟩
  have hayf := (mem_tuples hx (zfNat_mem_omega (r + 1))).mp hay
  let y := apply ay (zfNat r)
  have hyX : y ∈ X := apply_mem_codomain hayf (index_mem (⟨r, Nat.lt_succ_self r⟩ : Fin (r + 1)))
  let a := zfFinSeq r fun i : Fin r ↦ apply ay (zfNat i.val)
  have hat : a ∈ tuples V X (zfNat r) := (mem_tuples hx (zfNat_mem_omega r)).mpr
    (tuple_func fun i ↦ apply_mem_codomain hayf (index_mem (⟨i.val, by omega⟩ : Fin (r + 1))))
  have ha_app : ∀ i : Fin r, apply a (zfNat i.val) = apply ay (zfNat i.val) :=
    fun i ↦ tuple_apply (fun i : Fin r ↦ apply ay (zfNat i.val)) i
  by_cases hya : ∃ i : Fin r, y = apply ay (zfNat i.val)
  · -- Case A: `y = a_i` for some `i < r`. All `preservePosSet` entries hold vacuously.
    -- Just pick `d ∈ D` avoiding all `a_j ≠ y` and all `z_0 ≠ y` from `avoidInnerSet` entries.
    obtain ⟨i₀, hi₀⟩ := hya
    let aList := List.ofFn fun j : Fin r ↦ apply ay (zfNat j.val)
    let innList := s.filterMap fun e ↦
      if h : e.1 = 1 then some (apply e.2.2 (zfNat 0)) else none
    let avoidList := aList ++ innList
    have havoid_X : ∀ x ∈ avoidList, x ∈ X := fun x hx_in ↦ by
      rcases List.mem_append.mp hx_in with h1 | h2
      · obtain ⟨j, rfl⟩ := List.mem_ofFn.mp h1
        exact apply_mem_codomain hayf (index_mem (⟨j.val, by omega⟩ : Fin (r + 1)))
      · obtain ⟨e, he, hfm⟩ := List.mem_filterMap.mp h2
        by_cases h1' : e.1 = 1
        · simp only [h1', ↓reduceDIte, Option.some.injEq] at hfm; subst hfm
          exact apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega e.1)).mp (hs e he).2)
            (zfNat_mem_iff.mpr (by omega))
        · simp only [h1', ↓reduceDIte, reduceCtorEq] at hfm
    obtain ⟨N, w, hwt, hw_ne, hw_has⟩ := exists_tuple_of_ne_list hx (y := y) avoidList havoid_X
    obtain ⟨bseq, -, hpool_0, hiff_0⟩ :=
      encode_signed_tests_to_posTestPool hx alg r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜b (N := N) [] (by simp)
    have hmem0 : snocTuple N w y ∈ evalPosTestZF alg r (zfNat N) (zfNat 0) bseq :=
      (hiff_0 _ (snocTuple_mem_tuples hx hwt hyX)).mpr ⟨fun i ↦ by
        rw [apply_snocTuple_last hx hwt hyX, apply_snocTuple_lt hx hwt hyX (index_mem i)]
        exact (hw_ne i).symm, by simp⟩
    obtain ⟨d, hdD, hd_in⟩ := exists_fresh_hit_of_ne hx (n := N)
      (T := evalPosTestZF alg r (zfNat N) (zfNat 0) bseq)
      (fun _ ht ↦ (ZFSet.mem_sep.mp (by unfold evalPosTestZF at ht; exact ht)).1)
      (hHit_pool hpool_0) hwt hyX hmem0
      (fun u hu i hi ↦ by
        obtain ⟨j, rfl⟩ := index_cases hi
        have huT : u ∈ tuples V X (zfNat (N + 1)) :=
          (ZFSet.mem_sep.mp (by unfold evalPosTestZF at hu; exact hu)).1
        exact ((hiff_0 u huT).mp hu).1 j)
    have hd_ne_w : ∀ i : Fin N, d ≠ apply w (zfNat i.val) := fun i ↦ by
      have hne := ((hiff_0 _ (snocTuple_mem_tuples hx hwt (hDX hdD))).mp hd_in).1 i
      rwa [apply_snocTuple_last hx hwt (hDX hdD),
        apply_snocTuple_lt hx hwt (hDX hdD) (index_mem i)] at hne
    refine ⟨d, hdD, ZFSet.mem_sep.mpr ⟨snocTuple_mem_tuples hx hay (hDX hdD), fun e he ↦ ?_⟩⟩
    have htail_eq :
        (zfFinSeq 1 fun i : Fin 1 ↦ apply (snocTuple (r + 1) ay d) (zfNat (r + 1 + i.val))) =
        zfFinSeq 1 fun _ ↦ apply (snocTuple (r + 1 + e.1) (concatTuple (r + 1) e.1 ay e.2.2) d)
          (zfNat (r + 1 + e.1)) :=
      congrArg (zfFinSeq 1) (funext fun i ↦ by
        have hi0 : i.val = 0 := by omega
        rw [hi0, Nat.add_zero, apply_snocTuple_last hx hay (hDX hdD),
          apply_snocTuple_last hx (concatTuple_mem_tuples hx hay (hs e he).2) (hDX hdD)])
    rw [htail_eq, triple_concat_eq_snoc hx hay (hs e he).2 (hDX hdD)]
    have hst := snocTuple_mem_tuples hx (concatTuple_mem_tuples hx hay (hs e he).2) (hDX hdD)
    have happ_lt : ∀ j : Fin (r + 1 + e.1),
        apply (snocTuple (r + 1 + e.1) (concatTuple (r + 1) e.1 ay e.2.2) d) (zfNat j.val) =
        if j.val < r + 1 then apply ay (zfNat j.val)
        else apply e.2.2 (zfNat (j.val - (r + 1))) := fun j ↦ by
      rw [← triple_concat_eq_snoc hx hay (hs e he).2 (hDX hdD)]
      exact apply_triple_concat_lt j
    have happ_last := apply_snocTuple_last hx (concatTuple_mem_tuples hx hay (hs e he).2) (hDX hdD)
    rcases ZFSet.mem_union.mp (hs e he).1 with ha | hpr
    · rcases hAv_only _ ha with hI | ⟨i, hO⟩
      · obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hI
        have h1' : e.1 = 1 := zfNat_injective h1; cases e with | mk ek ep =>
        dsimp only at h1' h2 happ_lt happ_last; subst h1'; rw [h2]
        simp only [avoidInnerSet, ZFSet.mem_sep]; refine ⟨hst, fun hne ↦ ?_⟩
        have h_r := happ_lt ⟨r, by omega⟩; have h_r1 := happ_lt ⟨r + 1, by omega⟩
        simp only [show r < r + 1 by omega, ↓reduceIte] at h_r
        simp only [show ¬ r + 1 < r + 1 by omega, ↓reduceIte, Nat.sub_self] at h_r1
        rw [h_r, h_r1] at hne; rw [happ_last, h_r1]
        have hmem_in : apply ep.2 (zfNat 0) ∈ avoidList := List.mem_append_right _
          (List.mem_filterMap.mpr ⟨⟨1, ep⟩, he, by simp⟩)
        obtain ⟨idx, hidx⟩ := hw_has _ hmem_in hne.symm
        rw [← hidx]; exact hd_ne_w idx
      · obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hO
        have h1' : e.1 = 0 := zfNat_injective h1; cases e with | mk ek ep =>
        dsimp only at h1' h2 happ_lt happ_last; subst h1'; rw [h2]
        simp only [avoidOuterSet, ZFSet.mem_sep]; refine ⟨hst, fun hne ↦ ?_⟩
        have h_r := happ_lt ⟨r, by omega⟩; have h_i := happ_lt ⟨i.val, by omega⟩
        simp only [show r < r + 1 by omega, ↓reduceIte] at h_r
        simp only [show i.val < r + 1 by omega, ↓reduceIte] at h_i
        rw [h_r, h_i] at hne; rw [happ_last, h_i]
        have hmem_in : apply ay (zfNat i.val) ∈ avoidList :=
          List.mem_append_left _ (List.mem_ofFn.mpr ⟨i, rfl⟩)
        obtain ⟨idx, hidx⟩ := hw_has _ hmem_in hne.symm
        rw [← hidx]; exact hd_ne_w idx
    · obtain ⟨kn, lits, -, hp_eq⟩ := hPr_dec _ hpr
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp_eq
      have h1' : e.1 = kn := zfNat_injective h1; cases e with | mk ek ep =>
      dsimp only at h1' h2; subst h1'; rw [h2]
      simp only [preservePosSet, ZFSet.mem_sep]; refine ⟨hst, fun ⟨hne, _⟩ ↦ ?_⟩
      have h_r := happ_lt ⟨r, by omega⟩; have h_i := happ_lt ⟨i₀.val, by omega⟩
      simp only [show r < r + 1 by omega, ↓reduceIte] at h_r
      simp only [show i₀.val < r + 1 by omega, ↓reduceIte] at h_i
      exact (hne i₀ (by rw [h_r, h_i]; exact hi₀)).elim
  · -- Case B: `y ≠ a_i` for all `i < r`. Keep every active entry `e` with `∀ j, z_e[j] ≠ y`.
    classical
    push Not at hya
    let active : List (Σ _ : ℕ, ZFSet.{u} × ZFSet.{u}) :=
      s.filter fun e ↦ decide (∀ j : Fin e.1, apply e.2.2 (zfNat j.val) ≠ y)
    let activeZs : List (Σ k : ℕ, ZFSet.{u}) := active.map fun e ↦ ⟨e.1, e.2.2⟩
    let N := catTuples r activeZs
    have hNge : r ≤ N := le_catTuples r activeZs
    have hact_zs : ∀ z ∈ activeZs, z.2 ∈ tuples V X (zfNat z.1) := fun z hz ↦ by
      obtain ⟨e, he, rfl⟩ := List.mem_map.mp hz
      exact (hs e (List.mem_of_mem_filter he)).2
    have hact_ne : ∀ z ∈ activeZs, ∀ j : Fin z.1, apply z.2 (zfNat j.val) ≠ y := fun z hz j ↦ by
      obtain ⟨e, he, rfl⟩ := List.mem_map.mp hz
      exact of_decide_eq_true (List.mem_filter.mp he).2 j
    let w := buildCatTuple r a activeZs
    have hwt : w ∈ tuples V X (zfNat N) := buildCatTuple_mem hx r hat activeZs hact_zs
    have hw_ne : ∀ i : Fin N, apply w (zfNat i.val) ≠ y := fun i ↦ by
      rcases buildCatTuple_coord_mem hx r hat activeZs hact_zs i with ⟨si, hsi⟩ | ⟨z, hz, j, hj⟩
      · rw [hsi, ha_app si]; exact (hya si).symm
      · rw [hj]; exact hact_ne z hz j
    have hw_a : ∀ i : Fin r, apply w (zfNat i.val) = apply ay (zfNat i.val) := fun i ↦ by
      rw [apply_buildCatTuple_lt hx r hat activeZs hact_zs i, ha_app i]
    -- Build one signed positivity test for each active `preservePosSet` entry.
    have hmk_test : ∀ e ∈ active,
        ∀ (lits : List (Σ m : ℕ, Bool × ZFSet.{u} × (Fin (r + m) → Fin (r + 1 + e.1)))),
          (∀ l ∈ lits, ZFSet.pair (zfNat l.1) l.2.2.1 ∈ 𝒞𝒜) →
          e.2.1 = preservePosSet alg r e.1 lits →
        ∃ q : Bool × List (Σ m : ℕ, Bool × ZFSet.{u} × (Fin (r + m) → Fin (N + 1))),
          (∀ l ∈ q.2, ZFSet.pair (zfNat l.1) l.2.2.1 ∈ 𝒞𝒜) ∧
          (if q.1 then alg.pos (N + 1) (evalLits V X r ext (N + 1) q.2) (snocTuple N w y)
           else ¬ alg.pos (N + 1) (evalLits V X r ext (N + 1) q.2) (snocTuple N w y)) ∧
          (∀ d ∈ X,
            (if q.1 then alg.pos (N + 1) (evalLits V X r ext (N + 1) q.2) (snocTuple N w d)
             else ¬ alg.pos (N + 1) (evalLits V X r ext (N + 1) q.2) (snocTuple N w d)) →
            (alg.pos (r + 1 + e.1) (evalLits V X r ext (r + 1 + e.1) lits)
                (reindexTuple (r + 1 + e.1 + 1) (r + 1 + e.1) (dropLastD r e.1)
                  (snocTuple (r + 1 + e.1) (concatTuple (r + 1) e.1 ay e.2.2) d)) ↔
             alg.pos (r + 1 + e.1) (evalLits V X r ext (r + 1 + e.1) lits)
                (reindexTuple (r + 1 + e.1 + 1) (r + 1 + e.1) (replaceYWithD r e.1)
                  (snocTuple (r + 1 + e.1) (concatTuple (r + 1) e.1 ay e.2.2) d)))) := by
      intro e he_act lits hl_mem _
      have he_s : e ∈ s := List.mem_of_mem_filter he_act
      have hze : e.2.2 ∈ tuples V X (zfNat e.1) := (hs e he_s).2
      have hct_e := concatTuple_mem_tuples hx hay hze
      have hz_in_zs : (⟨e.1, e.2.2⟩ : Σ k : ℕ, ZFSet.{u}) ∈ activeZs :=
        List.mem_map.mpr ⟨e, he_act, rfl⟩
      obtain ⟨off, hlo, hhi, hval⟩ :=
        exists_offset_in_buildCatTuple hx r hat activeZs hact_zs hz_in_zs
      let φ : Fin (r + 1 + e.1) → Fin (N + 1) := fun i ↦
        if h1 : i.val < r then ⟨i.val, by omega⟩
        else if i.val = r then ⟨N, Nat.lt_succ_self N⟩
        else ⟨off + (i.val - (r + 1)), by
          have hi : i.val < r + 1 + e.1 := i.isLt
          have hhi' : off + e.1 ≤ N := hhi
          omega⟩
      let lits' := mapLits φ lits
      have hl'_mem : ∀ l ∈ lits', ZFSet.pair (zfNat l.1) l.2.2.1 ∈ 𝒞𝒜 := fun l hl ↦ by
        obtain ⟨l₀, hl₀, rfl⟩ := List.mem_map.mp hl; exact hl_mem l₀ hl₀
      have hre_eq : ∀ d ∈ X,
          reindexTuple (N + 1) (r + 1 + e.1) φ (snocTuple N w d) =
          reindexTuple (r + 1 + e.1 + 1) (r + 1 + e.1)
            (if d = y then dropLastD r e.1 else replaceYWithD r e.1)
            (snocTuple (r + 1 + e.1) (concatTuple (r + 1) e.1 ay e.2.2) d) := fun d hd ↦ by
        have hsn_w := snocTuple_mem_tuples hx hwt hd
        have hsn_c := snocTuple_mem_tuples hx hct_e hd
        refine func_ext
          ((mem_tuples hx (zfNat_mem_omega _)).mp (reindexTuple_mem_tuples hx φ hsn_w))
          ((mem_tuples hx (zfNat_mem_omega _)).mp (reindexTuple_mem_tuples hx _ hsn_c))
          fun i hi ↦ ?_
        obtain ⟨j, rfl⟩ := index_cases hi
        rw [apply_reindexTuple φ _ j, apply_reindexTuple _ _ j]
        dsimp only [φ]
        by_cases h1 : j.val < r
        · have hjlt_r1 : j.val < r + 1 := by omega
          have hjlt_e : j.val < r + 1 + e.1 := j.isLt
          have hjne_r : j.val ≠ r := by omega
          have hjlt_N : j.val < N := lt_of_lt_of_le h1 hNge
          rw [dite_eq_left h1, apply_snocTuple_lt hx hwt hd (index_mem ⟨j.val, hjlt_N⟩),
            hw_a ⟨j.val, h1⟩]
          by_cases hdy : d = y
          · rw [ite_eq_left hdy]; dsimp only [dropLastD]
            rw [apply_snocTuple_lt hx hct_e hd (index_mem ⟨j.val, hjlt_e⟩)]
            change _ = apply (zfFinSeq (r + 1 + e.1) fun t : Fin (r + 1 + e.1) ↦
              if t.val < r + 1 then apply ay (zfNat t.val)
              else apply e.2.2 (zfNat (t.val - (r + 1)))) (zfNat j.val)
            rw [tuple_apply (i := ⟨j.val, hjlt_e⟩), ite_eq_left hjlt_r1]
          · rw [ite_eq_right hdy]; dsimp only [replaceYWithD]
            rw [dite_eq_right hjne_r,
              apply_snocTuple_lt hx hct_e hd (index_mem ⟨j.val, hjlt_e⟩)]
            change _ = apply (zfFinSeq (r + 1 + e.1) fun t : Fin (r + 1 + e.1) ↦
              if t.val < r + 1 then apply ay (zfNat t.val)
              else apply e.2.2 (zfNat (t.val - (r + 1)))) (zfNat j.val)
            rw [tuple_apply (i := ⟨j.val, hjlt_e⟩), ite_eq_left hjlt_r1]
        · rw [dite_eq_right h1]
          have hjlt_e : j.val < r + 1 + e.1 := j.isLt
          by_cases h2 : j.val = r
          · have hjlt_r1 : j.val < r + 1 := by omega
            rw [ite_eq_left h2, apply_snocTuple_last hx hwt hd]
            by_cases hdy : d = y
            · subst hdy; rw [ite_eq_left rfl]; dsimp only [dropLastD]
              rw [apply_snocTuple_lt hx hct_e hd (index_mem ⟨j.val, hjlt_e⟩)]
              change _ = apply (zfFinSeq (r + 1 + e.1) fun t : Fin (r + 1 + e.1) ↦
                if t.val < r + 1 then apply ay (zfNat t.val)
                else apply e.2.2 (zfNat (t.val - (r + 1)))) (zfNat j.val)
              rw [tuple_apply (i := ⟨j.val, hjlt_e⟩), ite_eq_left hjlt_r1, h2]
            · rw [ite_eq_right hdy]; dsimp only [replaceYWithD]
              rw [dite_eq_left h2, apply_snocTuple_last hx hct_e hd]
          · have hgt : ¬ j.val < r + 1 := by omega
            have hhi' : off + e.1 ≤ N := hhi
            have hj_lt_e : j.val < r + 1 + e.1 := j.isLt
            have hj_sub : j.val - (r + 1) < e.1 := by omega
            have hjlt : off + (j.val - (r + 1)) < N := by omega
            rw [ite_eq_right h2,
              apply_snocTuple_lt hx hwt hd (index_mem ⟨off + (j.val - (r + 1)), hjlt⟩),
              hval ⟨j.val - (r + 1), hj_sub⟩]
            by_cases hdy : d = y
            · rw [ite_eq_left hdy]; dsimp only [dropLastD]
              rw [apply_snocTuple_lt hx hct_e hd (index_mem ⟨j.val, hjlt_e⟩)]
              change _ = apply (zfFinSeq (r + 1 + e.1) fun t : Fin (r + 1 + e.1) ↦
                if t.val < r + 1 then apply ay (zfNat t.val)
                else apply e.2.2 (zfNat (t.val - (r + 1)))) (zfNat j.val)
              rw [tuple_apply (i := ⟨j.val, hjlt_e⟩), ite_eq_right hgt]
            · rw [ite_eq_right hdy]; dsimp only [replaceYWithD]
              rw [dite_eq_right h2,
                apply_snocTuple_lt hx hct_e hd (index_mem ⟨j.val, hjlt_e⟩)]
              change _ = apply (zfFinSeq (r + 1 + e.1) fun t : Fin (r + 1 + e.1) ↦
                if t.val < r + 1 then apply ay (zfNat t.val)
                else apply e.2.2 (zfNat (t.val - (r + 1)))) (zfNat j.val)
              rw [tuple_apply (i := ⟨j.val, hjlt_e⟩), ite_eq_right hgt]
      have hre_drop : ∀ d ∈ X,
          reindexTuple (r + 1 + e.1 + 1) (r + 1 + e.1) (dropLastD r e.1)
            (snocTuple (r + 1 + e.1) (concatTuple (r + 1) e.1 ay e.2.2) d) =
          reindexTuple (r + 1 + e.1 + 1) (r + 1 + e.1) (dropLastD r e.1)
            (snocTuple (r + 1 + e.1) (concatTuple (r + 1) e.1 ay e.2.2) y) := fun d hd ↦
        func_ext
          ((mem_tuples hx (zfNat_mem_omega _)).mp
            (reindexTuple_mem_tuples hx _ (snocTuple_mem_tuples hx hct_e hd)))
          ((mem_tuples hx (zfNat_mem_omega _)).mp
            (reindexTuple_mem_tuples hx _ (snocTuple_mem_tuples hx hct_e hyX)))
          fun i hi ↦ by
            obtain ⟨j, rfl⟩ := index_cases hi
            rw [apply_reindexTuple _ _ j, apply_reindexTuple _ _ j]
            dsimp only [dropLastD]
            rw [apply_snocTuple_lt hx hct_e hd (index_mem j),
              apply_snocTuple_lt hx hct_e hyX (index_mem j)]
      let py := alg.pos (N + 1) (evalLits V X r ext (N + 1) lits') (snocTuple N w y)
      classical
      let b : Bool := decide py
      refine ⟨(b, lits'), hl'_mem, ?_, fun d hd hd_ok ↦ ?_⟩
      · dsimp only [b]; by_cases h : py
        · simp only [h, decide_true, ↓reduceIte]; exact h
        · simp only [h, decide_false, Bool.false_eq_true, ↓reduceIte]; exact h
      · rw [hre_drop d hd]
        have hpy_iff : py ↔ alg.pos (r + 1 + e.1) (evalLits V X r ext (r + 1 + e.1) lits)
            (reindexTuple (r + 1 + e.1 + 1) (r + 1 + e.1) (dropLastD r e.1)
              (snocTuple (r + 1 + e.1) (concatTuple (r + 1) e.1 ay e.2.2) y)) := by
          dsimp only [py]
          rw [← pos_evalLits_mapLits hx alg r (r + 1 + e.1) (N + 1) φ lits
            (snocTuple_mem_tuples hx hwt hyX), hre_eq y hyX, ite_eq_left rfl]
        by_cases hdy : d = y
        · subst hdy
          rw [hre_drop y hyX]
          have h1 : reindexTuple (r + 1 + e.1 + 1) (r + 1 + e.1) (dropLastD r e.1)
              (snocTuple (r + 1 + e.1) (concatTuple (r + 1) e.1 ay e.2.2) y) =
            reindexTuple (r + 1 + e.1 + 1) (r + 1 + e.1) (replaceYWithD r e.1)
              (snocTuple (r + 1 + e.1) (concatTuple (r + 1) e.1 ay e.2.2) y) :=
            func_ext
              ((mem_tuples hx (zfNat_mem_omega _)).mp
                (reindexTuple_mem_tuples hx _ (snocTuple_mem_tuples hx hct_e hyX)))
              ((mem_tuples hx (zfNat_mem_omega _)).mp
                (reindexTuple_mem_tuples hx _ (snocTuple_mem_tuples hx hct_e hyX)))
              fun i hi ↦ by
                obtain ⟨j, rfl⟩ := index_cases hi
                rw [apply_reindexTuple _ _ j, apply_reindexTuple _ _ j]
                dsimp only [dropLastD, replaceYWithD]
                by_cases hr : j.val = r
                · rw [dite_eq_left hr, apply_snocTuple_last hx hct_e hyX,
                    apply_snocTuple_lt hx hct_e hyX (index_mem j)]
                  change apply (zfFinSeq (r + 1 + e.1) fun t : Fin (r + 1 + e.1) ↦
                    if t.val < r + 1 then apply ay (zfNat t.val)
                    else apply e.2.2 (zfNat (t.val - (r + 1)))) (zfNat j.val) = y
                  rw [tuple_apply (i := j), ite_eq_left (by omega), hr]
                · rw [dite_eq_right hr]
          rw [h1]
        · have hpd_iff : alg.pos (N + 1) (evalLits V X r ext (N + 1) lits') (snocTuple N w d) ↔
              alg.pos (r + 1 + e.1) (evalLits V X r ext (r + 1 + e.1) lits)
                (reindexTuple (r + 1 + e.1 + 1) (r + 1 + e.1) (replaceYWithD r e.1)
                  (snocTuple (r + 1 + e.1) (concatTuple (r + 1) e.1 ay e.2.2) d)) := by
            rw [← pos_evalLits_mapLits hx alg r (r + 1 + e.1) (N + 1) φ lits
              (snocTuple_mem_tuples hx hwt hd), hre_eq d hd, ite_eq_right hdy]
          rw [← hpy_iff, ← hpd_iff]
          dsimp only [b] at hd_ok
          by_cases h : py
          · simp only [h, decide_true, ↓reduceIte] at hd_ok ⊢; exact iff_of_true trivial hd_ok
          · simp only [h, decide_false, Bool.false_eq_true, ↓reduceIte] at hd_ok ⊢
            exact iff_of_false not_false hd_ok
    classical
    let isPres (e : Σ _ : ℕ, ZFSet.{u} × ZFSet.{u}) : Prop :=
      ∃ (lits : List (Σ m : ℕ, Bool × ZFSet.{u} × (Fin (r + m) → Fin (r + 1 + e.1)))),
        (∀ l ∈ lits, ZFSet.pair (zfNat l.1) l.2.2.1 ∈ 𝒞𝒜) ∧
        e.2.1 = preservePosSet alg r e.1 lits
    let tests : List (Bool × List (Σ m : ℕ, Bool × ZFSet.{u} × (Fin (r + m) → Fin (N + 1)))) :=
      active.filterMap fun e ↦
        if h : e ∈ active ∧ isPres e then
          some (hmk_test e h.1 h.2.choose h.2.choose_spec.1 h.2.choose_spec.2).choose
        else none
    have ht_mem : ∀ q ∈ tests, ∀ l ∈ q.2, ZFSet.pair (zfNat l.1) l.2.2.1 ∈ 𝒞𝒜 := fun q hq ↦ by
      obtain ⟨e, he, hfm⟩ := List.mem_filterMap.mp hq
      by_cases h : e ∈ active ∧ isPres e
      · rw [dite_eq_left h] at hfm; simp only [Option.some.injEq] at hfm; subst hfm
        exact (hmk_test e h.1 h.2.choose h.2.choose_spec.1 h.2.choose_spec.2).choose_spec.1
      · rw [dite_eq_right h] at hfm; exact nomatch hfm
    obtain ⟨bseq, -, hpool_t, hiff_t⟩ :=
      encode_signed_tests_to_posTestPool hx alg r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜b tests ht_mem
    have hmem_y : snocTuple N w y ∈ evalPosTestZF alg r (zfNat N) (zfNat tests.length) bseq :=
      (hiff_t _ (snocTuple_mem_tuples hx hwt hyX)).mpr ⟨fun i ↦ by
        rw [apply_snocTuple_last hx hwt hyX, apply_snocTuple_lt hx hwt hyX (index_mem i)]
        exact (hw_ne i).symm, fun q hq ↦ by
        obtain ⟨e, -, hfm⟩ := List.mem_filterMap.mp hq
        by_cases h : e ∈ active ∧ isPres e
        · rw [dite_eq_left h] at hfm; simp only [Option.some.injEq] at hfm; subst hfm
          exact (hmk_test e h.1 h.2.choose h.2.choose_spec.1 h.2.choose_spec.2).choose_spec.2.1
        · rw [dite_eq_right h] at hfm; exact nomatch hfm⟩
    obtain ⟨d, hdD, hd_in⟩ := exists_fresh_hit_of_ne hx (n := N)
      (T := evalPosTestZF alg r (zfNat N) (zfNat tests.length) bseq)
      (fun _ ht ↦ (ZFSet.mem_sep.mp (by unfold evalPosTestZF at ht; exact ht)).1)
      (hHit_pool hpool_t) hwt hyX hmem_y
      (fun u hu i hi ↦ by
        obtain ⟨j, rfl⟩ := index_cases hi
        have huT : u ∈ tuples V X (zfNat (N + 1)) :=
          (ZFSet.mem_sep.mp (by unfold evalPosTestZF at hu; exact hu)).1
        exact ((hiff_t u huT).mp hu).1 j)
    have ⟨hd_ne_w, hd_tests⟩ := (hiff_t _ (snocTuple_mem_tuples hx hwt (hDX hdD))).mp hd_in
    have hd_ne_i : ∀ i : Fin N, d ≠ apply w (zfNat i.val) := fun i ↦ by
      have := hd_ne_w i
      rwa [apply_snocTuple_last hx hwt (hDX hdD),
        apply_snocTuple_lt hx hwt (hDX hdD) (index_mem i)] at this
    refine ⟨d, hdD, ZFSet.mem_sep.mpr ⟨snocTuple_mem_tuples hx hay (hDX hdD), fun e he ↦ ?_⟩⟩
    have htail_eq :
        (zfFinSeq 1 fun i : Fin 1 ↦ apply (snocTuple (r + 1) ay d) (zfNat (r + 1 + i.val))) =
        zfFinSeq 1 fun _ ↦ apply (snocTuple (r + 1 + e.1) (concatTuple (r + 1) e.1 ay e.2.2) d)
          (zfNat (r + 1 + e.1)) :=
      congrArg (zfFinSeq 1) (funext fun i ↦ by
        have hi0 : i.val = 0 := by omega
        rw [hi0, Nat.add_zero, apply_snocTuple_last hx hay (hDX hdD),
          apply_snocTuple_last hx (concatTuple_mem_tuples hx hay (hs e he).2) (hDX hdD)])
    rw [htail_eq, triple_concat_eq_snoc hx hay (hs e he).2 (hDX hdD)]
    have hst := snocTuple_mem_tuples hx (concatTuple_mem_tuples hx hay (hs e he).2) (hDX hdD)
    have happ_lt : ∀ j : Fin (r + 1 + e.1),
        apply (snocTuple (r + 1 + e.1) (concatTuple (r + 1) e.1 ay e.2.2) d) (zfNat j.val) =
        if j.val < r + 1 then apply ay (zfNat j.val)
        else apply e.2.2 (zfNat (j.val - (r + 1))) := fun j ↦ by
      rw [← triple_concat_eq_snoc hx hay (hs e he).2 (hDX hdD)]
      exact apply_triple_concat_lt j
    have happ_last := apply_snocTuple_last hx (concatTuple_mem_tuples hx hay (hs e he).2) (hDX hdD)
    rcases ZFSet.mem_union.mp (hs e he).1 with ha | hpr
    · rcases hAv_only _ ha with hI | ⟨i, hO⟩
      · obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hI
        have h1' : e.1 = 1 := zfNat_injective h1; cases e with | mk ek ep =>
        dsimp only at h1' h2 happ_lt happ_last; subst h1'; rw [h2]
        simp only [avoidInnerSet, ZFSet.mem_sep]; refine ⟨hst, fun hne ↦ ?_⟩
        have h_r := happ_lt ⟨r, by omega⟩; have h_r1 := happ_lt ⟨r + 1, by omega⟩
        simp only [show r < r + 1 by omega, ↓reduceIte] at h_r
        simp only [show ¬ r + 1 < r + 1 by omega, ↓reduceIte, Nat.sub_self] at h_r1
        rw [h_r, h_r1] at hne; rw [happ_last, h_r1]
        have he_act : (⟨1, ep⟩ : Σ _ : ℕ, ZFSet.{u} × ZFSet.{u}) ∈ active :=
          List.mem_filter.mpr ⟨he, by
            simp only [decide_eq_true_eq]
            intro j; have hj0 : j.val = 0 := by omega
            dsimp only [y]; rw [hj0]; exact hne.symm⟩
        obtain ⟨off, -, hhi, hval⟩ := exists_offset_in_buildCatTuple hx r hat activeZs hact_zs
          (List.mem_map.mpr ⟨⟨1, ep⟩, he_act, rfl⟩)
        have hhi' : off + 1 ≤ N := hhi
        have h := hd_ne_i ⟨off + 0, by omega⟩
        rwa [hval ⟨0, Nat.zero_lt_one⟩] at h
      · obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hO
        have h1' : e.1 = 0 := zfNat_injective h1; cases e with | mk ek ep =>
        dsimp only at h1' h2 happ_lt happ_last; subst h1'; rw [h2]
        simp only [avoidOuterSet, ZFSet.mem_sep]; refine ⟨hst, fun _ ↦ ?_⟩
        have h_i := happ_lt ⟨i.val, by omega⟩
        simp only [show i.val < r + 1 by omega, ↓reduceIte] at h_i
        rw [happ_last, h_i, ← hw_a i]
        exact hd_ne_i ⟨i.val, lt_of_lt_of_le i.isLt (le_catTuples r activeZs)⟩
    · obtain ⟨kn, lits, hl_mem, hp_eq⟩ := hPr_dec _ hpr
      have hp_eq' := hp_eq
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp_eq'
      have h1' : e.1 = kn := zfNat_injective h1
      have hpr_ex : isPres e := by
        cases e with | mk ek ep =>
        dsimp only at h1' h2; subst h1'; exact ⟨lits, hl_mem, h2⟩
      by_cases hact : ∀ j : Fin e.1, apply e.2.2 (zfNat j.val) ≠ y
      · have he_act : e ∈ active :=
          List.mem_filter.mpr ⟨he, by simp only [decide_eq_true_eq]; exact hact⟩
        let q := (hmk_test e he_act hpr_ex.choose hpr_ex.choose_spec.1 hpr_ex.choose_spec.2).choose
        have hq_in : q ∈ tests := List.mem_filterMap.mpr ⟨e, he_act, by
          rw [dite_eq_left ⟨he_act, hpr_ex⟩]⟩
        have hiff_q :=
          (hmk_test e he_act hpr_ex.choose hpr_ex.choose_spec.1
            hpr_ex.choose_spec.2).choose_spec.2.2 d (hDX hdD) (hd_tests q hq_in)
        rw [hpr_ex.choose_spec.2]
        simp only [preservePosSet, ZFSet.mem_sep]
        exact ⟨hst, fun _ ↦ hiff_q⟩
      · push Not at hact
        obtain ⟨j₀, hj₀⟩ := hact
        cases e with | mk ek ep =>
        dsimp only at h1' h2; subst h1'; rw [h2]
        simp only [preservePosSet, ZFSet.mem_sep]; refine ⟨hst, fun ⟨_, hne⟩ ↦ ?_⟩
        have h_r := happ_lt ⟨r, by omega⟩; have h_j := happ_lt ⟨r + 1 + j₀.val, by omega⟩
        simp only [show r < r + 1 by omega, ↓reduceIte] at h_r
        simp only [show ¬ r + 1 + j₀.val < r + 1 by omega, ↓reduceIte,
          show r + 1 + j₀.val - (r + 1) = j₀.val by omega] at h_j
        exact (hne j₀ (by rw [h_r, h_j]; exact hj₀.symm)).elim

end TopologyByExample.Forcing.CaptureWideModels
