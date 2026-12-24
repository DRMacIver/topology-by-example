/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceHitMain

/-!
# Final hitting-set and auxiliary `BorelReqFIP` base theorem

Completes `exists_hit_set_and_aux_base` (`notes/forcing/eight-models/guides.md`
lines 77–91), constructing:
- a single countable hitting set `D ∈ V`, `D ⊆ X`, `IsCountableIn V D`,
- an internal countable family `𝒞_D ∈ V` satisfying
  `BorelReqFIP (powersetAlg hx hDm hDX hDc) (r + 1) 𝒞_D` and containing all
  avoidance and positivity-preservation requests.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_V16 (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-! ### 1. Signed positivity-test sets `evalPosTestZF` -/

/-- Evaluate a finite Boolean conjunction `(blen, bseq)` of signed positivity
tests at arity `N + 1`, conjoined with `∀ i ∈ N, t_N ≠ t_i`. -/
def evalPosTestZF {ext : ℕ} (alg : BorelChoiceAlg V X ext) (r : ℕ)
    (N blen bseq : ZFSet.{u}) : ZFSet.{u} :=
  let N1 := insert N N
  ZFSet.sep (fun t ↦
    (∀ i ∈ N, apply t N ≠ apply t i) ∧
    ∀ j ∈ blen, ∃ pflag ∈ zfNat.{u} 2, ∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ V,
      apply bseq j = ZFSet.pair pflag (ZFSet.pair len seq) ∧
      ∃ C ∈ V, C = evalConjZF V X r ext N1 len seq ∧
        ∃ m : ℕ, N1 = zfNat m ∧
          ((pflag = zfNat 0 ∧ alg.pos m C t) ∨ (pflag = zfNat 1 ∧ ¬ alg.pos m C t)))
    (tuples V X N1)

/-- Helper: decode a `ZFSet` sequence of literal codes of length `len` at arity `N`
into a Lean `List`. -/
theorem decode_lits_of_isFunc (hx : X ∈ V) (r ext : ℕ) {𝒞𝒜 : ZFSet.{u}}
    (h𝒞𝒜 : ∀ p ∈ 𝒞𝒜, ∃ k : ℕ, ∃ R ∈ borel V X (zfNat (r + k + ext)),
      p = ZFSet.pair (zfNat k) R)
    {N len : ℕ} {seq : ZFSet.{u}}
    (hLm : litPool V X r 𝒞𝒜 (zfNat N) ∈ V)
    (hseq : seq ∈ funsIn V (zfNat len) (litPool V X r 𝒞𝒜 (zfNat N))) :
    ∃ lits : List (Σ m : ℕ, Bool × ZFSet.{u} × (Fin (r + m) → Fin N)),
      lits.length = len ∧
      (∀ e ∈ lits, ZFSet.pair (zfNat e.1) e.2.2.1 ∈ 𝒞𝒜) ∧
      (∀ e ∈ lits, e.2.2.1 ∈ borel V X (zfNat (r + e.1 + ext))) ∧
      evalConjZF V X r ext (zfNat N) (zfNat len) seq = evalLits V X r ext N lits := by
  have hsf := ((mem_funsIn (zfNat_mem_V16 len) hLm).mp hseq).2
  have hpick : ∀ j : Fin len,
      ∃ e : Σ m : ℕ, Bool × ZFSet.{u} × (Fin (r + m) → Fin N),
        ZFSet.pair (zfNat e.1) e.2.2.1 ∈ 𝒞𝒜 ∧
        e.2.2.1 ∈ borel V X (zfNat (r + e.1 + ext)) ∧
        apply seq (zfNat j.val) =
          ZFSet.pair (zfNat (if e.2.1 then 1 else 0))
            (ZFSet.pair (zfNat e.1) (ZFSet.pair e.2.2.1
              (zfFinSeq (r + e.1) fun i ↦ zfNat (e.2.2.2 i).val))) := by
    intro j
    have hl := apply_mem_codomain hsf (index_mem j)
    obtain ⟨-, flag, hfl, p, hp, k, -, R, -, hpe, σ, hσf, heq⟩ := ZFSet.mem_sep.mp hl
    obtain ⟨k', R', hR'b, hpe'⟩ := h𝒞𝒜 p hp
    obtain ⟨hke, hRe⟩ := ZFSet.pair_inj.mp (hpe.symm.trans hpe')
    subst hke hRe
    obtain ⟨f, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hfl)
    have hf2 : f < 2 := zfNat_mem_iff.mp hfl
    rw [ordAdd_zfNat] at hσf
    have hσf' := ((mem_funsIn (zfNat_mem_V16 (r + k')) (zfNat_mem_V16 N)).mp hσf).2
    let σfn : Fin (r + k') → Fin N := fun i ↦
      have hm := apply_mem_codomain hσf' (index_mem i)
      ⟨(mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega N) hm)).choose,
        zfNat_mem_iff.mp ((mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega N) hm)).choose_spec ▸ hm)⟩
    have hσeq : σ = zfFinSeq (r + k') fun i ↦ zfNat (σfn i).val :=
      func_ext hσf' (tuple_func fun i ↦ index_mem (σfn i)) fun i hi ↦ by
        obtain ⟨s, rfl⟩ := index_cases hi
        rw [tuple_apply _ s]
        exact (mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega N)
          (apply_mem_codomain hσf' hi))).choose_spec
    let b : Bool := decide (f = 1)
    have hfb : (if b then 1 else 0) = f := by
      dsimp only [b]; by_cases h1 : f = 1
      · simp [h1]
      · simp [h1]; omega
    exact ⟨⟨k', b, R, σfn⟩, by rwa [← hpe'], hR'b, by rw [heq, hσeq, hfb]⟩
  let lits := List.ofFn fun j : Fin len ↦ (hpick j).choose
  refine ⟨lits, List.length_ofFn, fun e he ↦ ?_, fun e he ↦ ?_, ?_⟩
  · obtain ⟨j, rfl⟩ := List.mem_ofFn.mp he; exact (hpick j).choose_spec.1
  · obtain ⟨j, rfl⟩ := List.mem_ofFn.mp he; exact (hpick j).choose_spec.2.1
  · ext t; simp only [evalConjZF, evalLits, ordAdd_zfNat, ZFSet.mem_sep]
    refine and_congr_right fun ht ↦ ⟨fun h e he ↦ ?_, fun h j hj ↦ ?_⟩
    · obtain ⟨j, rfl⟩ := List.mem_ofFn.mp he
      have hspec := (hpick j).choose_spec.2.2
      have h1 := h (zfNat j.val) (index_mem j)
      rw [hspec, evalLitZF_eq_liftLiteral hx (by split_ifs <;> omega)
        (TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_V16 _))
          (hpick j).choose_spec.2.1) _] at h1
      cases hb : (hpick j).choose.2.1
      · simp only [hb, Bool.false_eq_true, ↓reduceIte] at h1 ⊢; exact h1
      · simp only [hb, ↓reduceIte, one_ne_zero] at h1 ⊢; exact h1
    · obtain ⟨j, rfl⟩ := index_cases hj
      have hspec := (hpick j).choose_spec.2.2
      rw [hspec, evalLitZF_eq_liftLiteral hx (by split_ifs <;> omega)
        (TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_V16 _))
          (hpick j).choose_spec.2.1) _]
      have h1 := h (hpick j).choose (List.mem_ofFn.mpr ⟨j, rfl⟩)
      cases hb : (hpick j).choose.2.1
      · simp only [hb, Bool.false_eq_true, ↓reduceIte] at h1 ⊢; exact h1
      · simp only [hb, ↓reduceIte, one_ne_zero] at h1 ⊢; exact h1

/-- `evalPosTestZF` belongs to `V`. -/
theorem evalPosTestZF_mem (hx : X ∈ V) {ext : ℕ}
    (alg : BorelChoiceAlg V X ext) (hpd : alg.PosDef) (r : ℕ)
    {N blen bseq : ZFSet.{u}} (hNω : N ∈ ZFSet.omega.{u}) (hblm : blen ∈ V) (hbsm : bseq ∈ V) :
    evalPosTestZF alg r N blen bseq ∈ V := by
  have hNm : N ∈ V := TransitiveModel.trans omega_mem hNω
  have _ := hNm; have _ := hblm; have _ := hbsm
  have _ : zfNat.{u} 0 ∈ V := zfNat_mem_V16 0
  have _ : zfNat.{u} 1 ∈ V := zfNat_mem_V16 1
  have _ : zfNat.{u} 2 ∈ V := zfNat_mem_V16 2
  have _ : ZFSet.omega.{u} ∈ V := omega_mem
  have hN1m := insert_mem hNm hNm; have _ := hN1m
  have hec := def_evalConjZF hx r ext
  have hdef : Definable1 V fun t ↦
      (∀ i ∈ N, apply t N ≠ apply t i) ∧
      ∀ j ∈ blen, ∃ pflag ∈ zfNat.{u} 2, ∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ V,
        apply bseq j = ZFSet.pair pflag (ZFSet.pair len seq) ∧
        ∃ C ∈ V, C = evalConjZF V X r ext (insert N N) len seq ∧
          ∃ m : ℕ, insert N N = zfNat m ∧
            ((pflag = zfNat 0 ∧ t ∈ tuples V X (zfNat m) ∧ alg.pos m C t) ∨
             (pflag = zfNat 1 ∧ ¬ (t ∈ tuples V X (zfNat m) ∧ alg.pos m C t))) := by
    have hpdN : Definable2 V fun C t ↦
        ∃ m : ℕ, insert N N = zfNat m ∧ t ∈ tuples V X (zfNat m) ∧ alg.pos m C t := by
      have _ := hN1m
      have h : Definable2 V fun C t ↦
          ∃ N1 ∈ V, N1 = insert N N ∧ ∃ m : ℕ, N1 = zfNat m ∧
            t ∈ tuples V X (zfNat m) ∧ alg.pos m C t := by
        have hp' : DefinablePred V fun ρ ↦
            ∃ m : ℕ, ρ 0 = zfNat m ∧ ρ 2 ∈ tuples V X (zfNat m) ∧ alg.pos m (ρ 1) (ρ 2) :=
          (hpd.reindex fun | 0 => 0 | 1 => 1 | _ => 2).of_iff fun _ _ ↦ Iff.rfl
        zfdef [hp']
      exact h.of_iff fun _ _ ↦ ⟨fun ⟨_, _, he, h'⟩ ↦ he ▸ h', fun h' ↦ ⟨_, hN1m, rfl, h'⟩⟩
    have hec2 : DefinablePred V fun ρ ↦
        ρ 0 = evalConjZF V X r ext (insert N N) (ρ 2) (ρ 1) := by
      have _ := hN1m
      have h : DefinablePred V fun ρ ↦
          ∃ N1 ∈ V, N1 = insert N N ∧ ρ 0 = evalConjZF V X r ext N1 (ρ 2) (ρ 1) := by
        have h' : DefinablePred V fun ρ ↦ ρ 1 = evalConjZF V X r ext (ρ 0) (ρ 3) (ρ 2) :=
          (hec.reindex fun | 0 => 1 | 1 => 0 | 2 => 3 | _ => 2).of_iff fun _ _ ↦ Iff.rfl
        zfdef [h']
      exact h.of_iff fun _ _ ↦ ⟨fun ⟨_, _, he, hE⟩ ↦ he ▸ hE, fun hE ↦ ⟨_, hN1m, rfl, hE⟩⟩
    have h1 : Definable1 V fun t ↦
        (∀ i ∈ N, apply t N ≠ apply t i) ∧
        ∀ j ∈ blen, ∃ pflag ∈ zfNat.{u} 2, ∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ V,
          apply bseq j = ZFSet.pair pflag (ZFSet.pair len seq) ∧
          ∃ C ∈ V, C = evalConjZF V X r ext (insert N N) len seq ∧
            ((pflag = zfNat 0 ∧ ∃ m : ℕ, insert N N = zfNat m ∧
                t ∈ tuples V X (zfNat m) ∧ alg.pos m C t) ∨
             (pflag = zfNat 1 ∧ ¬ (∃ m : ℕ, insert N N = zfNat m ∧
                t ∈ tuples V X (zfNat m) ∧ alg.pos m C t))) := by
      zfdef [def_app (V := V), app_mem (V := V), hec2, hpdN]
    exact h1.of_iff fun ρ _ ↦ and_congr_right fun _ ↦
      forall_congr' fun j ↦ imp_congr_right fun _ ↦
      exists_congr fun pf ↦ and_congr_right fun _ ↦
      exists_congr fun len ↦ and_congr_right fun _ ↦
      exists_congr fun seq ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦
      exists_congr fun C ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ by
        obtain ⟨n, hn⟩ := mem_omega_iff.mp hNω
        have hm : insert N N = zfNat (n + 1) := by rw [hn]; rfl
        constructor
        · rintro (⟨h0, m', hm', hp'⟩ | ⟨h1, h'⟩)
          · exact ⟨m', hm', .inl ⟨h0, hp'⟩⟩
          · exact ⟨n + 1, hm, .inr ⟨h1, fun hn' ↦ h' ⟨n + 1, hm, hn'⟩⟩⟩
        · rintro ⟨m', hm', (⟨h0, hp⟩ | ⟨h1, hnp⟩)⟩
          · exact .inl ⟨h0, m', hm', hp⟩
          · refine .inr ⟨h1, fun ⟨m'', hm'', hp⟩ ↦ ?_⟩
            have : m'' = m' := zfNat_injective (hm''.symm.trans hm')
            subst this; exact hnp hp
  have hEq : evalPosTestZF alg r N blen bseq = ZFSet.sep (fun t ↦
      (∀ i ∈ N, apply t N ≠ apply t i) ∧
      ∀ j ∈ blen, ∃ pflag ∈ zfNat.{u} 2, ∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ V,
        apply bseq j = ZFSet.pair pflag (ZFSet.pair len seq) ∧
        ∃ C ∈ V, C = evalConjZF V X r ext (insert N N) len seq ∧
          ∃ m : ℕ, insert N N = zfNat m ∧
            ((pflag = zfNat 0 ∧ t ∈ tuples V X (zfNat m) ∧ alg.pos m C t) ∨
             (pflag = zfNat 1 ∧ ¬ (t ∈ tuples V X (zfNat m) ∧ alg.pos m C t))))
      (tuples V X (insert N N)) := ZFSet.ext fun t ↦ by
    simp only [evalPosTestZF, ZFSet.mem_sep]
    refine and_congr_right fun ht ↦ and_congr_right fun _ ↦
      forall_congr' fun j ↦ imp_congr_right fun _ ↦
      exists_congr fun pf ↦ and_congr_right fun _ ↦
      exists_congr fun len ↦ and_congr_right fun _ ↦
      exists_congr fun seq ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦
      exists_congr fun C ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦
      exists_congr fun m ↦ and_congr_right fun hm ↦ by
        have htm : t ∈ tuples V X (zfNat m) := hm ▸ ht
        simp [htm]
  rw [hEq]; exact sep_mem_of_definable hdef (tuples_mem _ hx _ hN1m)

/-- Helper: `evalPosTestZF` is Borel in `borel V X (zfNat (N + 1))`. -/
theorem evalPosTestZF_borel (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V) {ext : ℕ}
    (alg : BorelChoiceAlg V X ext) (r : ℕ) {𝒞𝒜 : ZFSet.{u}}
    (h𝒞𝒜m : 𝒞𝒜 ∈ V) (h𝒞𝒜cnt : IsCountableIn V 𝒞𝒜)
    (h𝒞𝒜b : ∀ p ∈ 𝒞𝒜, ∃ k : ℕ, ∃ R ∈ borel V X (zfNat (r + k + ext)),
      p = ZFSet.pair (zfNat k) R)
    {N blen : ℕ} {bseq : ZFSet.{u}}
    (hbseq : bseq ∈ funsIn V (zfNat blen)
      (ZFSet.prod (zfNat.{u} 2) (testPool V X r 𝒞𝒜 (zfNat (N + 1))))) :
    evalPosTestZF alg r (zfNat N) (zfNat blen) bseq ∈ borel V X (zfNat (N + 1)) := by
  have h𝒞𝒜amb : ∀ p ∈ 𝒞𝒜, ∃ k : ℕ, ∃ R ∈
      powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)), p = ZFSet.pair (zfNat k) R :=
    fun p hp ↦ let ⟨k, R, hRb, he⟩ := h𝒞𝒜b p hp; ⟨k, R, borel_sub_amb hx _ hRb, he⟩
  have hTm := (testPool_mem_countable hx r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜amb (zfNat_mem_omega (N + 1))).1
  have hbf := ((mem_funsIn (zfNat_mem_V16 blen) (prod_mem (zfNat_mem_V16 2) hTm)).mp hbseq).2
  have hc := borel_closed hx (zfNat_mem_V16 (N + 1))
  have hne_b : ZFSet.sep (fun t ↦ ∀ i ∈ zfNat.{u} N, apply t (zfNat N) ≠ apply t i)
      (tuples V X (zfNat (N + 1))) ∈ borel V X (zfNat (N + 1)) := by
    have hfin : ∀ s : Finset (Fin N),
        ZFSet.sep (fun t ↦ ∀ i ∈ s, apply t (zfNat N) ≠ apply t (zfNat i.val))
          (tuples V X (zfNat (N + 1))) ∈ borel V X (zfNat (N + 1)) := by
      intro s; induction s using Finset.cons_induction with
      | empty => convert tuples_mem_borel' hx (N + 1) using 1; ext t; simp
      | cons i s hi ih =>
        have hEq : ZFSet.sep (fun t ↦ ∀ a ∈ Finset.cons i s hi,
              apply t (zfNat N) ≠ apply t (zfNat a.val)) (tuples V X (zfNat (N + 1))) =
            ZFSet.sep (fun t ↦ apply t (zfNat N) ≠ apply t (zfNat i.val))
              (tuples V X (zfNat (N + 1))) ∩
            ZFSet.sep (fun t ↦ ∀ a ∈ s, apply t (zfNat N) ≠ apply t (zfNat a.val))
              (tuples V X (zfNat (N + 1))) := by
          ext t; simp only [ZFSet.mem_sep, ZFSet.mem_inter, Finset.mem_cons, forall_eq_or_imp]
          tauto
        rw [hEq]
        exact borel_inter hx (zfNat_mem_V16 (N + 1))
          (borel_ne_coords hx hreals (index_mem (⟨N, by omega⟩ : Fin (N + 1)))
            (index_mem (⟨i.val, by omega⟩ : Fin (N + 1)))) ih
    convert hfin Finset.univ using 1
    ext t; simp only [ZFSet.mem_sep, Finset.mem_univ, forall_const]
    exact and_congr_right fun _ ↦
      ⟨fun h i ↦ h (zfNat i.val) (index_mem i),
       fun h i hi ↦ by obtain ⟨s, rfl⟩ := index_cases hi; exact h s⟩
  have hsingle_b : ∀ j : ℕ, j < blen →
      ZFSet.sep (fun t ↦ ∃ pflag ∈ zfNat.{u} 2, ∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ V,
        apply bseq (zfNat j) = ZFSet.pair pflag (ZFSet.pair len seq) ∧
        ∃ C ∈ V, C = evalConjZF V X r ext (zfNat (N + 1)) len seq ∧
          ∃ m : ℕ, zfNat (N + 1) = zfNat m ∧
            ((pflag = zfNat 0 ∧ alg.pos m C t) ∨ (pflag = zfNat 1 ∧ ¬ alg.pos m C t)))
        (tuples V X (zfNat (N + 1))) ∈ borel V X (zfNat (N + 1)) := by
    intro j hj
    have hp := apply_mem_codomain hbf (zfNat_mem_iff.mpr hj)
    obtain ⟨pf, hpf, tc, htc, hpe⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨-, len, hlen, seq, hseq, htce⟩ := ZFSet.mem_sep.mp htc
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hlen
    obtain ⟨f, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hpf)
    have hf2 : f < 2 := zfNat_mem_iff.mp hpf
    have hLm := (litPool_mem_countable hx r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜amb (zfNat_mem_omega (N + 1))).1
    obtain ⟨lits, -, -, hlits_b, hCeq⟩ :=
      decode_lits_of_isFunc hx r ext h𝒞𝒜b hLm hseq
    have hCb : evalConjZF V X r ext (zfNat (N + 1)) (zfNat l) seq ∈
        borel V X (zfNat (N + 1 + ext)) := by
      rw [hCeq]; exact evalLits_borel hx r ext (N + 1) lits hlits_b
    have hCm := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_V16 (N + 1 + ext))) hCb
    have hPb := alg.pos_borel (N + 1) _ hCb
    have hpos_iff : ∀ t ∈ tuples V X (zfNat (N + 1)),
        (∃ pflag ∈ zfNat.{u} 2, ∃ len' ∈ ZFSet.omega.{u}, ∃ seq' ∈ V,
          apply bseq (zfNat j) = ZFSet.pair pflag (ZFSet.pair len' seq') ∧
          ∃ C ∈ V, C = evalConjZF V X r ext (zfNat (N + 1)) len' seq' ∧
            ∃ m : ℕ, zfNat (N + 1) = zfNat m ∧
              ((pflag = zfNat 0 ∧ alg.pos m C t) ∨ (pflag = zfNat 1 ∧ ¬ alg.pos m C t))) ↔
        (if f = 0 then alg.pos (N + 1) (evalConjZF V X r ext (zfNat (N + 1)) (zfNat l) seq) t
         else ¬ alg.pos (N + 1) (evalConjZF V X r ext (zfNat (N + 1)) (zfNat l) seq) t) := by
      intro t _
      constructor
      · rintro ⟨pf', -, len', -, seq', -, hpe', C, -, rfl, m, hm, hor⟩
        rw [htce] at hpe
        obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp (hpe.symm.trans hpe')
        obtain ⟨h3, h4⟩ := ZFSet.pair_inj.mp h2
        subst h1 h3 h4
        have hme : m = N + 1 := zfNat_injective hm.symm; subst hme
        split_ifs with h0
        · subst h0
          rcases hor with ⟨_, hp'⟩ | ⟨h10, _⟩
          · exact hp'
          · exact (zfNat_ne_of_ne (by decide : (0 : ℕ) ≠ 1) h10).elim
        · have hf1 : f = 1 := by omega
          rcases hor with ⟨h01, _⟩ | ⟨_, hnp'⟩
          · rw [hf1] at h01; exact (zfNat_ne_of_ne (by decide : (1 : ℕ) ≠ 0) h01).elim
          · exact hnp'
      · intro hh
        have hseq_m : seq ∈ V :=
          ((mem_funsIn (zfNat_mem_V16 l) (litPool_mem_countable hx r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜amb
            (zfNat_mem_omega (N + 1))).1).mp hseq).1
        refine ⟨zfNat f, hpf, zfNat l, zfNat_mem_omega l, seq, hseq_m, by rw [hpe, htce],
          _, hCm, rfl, N + 1, rfl, ?_⟩
        split_ifs at hh with h0
        · subst h0; exact .inl ⟨rfl, hh⟩
        · have hf1 : f = 1 := by omega
          exact .inr ⟨congrArg zfNat hf1, hh⟩
    by_cases h0 : f = 0
    · convert hPb using 1; ext t; simp only [ZFSet.mem_sep]
      exact and_congr_right fun ht ↦ (hpos_iff t ht).trans (by simp [h0])
    · convert hc.compl _ hPb using 1; ext t; simp only [ZFSet.mem_sep, mem_neg]
      exact and_congr_right fun ht ↦ (hpos_iff t ht).trans (by simp [h0, ht])
  have hfin : ∀ m : ℕ, m ≤ blen →
      ZFSet.sep (fun t ↦ ∀ j : ℕ, j < m →
        ∃ pflag ∈ zfNat.{u} 2, ∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ V,
          apply bseq (zfNat j) = ZFSet.pair pflag (ZFSet.pair len seq) ∧
          ∃ C ∈ V, C = evalConjZF V X r ext (zfNat (N + 1)) len seq ∧
            ∃ m' : ℕ, zfNat (N + 1) = zfNat m' ∧
              ((pflag = zfNat 0 ∧ alg.pos m' C t) ∨ (pflag = zfNat 1 ∧ ¬ alg.pos m' C t)))
        (tuples V X (zfNat (N + 1))) ∈ borel V X (zfNat (N + 1)) := by
    intro m hm; induction m with
    | zero => convert tuples_mem_borel' hx (N + 1) using 1; ext t; simp
    | succ m ih =>
      have hEq : ZFSet.sep (fun t ↦ ∀ j : ℕ, j < m + 1 →
            ∃ pflag ∈ zfNat.{u} 2, ∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ V,
              apply bseq (zfNat j) = ZFSet.pair pflag (ZFSet.pair len seq) ∧
              ∃ C ∈ V, C = evalConjZF V X r ext (zfNat (N + 1)) len seq ∧
                ∃ m' : ℕ, zfNat (N + 1) = zfNat m' ∧
                  ((pflag = zfNat 0 ∧ alg.pos m' C t) ∨ (pflag = zfNat 1 ∧ ¬ alg.pos m' C t)))
          (tuples V X (zfNat (N + 1))) =
          ZFSet.sep (fun t ↦ ∀ j : ℕ, j < m →
            ∃ pflag ∈ zfNat.{u} 2, ∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ V,
              apply bseq (zfNat j) = ZFSet.pair pflag (ZFSet.pair len seq) ∧
              ∃ C ∈ V, C = evalConjZF V X r ext (zfNat (N + 1)) len seq ∧
                ∃ m' : ℕ, zfNat (N + 1) = zfNat m' ∧
                  ((pflag = zfNat 0 ∧ alg.pos m' C t) ∨ (pflag = zfNat 1 ∧ ¬ alg.pos m' C t)))
            (tuples V X (zfNat (N + 1))) ∩
          ZFSet.sep (fun t ↦
            ∃ pflag ∈ zfNat.{u} 2, ∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ V,
              apply bseq (zfNat m) = ZFSet.pair pflag (ZFSet.pair len seq) ∧
              ∃ C ∈ V, C = evalConjZF V X r ext (zfNat (N + 1)) len seq ∧
                ∃ m' : ℕ, zfNat (N + 1) = zfNat m' ∧
                  ((pflag = zfNat 0 ∧ alg.pos m' C t) ∨ (pflag = zfNat 1 ∧ ¬ alg.pos m' C t)))
            (tuples V X (zfNat (N + 1))) := by
        ext t; simp only [ZFSet.mem_sep, ZFSet.mem_inter]
        constructor
        · rintro ⟨ht, h⟩; exact ⟨⟨ht, fun j hj ↦ h j (by omega)⟩, ht, h m (Nat.lt_succ_self m)⟩
        · rintro ⟨⟨ht, h⟩, -, hm'⟩
          refine ⟨ht, fun j hj ↦ ?_⟩
          rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.mp hj) with rfl | hlt
          · exact hm'
          · exact h j hlt
      rw [hEq]
      exact borel_inter hx (zfNat_mem_V16 (N + 1)) (ih (by omega)) (hsingle_b m (by omega))
  have hEq : evalPosTestZF alg r (zfNat N) (zfNat blen) bseq =
      ZFSet.sep (fun t ↦ ∀ i ∈ zfNat.{u} N, apply t (zfNat N) ≠ apply t i)
        (tuples V X (zfNat (N + 1))) ∩
      ZFSet.sep (fun t ↦ ∀ j : ℕ, j < blen →
        ∃ pflag ∈ zfNat.{u} 2, ∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ V,
          apply bseq (zfNat j) = ZFSet.pair pflag (ZFSet.pair len seq) ∧
          ∃ C ∈ V, C = evalConjZF V X r ext (zfNat (N + 1)) len seq ∧
            ∃ m' : ℕ, zfNat (N + 1) = zfNat m' ∧
              ((pflag = zfNat 0 ∧ alg.pos m' C t) ∨ (pflag = zfNat 1 ∧ ¬ alg.pos m' C t)))
        (tuples V X (zfNat (N + 1))) := by
    ext t; simp only [evalPosTestZF, ZFSet.mem_sep, ZFSet.mem_inter]
    change (t ∈ tuples V X (zfNat (N + 1)) ∧ _ ∧ ∀ j ∈ zfNat blen, _) ↔ _
    refine ⟨fun ⟨ht, h1, h2⟩ ↦ ⟨⟨ht, h1⟩, ht, fun j hj ↦ h2 (zfNat j) (zfNat_mem_iff.mpr hj)⟩,
      fun ⟨⟨ht, h1⟩, _, h2⟩ ↦ ⟨ht, h1, fun j hj ↦ by
        obtain ⟨i, rfl⟩ := index_cases hj; exact h2 i.val i.isLt⟩⟩
  rw [hEq]; exact borel_inter hx (zfNat_mem_V16 (N + 1)) hne_b (hfin blen le_rfl)

end TopologyByExample.Forcing.CaptureWideModels
