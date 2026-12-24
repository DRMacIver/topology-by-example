/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceHitFinish

/-!
# Hitting set `D` and `BorelReqFIP` auxiliary base `𝒞_D`

Proves `exists_hit_set_and_aux_base` (`notes/forcing/eight-models/guides.md`
lines 77–91), completing the entire hitting-set infrastructure for `m > 0`
Borel choices:

1. `posTestPool_mem_countable`: internal countable pool of all finite Boolean
   combinations of signed positivity tests `± alg.pos (N + 1) C_s` across all
   `N ∈ ω`.
2. `evalPosTestZF`, `evalPosTestZF_mem`, `def_evalPosTestZF`,
   `evalPosTestZF_borel`: semantic and definability properties of the test
   sets `T ⊆ tuples V X (zfNat (N + 1))`.
3. `preservePosSetZF_mem`, `def_preservePosSetZF`, `preservePosSetZF_borel`:
   membership, definability, and Borelness of the preservation requests.
4. `exists_hit_set_and_aux_base`: applies `exists_hits_countable_set` to obtain
   `D ⊆ X` countable in `V`, then constructs the countable internal
   `BorelReqFIP (powersetAlg hx hDm hDX hDc) (r + 1) 𝒞_D` base family.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_V15 (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-! ### 1. Finite Boolean combinations of signed positivity tests -/

/-- Ambient set containing every signed positivity test tuple `(pflag, (len, seq))`. -/
def signedPosAmb (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (zfNat.{u} 2) (testAmb V X)

/-- `signedPosAmb V X ∈ V`. -/
theorem signedPosAmb_mem (hx : X ∈ V) : signedPosAmb V X ∈ V :=
  prod_mem (zfNat_mem_V15 2) (testAmb_mem hx)

/-- Ambient set containing every positivity-test code `(N, (blen, bseq))`. -/
def posTestAmb (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod ZFSet.omega.{u} (ZFSet.prod ZFSet.omega.{u}
    (powersetIn V (ZFSet.prod ZFSet.omega.{u} (signedPosAmb V X))))

/-- `posTestAmb V X ∈ V`. -/
theorem posTestAmb_mem (hx : X ∈ V) : posTestAmb V X ∈ V :=
  prod_mem omega_mem (prod_mem omega_mem
    (powersetIn_mem (prod_mem omega_mem (signedPosAmb_mem hx))))

/-- Extract the positivity-test pool at fixed arity `N ∈ ω`:
`(blen, bseq)` with `bseq : blen → zfNat 2 × testPool (N + 1)`. -/
def posTestFiber (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (r : ℕ) (𝒞𝒜 N : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ blen ∈ ZFSet.omega.{u},
    ∃ bseq ∈ funsIn V blen (ZFSet.prod (zfNat.{u} 2) (testPool V X r 𝒞𝒜 (insert N N))),
      p = ZFSet.pair blen bseq)
    (ZFSet.prod ZFSet.omega.{u} (powersetIn V (ZFSet.prod ZFSet.omega.{u} (signedPosAmb V X))))

/-- Internal countable pool of all positivity-test codes `(N, (blen, bseq))`. -/
def posTestPool (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (r : ℕ) (𝒞𝒜 : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun tc ↦ ∃ N ∈ ZFSet.omega.{u}, ∃ p ∈ posTestFiber V X r 𝒞𝒜 N,
    tc = ZFSet.pair N p) (posTestAmb V X)

/-- Helper: `posTestFiber` is in `V` and countable in `V`. -/
theorem posTestFiber_mem_countable (hx : X ∈ V) (r : ℕ)
    {𝒞𝒜 N : ZFSet.{u}} (h𝒞𝒜m : 𝒞𝒜 ∈ V) (h𝒞𝒜cnt : IsCountableIn V 𝒞𝒜)
    (h𝒞𝒜sub : ∀ p ∈ 𝒞𝒜, ∃ k : ℕ, ∃ R ∈
      powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)), p = ZFSet.pair (zfNat k) R)
    (hNω : N ∈ ZFSet.omega.{u}) :
    posTestFiber V X r 𝒞𝒜 N ∈ V ∧ IsCountableIn V (posTestFiber V X r 𝒞𝒜 N) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hN1ω : insert N N ∈ ZFSet.omega.{u} := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hNω; exact zfNat_mem_omega (n + 1)
  obtain ⟨hTm, hTc⟩ := testPool_mem_countable hx r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜sub hN1ω
  have hSm := prod_mem (zfNat_mem_V15 2) hTm
  have hSc := isCountableIn_prod_bc (zfNat_mem_V15 2) hTm (isCountableIn_zfNat (V := V) 2) hTc
  have hEq_cnt : posTestFiber V X r 𝒞𝒜 N =
      ZFSet.sep (fun p ↦ ∃ blen ∈ ZFSet.omega.{u},
        ∃ bseq ∈ funsIn V blen (ZFSet.prod (zfNat.{u} 2) (testPool V X r 𝒞𝒜 (insert N N))),
          p = ZFSet.pair blen bseq)
        (ZFSet.prod ZFSet.omega.{u} (ZFSet.powerset (ZFSet.prod ZFSet.omega.{u}
          (ZFSet.prod (zfNat.{u} 2) (testPool V X r 𝒞𝒜 (insert N N)))))) := ZFSet.ext fun p ↦ by
    simp only [posTestFiber, ZFSet.mem_sep, ZFSet.mem_prod, ZFSet.mem_powerset]
    constructor
    · rintro ⟨_, bl, hbl, bs, hbs, rfl⟩
      obtain ⟨-, hbf⟩ := (mem_funsIn (TransitiveModel.trans hω hbl) hSm).mp hbs
      exact ⟨⟨bl, hbl, bs, fun z hz ↦ by
        obtain ⟨i, hi, x, hxS, rfl⟩ := ZFSet.mem_prod.mp (hbf.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hbl hi, hxS⟩, rfl⟩,
        bl, hbl, bs, hbs, rfl⟩
    · rintro ⟨_, bl, hbl, bs, hbs, rfl⟩
      obtain ⟨hbm, hbf⟩ := (mem_funsIn (TransitiveModel.trans hω hbl) hSm).mp hbs
      exact ⟨⟨bl, hbl, bs, (mem_powersetIn (prod_mem hω (signedPosAmb_mem hx))).mpr
        ⟨hbm, fun z hz ↦ by
          obtain ⟨i, hi, x, hxS, rfl⟩ := ZFSet.mem_prod.mp (hbf.1 hz)
          obtain ⟨f, hf, t, ht, rfl⟩ := ZFSet.mem_prod.mp hxS
          exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hbl hi,
            ZFSet.pair_mem_prod.mpr ⟨hf, (ZFSet.mem_sep.mp ht).1⟩⟩⟩, rfl⟩,
        bl, hbl, bs, hbs, rfl⟩
  have hmem : posTestFiber V X r 𝒞𝒜 N ∈ V := by
    have _ := hSm; have _ := hω
    have hEq : posTestFiber V X r 𝒞𝒜 N =
        ZFSet.sep (fun p ↦ ∃ blen ∈ ZFSet.omega.{u},
          ∃ bseq ∈ V, ZFSet.IsFunc blen
            (ZFSet.prod (zfNat.{u} 2) (testPool V X r 𝒞𝒜 (insert N N))) bseq ∧
            p = ZFSet.pair blen bseq)
          (ZFSet.prod ZFSet.omega.{u}
            (powersetIn V (ZFSet.prod ZFSet.omega.{u} (signedPosAmb V X)))) :=
      ZFSet.ext fun p ↦ by
        simp only [posTestFiber, ZFSet.mem_sep]
        exact and_congr_right fun _ ↦ exists_congr fun bl ↦ and_congr_right fun hbl ↦
          ⟨fun ⟨bs, hbs, he⟩ ↦ by
            obtain ⟨hbm, hbf⟩ := (mem_funsIn (TransitiveModel.trans hω hbl) hSm).mp hbs
            exact ⟨bs, hbm, hbf, he⟩,
           fun ⟨bs, hbm, hbf, he⟩ ↦
            ⟨bs, (mem_funsIn (TransitiveModel.trans hω hbl) hSm).mpr ⟨hbm, hbf⟩, he⟩⟩
    rw [hEq]
    exact sep_mem_of_definable (by zfdef)
      (prod_mem hω (powersetIn_mem (prod_mem hω (signedPosAmb_mem hx))))
  exact ⟨hmem, hEq_cnt ▸ isCountableIn_finSeqs_pair hSm hSc⟩

set_option linter.longDeclaration false in
/-- `posTestPool` belongs to `V` and is countable in `V`. -/
theorem posTestPool_mem_countable (hx : X ∈ V) (r : ℕ)
    {𝒞𝒜 : ZFSet.{u}} (h𝒞𝒜m : 𝒞𝒜 ∈ V) (h𝒞𝒜cnt : IsCountableIn V 𝒞𝒜)
    (h𝒞𝒜sub : ∀ p ∈ 𝒞𝒜, ∃ k : ℕ, ∃ R ∈
      powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)), p = ZFSet.pair (zfNat k) R) :
    posTestPool V X r 𝒞𝒜 ∈ V ∧ IsCountableIn V (posTestPool V X r 𝒞𝒜) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have htp := def_testPool hx r h𝒞𝒜m
  have htp' : DefinablePred V fun ρ ↦ ρ 0 = testPool V X r 𝒞𝒜 (ρ 1) :=
    (htp.reindex fun | 0 => 0 | _ => 1).of_iff fun _ _ ↦ Iff.rfl
  let Famb := ZFSet.prod ZFSet.omega.{u}
    (powersetIn V (ZFSet.prod ZFSet.omega.{u} (signedPosAmb V X)))
  have hFamb_m : Famb ∈ V := prod_mem hω (powersetIn_mem (prod_mem hω (signedPosAmb_mem hx)))
  have hFbm_mem : ∀ N ∈ V, posTestFiber V X r 𝒞𝒜 N ∈ V := fun N hNm ↦ by
    have hN1m := insert_mem hNm hNm
    have hlm : litPool V X r 𝒞𝒜 (insert N N) ∈ V := by
      have _ := h𝒞𝒜m; have _ : zfNat.{u} r ∈ V := zfNat_mem_V15 r
      have _ : zfNat.{u} 2 ∈ V := zfNat_mem_V15 2
      have _ : ZFSet.omega.{u} ∈ V := hω; have _ := hN1m
      have hadd := definable3_ordAdd (M := V)
      have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
      have hEq : litPool V X r 𝒞𝒜 (insert N N) = ZFSet.sep (fun l ↦
          ∃ flag ∈ zfNat.{u} 2, ∃ p ∈ 𝒞𝒜, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V,
            p = ZFSet.pair k R ∧ ∃ rk ∈ V, rk = ordAdd (zfNat r) k ∧
            ∃ σ ∈ V, ZFSet.IsFunc rk (insert N N) σ ∧
            l = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ))) (litAmb V X) :=
        ZFSet.ext fun l ↦ by
          simp only [litPool, ZFSet.mem_sep]
          refine and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun k ↦ and_congr_right fun hk ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
          have hrkm := ordAdd_mem (zfNat_mem_V15 r) (TransitiveModel.trans hω hk)
          exact ⟨fun ⟨σ, hσ, he⟩ ↦ by
              obtain ⟨hσm, hσf⟩ := (mem_funsIn hrkm hN1m).mp hσ
              exact ⟨_, hrkm, rfl, σ, hσm, hσf, he⟩,
            fun ⟨_, _, rfl, σ, hσm, hσf, he⟩ ↦
              ⟨σ, (mem_funsIn hrkm hN1m).mpr ⟨hσm, hσf⟩, he⟩⟩
      rw [hEq]; exact sep_mem_of_definable (by zfdef [hadd, hadd_m]) (litAmb_mem hx)
    have hTm : testPool V X r 𝒞𝒜 (insert N N) ∈ V := by
      have _ := hlm; have _ : ZFSet.omega.{u} ∈ V := hω
      have hEq : testPool V X r 𝒞𝒜 (insert N N) =
          ZFSet.sep (fun p ↦ ∃ len ∈ ZFSet.omega.{u},
            ∃ seq ∈ V, ZFSet.IsFunc len (litPool V X r 𝒞𝒜 (insert N N)) seq ∧
              p = ZFSet.pair len seq) (testAmb V X) := ZFSet.ext fun p ↦ by
        simp only [testPool, ZFSet.mem_sep]
        exact and_congr_right fun _ ↦ exists_congr fun len ↦ and_congr_right fun hlen ↦
          ⟨fun ⟨seq, hseq, he⟩ ↦ by
            obtain ⟨hsm, hsf⟩ := (mem_funsIn (TransitiveModel.trans hω hlen) hlm).mp hseq
            exact ⟨seq, hsm, hsf, he⟩,
           fun ⟨seq, hsm, hsf, he⟩ ↦
            ⟨seq, (mem_funsIn (TransitiveModel.trans hω hlen) hlm).mpr ⟨hsm, hsf⟩, he⟩⟩
      rw [hEq]; exact sep_mem_of_definable (by zfdef) (testAmb_mem hx)
    have hPm := prod_mem (zfNat_mem_V15 2) hTm
    have _ := hPm; have _ : ZFSet.omega.{u} ∈ V := hω
    have hEq : posTestFiber V X r 𝒞𝒜 N =
        ZFSet.sep (fun p ↦ ∃ blen ∈ ZFSet.omega.{u}, ∃ bseq ∈ V,
          ZFSet.IsFunc blen (ZFSet.prod (zfNat.{u} 2) (testPool V X r 𝒞𝒜 (insert N N)))
            bseq ∧ p = ZFSet.pair blen bseq) Famb := ZFSet.ext fun p ↦ by
      simp only [posTestFiber, ZFSet.mem_sep]
      exact and_congr_right fun _ ↦ exists_congr fun bl ↦ and_congr_right fun hbl ↦
        ⟨fun ⟨bs, hbs, he⟩ ↦ by
          obtain ⟨hbm, hbf⟩ := (mem_funsIn (TransitiveModel.trans hω hbl) hPm).mp hbs
          exact ⟨bs, hbm, hbf, he⟩,
         fun ⟨bs, hbm, hbf, he⟩ ↦
          ⟨bs, (mem_funsIn (TransitiveModel.trans hω hbl) hPm).mpr ⟨hbm, hbf⟩, he⟩⟩
    rw [hEq]; exact sep_mem_of_definable (by zfdef) hFamb_m
  have hdef_fb : Definable2 V fun S N ↦ S = posTestFiber V X r 𝒞𝒜 N := by
    have _ : ZFSet.omega.{u} ∈ V := hω; have _ : zfNat.{u} 2 ∈ V := zfNat_mem_V15 2
    have _ := hFamb_m
    have hsucc : Definable2 V fun N1 N ↦ ∀ z ∈ V, z ∈ N1 ↔ z = N ∨ z ∈ N := by zfdef
    have h1 : Definable2 V fun S N ↦
        ∃ N1 ∈ V, N1 = insert N N ∧
        ∃ T ∈ V, T = testPool V X r 𝒞𝒜 N1 ∧
        ∀ p ∈ V, p ∈ S ↔ p ∈ Famb ∧
          ∃ blen ∈ ZFSet.omega.{u}, ∃ bseq ∈ V,
            (∃ P ∈ V, (∀ z ∈ V, z ∈ P ↔ ∃ a ∈ zfNat.{u} 2, ∃ b ∈ T, z = ZFSet.pair a b) ∧
              ZFSet.IsFunc blen P bseq) ∧ p = ZFSet.pair blen bseq := by
      have hs : Definable2 V fun N1 N ↦ N1 = insert N N :=
        hsucc.of_iff fun ρ hρ ↦ by
          have him := insert_mem (hρ 1) (hρ 1)
          constructor
          · intro hall; refine ZFSet.ext fun z ↦ ?_
            by_cases hz : z ∈ V
            · rw [hall z hz, ZFSet.mem_insert_iff]
            · exact ⟨fun h1 ↦ (hz (TransitiveModel.trans (hρ 0) h1)).elim,
                fun h1 ↦ (hz (TransitiveModel.trans him h1)).elim⟩
          · intro he z _; rw [he, ZFSet.mem_insert_iff]
      zfdef [hs, htp']
    exact h1.of_iff fun ρ hρ ↦ by
      have hN1m := insert_mem (hρ 1) (hρ 1)
      have hTm : testPool V X r 𝒞𝒜 (insert (ρ 1) (ρ 1)) ∈ V := by
        have hlm : litPool V X r 𝒞𝒜 (insert (ρ 1) (ρ 1)) ∈ V := by
          have _ := h𝒞𝒜m; have _ : zfNat.{u} r ∈ V := zfNat_mem_V15 r
          have _ : zfNat.{u} 2 ∈ V := zfNat_mem_V15 2
          have _ : ZFSet.omega.{u} ∈ V := hω; have _ := hN1m
          have hadd := definable3_ordAdd (M := V)
          have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
          have hEq : litPool V X r 𝒞𝒜 (insert (ρ 1) (ρ 1)) = ZFSet.sep (fun l ↦
              ∃ flag ∈ zfNat.{u} 2, ∃ p ∈ 𝒞𝒜, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V,
                p = ZFSet.pair k R ∧ ∃ rk ∈ V, rk = ordAdd (zfNat r) k ∧
                ∃ σ ∈ V, ZFSet.IsFunc rk (insert (ρ 1) (ρ 1)) σ ∧
                l = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ))) (litAmb V X) :=
            ZFSet.ext fun l ↦ by
              simp only [litPool, ZFSet.mem_sep]
              refine and_congr_right fun _ ↦
                exists_congr fun _ ↦ and_congr_right fun _ ↦
                exists_congr fun _ ↦ and_congr_right fun _ ↦
                exists_congr fun k ↦ and_congr_right fun hk ↦
                exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
              have hrkm := ordAdd_mem (zfNat_mem_V15 r) (TransitiveModel.trans hω hk)
              exact ⟨fun ⟨σ, hσ, he⟩ ↦ by
                  obtain ⟨hσm, hσf⟩ := (mem_funsIn hrkm hN1m).mp hσ
                  exact ⟨_, hrkm, rfl, σ, hσm, hσf, he⟩,
                fun ⟨_, _, rfl, σ, hσm, hσf, he⟩ ↦
                  ⟨σ, (mem_funsIn hrkm hN1m).mpr ⟨hσm, hσf⟩, he⟩⟩
          rw [hEq]; exact sep_mem_of_definable (by zfdef [hadd, hadd_m]) (litAmb_mem hx)
        have _ := hlm
        have hEq : testPool V X r 𝒞𝒜 (insert (ρ 1) (ρ 1)) =
            ZFSet.sep (fun p ↦ ∃ len ∈ ZFSet.omega.{u},
              ∃ seq ∈ V, ZFSet.IsFunc len (litPool V X r 𝒞𝒜 (insert (ρ 1) (ρ 1))) seq ∧
                p = ZFSet.pair len seq) (testAmb V X) := ZFSet.ext fun p ↦ by
          simp only [testPool, ZFSet.mem_sep]
          exact and_congr_right fun _ ↦ exists_congr fun len ↦ and_congr_right fun hlen ↦
            ⟨fun ⟨seq, hseq, he⟩ ↦ by
              obtain ⟨hsm, hsf⟩ := (mem_funsIn (TransitiveModel.trans hω hlen) hlm).mp hseq
              exact ⟨seq, hsm, hsf, he⟩,
             fun ⟨seq, hsm, hsf, he⟩ ↦
              ⟨seq, (mem_funsIn (TransitiveModel.trans hω hlen) hlm).mpr ⟨hsm, hsf⟩, he⟩⟩
        rw [hEq]; exact sep_mem_of_definable (by zfdef) (testAmb_mem hx)
      have hPm := prod_mem (zfNat_mem_V15 2) hTm
      have hFbm := hFbm_mem (ρ 1) (hρ 1)
      have hiff : ∀ p, (∃ blen ∈ ZFSet.omega.{u}, ∃ bseq ∈ V,
          (∃ P ∈ V, (∀ z ∈ V, z ∈ P ↔ ∃ a ∈ zfNat.{u} 2,
            ∃ b ∈ testPool V X r 𝒞𝒜 (insert (ρ 1) (ρ 1)), z = ZFSet.pair a b) ∧
            ZFSet.IsFunc blen P bseq) ∧ p = ZFSet.pair blen bseq) ↔
          (∃ blen ∈ ZFSet.omega.{u},
            ∃ bseq ∈ funsIn V blen
              (ZFSet.prod (zfNat.{u} 2) (testPool V X r 𝒞𝒜 (insert (ρ 1) (ρ 1)))),
              p = ZFSet.pair blen bseq) := fun _ ↦
        exists_congr fun bl ↦ and_congr_right fun hbl ↦
          ⟨fun ⟨bs, hbm, ⟨P, hPm', hPiff, hbf⟩, he⟩ ↦ by
            have hPeq : P = ZFSet.prod (zfNat.{u} 2) (testPool V X r 𝒞𝒜 (insert (ρ 1) (ρ 1))) :=
              ZFSet.ext fun z ↦ by
                by_cases hzm : z ∈ V
                · rw [hPiff z hzm, ZFSet.mem_prod]
                · exact ⟨fun h1 ↦ (hzm (TransitiveModel.trans hPm' h1)).elim,
                    fun h1 ↦ (hzm (TransitiveModel.trans hPm h1)).elim⟩
            subst hPeq
            exact ⟨bs, (mem_funsIn (TransitiveModel.trans hω hbl) hPm).mpr ⟨hbm, hbf⟩, he⟩,
           fun ⟨bs, hbs, he⟩ ↦ by
            obtain ⟨hbm, hbf⟩ := (mem_funsIn (TransitiveModel.trans hω hbl) hPm).mp hbs
            exact ⟨bs, hbm, ⟨_, hPm, fun _ _ ↦ ZFSet.mem_prod, hbf⟩, he⟩⟩
      constructor
      · rintro ⟨_, _, rfl, _, _, rfl, hall⟩
        refine ZFSet.ext fun p ↦ ?_
        by_cases hpm : p ∈ V
        · rw [hall p hpm, posTestFiber, ZFSet.mem_sep, hiff p]
        · exact ⟨fun h1 ↦ (hpm (TransitiveModel.trans (hρ 0) h1)).elim,
            fun h1 ↦ (hpm (TransitiveModel.trans hFbm h1)).elim⟩
      · intro he
        exact ⟨_, hN1m, rfl, _, hTm, rfl, fun p _ ↦ by
          rw [he, posTestFiber, ZFSet.mem_sep, hiff p]⟩
  have hmem : posTestPool V X r 𝒞𝒜 ∈ V := by
    have _ := hω
    have hdef : Definable1 V fun tc ↦
        ∃ N ∈ ZFSet.omega.{u}, ∃ S ∈ V, S = posTestFiber V X r 𝒞𝒜 N ∧
          ∃ p ∈ S, tc = ZFSet.pair N p := by zfdef [hdef_fb]
    have hEq : posTestPool V X r 𝒞𝒜 = ZFSet.sep (fun tc ↦
        ∃ N ∈ ZFSet.omega.{u}, ∃ S ∈ V, S = posTestFiber V X r 𝒞𝒜 N ∧
          ∃ p ∈ S, tc = ZFSet.pair N p) (posTestAmb V X) := ZFSet.ext fun tc ↦ by
      simp only [posTestPool, ZFSet.mem_sep]
      exact and_congr_right fun _ ↦ exists_congr fun N ↦ and_congr_right fun hN ↦
        ⟨fun ⟨p, hp, he⟩ ↦ ⟨_, (posTestFiber_mem_countable hx r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜sub hN).1,
          rfl, p, hp, he⟩,
         fun ⟨_, _, rfl, p, hp, he⟩ ↦ ⟨p, hp, he⟩⟩
    rw [hEq]; exact sep_mem_of_definable hdef (posTestAmb_mem hx)
  -- Express `posTestPool` as countable union over `N ∈ ω` of `{N} × posTestFiber N`.
  let piece (N : ZFSet.{u}) := ZFSet.sep (fun tc ↦ ∃ p ∈ posTestFiber V X r 𝒞𝒜 N,
    tc = ZFSet.pair N p) (posTestAmb V X)
  have hpiece_mc : ∀ N ∈ ZFSet.omega.{u}, piece N ∈ V ∧ IsCountableIn V (piece N) := fun N hN ↦ by
    obtain ⟨hFm, hFc⟩ := posTestFiber_mem_countable hx r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜sub hN
    have hNm := TransitiveModel.trans hω hN
    have hpm : piece N ∈ V := by
      have _ := hFm; have _ := hNm; exact sep_mem_of_definable (by zfdef) (posTestAmb_mem hx)
    let g := ZFSet.pairSep (fun p tc ↦ tc = ZFSet.pair N p) (posTestFiber V X r 𝒞𝒜 N) (piece N)
    have hgm : g ∈ V := pairSep_mem (by have _ := hNm; zfdef) hFm hpm
    have hgf : ZFSet.IsFunc (posTestFiber V X r 𝒞𝒜 N) (piece N) g :=
      ⟨Filling.pairSep_subset, fun p hp ↦
        ⟨ZFSet.pair N p, Filling.pair_mem_pairSep.mpr ⟨hp,
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hN, (ZFSet.mem_sep.mp hp).1⟩, p, hp, rfl⟩,
          rfl⟩, fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
    have hran : ran g = piece N := ZFSet.ext fun tc ↦ by
      rw [mem_ran]
      exact ⟨fun ⟨_, h⟩ ↦ (ZFSet.pair_mem_prod.mp (hgf.1 h)).2, fun htc ↦ by
        obtain ⟨-, p, hp, rfl⟩ := ZFSet.mem_sep.mp htc
        exact ⟨p, Filling.pair_mem_pairSep.mpr ⟨hp, htc, rfl⟩⟩⟩
    exact ⟨hpm, hran ▸ countable_range hFm hFc hgm hgf⟩
  let F := ZFSet.pairSep (fun N S ↦ S = piece N) ZFSet.omega.{u} (powersetIn V (posTestAmb V X))
  have hdef_pc : Definable2 V fun N S ↦ S = piece N := by
    have _ := posTestAmb_mem hx
    have h1 : Definable2 V fun N S ↦ ∃ Fb ∈ V, Fb = posTestFiber V X r 𝒞𝒜 N ∧
        ∀ tc ∈ V, tc ∈ S ↔ tc ∈ posTestAmb V X ∧ ∃ p ∈ Fb, tc = ZFSet.pair N p := by
      have hfb' : DefinablePred V fun ρ ↦ ρ 0 = posTestFiber V X r 𝒞𝒜 (ρ 1) :=
        (hdef_fb.reindex fun | 0 => 0 | _ => 1).of_iff fun _ _ ↦ Iff.rfl
      zfdef [hfb']
    exact h1.of_iff fun ρ hρ ↦ by
      have _ := hρ 1
      have hFm := hFbm_mem (ρ 0) (hρ 0)
      have hpm : piece (ρ 0) ∈ V := by
        have _ := hFm; have _ := hρ 0; exact sep_mem_of_definable (by zfdef) (posTestAmb_mem hx)
      constructor
      · rintro ⟨_, _, rfl, hall⟩
        refine ZFSet.ext fun tc ↦ ?_
        by_cases hm : tc ∈ V
        · rw [hall tc hm]; dsimp only [piece]; rw [ZFSet.mem_sep]
        · exact ⟨fun h1 ↦ (hm (TransitiveModel.trans (hρ 1) h1)).elim,
            fun h1 ↦ (hm (TransitiveModel.trans hpm h1)).elim⟩
      · intro he
        exact ⟨_, hFm, rfl, fun tc _ ↦ by rw [he]; dsimp only [piece]; rw [ZFSet.mem_sep]⟩
  have hFm : F ∈ V := pairSep_mem hdef_pc hω (powersetIn_mem (posTestAmb_mem hx))
  have hFf : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn V (posTestAmb V X)) F :=
    ⟨Filling.pairSep_subset, fun N hN ↦
      ⟨piece N, Filling.pair_mem_pairSep.mpr
        ⟨hN, (mem_powersetIn (posTestAmb_mem hx)).mpr ⟨(hpiece_mc N hN).1, ZFSet.sep_subset⟩, rfl⟩,
        fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
  have hU : posTestPool V X r 𝒞𝒜 = ZFSet.sUnion (ran F) := ZFSet.ext fun tc ↦ by
    rw [posTestPool, ZFSet.mem_sep, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨ha, N, hN, p, hp, rfl⟩
      exact ⟨piece N, mem_ran.mpr ⟨N, Filling.pair_mem_pairSep.mpr
        ⟨hN, (mem_powersetIn (posTestAmb_mem hx)).mpr ⟨(hpiece_mc N hN).1, ZFSet.sep_subset⟩, rfl⟩⟩,
        ZFSet.mem_sep.mpr ⟨ha, p, hp, rfl⟩⟩
    · rintro ⟨S, hS, htS⟩
      obtain ⟨N, hNS⟩ := mem_ran.mp hS
      obtain ⟨hN, _, rfl⟩ := Filling.pair_mem_pairSep.mp hNS
      obtain ⟨ha, p, hp, rfl⟩ := ZFSet.mem_sep.mp htS
      exact ⟨ha, N, hN, p, hp, rfl⟩
  refine ⟨hmem, ?_⟩
  rw [hU]
  exact hasInjectionIn_sUnion_of_indexed_countable hω hasInjectionIn_omega_prod_omega hFm
    (isFunction_of_isFunc hFf) (dom_eq_of_isFunc hFf) fun N hN ↦ by
      rw [apply_eq_of_mem (isFunction_of_isFunc hFf)
        (Filling.pair_mem_pairSep.mpr
          ⟨hN, (mem_powersetIn (posTestAmb_mem hx)).mpr
            ⟨(hpiece_mc N hN).1, ZFSet.sep_subset⟩, rfl⟩)]
      exact (hpiece_mc N hN).2

end TopologyByExample.Forcing.CaptureWideModels
