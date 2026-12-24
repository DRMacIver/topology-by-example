/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceHitAux

/-!
# Countable positivity-test pools and `exists_hit_set_and_aux_base`

Builds the countable hitting set `D ⊆ X` and the countable `BorelReqFIP`
base family `𝒞_D` for `powersetAlg V X D` at outer arity `r + 1`
(`notes/forcing/eight-models/guides.md` lines 77–91).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_V13 (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-- Helper: `zfFinSeq m f ∈ V` whenever every `f i ∈ V`. -/
theorem zfFinSeq_mem_V' {m : ℕ} {f : Fin m → ZFSet.{u}} (hf : ∀ i, f i ∈ V) :
    zfFinSeq m f ∈ V := by
  induction m with
  | zero => exact empty_mem V
  | succ m ih =>
    exact insert_mem (pair_mem (zfNat_mem_V13 m) (hf (Fin.last m)))
      (ih fun i ↦ hf i.castSucc)

/-- Helper: every finite set `zfNat m` is countable in `V`. -/
theorem isCountableIn_zfNat (m : ℕ) : IsCountableIn V (zfNat.{u} m) :=
  hasInjectionIn_of_subset (zfNat_mem_V13 m) fun _ h ↦
    isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) h

/-- Helper: a finite-domain `funsIn V (zfNat m) A` is countable in `V` for
countable `A` — wrapper exposing `m` directly. -/
theorem isCountableIn_funsIn_zfNat {A : ZFSet.{u}} (hAm : A ∈ V) (hAc : IsCountableIn V A)
    (m : ℕ) : IsCountableIn V (funsIn V (zfNat m) A) :=
  isCountableIn_funsIn_nat hAm hAc m

/-! ### 1. Internal countable literal and test pools -/

/-- Ambient set containing every literal code `(flag, (k, (R, σ)))`. -/
def litAmb (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (zfNat.{u} 2) (ZFSet.prod ZFSet.omega.{u}
    (ZFSet.prod (powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)))
      (powersetIn V (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))))

/-- `litAmb V X ∈ V`. -/
theorem litAmb_mem (hx : X ∈ V) : litAmb V X ∈ V :=
  prod_mem (zfNat_mem_V13 2) (prod_mem omega_mem
    (prod_mem (powersetIn_mem (powersetIn_mem (prod_mem omega_mem hx)))
      (powersetIn_mem (prod_mem omega_mem omega_mem))))

/-- Internal set of all literals `(flag, (k, (R, σ)))` drawn from `𝒞𝒜` with
parameter variables mapped into `N ∈ ω`. -/
def litPool (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (r : ℕ) (𝒞𝒜 N : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun l ↦
    ∃ flag ∈ zfNat.{u} 2, ∃ p ∈ 𝒞𝒜, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V,
      p = ZFSet.pair k R ∧ ∃ σ ∈ funsIn V (ordAdd (zfNat r) k) N,
      l = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ)))
    (litAmb V X)

set_option linter.longDeclaration false in
/-- `litPool` belongs to `V` and is countable in `V` when `𝒞𝒜` is. -/
theorem litPool_mem_countable (hx : X ∈ V) (r : ℕ)
    {𝒞𝒜 N : ZFSet.{u}} (h𝒞𝒜m : 𝒞𝒜 ∈ V) (h𝒞𝒜cnt : IsCountableIn V 𝒞𝒜)
    (h𝒞𝒜sub : ∀ p ∈ 𝒞𝒜, ∃ k : ℕ, ∃ R ∈
      powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)), p = ZFSet.pair (zfNat k) R)
    (hNω : N ∈ ZFSet.omega.{u}) :
    litPool V X r 𝒞𝒜 N ∈ V ∧ IsCountableIn V (litPool V X r 𝒞𝒜 N) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hNm := TransitiveModel.trans hω hNω
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have hmem : litPool V X r 𝒞𝒜 N ∈ V := by
    have _ := h𝒞𝒜m; have _ := hNm; have _ : zfNat.{u} r ∈ V := zfNat_mem_V13 r
    have _ : zfNat.{u} 2 ∈ V := zfNat_mem_V13 2; have _ := hω
    have hdef : Definable1 V fun l ↦
        ∃ flag ∈ zfNat.{u} 2, ∃ p ∈ 𝒞𝒜, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V,
          p = ZFSet.pair k R ∧
          ∃ rk ∈ V, rk = ordAdd (zfNat r) k ∧
          ∃ σ ∈ V, ZFSet.IsFunc rk N σ ∧
          l = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ)) := by zfdef [hadd, hadd_m]
    have hEq : litPool V X r 𝒞𝒜 N = ZFSet.sep (fun l ↦
        ∃ flag ∈ zfNat.{u} 2, ∃ p ∈ 𝒞𝒜, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V,
          p = ZFSet.pair k R ∧
          ∃ rk ∈ V, rk = ordAdd (zfNat r) k ∧
          ∃ σ ∈ V, ZFSet.IsFunc rk N σ ∧
          l = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ))) (litAmb V X) :=
      ZFSet.ext fun l ↦ by
        simp only [litPool, ZFSet.mem_sep]
        refine and_congr_right fun _ ↦
          exists_congr fun flag ↦ and_congr_right fun _ ↦
          exists_congr fun p ↦ and_congr_right fun _ ↦
          exists_congr fun k ↦ and_congr_right fun hk ↦
          exists_congr fun R ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ ?_
        have hrkm := hadd_m _ (zfNat_mem_V13 r) _ (TransitiveModel.trans hω hk)
        exact ⟨fun ⟨σ, hσ, he⟩ ↦ by
            obtain ⟨hσm, hσf⟩ := (mem_funsIn hrkm hNm).mp hσ
            exact ⟨_, hrkm, rfl, σ, hσm, hσf, he⟩,
          fun ⟨_, _, rfl, σ, hσm, hσf, he⟩ ↦
            ⟨σ, (mem_funsIn hrkm hNm).mpr ⟨hσm, hσf⟩, he⟩⟩
    rw [hEq]; exact sep_mem_of_definable hdef (litAmb_mem hx)
  -- Express `litPool` as a countable union over `p ∈ 𝒞𝒜` of countable fibers.
  let fiber (p : ZFSet.{u}) := ZFSet.sep (fun l ↦
    ∃ flag ∈ zfNat.{u} 2, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V,
      p = ZFSet.pair k R ∧ ∃ σ ∈ funsIn V (ordAdd (zfNat r) k) N,
      l = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ))) (litAmb V X)
  have hfiber_mem : ∀ p ∈ V, fiber p ∈ V := fun p hpm ↦ by
    have _ := hpm; have _ := hNm; have _ : zfNat.{u} r ∈ V := zfNat_mem_V13 r
    have _ : zfNat.{u} 2 ∈ V := zfNat_mem_V13 2; have _ := hω
    have hdef : Definable1 V fun l ↦
        ∃ flag ∈ zfNat.{u} 2, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V,
          p = ZFSet.pair k R ∧
          ∃ rk ∈ V, rk = ordAdd (zfNat r) k ∧
          ∃ σ ∈ V, ZFSet.IsFunc rk N σ ∧
          l = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ)) := by zfdef [hadd, hadd_m]
    have hEq : fiber p = ZFSet.sep (fun l ↦
        ∃ flag ∈ zfNat.{u} 2, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V,
          p = ZFSet.pair k R ∧
          ∃ rk ∈ V, rk = ordAdd (zfNat r) k ∧
          ∃ σ ∈ V, ZFSet.IsFunc rk N σ ∧
          l = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ))) (litAmb V X) :=
      ZFSet.ext fun l ↦ by
        simp only [fiber, ZFSet.mem_sep]
        refine and_congr_right fun _ ↦
          exists_congr fun flag ↦ and_congr_right fun _ ↦
          exists_congr fun k ↦ and_congr_right fun hk ↦
          exists_congr fun R ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ ?_
        have hrkm := hadd_m _ (zfNat_mem_V13 r) _ (TransitiveModel.trans hω hk)
        exact ⟨fun ⟨σ, hσ, he⟩ ↦ by
            obtain ⟨hσm, hσf⟩ := (mem_funsIn hrkm hNm).mp hσ
            exact ⟨_, hrkm, rfl, σ, hσm, hσf, he⟩,
          fun ⟨_, _, rfl, σ, hσm, hσf, he⟩ ↦
            ⟨σ, (mem_funsIn hrkm hNm).mpr ⟨hσm, hσf⟩, he⟩⟩
    rw [hEq]; exact sep_mem_of_definable hdef (litAmb_mem hx)
  have hfiber_cnt : ∀ p ∈ 𝒞𝒜, IsCountableIn V (fiber p) := fun p hp ↦ by
    obtain ⟨k, R, hRamb, rfl⟩ := h𝒞𝒜sub p hp
    have hRm := TransitiveModel.trans
      (powersetIn_mem (powersetIn_mem (prod_mem omega_mem hx))) hRamb
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hNω
    have hdom_m := funsIn_mem (M := V) (zfNat_mem_V13 (r + k)) (zfNat_mem_V13 n)
    have hdom_c := isCountableIn_funsIn_nat (zfNat_mem_V13 n)
      (isCountableIn_zfNat (V := V) n) (r + k)
    let P := ZFSet.prod (zfNat.{u} 2) (funsIn V (zfNat (r + k)) (zfNat n))
    let g := ZFSet.pairSep (fun q l ↦ ∃ flag ∈ zfNat.{u} 2,
      ∃ σ ∈ funsIn V (zfNat (r + k)) (zfNat n),
        q = ZFSet.pair flag σ ∧ l = ZFSet.pair flag (ZFSet.pair (zfNat k) (ZFSet.pair R σ)))
      P (fiber (ZFSet.pair (zfNat k) R))
    have hgm : g ∈ V := pairSep_mem (by
      have _ : zfNat.{u} 2 ∈ V := zfNat_mem_V13 2
      have _ : zfNat.{u} k ∈ V := zfNat_mem_V13 k
      have _ := hdom_m; have _ := hRm; zfdef) (prod_mem (zfNat_mem_V13 2) hdom_m)
      (hfiber_mem _ (pair_mem (zfNat_mem_V13 k) hRm))
    have hgf : ZFSet.IsFunc P (fiber (ZFSet.pair (zfNat k) R)) g := ⟨Filling.pairSep_subset,
      fun q hq ↦ by
        obtain ⟨flag, hfl, σ, hσ, rfl⟩ := ZFSet.mem_prod.mp hq
        have hσ_amb : σ ∈ powersetIn V (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) := by
          obtain ⟨hσm, hσf⟩ := (mem_funsIn (zfNat_mem_V13 (r + k)) (zfNat_mem_V13 n)).mp hσ
          refine (mem_powersetIn (prod_mem omega_mem omega_mem)).mpr ⟨hσm, fun z hz ↦ ?_⟩
          obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp (hσf.1 hz)
          exact ZFSet.pair_mem_prod.mpr
            ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega (r + k)) hi,
             isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hj⟩
        have hl_mem : ZFSet.pair flag (ZFSet.pair (zfNat k) (ZFSet.pair R σ)) ∈
            fiber (ZFSet.pair (zfNat k) R) :=
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hfl, ZFSet.pair_mem_prod.mpr
            ⟨zfNat_mem_omega k, ZFSet.pair_mem_prod.mpr ⟨hRamb, hσ_amb⟩⟩⟩,
            flag, hfl, zfNat k, zfNat_mem_omega k, R, hRm, rfl,
            σ, by rwa [ordAdd_zfNat], rfl⟩
        exact ⟨_, Filling.pair_mem_pairSep.mpr ⟨hq, hl_mem, flag, hfl, σ, hσ, rfl, rfl⟩,
          fun _ h ↦ by
            obtain ⟨f', _, σ', _, hq', rfl⟩ := (Filling.pair_mem_pairSep.mp h).2.2
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq'; rfl⟩⟩
    have hran : ran g = fiber (ZFSet.pair (zfNat k) R) := ZFSet.ext fun l ↦ by
      rw [mem_ran]
      exact ⟨fun ⟨_, h⟩ ↦ (ZFSet.pair_mem_prod.mp (hgf.1 h)).2, fun hl ↦ by
        obtain ⟨-, flag, hfl, k', -, R', -, hpe, σ, hσ, rfl⟩ := ZFSet.mem_sep.mp hl
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
        rw [ordAdd_zfNat] at hσ
        exact ⟨ZFSet.pair flag σ, Filling.pair_mem_pairSep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hfl, hσ⟩, hl, flag, hfl, σ, hσ, rfl, rfl⟩⟩⟩
    rw [← hran]
    exact countable_range (prod_mem (zfNat_mem_V13 2) hdom_m)
      (isCountableIn_prod_bc (zfNat_mem_V13 2) hdom_m (isCountableIn_zfNat 2) hdom_c) hgm hgf
  refine ⟨hmem, ?_⟩
  by_cases hne : ∃ p₀, p₀ ∈ 𝒞𝒜
  · obtain ⟨p₀, hp₀⟩ := hne
    obtain ⟨e, he_in, he_ran⟩ :=
      exists_funsIn_ran_eq_of_isCountableIn h𝒞𝒜m h𝒞𝒜m (fun _ h ↦ h) h𝒞𝒜cnt hp₀
    obtain ⟨hem, hef⟩ := (mem_funsIn hω h𝒞𝒜m).mp he_in
    let F := ZFSet.pairSep (fun n S ↦ S = fiber (apply e n))
      ZFSet.omega.{u} (powersetIn V (litAmb V X))
    have hFm : F ∈ V := pairSep_mem (by
      have _ := hem; have _ := hNm; have _ : zfNat.{u} r ∈ V := zfNat_mem_V13 r
      have _ : zfNat.{u} 2 ∈ V := zfNat_mem_V13 2; have _ := hω; have _ := litAmb_mem hx
      have h : Definable2 V fun n S ↦ ∃ p ∈ V, p = apply e n ∧ ∀ l ∈ V, l ∈ S ↔
          l ∈ litAmb V X ∧ ∃ flag ∈ zfNat.{u} 2, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V,
            p = ZFSet.pair k R ∧ ∃ rk ∈ V, rk = ordAdd (zfNat r) k ∧
            ∃ σ ∈ V, ZFSet.IsFunc rk N σ ∧
            l = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ)) := by
        zfdef [hadd, hadd_m, def_app (V := V), app_mem (V := V)]
      exact h.of_iff fun ρ hρ ↦ by
        have hfm := hfiber_mem _ (app_mem _ hem _ (hρ 0))
        have hiff : ∀ l, (∃ flag ∈ zfNat.{u} 2, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V,
            apply e (ρ 0) = ZFSet.pair k R ∧ ∃ rk ∈ V, rk = ordAdd (zfNat r) k ∧
            ∃ σ ∈ V, ZFSet.IsFunc rk N σ ∧
            l = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ))) ↔
            (∃ flag ∈ zfNat.{u} 2, ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ V,
            apply e (ρ 0) = ZFSet.pair k R ∧ ∃ σ ∈ funsIn V (ordAdd (zfNat r) k) N,
            l = ZFSet.pair flag (ZFSet.pair k (ZFSet.pair R σ))) := fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun k ↦ and_congr_right fun hk ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ by
            have hrkm := hadd_m _ (zfNat_mem_V13 r) _ (TransitiveModel.trans hω hk)
            exact ⟨fun ⟨_, _, rfl, σ, hσm, hσf, he⟩ ↦
              ⟨σ, (mem_funsIn hrkm hNm).mpr ⟨hσm, hσf⟩, he⟩,
              fun ⟨σ, hσ, he⟩ ↦ by
                obtain ⟨hσm, hσf⟩ := (mem_funsIn hrkm hNm).mp hσ
                exact ⟨_, hrkm, rfl, σ, hσm, hσf, he⟩⟩
        constructor
        · rintro ⟨_, _, rfl, hall⟩
          refine ZFSet.ext fun l ↦ ?_
          by_cases hlm : l ∈ V
          · rw [hall l hlm]; dsimp only [fiber]; rw [ZFSet.mem_sep, hiff l]
          · exact ⟨fun h1 ↦ (hlm (TransitiveModel.trans (hρ 1) h1)).elim,
              fun h1 ↦ (hlm (TransitiveModel.trans hfm h1)).elim⟩
        · intro he
          exact ⟨_, app_mem _ hem _ (hρ 0), rfl, fun l _ ↦ by
            rw [he]; dsimp only [fiber]; rw [ZFSet.mem_sep, hiff l]⟩)
      hω (powersetIn_mem (litAmb_mem hx))
    have hFf : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn V (litAmb V X)) F :=
      ⟨Filling.pairSep_subset, fun n hn ↦
        ⟨fiber (apply e n), Filling.pair_mem_pairSep.mpr
          ⟨hn, (mem_powersetIn (litAmb_mem hx)).mpr
            ⟨hfiber_mem _ (TransitiveModel.trans h𝒞𝒜m (apply_mem_codomain hef hn)),
              ZFSet.sep_subset⟩, rfl⟩,
          fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
    have hU : litPool V X r 𝒞𝒜 N = ZFSet.sUnion (ran F) := ZFSet.ext fun l ↦ by
      rw [litPool, ZFSet.mem_sep, ZFSet.mem_sUnion]
      constructor
      · rintro ⟨hla, flag, hfl, p, hp, hrest⟩
        obtain ⟨n, hn⟩ := mem_ran.mp (he_ran.symm ▸ hp)
        have hnw := (ZFSet.pair_mem_prod.mp (hef.1 hn)).1
        have heq := apply_eq_of_mem (isFunction_of_isFunc hef) hn
        exact ⟨fiber (apply e n), mem_ran.mpr ⟨n, Filling.pair_mem_pairSep.mpr
          ⟨hnw, (mem_powersetIn (litAmb_mem hx)).mpr
            ⟨hfiber_mem _ (TransitiveModel.trans h𝒞𝒜m (apply_mem_codomain hef hnw)),
              ZFSet.sep_subset⟩, rfl⟩⟩,
          ZFSet.mem_sep.mpr ⟨hla, flag, hfl, by rw [heq]; exact hrest⟩⟩
      · rintro ⟨S, hS, hlS⟩
        obtain ⟨n, hnS⟩ := mem_ran.mp hS
        obtain ⟨hnw, _, rfl⟩ := Filling.pair_mem_pairSep.mp hnS
        obtain ⟨hla, flag, hfl, k, hk, R, hRm, hpe, hσ⟩ := ZFSet.mem_sep.mp hlS
        exact ⟨hla, flag, hfl, apply e n,
          he_ran ▸ mem_ran.mpr ⟨n, CaptureVertices.graph hef hnw⟩, k, hk, R, hRm, hpe, hσ⟩
    rw [hU]
    exact hasInjectionIn_sUnion_of_indexed_countable hω hasInjectionIn_omega_prod_omega hFm
      (isFunction_of_isFunc hFf) (dom_eq_of_isFunc hFf) fun n hn ↦ by
        rw [apply_eq_of_mem (isFunction_of_isFunc hFf)
          (Filling.pair_mem_pairSep.mpr ⟨hn, (mem_powersetIn (litAmb_mem hx)).mpr
            ⟨hfiber_mem _ (TransitiveModel.trans h𝒞𝒜m (apply_mem_codomain hef hn)),
              ZFSet.sep_subset⟩, rfl⟩)]
        exact hfiber_cnt _ (he_ran ▸ mem_ran.mpr ⟨n, CaptureVertices.graph hef hn⟩)
  · push Not at hne
    have h0 : litPool V X r 𝒞𝒜 N = ∅ := ZFSet.ext fun l ↦ by
      simp only [litPool, ZFSet.mem_sep, ZFSet.notMem_empty, iff_false]
      rintro ⟨-, _, _, p, hp, _⟩; exact hne p hp
    rw [h0]; exact isCountableIn_empty

end TopologyByExample.Forcing.CaptureWideModels
