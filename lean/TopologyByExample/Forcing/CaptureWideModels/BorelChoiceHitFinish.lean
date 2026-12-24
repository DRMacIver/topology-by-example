/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceHitBase

/-!
# Final hitting-set and auxiliary `powersetAlg` base theorem

Completes `notes/forcing/eight-models/guides.md` lines 77–91:

1. `testPool`: internal countable set of finite conjunction codes `(len, seq)`
   of literals from `𝒞𝒜` at parameter arity `N ∈ ω`.
2. `posTestPool`: internal countable set of finite Boolean combinations of
   signed positivity tests `± alg.pos (N + 1) C_s` across all `N ∈ ω`.
3. `exists_hit_set_and_aux_base`: constructs the countable hitting set `D ⊆ X`
   and the countable internal `BorelReqFIP` base family `𝒞_D` for
   `powersetAlg V X D` at outer arity `r + 1`, exposing:
   - `avoidOuterSet V X r i` (`i : Fin r`),
   - `avoidInnerSet V X r`,
   - `preservePosSet alg r k lits` for every finite list `lits` of signed
     literals drawn from `𝒞𝒜`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_V14 (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-! ### 1. Internal countable `testPool` and `posTestPool` -/

/-- Ambient set containing every finite conjunction code `(len, seq)` of literals. -/
def testAmb (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod ZFSet.omega.{u} (powersetIn V (ZFSet.prod ZFSet.omega.{u} (litAmb V X)))

/-- `testAmb V X ∈ V`. -/
theorem testAmb_mem (hx : X ∈ V) : testAmb V X ∈ V :=
  prod_mem omega_mem (powersetIn_mem (prod_mem omega_mem (litAmb_mem hx)))

/-- Internal set of all finite conjunction codes `(len, seq)` of literals in
`litPool V X r 𝒞𝒜 N`. -/
def testPool (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (r : ℕ) (𝒞𝒜 N : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ len ∈ ZFSet.omega.{u},
    ∃ seq ∈ funsIn V len (litPool V X r 𝒞𝒜 N), p = ZFSet.pair len seq)
    (testAmb V X)

/-- `testPool` belongs to `V` and is countable in `V`. -/
theorem testPool_mem_countable (hx : X ∈ V) (r : ℕ)
    {𝒞𝒜 N : ZFSet.{u}} (h𝒞𝒜m : 𝒞𝒜 ∈ V) (h𝒞𝒜cnt : IsCountableIn V 𝒞𝒜)
    (h𝒞𝒜sub : ∀ p ∈ 𝒞𝒜, ∃ k : ℕ, ∃ R ∈
      powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)), p = ZFSet.pair (zfNat k) R)
    (hNω : N ∈ ZFSet.omega.{u}) :
    testPool V X r 𝒞𝒜 N ∈ V ∧ IsCountableIn V (testPool V X r 𝒞𝒜 N) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨hLm, hLc⟩ := litPool_mem_countable hx r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜sub hNω
  have hsub : testPool V X r 𝒞𝒜 N =
      ZFSet.sep (fun p ↦ ∃ len ∈ ZFSet.omega.{u},
        ∃ seq ∈ funsIn V len (litPool V X r 𝒞𝒜 N), p = ZFSet.pair len seq)
        (ZFSet.prod ZFSet.omega.{u}
          (ZFSet.powerset (ZFSet.prod ZFSet.omega.{u} (litPool V X r 𝒞𝒜 N)))) :=
    ZFSet.ext fun p ↦ by
      simp only [testPool, testAmb, ZFSet.mem_sep, ZFSet.mem_prod, ZFSet.mem_powerset]
      constructor
      · rintro ⟨_, len, hlen, seq, hseq, rfl⟩
        obtain ⟨-, hsf⟩ := (mem_funsIn (TransitiveModel.trans hω hlen) hLm).mp hseq
        exact ⟨⟨len, hlen, seq, fun z hz ↦ by
          obtain ⟨i, hi, l, hl, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hlen hi, hl⟩, rfl⟩,
          len, hlen, seq, hseq, rfl⟩
      · rintro ⟨_, len, hlen, seq, hseq, rfl⟩
        obtain ⟨hsm, hsf⟩ := (mem_funsIn (TransitiveModel.trans hω hlen) hLm).mp hseq
        exact ⟨⟨len, hlen, seq, (mem_powersetIn (prod_mem hω (litAmb_mem hx))).mpr
          ⟨hsm, fun z hz ↦ by
            obtain ⟨i, hi, l, hl, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hz)
            exact ZFSet.pair_mem_prod.mpr
              ⟨isOrdinal_omega.isTransitive _ hlen hi, (ZFSet.mem_sep.mp hl).1⟩⟩, rfl⟩,
          len, hlen, seq, hseq, rfl⟩
  have hmem : testPool V X r 𝒞𝒜 N ∈ V := by
    have _ := hLm; have _ := hω
    have hdef : Definable1 V fun p ↦ ∃ len ∈ ZFSet.omega.{u},
        ∃ seq ∈ V, ZFSet.IsFunc len (litPool V X r 𝒞𝒜 N) seq ∧ p = ZFSet.pair len seq := by
      zfdef
    have hEq : testPool V X r 𝒞𝒜 N = ZFSet.sep (fun p ↦ ∃ len ∈ ZFSet.omega.{u},
        ∃ seq ∈ V, ZFSet.IsFunc len (litPool V X r 𝒞𝒜 N) seq ∧ p = ZFSet.pair len seq)
        (testAmb V X) := ZFSet.ext fun p ↦ by
      simp only [testPool, ZFSet.mem_sep]
      exact and_congr_right fun _ ↦ exists_congr fun len ↦ and_congr_right fun hlen ↦
        ⟨fun ⟨seq, hseq, he⟩ ↦ by
          obtain ⟨hsm, hsf⟩ := (mem_funsIn (TransitiveModel.trans hω hlen) hLm).mp hseq
          exact ⟨seq, hsm, hsf, he⟩,
         fun ⟨seq, hsm, hsf, he⟩ ↦
          ⟨seq, (mem_funsIn (TransitiveModel.trans hω hlen) hLm).mpr ⟨hsm, hsf⟩, he⟩⟩
    rw [hEq]; exact sep_mem_of_definable hdef (testAmb_mem hx)
  exact ⟨hmem, hsub ▸ isCountableIn_finSeqs_pair hLm hLc⟩

/-! ### 2. Signed positivity tests and hitting-set evaluation -/

/-- Uniform definability of `L = litPool V X r 𝒞𝒜 N` in `(L, N)`. -/
theorem def_litPool (hx : X ∈ V) (r : ℕ) {𝒞𝒜 : ZFSet.{u}} (h𝒞𝒜m : 𝒞𝒜 ∈ V) :
    Definable2 V fun L N ↦ L = litPool V X r 𝒞𝒜 N := by
  have _ := h𝒞𝒜m; have _ : zfNat.{u} r ∈ V := zfNat_mem_V14 r
  have _ : zfNat.{u} 2 ∈ V := zfNat_mem_V14 2
  have _ : ZFSet.omega.{u} ∈ V := omega_mem
  have _ := litAmb_mem hx
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have hdef : Definable2 V fun L N ↦ ∀ l ∈ V, l ∈ L ↔ l ∈ litAmb V X ∧
      ∃ flag ∈ zfNat.{u} 2, ∃ p ∈ 𝒞𝒜, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V,
        p = ZFSet.pair k R ∧ ∃ rk ∈ V, rk = ordAdd (zfNat r) k ∧
        ∃ σ ∈ V, ZFSet.IsFunc rk N σ ∧
        l = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ)) := by zfdef [hadd, hadd_m]
  exact hdef.of_iff fun ρ hρ ↦ by
    have hLm : litPool V X r 𝒞𝒜 (ρ 1) ∈ V := by
      have _ := hρ 1
      have hdef1 : Definable1 V fun l ↦
          ∃ flag ∈ zfNat.{u} 2, ∃ p ∈ 𝒞𝒜, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V,
            p = ZFSet.pair k R ∧ ∃ rk ∈ V, rk = ordAdd (zfNat r) k ∧
            ∃ σ ∈ V, ZFSet.IsFunc rk (ρ 1) σ ∧
            l = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ)) := by zfdef [hadd, hadd_m]
      have hEq : litPool V X r 𝒞𝒜 (ρ 1) = ZFSet.sep (fun l ↦
          ∃ flag ∈ zfNat.{u} 2, ∃ p ∈ 𝒞𝒜, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V,
            p = ZFSet.pair k R ∧ ∃ rk ∈ V, rk = ordAdd (zfNat r) k ∧
            ∃ σ ∈ V, ZFSet.IsFunc rk (ρ 1) σ ∧
            l = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ))) (litAmb V X) :=
        ZFSet.ext fun l ↦ by
          simp only [litPool, ZFSet.mem_sep]
          refine and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun k ↦ and_congr_right fun hk ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
          have hrkm := hadd_m _ (zfNat_mem_V14 r) _ (TransitiveModel.trans omega_mem hk)
          exact ⟨fun ⟨σ, hσ, he⟩ ↦ by
              obtain ⟨hσm, hσf⟩ := (mem_funsIn hrkm (hρ 1)).mp hσ
              exact ⟨_, hrkm, rfl, σ, hσm, hσf, he⟩,
            fun ⟨_, _, rfl, σ, hσm, hσf, he⟩ ↦
              ⟨σ, (mem_funsIn hrkm (hρ 1)).mpr ⟨hσm, hσf⟩, he⟩⟩
      rw [hEq]; exact sep_mem_of_definable hdef1 (litAmb_mem hx)
    have hiff : ∀ l, (∃ flag ∈ zfNat.{u} 2, ∃ p ∈ 𝒞𝒜, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V,
        p = ZFSet.pair k R ∧ ∃ rk ∈ V, rk = ordAdd (zfNat r) k ∧
        ∃ σ ∈ V, ZFSet.IsFunc rk (ρ 1) σ ∧
        l = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ))) ↔
        (∃ flag ∈ zfNat.{u} 2, ∃ p ∈ 𝒞𝒜, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V,
        p = ZFSet.pair k R ∧ ∃ σ ∈ funsIn V (ordAdd (zfNat r) k) (ρ 1),
        l = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ))) := fun _ ↦
      exists_congr fun _ ↦ and_congr_right fun _ ↦
      exists_congr fun _ ↦ and_congr_right fun _ ↦
      exists_congr fun k ↦ and_congr_right fun hk ↦
      exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ by
        have hrkm := hadd_m _ (zfNat_mem_V14 r) _ (TransitiveModel.trans omega_mem hk)
        exact ⟨fun ⟨_, _, rfl, σ, hσm, hσf, he⟩ ↦
          ⟨σ, (mem_funsIn hrkm (hρ 1)).mpr ⟨hσm, hσf⟩, he⟩,
          fun ⟨σ, hσ, he⟩ ↦ by
            obtain ⟨hσm, hσf⟩ := (mem_funsIn hrkm (hρ 1)).mp hσ
            exact ⟨_, hrkm, rfl, σ, hσm, hσf, he⟩⟩
    constructor
    · intro hall; refine ZFSet.ext fun l ↦ ?_
      by_cases hlm : l ∈ V
      · rw [hall l hlm, litPool, ZFSet.mem_sep, hiff l]
      · exact ⟨fun h1 ↦ (hlm (TransitiveModel.trans (hρ 0) h1)).elim,
          fun h1 ↦ (hlm (TransitiveModel.trans hLm h1)).elim⟩
    · intro he l _; rw [he, litPool, ZFSet.mem_sep, hiff l]

/-- Uniform definability of `P = testPool V X r 𝒞𝒜 N` in `(P, N)`. -/
theorem def_testPool (hx : X ∈ V) (r : ℕ) {𝒞𝒜 : ZFSet.{u}} (h𝒞𝒜m : 𝒞𝒜 ∈ V) :
    Definable2 V fun P N ↦ P = testPool V X r 𝒞𝒜 N := by
  have _ : ZFSet.omega.{u} ∈ V := omega_mem
  have _ := testAmb_mem hx
  have hlp := def_litPool hx r h𝒞𝒜m
  have hlp' : DefinablePred V fun ρ ↦ ρ 0 = litPool V X r 𝒞𝒜 (ρ 2) :=
    (hlp.reindex fun | 0 => 0 | _ => 2).of_iff fun _ _ ↦ Iff.rfl
  have hdef : Definable2 V fun P N ↦ ∃ L ∈ V, L = litPool V X r 𝒞𝒜 N ∧
      ∀ p ∈ V, p ∈ P ↔ p ∈ testAmb V X ∧
        ∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ V, ZFSet.IsFunc len L seq ∧
          p = ZFSet.pair len seq := by
    have hbody : DefinablePred V fun ρ ↦
        ∀ p ∈ V, p ∈ ρ 1 ↔ p ∈ testAmb V X ∧
          ∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ V, ZFSet.IsFunc len (ρ 0) seq ∧
            p = ZFSet.pair len seq := by zfdef
    have hlp0 : DefinablePred V fun ρ ↦ ρ 0 = litPool V X r 𝒞𝒜 (ρ 2) := hlp'
    exact (by zfdef [hlp0, hbody] : Definable2 V fun P N ↦
      ∃ L ∈ V, L = litPool V X r 𝒞𝒜 N ∧
        ∀ p ∈ V, p ∈ P ↔ p ∈ testAmb V X ∧
          ∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ V, ZFSet.IsFunc len L seq ∧
            p = ZFSet.pair len seq)
  exact hdef.of_iff fun ρ hρ ↦ by
    have hLm : litPool V X r 𝒞𝒜 (ρ 1) ∈ V := by
      have hdef1 : Definable1 V fun l ↦
          ∃ flag ∈ zfNat.{u} 2, ∃ p ∈ 𝒞𝒜, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V,
            p = ZFSet.pair k R ∧ ∃ rk ∈ V, rk = ordAdd (zfNat r) k ∧
            ∃ σ ∈ V, ZFSet.IsFunc rk (ρ 1) σ ∧
            l = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ)) := by
        have _ := h𝒞𝒜m; have _ : zfNat.{u} r ∈ V := zfNat_mem_V14 r
        have _ : zfNat.{u} 2 ∈ V := zfNat_mem_V14 2
        have _ : ZFSet.omega.{u} ∈ V := omega_mem; have _ := hρ 1
        have hadd := definable3_ordAdd (M := V)
        have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
        zfdef [hadd, hadd_m]
      have hEq : litPool V X r 𝒞𝒜 (ρ 1) = ZFSet.sep (fun l ↦
          ∃ flag ∈ zfNat.{u} 2, ∃ p ∈ 𝒞𝒜, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V,
            p = ZFSet.pair k R ∧ ∃ rk ∈ V, rk = ordAdd (zfNat r) k ∧
            ∃ σ ∈ V, ZFSet.IsFunc rk (ρ 1) σ ∧
            l = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ))) (litAmb V X) :=
        ZFSet.ext fun l ↦ by
          simp only [litPool, ZFSet.mem_sep]
          refine and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun k ↦ and_congr_right fun hk ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
          have hrkm := ordAdd_mem (zfNat_mem_V14 (V := V) r) (TransitiveModel.trans omega_mem hk)
          exact ⟨fun ⟨σ, hσ, he⟩ ↦ by
              obtain ⟨hσm, hσf⟩ := (mem_funsIn hrkm (hρ 1)).mp hσ
              exact ⟨_, hrkm, rfl, σ, hσm, hσf, he⟩,
            fun ⟨_, _, rfl, σ, hσm, hσf, he⟩ ↦
              ⟨σ, (mem_funsIn hrkm (hρ 1)).mpr ⟨hσm, hσf⟩, he⟩⟩
      rw [hEq]; exact sep_mem_of_definable hdef1 (litAmb_mem hx)
    have hPm : testPool V X r 𝒞𝒜 (ρ 1) ∈ V := by
      have _ := hLm; have _ : ZFSet.omega.{u} ∈ V := omega_mem
      have hEq : testPool V X r 𝒞𝒜 (ρ 1) = ZFSet.sep (fun p ↦ ∃ len ∈ ZFSet.omega.{u},
          ∃ seq ∈ V, ZFSet.IsFunc len (litPool V X r 𝒞𝒜 (ρ 1)) seq ∧ p = ZFSet.pair len seq)
          (testAmb V X) := ZFSet.ext fun p ↦ by
        simp only [testPool, ZFSet.mem_sep]
        exact and_congr_right fun _ ↦ exists_congr fun len ↦ and_congr_right fun hlen ↦
          ⟨fun ⟨seq, hseq, he⟩ ↦ by
            obtain ⟨hsm, hsf⟩ := (mem_funsIn (TransitiveModel.trans omega_mem hlen) hLm).mp hseq
            exact ⟨seq, hsm, hsf, he⟩,
           fun ⟨seq, hsm, hsf, he⟩ ↦
            ⟨seq, (mem_funsIn (TransitiveModel.trans omega_mem hlen) hLm).mpr ⟨hsm, hsf⟩, he⟩⟩
      rw [hEq]; exact sep_mem_of_definable (by zfdef) (testAmb_mem hx)
    have hiff : ∀ p, (∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ V,
        ZFSet.IsFunc len (litPool V X r 𝒞𝒜 (ρ 1)) seq ∧ p = ZFSet.pair len seq) ↔
        (∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ funsIn V len (litPool V X r 𝒞𝒜 (ρ 1)),
          p = ZFSet.pair len seq) := fun _ ↦
      exists_congr fun len ↦ and_congr_right fun hlen ↦
        ⟨fun ⟨seq, hsm, hsf, he⟩ ↦
          ⟨seq, (mem_funsIn (TransitiveModel.trans omega_mem hlen) hLm).mpr ⟨hsm, hsf⟩, he⟩,
         fun ⟨seq, hseq, he⟩ ↦ by
          obtain ⟨hsm, hsf⟩ := (mem_funsIn (TransitiveModel.trans omega_mem hlen) hLm).mp hseq
          exact ⟨seq, hsm, hsf, he⟩⟩
    constructor
    · rintro ⟨_, _, rfl, hall⟩
      refine ZFSet.ext fun p ↦ ?_
      by_cases hpm : p ∈ V
      · rw [hall p hpm, testPool, ZFSet.mem_sep, hiff p]
      · exact ⟨fun h1 ↦ (hpm (TransitiveModel.trans (hρ 0) h1)).elim,
          fun h1 ↦ (hpm (TransitiveModel.trans hPm h1)).elim⟩
    · intro he
      exact ⟨_, hLm, rfl, fun p _ ↦ by rw [he, testPool, ZFSet.mem_sep, hiff p]⟩

/-- Ambient set containing every preservation-request pair `(k, Q)`. -/
def presAmb (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod ZFSet.omega.{u} (powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)))

/-- `presAmb V X ∈ V`. -/
theorem presAmb_mem (hx : X ∈ V) : presAmb V X ∈ V :=
  prod_mem omega_mem (powersetIn_mem (powersetIn_mem (prod_mem omega_mem hx)))

/-- `ZFSet`-level version of `preservePosSet` for a conjunction code `(len, seq)`
at arity `r + 1 + k`. -/
def preservePosSetZF {ext : ℕ} (alg : BorelChoiceAlg V X ext) (r : ℕ)
    (k len seq : ZFSet.{u}) : ZFSet.{u} :=
  let N := ordAdd (zfNat (r + 1)) k
  let C := evalConjZF V X r ext N len seq
  ZFSet.sep (fun t ↦
    ((∀ i ∈ zfNat.{u} r, apply t (zfNat r) ≠ apply t i) ∧
     (∀ j ∈ k, apply t (zfNat r) ≠ apply t (ordAdd (zfNat (r + 1)) j))) →
    (∃ m : ℕ, N = zfNat m ∧
      (∀ t₁ ∈ tuples V X N,
        (∀ i ∈ N, apply t₁ i = apply t i) →
        ∀ t₂ ∈ tuples V X N,
          (∀ i ∈ N, (i = zfNat r → apply t₂ i = apply t N) ∧
            (i ≠ zfNat r → apply t₂ i = apply t i)) →
          (alg.pos m C t₁ ↔ alg.pos m C t₂))))
    (tuples V X (ordAdd N (zfNat 1)))

/-- `preservePosSetZF` agrees with `preservePosSet` on `zfFinSeq`-encoded lists. -/
theorem preservePosSetZF_eq (hx : X ∈ V) {ext : ℕ} (alg : BorelChoiceAlg V X ext)
    (r k : ℕ)
    (lits : List (Σ m : ℕ, Bool × ZFSet.{u} × (Fin (r + m) → Fin (r + 1 + k))))
    (hl_m : ∀ e ∈ lits, e.2.2.1 ∈ V) :
    let seq := zfFinSeq lits.length fun j ↦
      let e := lits.get j
      ZFSet.pair (zfNat (if e.2.1 then 1 else 0)) (ZFSet.pair (zfNat e.1)
        (ZFSet.pair e.2.2.1 (zfFinSeq (r + e.1) fun i ↦ zfNat (e.2.2.2 i).val)))
    preservePosSetZF alg r (zfNat k) (zfNat lits.length) seq =
      preservePosSet alg r k lits := by
  intro seq
  have hCeq : evalConjZF V X r ext (ordAdd (zfNat (r + 1)) (zfNat k))
      (zfNat lits.length) seq = evalLits V X r ext (r + 1 + k) lits := by
    rw [ordAdd_zfNat]
    ext t; simp only [evalConjZF, evalLits, ordAdd_zfNat, ZFSet.mem_sep]
    refine and_congr_right fun ht ↦ ⟨fun h e he ↦ ?_, fun h j hj ↦ ?_⟩
    · obtain ⟨j, rfl⟩ := List.mem_iff_get.mp he
      have h1 := h (zfNat j.val) (index_mem j)
      have happ : apply seq (zfNat j.val) =
          ZFSet.pair (zfNat (if (lits.get j).2.1 then 1 else 0))
            (ZFSet.pair (zfNat (lits.get j).1) (ZFSet.pair (lits.get j).2.2.1
              (zfFinSeq (r + (lits.get j).1) fun i ↦ zfNat ((lits.get j).2.2.2 i).val))) :=
        tuple_apply _ j
      rw [happ, evalLitZF_eq_liftLiteral hx (by split_ifs <;> omega)
        (hl_m _ (List.get_mem lits j)) (lits.get j).2.2.2] at h1
      rw [List.get_eq_getElem] at h1
      cases hb : lits[j.val].2.1
      · simp only [hb, Bool.false_eq_true, ↓reduceIte, List.get_eq_getElem] at h1 ⊢; exact h1
      · simp only [hb, ↓reduceIte, one_ne_zero, List.get_eq_getElem] at h1 ⊢; exact h1
    · obtain ⟨j', rfl⟩ := index_cases hj
      have happ : apply seq (zfNat j'.val) =
          ZFSet.pair (zfNat (if (lits.get j').2.1 then 1 else 0))
            (ZFSet.pair (zfNat (lits.get j').1) (ZFSet.pair (lits.get j').2.2.1
              (zfFinSeq (r + (lits.get j').1) fun i ↦ zfNat ((lits.get j').2.2.2 i).val))) :=
        tuple_apply _ j'
      rw [happ, evalLitZF_eq_liftLiteral hx (by split_ifs <;> omega)
        (hl_m _ (List.get_mem lits j')) (lits.get j').2.2.2]
      have h1 := h (lits.get j') (List.get_mem lits j')
      rw [List.get_eq_getElem] at h1 ⊢
      cases hb : lits[j'.val].2.1
      · simp only [hb, Bool.false_eq_true, ↓reduceIte] at h1 ⊢; exact h1
      · simp only [hb, ↓reduceIte, one_ne_zero] at h1 ⊢; exact h1
  rw [ordAdd_zfNat] at hCeq
  ext t
  simp only [preservePosSetZF, preservePosSet, ordAdd_zfNat, hCeq, ZFSet.mem_sep]
  refine and_congr_right fun ht ↦ imp_congr ?_ ?_
  · refine and_congr
      ⟨fun h i ↦ h (zfNat i.val) (index_mem i),
       fun h i hi ↦ by obtain ⟨s, rfl⟩ := index_cases hi; exact h s⟩
      ⟨fun h j ↦ by
         have := h (zfNat j.val) (index_mem j); rwa [ordAdd_zfNat] at this,
       fun h j hj ↦ by
         obtain ⟨s, rfl⟩ := index_cases hj; rw [ordAdd_zfNat]; exact h s⟩
  · have ht1_m : reindexTuple (r + 1 + k + 1) (r + 1 + k) (dropLastD r k) t ∈
        tuples V X (zfNat (r + 1 + k)) := reindexTuple_mem_tuples hx (dropLastD r k) ht
    have ht2_m : reindexTuple (r + 1 + k + 1) (r + 1 + k) (replaceYWithD r k) t ∈
        tuples V X (zfNat (r + 1 + k)) := reindexTuple_mem_tuples hx (replaceYWithD r k) ht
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

end TopologyByExample.Forcing.CaptureWideModels
