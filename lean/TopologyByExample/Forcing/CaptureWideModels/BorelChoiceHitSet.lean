/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceZeroInt

/-!
# Hitting sets and auxiliary `powersetAlg` base family for `m > 0` Borel choices

Implements the countable hitting-set construction of
`notes/forcing/eight-models/guides.md` lines 77–91:

1. `liftLiteral` and `evalConj`: pull back a finite list of signed Borel
   requests `(tag, k, R, σ)` (with `R ∈ borel V X (zfNat (r + k + ext))` and
   `σ : Fin (r + k) → Fin N`) into `borel V X (zfNat (N + ext))`.
2. `exists_hit_set_and_aux_base`: given countable internal families `𝒞` and
   `𝒜` of Borel requests in `V` and `alg : BorelChoiceAlg V X ext` with
   `PosDef`, builds:
   - a countable hitting set `D ∈ V`, `D ⊆ X`, `IsCountableIn V D`,
   - a countable internal family `𝒞_D ∈ V` satisfying
     `BorelReqFIP (powersetAlg hx hDm hDX hDc) (r + 1) 𝒞_D`
   such that every finite conjunction of substituted requests from `𝒞` and
   signed requests from `𝒜`, plus all inequalities against other vertices,
   is preserved under replacing the distinguished variable `y` by a single
   `d ∈ D`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_V11 (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-! ### 1. Extended coordinate maps and literal pullbacks -/

/-- Extend a parameter substitution `σ : Fin m → Fin N` by the identity on the
last `ext` fiber coordinates. -/
def extSubst (m N ext : ℕ) (σ : Fin m → Fin N) : Fin (m + ext) → Fin (N + ext) :=
  fun i ↦
    if h : i.val < m then ⟨(σ ⟨i.val, h⟩).val, by omega⟩
    else ⟨N + (i.val - m), by omega⟩

/-- Pull back `R ∈ borel V X (zfNat (m + ext))` along a parameter substitution
`σ : Fin m → Fin N`, keeping the `ext` fiber coordinates fixed. -/
def liftLiteral (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (m N ext : ℕ) (σ : Fin m → Fin N) (R : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ reindexTuple (N + ext) (m + ext) (extSubst m N ext σ) t ∈ R)
    (tuples V X (zfNat (N + ext)))

/-- `liftLiteral` preserves Borelness. -/
theorem liftLiteral_borel (hx : X ∈ V) (m N ext : ℕ) (σ : Fin m → Fin N) {R : ZFSet.{u}}
    (hR : R ∈ borel V X (zfNat (m + ext))) :
    liftLiteral V X m N ext σ R ∈ borel V X (zfNat (N + ext)) :=
  borel_reindex hx (extSubst m N ext σ) hR

/-- `reindexTuple` along `extSubst` commutes with `concatTuple`. -/
theorem reindex_extSubst_concat (hx : X ∈ V) {m N ext : ℕ} (σ : Fin m → Fin N)
    {x z : ZFSet.{u}} (hxt : x ∈ tuples V X (zfNat N)) (hzt : z ∈ tuples V X (zfNat ext)) :
    reindexTuple (N + ext) (m + ext) (extSubst m N ext σ) (concatTuple N ext x z) =
      concatTuple m ext (zfFinSeq m fun i ↦ apply x (zfNat (σ i).val)) z := by
  have hct := concatTuple_mem_tuples hx hxt hzt
  have hsub : (zfFinSeq m fun i ↦ apply x (zfNat (σ i).val)) ∈ tuples V X (zfNat m) :=
    (mem_tuples hx (zfNat_mem_omega m)).mpr (tuple_func fun i ↦
      apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega N)).mp hxt) (index_mem (σ i)))
  have hf1 := (mem_tuples hx (zfNat_mem_omega (m + ext))).mp
    (reindexTuple_mem_tuples hx (extSubst m N ext σ) hct)
  have hf2 := (mem_tuples hx (zfNat_mem_omega (m + ext))).mp (concatTuple_mem_tuples hx hsub hzt)
  refine func_ext hf1 hf2 fun i hi ↦ ?_
  obtain ⟨s, rfl⟩ := index_cases hi
  rw [apply_reindexTuple (extSubst m N ext σ) _ s]
  dsimp only [extSubst]
  by_cases hlt : s.val < m
  · rw [dite_eq_left hlt]
    change apply (zfFinSeq (N + ext) fun t ↦
      if t.val < N then apply x (zfNat t.val) else apply z (zfNat (t.val - N)))
      (zfNat (σ ⟨s.val, hlt⟩).val) =
      apply (zfFinSeq (m + ext) fun t ↦
        if t.val < m then apply (zfFinSeq m fun j ↦ apply x (zfNat (σ j).val)) (zfNat t.val)
        else apply z (zfNat (t.val - m))) (zfNat s.val)
    rw [tuple_apply (i := ⟨(σ ⟨s.val, hlt⟩).val, by omega⟩),
      ite_eq_left (by dsimp; exact (σ ⟨s.val, hlt⟩).isLt),
      tuple_apply (i := s), ite_eq_left hlt,
      tuple_apply (i := ⟨s.val, hlt⟩)]
  · rw [dite_eq_right hlt]
    change apply (zfFinSeq (N + ext) fun t ↦
      if t.val < N then apply x (zfNat t.val) else apply z (zfNat (t.val - N)))
      (zfNat (N + (s.val - m))) =
      apply (zfFinSeq (m + ext) fun t ↦
        if t.val < m then apply (zfFinSeq m fun j ↦ apply x (zfNat (σ j).val)) (zfNat t.val)
        else apply z (zfNat (t.val - m))) (zfNat s.val)
    rw [tuple_apply (i := ⟨N + (s.val - m), by omega⟩), ite_eq_right (by dsimp; omega),
      tuple_apply (i := s), ite_eq_right hlt]
    congr 1; congr 1; dsimp; omega

/-- Helper: `tuples V X N` is inhabited when `X` is nonempty. -/
theorem reindexTuple_fn_eq (hx : X ∈ V) {m N : ℕ} (σ : Fin m → Fin N) {x : ZFSet.{u}}
    (hxt : x ∈ tuples V X (zfNat N)) :
    reindexTuple N m σ x = zfFinSeq m fun i ↦ apply x (zfNat (σ i).val) := by
  have hsub : (zfFinSeq m fun i ↦ apply x (zfNat (σ i).val)) ∈ tuples V X (zfNat m) :=
    (mem_tuples hx (zfNat_mem_omega m)).mpr (tuple_func fun i ↦
      apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega N)).mp hxt) (index_mem (σ i)))
  refine func_ext ((mem_tuples hx (zfNat_mem_omega m)).mp (reindexTuple_mem_tuples hx σ hxt))
    ((mem_tuples hx (zfNat_mem_omega m)).mp hsub) fun i hi ↦ ?_
  obtain ⟨s, rfl⟩ := index_cases hi
  rw [apply_reindexTuple σ x s, tuple_apply (i := s)]

/-! ### 2. `ZFSet`-level encoding of literals and finite conjunctions -/

/-- A `ZFSet`-level literal is a pair `(negFlag, (k, (R, σ)))` where:
- `negFlag ∈ zfNat 2` (`0` = positive `R`, `1` = complement `neg _ R`),
- `k ∈ ω`, `R ∈ borel V X (zfNat (r + k + ext))`,
- `σ ∈ funsIn V (zfNat (r + k)) (zfNat N)`. -/
def isLitZF (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (r ext : ℕ) (N lit : ZFSet.{u}) : Prop :=
  ∃ flag ∈ zfNat.{u} 2, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V, ∃ σ ∈ V,
    lit = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ)) ∧
    R ∈ borel V X (ordAdd (ordAdd (zfNat r) k) (zfNat ext)) ∧
    σ ∈ funsIn V (ordAdd (zfNat r) k) N

/-- Interpret a `ZFSet`-level literal into `borel V X (zfNat (N + ext))`. -/
def evalLitZF (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (r ext : ℕ) (N lit : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦
    ∃ flag ∈ zfNat.{u} 2, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V, ∃ σ ∈ V,
      lit = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ)) ∧
      ∃ s ∈ tuples V X (ordAdd (ordAdd (zfNat r) k) (zfNat ext)),
        (∀ i ∈ ordAdd (zfNat r) k, apply s i = apply t (apply σ i)) ∧
        (∀ j ∈ zfNat ext, apply s (ordAdd (ordAdd (zfNat r) k) j) = apply t (ordAdd N j)) ∧
        ((flag = zfNat 0 ∧ s ∈ R) ∨ (flag = zfNat 1 ∧ s ∉ R)))
    (tuples V X (ordAdd N (zfNat ext)))

/-- Exact semantics of `evalLitZF` on `zfNat` arguments. -/
theorem evalLitZF_eq_liftLiteral (hx : X ∈ V) {r ext N k : ℕ}
    {flag : ℕ} (hfl : flag < 2) {R : ZFSet.{u}} (hRm : R ∈ V)
    (σ : Fin (r + k) → Fin N) :
    let σzf := zfFinSeq (r + k) fun i ↦ zfNat (σ i).val
    evalLitZF V X r ext (zfNat N) (ZFSet.pair (zfNat flag) (ZFSet.pair (zfNat k)
      (ZFSet.pair R σzf))) =
    if flag = 0 then liftLiteral V X (r + k) N ext σ R
    else neg (tuples V X (zfNat (N + ext))) (liftLiteral V X (r + k) N ext σ R) := by
  intro σzf
  have hσzf_m : σzf ∈ V := by
    have hfin : ∀ (m : ℕ) (f : Fin m → ZFSet.{u}), (∀ i, f i ∈ V) → zfFinSeq m f ∈ V := by
      intro m
      induction m with
      | zero => intro _ _; exact empty_mem V
      | succ m ih =>
        intro f hf
        exact insert_mem (pair_mem (zfNat_mem_V11 m) (hf (Fin.last m)))
          (ih (fun i ↦ f i.castSucc) fun i ↦ hf i.castSucc)
    exact hfin (r + k) (fun i ↦ zfNat (σ i).val) fun i ↦ zfNat_mem_V11 (σ i).val
  have hσ_app : ∀ i : Fin (r + k), apply σzf (zfNat i.val) = zfNat (σ i).val :=
    fun i ↦ tuple_apply (fun j ↦ zfNat (σ j).val) i
  refine ZFSet.ext fun t ↦ ?_
  have hre_iff : ∀ (ht : t ∈ tuples V X (zfNat (N + ext))) (s : ZFSet.{u}),
      (s ∈ tuples V X (zfNat (r + k + ext)) ∧
        (∀ i ∈ zfNat (r + k), apply s i = apply t (apply σzf i)) ∧
        (∀ j ∈ zfNat ext, apply s (ordAdd (zfNat (r + k)) j) = apply t (ordAdd (zfNat N) j))) ↔
      s = reindexTuple (N + ext) (r + k + ext) (extSubst (r + k) N ext σ) t := by
    intro ht s
    have hrm := reindexTuple_mem_tuples hx (extSubst (r + k) N ext σ) ht
    constructor
    · rintro ⟨hsT, h1, h2⟩
      refine func_ext ((mem_tuples hx (zfNat_mem_omega (r + k + ext))).mp hsT)
        ((mem_tuples hx (zfNat_mem_omega (r + k + ext))).mp hrm) fun i hi ↦ ?_
      obtain ⟨u, rfl⟩ := index_cases hi
      rw [apply_reindexTuple (extSubst (r + k) N ext σ) t u]
      dsimp only [extSubst]
      by_cases hlt : u.val < r + k
      · rw [dite_eq_left hlt]
        have := h1 (zfNat u.val) (index_mem (⟨u.val, hlt⟩ : Fin (r + k)))
        rwa [hσ_app ⟨u.val, hlt⟩] at this
      · rw [dite_eq_right hlt]
        have := h2 (zfNat (u.val - (r + k))) (index_mem (⟨u.val - (r + k), by omega⟩ : Fin ext))
        rw [ordAdd_zfNat, ordAdd_zfNat, show r + k + (u.val - (r + k)) = u.val by omega] at this
        exact this
    · rintro rfl
      refine ⟨hrm, fun i hi ↦ ?_, fun j hj ↦ ?_⟩
      · obtain ⟨u, rfl⟩ := index_cases hi
        rw [hσ_app u, apply_reindexTuple (extSubst (r + k) N ext σ) t ⟨u.val, by omega⟩]
        dsimp only [extSubst]; rw [dite_eq_left u.isLt]
      · obtain ⟨u, rfl⟩ := index_cases hj
        rw [ordAdd_zfNat, ordAdd_zfNat,
          apply_reindexTuple (extSubst (r + k) N ext σ) t ⟨r + k + u.val, by omega⟩]
        dsimp only [extSubst]; rw [dite_eq_right (by omega : ¬ r + k + u.val < r + k)]
        congr 1; congr 1; dsimp; omega
  rw [evalLitZF, ordAdd_zfNat, ZFSet.mem_sep]
  split_ifs with h0
  · subst h0
    simp only [liftLiteral, ZFSet.mem_sep]
    refine and_congr_right fun ht ↦ ⟨?_, ?_⟩
    · rintro ⟨f, _, k', _, R', _, σ', _, hpe, s, hsT, h1, h2, hor⟩
      obtain ⟨hf, hp1⟩ := ZFSet.pair_inj.mp hpe
      obtain ⟨hk, hp2⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      subst hk hf
      rw [ordAdd_zfNat, ordAdd_zfNat] at hsT
      rw [ordAdd_zfNat] at h1
      have hseq := (hre_iff ht s).mp ⟨hsT, h1, by simpa only [ordAdd_zfNat] using h2⟩
      subst hseq
      rcases hor with ⟨_, hmem⟩ | ⟨h10, _⟩
      · exact hmem
      · exact (zfNat_ne_of_ne (by decide : (0 : ℕ) ≠ 1) h10).elim
    · intro hmem
      have hre := (hre_iff ht _).mpr rfl
      refine ⟨zfNat 0, zfNat_mem_iff.mpr (by omega), zfNat k, zfNat_mem_omega k,
        R, hRm, σzf, hσzf_m, rfl,
        reindexTuple (N + ext) (r + k + ext) (extSubst (r + k) N ext σ) t,
        by rw [ordAdd_zfNat, ordAdd_zfNat]; exact hre.1,
        by rw [ordAdd_zfNat]; exact hre.2.1,
        by rw [ordAdd_zfNat]; exact hre.2.2, .inl ⟨rfl, hmem⟩⟩
  · have h1 : flag = 1 := by omega
    subst h1
    simp only [mem_neg, liftLiteral, ZFSet.mem_sep]
    refine and_congr_right fun ht ↦ ⟨?_, ?_⟩
    · rintro ⟨f, _, k', _, R', _, σ', _, hpe, s, hsT, h1', h2', hor⟩
      obtain ⟨hf, hp1⟩ := ZFSet.pair_inj.mp hpe
      obtain ⟨hk, hp2⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      subst hk hf
      rw [ordAdd_zfNat, ordAdd_zfNat] at hsT
      rw [ordAdd_zfNat] at h1'
      have hseq := (hre_iff ht s).mp ⟨hsT, h1', by simpa only [ordAdd_zfNat] using h2'⟩
      subst hseq
      rcases hor with ⟨h01, _⟩ | ⟨_, hnmem⟩
      · exact (zfNat_ne_of_ne (by decide : (1 : ℕ) ≠ 0) h01).elim
      · exact fun ⟨_, hm⟩ ↦ hnmem hm
    · intro hnot
      have hre := (hre_iff ht _).mpr rfl
      refine ⟨zfNat 1, zfNat_mem_iff.mpr (by omega), zfNat k, zfNat_mem_omega k,
        R, hRm, σzf, hσzf_m, rfl,
        reindexTuple (N + ext) (r + k + ext) (extSubst (r + k) N ext σ) t,
        by rw [ordAdd_zfNat, ordAdd_zfNat]; exact hre.1,
        by rw [ordAdd_zfNat]; exact hre.2.1,
        by rw [ordAdd_zfNat]; exact hre.2.2,
        .inr ⟨rfl, fun hm ↦ hnot ⟨ht, hm⟩⟩⟩

/-- `evalLitZF` evaluates inside `V` and is definable uniformly in `(N, lit, E)`. -/
theorem evalLitZF_mem (hx : X ∈ V) (r ext : ℕ) {N lit : ZFSet.{u}}
    (hNm : N ∈ V) (hlm : lit ∈ V) :
    evalLitZF V X r ext N lit ∈ V := by
  have _ : zfNat.{u} r ∈ V := zfNat_mem_V11 r
  have _ : zfNat.{u} ext ∈ V := zfNat_mem_V11 ext
  have _ : zfNat.{u} 0 ∈ V := zfNat_mem_V11 0
  have _ : zfNat.{u} 1 ∈ V := zfNat_mem_V11 1
  have _ : zfNat.{u} 2 ∈ V := zfNat_mem_V11 2
  have _ : ZFSet.omega.{u} ∈ V := omega_mem
  have _ := hNm; have _ := hlm
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have hT := def_tuples_eq hx
  have hdef_body : Definable1 V fun t ↦
      ∃ flag ∈ zfNat.{u} 2, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V, ∃ σ ∈ V,
        lit = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ)) ∧
        ∃ rk ∈ V, rk = ordAdd (zfNat r) k ∧
        ∃ rke ∈ V, rke = ordAdd rk (zfNat ext) ∧
        ∃ Trke ∈ V, Trke = tuples V X rke ∧
        ∃ s ∈ Trke,
          (∀ i ∈ rk, ∃ j ∈ V, j = apply σ i ∧ apply s i = apply t j) ∧
          (∀ j ∈ zfNat ext, ∃ w₁ ∈ V, w₁ = ordAdd rk j ∧
            ∃ w₂ ∈ V, w₂ = ordAdd N j ∧ apply s w₁ = apply t w₂) ∧
          ((flag = zfNat 0 ∧ s ∈ R) ∨ (flag = zfNat 1 ∧ s ∉ R)) := by
    zfdef [hadd, hadd_m, hT, def_app (V := V), app_mem (V := V)]
  have hEq : evalLitZF V X r ext N lit = ZFSet.sep (fun t ↦
      ∃ flag ∈ zfNat.{u} 2, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V, ∃ σ ∈ V,
        lit = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ)) ∧
        ∃ rk ∈ V, rk = ordAdd (zfNat r) k ∧
        ∃ rke ∈ V, rke = ordAdd rk (zfNat ext) ∧
        ∃ Trke ∈ V, Trke = tuples V X rke ∧
        ∃ s ∈ Trke,
          (∀ i ∈ rk, ∃ j ∈ V, j = apply σ i ∧ apply s i = apply t j) ∧
          (∀ j ∈ zfNat ext, ∃ w₁ ∈ V, w₁ = ordAdd rk j ∧
            ∃ w₂ ∈ V, w₂ = ordAdd N j ∧ apply s w₁ = apply t w₂) ∧
          ((flag = zfNat 0 ∧ s ∈ R) ∨ (flag = zfNat 1 ∧ s ∉ R)))
      (tuples V X (ordAdd N (zfNat ext))) := ZFSet.ext fun t ↦ by
    simp only [evalLitZF, ZFSet.mem_sep]
    refine and_congr_right fun _ ↦
      exists_congr fun flag ↦ and_congr_right fun _ ↦
      exists_congr fun k ↦ and_congr_right fun hk ↦
      exists_congr fun R ↦ and_congr_right fun _ ↦
      exists_congr fun σ ↦ and_congr_right fun hσm ↦
      and_congr_right fun _ ↦ ?_
    have hrkm := hadd_m _ (zfNat_mem_V11 r) _ (TransitiveModel.trans omega_mem hk)
    have hrkem := hadd_m _ hrkm _ (zfNat_mem_V11 ext)
    constructor
    · rintro ⟨s, hsT, h1, h2, hor⟩
      exact ⟨_, hrkm, rfl, _, hrkem, rfl, _, tuples_mem _ hx _ hrkem, rfl, s, hsT,
        fun i hi ↦ ⟨_, app_mem _ hσm _ (TransitiveModel.trans hrkm hi), rfl, h1 i hi⟩,
        fun j hj ↦ ⟨_, hadd_m _ hrkm _ (TransitiveModel.trans (zfNat_mem_V11 ext) hj), rfl,
          _, hadd_m _ hNm _ (TransitiveModel.trans (zfNat_mem_V11 ext) hj), rfl, h2 j hj⟩, hor⟩
    · rintro ⟨_, -, rfl, _, -, rfl, _, -, rfl, s, hsT, h1, h2, hor⟩
      exact ⟨s, hsT,
        fun i hi ↦ by obtain ⟨_, -, rfl, he⟩ := h1 i hi; exact he,
        fun j hj ↦ by obtain ⟨_, -, rfl, _, -, rfl, he⟩ := h2 j hj; exact he, hor⟩
  rw [hEq]
  exact sep_mem_of_definable hdef_body (tuples_mem _ hx _ (hadd_m _ hNm _ (zfNat_mem_V11 ext)))

/-- Uniform definability of `E = evalLitZF V X r ext N lit`. -/
theorem def_evalLitZF (hx : X ∈ V) (r ext : ℕ) :
    Definable3 V fun E N lit ↦ E = evalLitZF V X r ext N lit := by
  have _ : zfNat.{u} r ∈ V := zfNat_mem_V11 r
  have _ : zfNat.{u} ext ∈ V := zfNat_mem_V11 ext
  have _ : zfNat.{u} 0 ∈ V := zfNat_mem_V11 0
  have _ : zfNat.{u} 1 ∈ V := zfNat_mem_V11 1
  have _ : zfNat.{u} 2 ∈ V := zfNat_mem_V11 2
  have _ : ZFSet.omega.{u} ∈ V := omega_mem
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have hT := def_tuples_eq hx
  have hdef : Definable3 V fun E N lit ↦
      ∃ Ne ∈ V, Ne = ordAdd N (zfNat ext) ∧
      ∃ TNe ∈ V, TNe = tuples V X Ne ∧
      ∀ t ∈ V, t ∈ E ↔ t ∈ TNe ∧
        ∃ flag ∈ zfNat.{u} 2, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V, ∃ σ ∈ V,
          lit = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ)) ∧
          ∃ rk ∈ V, rk = ordAdd (zfNat r) k ∧
          ∃ rke ∈ V, rke = ordAdd rk (zfNat ext) ∧
          ∃ Trke ∈ V, Trke = tuples V X rke ∧
          ∃ s ∈ Trke,
            (∀ i ∈ rk, ∃ j ∈ V, j = apply σ i ∧ apply s i = apply t j) ∧
            (∀ j ∈ zfNat ext, ∃ w₁ ∈ V, w₁ = ordAdd rk j ∧
              ∃ w₂ ∈ V, w₂ = ordAdd N j ∧ apply s w₁ = apply t w₂) ∧
            ((flag = zfNat 0 ∧ s ∈ R) ∨ (flag = zfNat 1 ∧ s ∉ R)) := by
    zfdef [hadd, hadd_m, hT, def_app (V := V), app_mem (V := V)]
  exact hdef.of_iff fun ρ hρ ↦ by
    have hEm := evalLitZF_mem hx r ext (hρ 1) (hρ 2)
    have hiff : ∀ t,
        (∃ flag ∈ zfNat.{u} 2, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V, ∃ σ ∈ V,
          ρ 2 = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ)) ∧
          ∃ rk ∈ V, rk = ordAdd (zfNat r) k ∧
          ∃ rke ∈ V, rke = ordAdd rk (zfNat ext) ∧
          ∃ Trke ∈ V, Trke = tuples V X rke ∧
          ∃ s ∈ Trke,
            (∀ i ∈ rk, ∃ j ∈ V, j = apply σ i ∧ apply s i = apply t j) ∧
            (∀ j ∈ zfNat ext, ∃ w₁ ∈ V, w₁ = ordAdd rk j ∧
              ∃ w₂ ∈ V, w₂ = ordAdd (ρ 1) j ∧ apply s w₁ = apply t w₂) ∧
            ((flag = zfNat 0 ∧ s ∈ R) ∨ (flag = zfNat 1 ∧ s ∉ R))) ↔
        (∃ flag ∈ zfNat.{u} 2, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V, ∃ σ ∈ V,
          ρ 2 = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ)) ∧
          ∃ s ∈ tuples V X (ordAdd (ordAdd (zfNat r) k) (zfNat ext)),
            (∀ i ∈ ordAdd (zfNat r) k, apply s i = apply t (apply σ i)) ∧
            (∀ j ∈ zfNat ext, apply s (ordAdd (ordAdd (zfNat r) k) j) =
              apply t (ordAdd (ρ 1) j)) ∧
            ((flag = zfNat 0 ∧ s ∈ R) ∨ (flag = zfNat 1 ∧ s ∉ R))) := fun t ↦
      exists_congr fun flag ↦ and_congr_right fun _ ↦
      exists_congr fun k ↦ and_congr_right fun hk ↦
      exists_congr fun R ↦ and_congr_right fun _ ↦
      exists_congr fun σ ↦ and_congr_right fun hσm ↦
      and_congr_right fun _ ↦ by
        have hrkm := hadd_m _ (zfNat_mem_V11 r) _ (TransitiveModel.trans omega_mem hk)
        have hrkem := hadd_m _ hrkm _ (zfNat_mem_V11 ext)
        exact ⟨fun ⟨_, _, rfl, _, _, rfl, _, _, rfl, s, hsT, h1, h2, hor⟩ ↦
          ⟨s, hsT, fun i hi ↦ by obtain ⟨_, _, rfl, he⟩ := h1 i hi; exact he,
            fun j hj ↦ by obtain ⟨_, _, rfl, _, _, rfl, he⟩ := h2 j hj; exact he, hor⟩,
          fun ⟨s, hsT, h1, h2, hor⟩ ↦
          ⟨_, hrkm, rfl, _, hrkem, rfl, _, tuples_mem _ hx _ hrkem, rfl, s, hsT,
            fun i hi ↦ ⟨_, app_mem _ hσm _ (TransitiveModel.trans hrkm hi), rfl, h1 i hi⟩,
            fun j hj ↦ ⟨_, hadd_m _ hrkm _ (TransitiveModel.trans (zfNat_mem_V11 ext) hj), rfl,
              _, hadd_m _ (hρ 1) _ (TransitiveModel.trans (zfNat_mem_V11 ext) hj), rfl, h2 j hj⟩,
            hor⟩⟩
    constructor
    · rintro ⟨_, -, rfl, _, -, rfl, hall⟩
      refine ZFSet.ext fun t ↦ ?_
      by_cases htm : t ∈ V
      · rw [hall t htm, evalLitZF, ZFSet.mem_sep, hiff t]
      · exact ⟨fun h1 ↦ (htm (TransitiveModel.trans (hρ 0) h1)).elim,
          fun h1 ↦ (htm (TransitiveModel.trans hEm h1)).elim⟩
    · intro he
      exact ⟨_, hadd_m _ (hρ 1) _ (zfNat_mem_V11 ext), rfl,
        _, tuples_mem _ hx _ (hadd_m _ (hρ 1) _ (zfNat_mem_V11 ext)), rfl,
        fun t _ ↦ by rw [he, evalLitZF, ZFSet.mem_sep, hiff t]⟩

/-- Evaluate a finite sequence `seq : ZFSet` (length `len ∈ ω`) of literals
into their intersection inside `tuples V X (zfNat (N + ext))`. -/
def evalConjZF (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (r ext : ℕ) (N len seq : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∀ j ∈ len, t ∈ evalLitZF V X r ext N (apply seq j))
    (tuples V X (ordAdd N (zfNat ext)))

/-- `evalConjZF` belongs to `V`. -/
theorem evalConjZF_mem (hx : X ∈ V) (r ext : ℕ) {N len seq : ZFSet.{u}}
    (hNm : N ∈ V) (hlm : len ∈ V) (hsm : seq ∈ V) :
    evalConjZF V X r ext N len seq ∈ V := by
  have _ : zfNat.{u} ext ∈ V := zfNat_mem_V11 ext
  have _ := hNm; have _ := hlm; have _ := hsm
  have hev := def_evalLitZF hx r ext
  have hev' : DefinablePred V fun ρ ↦
      ρ 0 = evalLitZF V X r ext (ρ 1) (ρ 2) :=
    (hev.reindex fun | 0 => 0 | 1 => 1 | _ => 2).of_iff fun _ _ ↦ Iff.rfl
  have hevm : ∀ l ∈ V, evalLitZF V X r ext N l ∈ V := fun _ hl ↦ evalLitZF_mem hx r ext hNm hl
  have hdef : Definable1 V fun t ↦
      ∀ j ∈ len, ∃ l ∈ V, l = apply seq j ∧
        ∃ E ∈ V, E = evalLitZF V X r ext N l ∧ t ∈ E := by
    have hev2 : DefinablePred V fun ρ ↦
        ρ 0 = evalLitZF V X r ext N (ρ 1) := by
      have _ := hNm
      have h : Definable2 V fun E l ↦ ∃ N₀ ∈ V, N₀ = N ∧ E = evalLitZF V X r ext N₀ l := by
        zfdef [hev]
      exact (h.of_iff fun ρ _ ↦ ⟨fun ⟨_, _, he, hE⟩ ↦ he ▸ hE, fun hE ↦ ⟨N, hNm, rfl, hE⟩⟩)
    zfdef [def_app (V := V), app_mem (V := V), hev2]
  have hEq : evalConjZF V X r ext N len seq = ZFSet.sep (fun t ↦
      ∀ j ∈ len, ∃ l ∈ V, l = apply seq j ∧
        ∃ E ∈ V, E = evalLitZF V X r ext N l ∧ t ∈ E)
      (tuples V X (ordAdd N (zfNat ext))) := ZFSet.ext fun t ↦ by
    simp only [evalConjZF, ZFSet.mem_sep]
    exact and_congr_right fun _ ↦ forall_congr' fun j ↦ imp_congr_right fun hj ↦
      ⟨fun hm ↦ ⟨_, app_mem _ hsm _ (TransitiveModel.trans hlm hj), rfl,
        _, hevm _ (app_mem _ hsm _ (TransitiveModel.trans hlm hj)), rfl, hm⟩,
       fun ⟨_, _, rfl, _, _, rfl, hm⟩ ↦ hm⟩
  rw [hEq]
  exact sep_mem_of_definable hdef (tuples_mem _ hx _ (ordAdd_mem hNm (zfNat_mem_V11 ext)))

/-- Uniform definability of `C = evalConjZF V X r ext N len seq`. -/
theorem def_evalConjZF (hx : X ∈ V) (r ext : ℕ) :
    DefinablePred V fun ρ ↦
      ρ 0 = evalConjZF V X r ext (ρ 1) (ρ 2) (ρ 3) := by
  have _ : zfNat.{u} ext ∈ V := zfNat_mem_V11 ext
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have hT := def_tuples_eq hx
  have hev := def_evalLitZF hx r ext
  have hev' : DefinablePred V fun ρ ↦ ρ 0 = evalLitZF V X r ext (ρ 5) (ρ 1) :=
    (hev.reindex fun | 0 => 0 | 1 => 5 | _ => 1).of_iff fun _ _ ↦ Iff.rfl
  have hdef : DefinablePred V fun ρ ↦
      ∃ Ne ∈ V, Ne = ordAdd (ρ 1) (zfNat ext) ∧
      ∃ TNe ∈ V, TNe = tuples V X Ne ∧
      ∀ t ∈ V, t ∈ ρ 0 ↔ t ∈ TNe ∧
        ∀ j ∈ ρ 2, ∃ l ∈ V, l = apply (ρ 3) j ∧
          ∃ E ∈ V, E = evalLitZF V X r ext (ρ 1) l ∧ t ∈ E := by
    have hbody : DefinablePred V fun ρ ↦
        ∀ j ∈ ρ 5, ∃ l ∈ V, l = apply (ρ 6) j ∧
          ∃ E ∈ V, E = evalLitZF V X r ext (ρ 4) l ∧ ρ 0 ∈ E := by
      have he2 : DefinablePred V fun ρ ↦ ρ 0 = evalLitZF V X r ext (ρ 7) (ρ 1) :=
        (hev.reindex fun | 0 => 0 | 1 => 7 | _ => 1).of_iff fun _ _ ↦ Iff.rfl
      zfdef [def_app (V := V), app_mem (V := V), he2]
    zfdef [hadd, hadd_m, hT, hbody]
  exact hdef.of_iff fun ρ hρ ↦ by
    have hCm := evalConjZF_mem hx r ext (hρ 1) (hρ 2) (hρ 3)
    have hiff : ∀ t,
        (∀ j ∈ ρ 2, ∃ l ∈ V, l = apply (ρ 3) j ∧
          ∃ E ∈ V, E = evalLitZF V X r ext (ρ 1) l ∧ t ∈ E) ↔
        (∀ j ∈ ρ 2, t ∈ evalLitZF V X r ext (ρ 1) (apply (ρ 3) j)) := fun _ ↦
      forall_congr' fun j ↦ imp_congr_right fun hj ↦
        ⟨fun ⟨_, _, rfl, _, _, rfl, hm⟩ ↦ hm,
         fun hm ↦ ⟨_, app_mem _ (hρ 3) _ (TransitiveModel.trans (hρ 2) hj), rfl,
           _, evalLitZF_mem hx r ext (hρ 1)
             (app_mem _ (hρ 3) _ (TransitiveModel.trans (hρ 2) hj)), rfl, hm⟩⟩
    constructor
    · rintro ⟨_, -, rfl, _, -, rfl, hall⟩
      refine ZFSet.ext fun t ↦ ?_
      by_cases htm : t ∈ V
      · rw [hall t htm, evalConjZF, ZFSet.mem_sep, hiff t]
      · exact ⟨fun h1 ↦ (htm (TransitiveModel.trans (hρ 0) h1)).elim,
          fun h1 ↦ (htm (TransitiveModel.trans hCm h1)).elim⟩
    · intro he
      exact ⟨_, hadd_m _ (hρ 1) _ (zfNat_mem_V11 ext), rfl,
        _, tuples_mem _ hx _ (hadd_m _ (hρ 1) _ (zfNat_mem_V11 ext)), rfl,
        fun t _ ↦ by rw [he, evalConjZF, ZFSet.mem_sep, hiff t]⟩

/-! ### 3. Countability of literals, tests, and the hitting set `D` -/

/-- A `ZFSet`-level test code is a pair `(N, (len, seq))` where `N, len ∈ ω`
and `seq ∈ funsIn V len (litPool)`. -/
def isTestCode (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (r _ext : ℕ) (𝒞𝒜 : ZFSet.{u}) (tc : ZFSet.{u}) : Prop :=
  ∃ N ∈ ZFSet.omega.{u}, ∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ V,
    tc = ZFSet.pair N (ZFSet.pair len seq) ∧
    ZFSet.IsFunc len (ZFSet.sep (fun l ↦
      ∃ flag ∈ zfNat.{u} 2, ∃ p ∈ 𝒞𝒜, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V,
        p = ZFSet.pair k R ∧ ∃ σ ∈ funsIn V (ordAdd (zfNat r) k) N,
        l = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ)))
      (ZFSet.prod (zfNat.{u} 2) (ZFSet.prod ZFSet.omega.{u}
        (ZFSet.prod (powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)))
          (powersetIn V (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})))))) seq

/-- Every finite conjunction `evalConjZF` of literals from `𝒞𝒜` lies in
`borel V X (zfNat (N + ext))`. -/
theorem evalConjZF_borel (hx : X ∈ V) (r ext : ℕ) {𝒞𝒜 : ZFSet.{u}}
    (h𝒞𝒜 : ∀ p ∈ 𝒞𝒜, ∃ k : ℕ, ∃ R ∈ borel V X (zfNat (r + k + ext)),
      p = ZFSet.pair (zfNat k) R)
    {N len : ℕ} {seq : ZFSet.{u}}
    (hseq_f : ZFSet.IsFunc (zfNat len)
      (ZFSet.sep (fun l ↦
        ∃ flag ∈ zfNat.{u} 2, ∃ p ∈ 𝒞𝒜, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V,
          p = ZFSet.pair k R ∧ ∃ σ ∈ funsIn V (ordAdd (zfNat r) k) (zfNat N),
          l = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ)))
        (ZFSet.prod (zfNat.{u} 2) (ZFSet.prod ZFSet.omega.{u}
          (ZFSet.prod (powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)))
            (powersetIn V (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})))))) seq) :
    evalConjZF V X r ext (zfNat N) (zfNat len) seq ∈ borel V X (zfNat (N + ext)) := by
  have hlit_b : ∀ j : ℕ, j < len →
      evalLitZF V X r ext (zfNat N) (apply seq (zfNat j)) ∈ borel V X (zfNat (N + ext)) := by
    intro j hj
    have hl := apply_mem_codomain hseq_f (zfNat_mem_iff.mpr hj)
    obtain ⟨-, flag, hfl, p, hp, k, hk, R, hRm, hpe, σ, hσf, heq⟩ := ZFSet.mem_sep.mp hl
    obtain ⟨k', R', hR'b, hpe'⟩ := h𝒞𝒜 p hp
    obtain ⟨hke, hRe⟩ := ZFSet.pair_inj.mp (hpe.symm.trans hpe')
    subst hke hRe
    obtain ⟨f, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hfl)
    have hf2 : f < 2 := zfNat_mem_iff.mp hfl
    rw [ordAdd_zfNat] at hσf
    have hσf' := ((mem_funsIn (zfNat_mem_V11 (r + k')) (zfNat_mem_V11 N)).mp hσf).2
    let σfn : Fin (r + k') → Fin N := fun i ↦
      have hm := apply_mem_codomain hσf' (index_mem i)
      ⟨(mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega N) hm)).choose,
        zfNat_mem_iff.mp ((mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega N) hm)).choose_spec ▸ hm)⟩
    have hσeq : σ = zfFinSeq (r + k') fun i ↦ zfNat (σfn i).val :=
      func_ext hσf' (tuple_func fun i ↦ index_mem (σfn i)) fun i hi ↦ by
        obtain ⟨s, rfl⟩ := index_cases hi
        rw [tuple_apply (i := s)]
        exact (mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega N)
          (apply_mem_codomain hσf' hi))).choose_spec
    rw [heq, hσeq, evalLitZF_eq_liftLiteral hx hf2 hRm σfn]
    split_ifs
    · exact liftLiteral_borel hx (r + k') N ext σfn hR'b
    · exact (borel_closed hx (zfNat_mem_V11 (N + ext))).compl _
        (liftLiteral_borel hx (r + k') N ext σfn hR'b)
  have hfin : ∀ m : ℕ, m ≤ len →
      ZFSet.sep (fun t ↦ ∀ j : ℕ, j < m → t ∈ evalLitZF V X r ext (zfNat N) (apply seq (zfNat j)))
        (tuples V X (zfNat (N + ext))) ∈ borel V X (zfNat (N + ext)) := by
    intro m hm
    induction m with
    | zero =>
      convert tuples_mem_borel' hx (N + ext) using 1; ext t; simp
    | succ m ih =>
      have hEq : ZFSet.sep (fun t ↦ ∀ j : ℕ, j < m + 1 →
            t ∈ evalLitZF V X r ext (zfNat N) (apply seq (zfNat j)))
          (tuples V X (zfNat (N + ext))) =
          ZFSet.sep (fun t ↦ ∀ j : ℕ, j < m →
            t ∈ evalLitZF V X r ext (zfNat N) (apply seq (zfNat j)))
            (tuples V X (zfNat (N + ext))) ∩
          evalLitZF V X r ext (zfNat N) (apply seq (zfNat m)) := by
        ext t; simp only [ZFSet.mem_sep, ZFSet.mem_inter]
        constructor
        · rintro ⟨ht, h⟩
          exact ⟨⟨ht, fun j hj ↦ h j (by omega)⟩, h m (Nat.lt_succ_self m)⟩
        · rintro ⟨⟨ht, h⟩, hm'⟩
          refine ⟨ht, fun j hj ↦ ?_⟩
          rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.mp hj) with rfl | hlt
          · exact hm'
          · exact h j hlt
      rw [hEq]
      exact borel_inter hx (zfNat_mem_V11 (N + ext)) (ih (by omega)) (hlit_b m (by omega))
  have hEq : evalConjZF V X r ext (zfNat N) (zfNat len) seq =
      ZFSet.sep (fun t ↦ ∀ j : ℕ, j < len →
        t ∈ evalLitZF V X r ext (zfNat N) (apply seq (zfNat j)))
        (tuples V X (zfNat (N + ext))) := ZFSet.ext fun t ↦ by
    simp only [evalConjZF, ordAdd_zfNat, ZFSet.mem_sep]
    exact and_congr_right fun _ ↦
      ⟨fun h j hj ↦ h (zfNat j) (zfNat_mem_iff.mpr hj),
       fun h j hj ↦ by obtain ⟨i, rfl⟩ := index_cases hj; exact h i.val i.isLt⟩
  rw [hEq]; exact hfin len le_rfl

end TopologyByExample.Forcing.CaptureWideModels
