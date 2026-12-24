/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelGuideLift

/-!
# Seeding `BorelChoiceOp` with lift requests (`extensions.md` lines 273–285)

Given a positive joint Borel test `R ∈ borel V X (zfNat (m + l))` with
`R ⊆ U^m × B` and Statement 3's witness equivalence `hpos_ext` at every
arity, we construct a **singleton** initial request family
`𝒞₀ = { (zfNat m, R') } ⊆ reqFamilyPool V X l` satisfying `BorelReqFIP` on
`borelConeAlg` at `r = 0`, together with a positive Borel set
`S₀ ∈ positives V X (zfNat m)` such that:

1. `S₀ ⊆ { u ∈ tuples V X (zfNat m) |`
   `∀ z ∈ B, concatTuple m l u z ∈ R' ↔ concatTuple m l u z ∈ R }`,
2. For every `op : BorelChoiceOp V X l B 𝒞₀`:
   - `∀ u ∈ S₀, u ∈ apply (op.Φ m) R'`,
   - `S₀ ∩ { u | u ∉ apply (op.Φ m) R }` is NOT positive in `U^m`
     (so in every `C_m`-generic extension, `u_m ∈ S₀` forces
     `R(u_m, -) ∈ g_r^{(m)}`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns CaptureTheta
open CaptureBorelStep TagPartition

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_Vbgs (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-- Helper: `Distinct m t` is Borel in `tuples V X (zfNat m)`. -/
theorem borel_distinct (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V) (m : ℕ) :
    ZFSet.sep (Distinct (zfNat m)) (tuples V X (zfNat m)) ∈ borel V X (zfNat m) := by
  have hmV : zfNat.{u} m ∈ V := zfNat_mem_Vbgs m
  have hTm : tuples V X (zfNat m) ∈ V := tuples_mem _ hx _ hmV
  have hBm : borel V X (zfNat m) ∈ V := borel_mem _ hx _ hmV
  have hne_mem : ∀ i ∈ zfNat.{u} m, ∀ j ∈ zfNat.{u} m,
      ZFSet.sep (fun t ↦ apply t i ≠ apply t j) (tuples V X (zfNat m)) ∈
        borel V X (zfNat m) := fun i hi j hj ↦
    borel_ne_coords hx hreals hi hj
  let 𝒟 := ZFSet.sep (fun S ↦ ∃ i ∈ zfNat.{u} m, ∃ j ∈ zfNat.{u} m, i ≠ j ∧
      S = ZFSet.sep (fun t ↦ apply t i ≠ apply t j) (tuples V X (zfNat m)))
    (borel V X (zfNat m))
  have h𝒟m : 𝒟 ∈ V := by
    have _ := hTm
    have hdef : Definable1 V fun S ↦ ∃ i ∈ zfNat.{u} m, ∃ j ∈ zfNat.{u} m, i ≠ j ∧
        ∀ t ∈ V, t ∈ S ↔ t ∈ tuples V X (zfNat m) ∧ apply t i ≠ apply t j := by
      zfdef [def_app (V := V), app_mem (V := V)]
    refine sep_mem_of_definable (hdef.of_iff fun ρ hρ ↦ exists_congr fun i ↦
      and_congr_right fun hi ↦ exists_congr fun j ↦ and_congr_right fun hj ↦
      and_congr_right fun _ ↦ ?_) hBm
    have _ : i ∈ V := TransitiveModel.trans hmV hi
    have _ : j ∈ V := TransitiveModel.trans hmV hj
    have hsm : ZFSet.sep (fun t ↦ apply t i ≠ apply t j) (tuples V X (zfNat m)) ∈ V :=
      sep_mem_of_definable (by zfdef [def_app (V := V), app_mem (V := V)]) hTm
    exact ⟨fun hall ↦ ZFSet.ext fun t ↦ by
        by_cases ht : t ∈ V
        · rw [hall t ht, ZFSet.mem_sep]
        · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (hρ 0) h1)).elim,
            fun h1 ↦ (ht (TransitiveModel.trans hsm h1)).elim⟩,
      fun he t _ ↦ by rw [he, ZFSet.mem_sep]⟩
  have h𝒟c : IsCountableIn V 𝒟 := by
    let P := ZFSet.prod (zfNat.{u} m) (zfNat.{u} m)
    have hPm : P ∈ V := prod_mem hmV hmV
    have hPc : IsCountableIn V P :=
      isCountableIn_of_hasInjectionIn hPm (prod_mem omega_mem omega_mem)
        (hasInjectionIn_of_subset hPm fun z hz ↦ by
          obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hz
          exact ZFSet.pair_mem_prod.mpr
            ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hi,
             isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hj⟩)
        (isCountableIn_of_hasInjectionIn (prod_mem omega_mem omega_mem) omega_mem
          hasInjectionIn_omega_prod_omega isCountableIn_omega)
    let Q := ZFSet.sep (fun p ↦ ∃ i ∈ zfNat.{u} m, ∃ j ∈ zfNat.{u} m,
      p = ZFSet.pair i j ∧ i ≠ j) P
    have hQm : Q ∈ V := sep_mem_of_definable (by zfdef) hPm
    have hQc : IsCountableIn V Q := isCountableIn_of_subset hQm hPm ZFSet.sep_subset hPc
    let f := ZFSet.pairSep (fun p S ↦ ∃ i ∈ zfNat.{u} m, ∃ j ∈ zfNat.{u} m,
      p = ZFSet.pair i j ∧
        S = ZFSet.sep (fun t ↦ apply t i ≠ apply t j) (tuples V X (zfNat m))) Q 𝒟
    have hfm : f ∈ V := by
      have _ := hTm
      have hdef : Definable2 V fun p S ↦ ∃ i ∈ zfNat.{u} m, ∃ j ∈ zfNat.{u} m,
          p = ZFSet.pair i j ∧
          ∀ t ∈ V, t ∈ S ↔ t ∈ tuples V X (zfNat m) ∧ apply t i ≠ apply t j := by
        zfdef [def_app (V := V), app_mem (V := V)]
      refine pairSep_mem (hdef.of_iff fun ρ hρ ↦ exists_congr fun i ↦
        and_congr_right fun hi ↦ exists_congr fun j ↦ and_congr_right fun hj ↦
        and_congr_right fun _ ↦ ?_) hQm h𝒟m
      have _ : i ∈ V := TransitiveModel.trans hmV hi
      have _ : j ∈ V := TransitiveModel.trans hmV hj
      have hsm : ZFSet.sep (fun t ↦ apply t i ≠ apply t j) (tuples V X (zfNat m)) ∈ V :=
        sep_mem_of_definable (by zfdef [def_app (V := V), app_mem (V := V)]) hTm
      exact ⟨fun hall ↦ ZFSet.ext fun t ↦ by
          by_cases ht : t ∈ V
          · rw [hall t ht, ZFSet.mem_sep]
          · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (hρ 1) h1)).elim,
              fun h1 ↦ (ht (TransitiveModel.trans hsm h1)).elim⟩,
        fun he t _ ↦ by rw [he, ZFSet.mem_sep]⟩
    have hff : ZFSet.IsFunc Q 𝒟 f := ⟨Filling.pairSep_subset, fun p hp ↦ by
      obtain ⟨-, i, hi, j, hj, rfl, hne⟩ := ZFSet.mem_sep.mp hp
      refine ⟨_, Filling.pair_mem_pairSep.mpr ⟨hp, ZFSet.mem_sep.mpr
        ⟨hne_mem i hi j hj, i, hi, j, hj, hne, rfl⟩, i, hi, j, hj, rfl, rfl⟩, fun S hS ↦ ?_⟩
      obtain ⟨_, _, i', _, j', _, heq, rfl⟩ := Filling.pair_mem_pairSep.mp hS
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq; rfl⟩
    have hfr : ran f = 𝒟 := ZFSet.ext fun S ↦ ⟨fun hS ↦ by
        obtain ⟨p, hp⟩ := mem_ran.mp hS
        exact (ZFSet.pair_mem_prod.mp (hff.1 hp)).2,
      fun hS ↦ by
        obtain ⟨-, i, hi, j, hj, hne, rfl⟩ := ZFSet.mem_sep.mp hS
        exact mem_ran.mpr ⟨ZFSet.pair i j, Filling.pair_mem_pairSep.mpr
          ⟨ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩, i, hi, j, hj, rfl, hne⟩,
           hS, i, hi, j, hj, rfl, rfl⟩⟩⟩
    exact hfr ▸ countable_range hQm hQc hfm hff
  have hEq : ZFSet.sep (Distinct (zfNat m)) (tuples V X (zfNat m)) =
      ZFSet.sep (fun t ↦ ∀ S ∈ 𝒟, t ∈ S) (tuples V X (zfNat m)) := ZFSet.ext fun t ↦ by
    simp only [ZFSet.mem_sep, Distinct]
    refine and_congr_right fun ht ↦ ⟨fun hd S hS ↦ ?_, fun ha i hi j hj hij ↦ ?_⟩
    · obtain ⟨-, i, hi, j, hj, hne, rfl⟩ := ZFSet.mem_sep.mp hS
      exact ZFSet.mem_sep.mpr ⟨ht, fun heq ↦ hne (hd i hi j hj heq)⟩
    · by_contra hne
      have hmem : ZFSet.sep (fun t ↦ apply t i ≠ apply t j) (tuples V X (zfNat m)) ∈ 𝒟 :=
        ZFSet.mem_sep.mpr ⟨hne_mem i hi j hj, i, hi, j, hj, hne, rfl⟩
      exact (ZFSet.mem_sep.mp (ha _ hmem)).2 hij
  rw [hEq]
  exact borel_sInter' hx hmV h𝒟m ZFSet.sep_subset h𝒟c

/-- Helper: `CaptureVertices.Avoids (zfNat m) · D` is Borel in `tuples V X (zfNat m)`
for any countable `D ⊆ X`. -/
theorem borel_avoids (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V) (m : ℕ)
    {D : ZFSet.{u}} (hDm : D ∈ V) (hDX : D ⊆ X) (hDc : IsCountableIn V D) :
    ZFSet.sep (fun t ↦ CaptureVertices.Avoids (zfNat m) t D) (tuples V X (zfNat m)) ∈
      borel V X (zfNat m) := by
  have hmV : zfNat.{u} m ∈ V := zfNat_mem_Vbgs m
  have hTm : tuples V X (zfNat m) ∈ V := tuples_mem _ hx _ hmV
  have hBm : borel V X (zfNat m) ∈ V := borel_mem _ hx _ hmV
  have hne_mem : ∀ i ∈ zfNat.{u} m, ∀ d ∈ D,
      ZFSet.sep (fun t ↦ apply t i ≠ d) (tuples V X (zfNat m)) ∈
        borel V X (zfNat m) := fun i hi d hd ↦
    borel_ne_const hx hreals hi (hDX hd)
  let 𝒟 := ZFSet.sep (fun S ↦ ∃ i ∈ zfNat.{u} m, ∃ d ∈ D,
      S = ZFSet.sep (fun t ↦ apply t i ≠ d) (tuples V X (zfNat m)))
    (borel V X (zfNat m))
  have h𝒟m : 𝒟 ∈ V := by
    have _ := hTm; have _ := hDm
    have hdef : Definable1 V fun S ↦ ∃ i ∈ zfNat.{u} m, ∃ d ∈ D,
        ∀ t ∈ V, t ∈ S ↔ t ∈ tuples V X (zfNat m) ∧ apply t i ≠ d := by
      zfdef [def_app (V := V), app_mem (V := V)]
    refine sep_mem_of_definable (hdef.of_iff fun ρ hρ ↦ exists_congr fun i ↦
      and_congr_right fun hi ↦ exists_congr fun d ↦ and_congr_right fun hd ↦ ?_) hBm
    have _ : i ∈ V := TransitiveModel.trans hmV hi
    have _ : d ∈ V := TransitiveModel.trans hDm hd
    have hsm : ZFSet.sep (fun t ↦ apply t i ≠ d) (tuples V X (zfNat m)) ∈ V :=
      sep_mem_of_definable (by zfdef [def_app (V := V), app_mem (V := V)]) hTm
    exact ⟨fun hall ↦ ZFSet.ext fun t ↦ by
        by_cases ht : t ∈ V
        · rw [hall t ht, ZFSet.mem_sep]
        · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (hρ 0) h1)).elim,
            fun h1 ↦ (ht (TransitiveModel.trans hsm h1)).elim⟩,
      fun he t _ ↦ by rw [he, ZFSet.mem_sep]⟩
  have h𝒟c : IsCountableIn V 𝒟 := by
    let P := ZFSet.prod (zfNat.{u} m) D
    have hPm : P ∈ V := prod_mem hmV hDm
    have hmc : IsCountableIn V (zfNat.{u} m) :=
      isCountableIn_of_subset hmV omega_mem
        (fun _ h ↦ isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) h) isCountableIn_omega
    have hPc : IsCountableIn V P := by
      obtain ⟨fi, hfim, hfii⟩ := hmc
      obtain ⟨gd, hgdm, hgdi⟩ := hDc
      have hprod := hasInjectionIn_trans hPm (prod_mem omega_mem omega_mem) omega_mem
        ⟨ZFSet.pairSep (fun p q ↦ ∃ i ∈ zfNat.{u} m, ∃ d ∈ D,
            p = ZFSet.pair i d ∧ q = ZFSet.pair (apply fi i) (apply gd d))
          P (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
         by have _ := hfim; have _ := hgdm
            exact pairSep_mem (by zfdef [def_app (V := V), app_mem (V := V)]) hPm
              (prod_mem omega_mem omega_mem),
         ⟨Filling.pairSep_subset, fun p hp ↦ by
            obtain ⟨i, hi, d, hd, rfl⟩ := ZFSet.mem_prod.mp hp
            refine ⟨_, Filling.pair_mem_pairSep.mpr ⟨hp, ZFSet.pair_mem_prod.mpr
              ⟨apply_mem_codomain hfii.1 hi, apply_mem_codomain hgdi.1 hd⟩,
              i, hi, d, hd, rfl, rfl⟩, fun q hq ↦ ?_⟩
            obtain ⟨_, _, i', _, d', _, he, rfl⟩ := Filling.pair_mem_pairSep.mp hq
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl⟩,
         fun p₁ hp₁ p₂ hp₂ q _ h1 h2 ↦ by
            obtain ⟨_, _, i₁, hi₁, d₁, hd₁, rfl, rfl⟩ := Filling.pair_mem_pairSep.mp h1
            obtain ⟨_, _, i₂, hi₂, d₂, hd₂, rfl, he⟩ := Filling.pair_mem_pairSep.mp h2
            obtain ⟨hf, hg⟩ := ZFSet.pair_inj.mp he
            have hi_eq := hfii.2 i₁ hi₁ i₂ hi₂ _ (apply_mem_codomain hfii.1 hi₁)
              (CaptureVertices.graph hfii.1 hi₁) (hf ▸ CaptureVertices.graph hfii.1 hi₂)
            have hd_eq := hgdi.2 d₁ hd₁ d₂ hd₂ _ (apply_mem_codomain hgdi.1 hd₁)
              (CaptureVertices.graph hgdi.1 hd₁) (hg ▸ CaptureVertices.graph hgdi.1 hd₂)
            rw [hi_eq, hd_eq]⟩
        hasInjectionIn_omega_prod_omega
      exact hprod
    let f := ZFSet.pairSep (fun p S ↦ ∃ i ∈ zfNat.{u} m, ∃ d ∈ D,
      p = ZFSet.pair i d ∧
        S = ZFSet.sep (fun t ↦ apply t i ≠ d) (tuples V X (zfNat m))) P 𝒟
    have hfm : f ∈ V := by
      have _ := hTm; have _ := hDm
      have hdef : Definable2 V fun p S ↦ ∃ i ∈ zfNat.{u} m, ∃ d ∈ D,
          p = ZFSet.pair i d ∧
          ∀ t ∈ V, t ∈ S ↔ t ∈ tuples V X (zfNat m) ∧ apply t i ≠ d := by
        zfdef [def_app (V := V), app_mem (V := V)]
      refine pairSep_mem (hdef.of_iff fun ρ hρ ↦ exists_congr fun i ↦
        and_congr_right fun hi ↦ exists_congr fun d ↦ and_congr_right fun hd ↦
        and_congr_right fun _ ↦ ?_) hPm h𝒟m
      have _ : i ∈ V := TransitiveModel.trans hmV hi
      have _ : d ∈ V := TransitiveModel.trans hDm hd
      have hsm : ZFSet.sep (fun t ↦ apply t i ≠ d) (tuples V X (zfNat m)) ∈ V :=
        sep_mem_of_definable (by zfdef [def_app (V := V), app_mem (V := V)]) hTm
      exact ⟨fun hall ↦ ZFSet.ext fun t ↦ by
          by_cases ht : t ∈ V
          · rw [hall t ht, ZFSet.mem_sep]
          · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (hρ 1) h1)).elim,
              fun h1 ↦ (ht (TransitiveModel.trans hsm h1)).elim⟩,
        fun he t _ ↦ by rw [he, ZFSet.mem_sep]⟩
    have hff : ZFSet.IsFunc P 𝒟 f := ⟨Filling.pairSep_subset, fun p hp ↦ by
      obtain ⟨i, hi, d, hd, rfl⟩ := ZFSet.mem_prod.mp hp
      refine ⟨_, Filling.pair_mem_pairSep.mpr ⟨hp, ZFSet.mem_sep.mpr
        ⟨hne_mem i hi d hd, i, hi, d, hd, rfl⟩, i, hi, d, hd, rfl, rfl⟩, fun S hS ↦ ?_⟩
      obtain ⟨_, _, i', _, d', _, he, rfl⟩ := Filling.pair_mem_pairSep.mp hS
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl⟩
    have hfr : ran f = 𝒟 := ZFSet.ext fun S ↦ ⟨fun hS ↦ by
        obtain ⟨p, hp⟩ := mem_ran.mp hS
        exact (ZFSet.pair_mem_prod.mp (hff.1 hp)).2,
      fun hS ↦ by
        obtain ⟨-, i, hi, d, hd, rfl⟩ := ZFSet.mem_sep.mp hS
        exact mem_ran.mpr ⟨ZFSet.pair i d, Filling.pair_mem_pairSep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hd⟩, hS, i, hi, d, hd, rfl, rfl⟩⟩⟩
    exact hfr ▸ countable_range hPm hPc hfm hff
  have hEq : ZFSet.sep (fun t ↦ CaptureVertices.Avoids (zfNat m) t D) (tuples V X (zfNat m)) =
      ZFSet.sep (fun t ↦ ∀ S ∈ 𝒟, t ∈ S) (tuples V X (zfNat m)) := ZFSet.ext fun t ↦ by
    simp only [ZFSet.mem_sep, CaptureVertices.Avoids]
    refine and_congr_right fun ht ↦ ⟨fun ha S hS ↦ ?_, fun ha i hi hd ↦ ?_⟩
    · obtain ⟨-, i, hi, d, hd, rfl⟩ := ZFSet.mem_sep.mp hS
      exact ZFSet.mem_sep.mpr ⟨ht, fun heq ↦ ha i hi (heq ▸ hd)⟩
    · have hmem : ZFSet.sep (fun s ↦ apply s i ≠ apply t i) (tuples V X (zfNat m)) ∈ 𝒟 :=
        ZFSet.mem_sep.mpr ⟨hne_mem i hi (apply t i) hd, i, hi, apply t i, hd, rfl⟩
      exact (ZFSet.mem_sep.mp (ha _ hmem)).2 rfl
  rw [hEq]
  exact borel_sInter' hx hmV h𝒟m ZFSet.sep_subset h𝒟c

/-- Fixing the right `l`-tuple `z ∈ tuples V X (zfNat l)` in a Borel set
`R ∈ borel V X (zfNat (m + l))` produces a Borel subset of `tuples V X (zfNat m)`. -/
theorem borel_fix_right (hx : X ∈ V) {m : ℕ} :
    ∀ {l : ℕ} {R z : ZFSet.{u}},
      R ∈ borel V X (zfNat (m + l)) →
      z ∈ tuples V X (zfNat l) →
      ZFSet.sep (fun u ↦ concatTuple m l u z ∈ R) (tuples V X (zfNat m)) ∈
        borel V X (zfNat m)
  | 0, R, z, hR, hz => by
    have h0t : (∅ : ZFSet.{u}) ∈ tuples V X (zfNat 0) :=
      (mem_tuples hx (zfNat_mem_omega 0)).mpr
        ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
         fun i hi ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim⟩
    have hz0 : z = ∅ := ZFSet.ext fun w ↦ ⟨fun hw ↦ by
        obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp
          (((mem_tuples hx (zfNat_mem_omega 0)).mp hz).1 hw)
        exact (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim,
      fun hw ↦ (ZFSet.notMem_empty w hw).elim⟩
    subst hz0
    have hEq : ZFSet.sep (fun u ↦ concatTuple m 0 u ∅ ∈ R) (tuples V X (zfNat m)) = R := by
      ext u; simp only [ZFSet.mem_sep]
      constructor
      · rintro ⟨hu, hm⟩
        have heq : concatTuple m 0 u ∅ = u :=
          func_ext (by simpa [Nat.add_zero] using
              (mem_tuples hx (zfNat_mem_omega (m + 0))).mp (concatTuple_mem_tuples hx hu h0t))
            ((mem_tuples hx (zfNat_mem_omega m)).mp hu) fun idx hidx ↦ by
              obtain ⟨q, rfl⟩ := index_cases hidx
              change apply (zfFinSeq (m + 0) fun w : Fin (m + 0) ↦
                if w.val < m then apply u (zfNat w.val) else apply ∅ (zfNat (w.val - m)))
                (zfNat q.val) = _
              have hq' : (⟨q.val, by omega⟩ : Fin (m + 0)).val = q.val := rfl
              rw [← hq', tuple_apply _ ⟨q.val, by omega⟩]; simp [q.isLt]
        exact heq ▸ hm
      · intro hm
        have hu : u ∈ tuples V X (zfNat m) := by
          simpa [Nat.add_zero] using borel_sub hx (zfNat_mem_Vbgs (m + 0)) hR hm
        have heq : concatTuple m 0 u ∅ = u :=
          func_ext (by simpa [Nat.add_zero] using
              (mem_tuples hx (zfNat_mem_omega (m + 0))).mp (concatTuple_mem_tuples hx hu h0t))
            ((mem_tuples hx (zfNat_mem_omega m)).mp hu) fun idx hidx ↦ by
              obtain ⟨q, rfl⟩ := index_cases hidx
              change apply (zfFinSeq (m + 0) fun w : Fin (m + 0) ↦
                if w.val < m then apply u (zfNat w.val) else apply ∅ (zfNat (w.val - m)))
                (zfNat q.val) = _
              have hq' : (⟨q.val, by omega⟩ : Fin (m + 0)).val = q.val := rfl
              rw [← hq', tuple_apply _ ⟨q.val, by omega⟩]; simp [q.isLt]
        exact ⟨hu, heq.symm ▸ hm⟩
    rw [hEq]; simpa [Nat.add_zero] using hR
  | l + 1, R, z, hR, hz => by
    have hd : apply z (zfNat l) ∈ X :=
      apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega (l + 1))).mp hz)
        (index_mem (Fin.last l))
    let z' := zfFinSeq l fun i : Fin l ↦ apply z (zfNat i.val)
    have hz' : z' ∈ tuples V X (zfNat l) :=
      (mem_tuples hx (zfNat_mem_omega l)).mpr (tuple_func fun i ↦
        apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega (l + 1))).mp hz)
          (index_mem i.castSucc))
    have hsnoc : snocTuple l z' (apply z (zfNat l)) = z := by
      have hsn_f := (mem_tuples hx (zfNat_mem_omega (l + 1))).mp (snocTuple_mem_tuples hx hz' hd)
      refine func_ext hsn_f
        ((mem_tuples hx (zfNat_mem_omega (l + 1))).mp hz) fun idx hidx ↦ ?_
      obtain ⟨q, rfl⟩ := index_cases hidx
      by_cases hlt : q.val < l
      · rw [apply_snocTuple_lt hx hz' hd (index_mem ⟨q.val, hlt⟩)]
        exact tuple_apply (fun i : Fin l ↦ apply z (zfNat i.val)) ⟨q.val, hlt⟩
      · have hql : q.val = l := by omega
        rw [hql, apply_snocTuple_last hx hz' hd]
    have hR' : ZFSet.sep (fun t ↦ snocTuple (m + l) t (apply z (zfNat l)) ∈ R)
        (tuples V X (zfNat (m + l))) ∈ borel V X (zfNat (m + l)) :=
      borel_snoc_const hx hd hR
    have hih := borel_fix_right hx hR' hz'
    have hEq : ZFSet.sep (fun u ↦ concatTuple m (l + 1) u z ∈ R) (tuples V X (zfNat m)) =
        ZFSet.sep (fun u ↦ concatTuple m l u z' ∈
          ZFSet.sep (fun t ↦ snocTuple (m + l) t (apply z (zfNat l)) ∈ R)
            (tuples V X (zfNat (m + l)))) (tuples V X (zfNat m)) := by
      ext u; simp only [ZFSet.mem_sep]
      refine and_congr_right fun hu ↦ ?_
      have hct := concatTuple_mem_tuples hx hu hz'
      have hseq : snocTuple (m + l) (concatTuple m l u z') (apply z (zfNat l)) =
          concatTuple m (l + 1) u z := by
        refine func_ext
          ((mem_tuples hx (zfNat_mem_omega (m + l + 1))).mp
            (snocTuple_mem_tuples hx hct hd))
          ((mem_tuples hx (zfNat_mem_omega (m + (l + 1)))).mp
            (concatTuple_mem_tuples hx hu hz)) fun idx hidx ↦ ?_
        obtain ⟨q, rfl⟩ := index_cases hidx
        by_cases hlast : q.val = m + l
        · rw [hlast, apply_snocTuple_last hx hct hd]
          change _ = apply (zfFinSeq (m + (l + 1)) fun w : Fin (m + (l + 1)) ↦
            if w.val < m then apply u (zfNat w.val)
            else apply z (zfNat (w.val - m))) (zfNat (m + l))
          have hq' : (⟨m + l, by omega⟩ : Fin (m + (l + 1))).val = m + l := rfl
          rw [← hq', tuple_apply _ ⟨m + l, by omega⟩, ite_eq_right (by omega : ¬ m + l < m),
            show m + l - m = l by omega]
        · have hlt : q.val < m + l := by omega
          rw [apply_snocTuple_lt hx hct hd (index_mem ⟨q.val, hlt⟩)]
          change apply (zfFinSeq (m + l) fun w : Fin (m + l) ↦
            if w.val < m then apply u (zfNat w.val) else apply z' (zfNat (w.val - m)))
            (zfNat q.val) =
            apply (zfFinSeq (m + (l + 1)) fun w : Fin (m + (l + 1)) ↦
              if w.val < m then apply u (zfNat w.val)
              else apply z (zfNat (w.val - m))) (zfNat q.val)
          have h1 : (⟨q.val, hlt⟩ : Fin (m + l)).val = q.val := rfl
          have h2 : (⟨q.val, by omega⟩ : Fin (m + (l + 1))).val = q.val := rfl
          rw [← h1, tuple_apply _ ⟨q.val, hlt⟩, ← h2, tuple_apply _ ⟨q.val, by omega⟩]
          by_cases hqm : q.val < m
          · rw [ite_eq_left hqm, ite_eq_left hqm]
          · rw [ite_eq_right hqm, ite_eq_right hqm]
            exact tuple_apply (fun i : Fin l ↦ apply z (zfNat i.val)) ⟨q.val - m, by omega⟩
      rw [hseq]; exact ⟨fun h ↦ ⟨hct, h⟩, fun h ↦ h.2⟩
    rw [hEq]; exact hih

/-- Internal representation of a finite list of coordinate maps
`π : Fin p → Fin m → Fin r` as a `ZFSet` in `V`. -/
private def patternSet (V : Set ZFSet.{u}) [TransitiveModel V] (m : ℕ) : ZFSet.{u} :=
  ZFSet.sep (fun w ↦ ∃ p ∈ ZFSet.omega.{u}, ∃ r ∈ ZFSet.omega.{u}, ∃ f ∈ V,
    w = ZFSet.pair (ZFSet.pair p r) f ∧
      ZFSet.IsFunc (ZFSet.prod p (zfNat.{u} m)) r f)
    (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (powersetIn V (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} m)) ZFSet.omega.{u})))

/-- Helper: given a finite list of tuples `us : List ZFSet` in `tuples V X (zfNat m)`
all avoiding `D`, there exist `r ≤ us.length * m`, a distinct tuple `x ∈ tuples V X (zfNat r)`
avoiding `D`, and a pattern function `f : us.length × m → r` in `V` recovering each `u ∈ us`. -/
private theorem compress_tuples (hx : X ∈ V) (m : ℕ) {D : ZFSet.{u}}
    (us : List ZFSet.{u})
    (hus : ∀ u ∈ us, u ∈ tuples V X (zfNat m) ∧ CaptureVertices.Avoids (zfNat m) u D) :
    ∃ (r : ℕ) (x : ZFSet.{u}) (π : Fin us.length → Fin m → Fin r),
      x ∈ tuples V X (zfNat r) ∧ Distinct (zfNat r) x ∧
      CaptureVertices.Avoids (zfNat r) x D ∧
      ∀ (i : Fin us.length), reindexTuple r m (π i) x = us[i.val] := by
  induction us with
  | nil =>
    refine ⟨0, ∅, fun i ↦ i.elim0,
      (mem_tuples hx (zfNat_mem_omega 0)).mpr
        ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
         fun i hi ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim⟩,
      fun i hi _ _ _ ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim,
      fun i hi _ ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim,
      fun i ↦ i.elim0⟩
  | cons u us ih =>
    obtain ⟨r₀, x₀, π₀, hx₀, hd₀, ha₀, hrec₀⟩ :=
      ih fun v hv ↦ hus v (List.mem_cons_of_mem u hv)
    have hu := (hus u (List.mem_cons_self ..)).1
    have hu_av := (hus u (List.mem_cons_self ..)).2
    have hadd_one : ∀ (k : ℕ) (r : ℕ) (x : ZFSet.{u}),
        x ∈ tuples V X (zfNat r) → Distinct (zfNat r) x →
        CaptureVertices.Avoids (zfNat r) x D →
        ∀ (w : ZFSet.{u}), w ∈ tuples V X (zfNat k) →
          CaptureVertices.Avoids (zfNat k) w D →
        ∃ (r' : ℕ) (x' : ZFSet.{u}) (inc : Fin r → Fin r') (map : Fin k → Fin r'),
          x' ∈ tuples V X (zfNat r') ∧ Distinct (zfNat r') x' ∧
          CaptureVertices.Avoids (zfNat r') x' D ∧
          (∀ j : Fin r, apply x' (zfNat (inc j).val) = apply x (zfNat j.val)) ∧
          (∀ j : Fin k, apply x' (zfNat (map j).val) = apply w (zfNat j.val)) := by
      intro k
      induction k with
      | zero =>
        intro r x hxt hxd hxa _ _ _
        exact ⟨r, x, id, fun j ↦ j.elim0, hxt, hxd, hxa, fun _ ↦ rfl, fun j ↦ j.elim0⟩
      | succ k ihk =>
        intro r x hxt hxd hxa w hwt hwa
        let w' := zfFinSeq k fun j : Fin k ↦ apply w (zfNat j.val)
        have hw't : w' ∈ tuples V X (zfNat k) :=
          (mem_tuples hx (zfNat_mem_omega k)).mpr (tuple_func fun j ↦
            apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega (k + 1))).mp hwt)
              (index_mem j.castSucc))
        have hw'a : CaptureVertices.Avoids (zfNat k) w' D := fun j hj ↦ by
          obtain ⟨s, rfl⟩ := index_cases hj
          rw [tuple_apply (fun i : Fin k ↦ apply w (zfNat i.val)) s]
          exact hwa (zfNat s.val) (index_mem s.castSucc)
        obtain ⟨r₁, x₁, inc₁, map₁, hx₁, hd₁, ha₁, hinc₁, hmap₁⟩ :=
          ihk r x hxt hxd hxa w' hw't hw'a
        let d := apply w (zfNat k)
        have hdX : d ∈ X :=
          apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega (k + 1))).mp hwt)
            (index_mem (Fin.last k))
        have hdD : d ∉ D := hwa (zfNat k) (index_mem (Fin.last k))
        by_cases hhit : ∃ j : Fin r₁, apply x₁ (zfNat j.val) = d
        · obtain ⟨j₀, hj₀⟩ := hhit
          refine ⟨r₁, x₁, inc₁, fun j ↦
            if h : j.val < k then map₁ ⟨j.val, h⟩ else j₀,
            hx₁, hd₁, ha₁, hinc₁, fun j ↦ ?_⟩
          by_cases h : j.val < k
          · simp only [dite_eq_left h]
            have h1 := hmap₁ ⟨j.val, h⟩
            have h2 := tuple_apply (fun i : Fin k ↦ apply w (zfNat i.val)) ⟨j.val, h⟩
            exact h1.trans h2
          · have hjk : j.val = k := by have := j.isLt; omega
            have hj_eq : j = Fin.last k := Fin.ext hjk
            rw [hj_eq]
            simp only [Fin.val_last, lt_irrefl, ↓reduceDIte, hj₀]
            rfl
        · push Not at hhit
          refine ⟨r₁ + 1, snocTuple r₁ x₁ d,
            fun j ↦ (inc₁ j).castSucc,
            fun j ↦ if h : j.val < k then (map₁ ⟨j.val, h⟩).castSucc else Fin.last r₁,
            snocTuple_mem_tuples hx hx₁ hdX, ?_, ?_, ?_, ?_⟩
          · intro a ha b hb heq
            obtain ⟨sa, rfl⟩ := index_cases ha
            obtain ⟨sb, rfl⟩ := index_cases hb
            by_cases ha' : sa.val < r₁ <;> by_cases hb' : sb.val < r₁
            · rw [apply_snocTuple_lt hx hx₁ hdX (index_mem ⟨sa.val, ha'⟩),
                apply_snocTuple_lt hx hx₁ hdX (index_mem ⟨sb.val, hb'⟩)] at heq
              exact hd₁ (zfNat sa.val) (index_mem ⟨sa.val, ha'⟩)
                (zfNat sb.val) (index_mem ⟨sb.val, hb'⟩) heq
            · rw [apply_snocTuple_lt hx hx₁ hdX (index_mem ⟨sa.val, ha'⟩),
                show sb.val = r₁ by have := sb.isLt; omega,
                apply_snocTuple_last hx hx₁ hdX] at heq
              exact (hhit ⟨sa.val, ha'⟩ heq).elim
            · rw [show sa.val = r₁ by have := sa.isLt; omega,
                apply_snocTuple_last hx hx₁ hdX,
                apply_snocTuple_lt hx hx₁ hdX (index_mem ⟨sb.val, hb'⟩)] at heq
              exact (hhit ⟨sb.val, hb'⟩ heq.symm).elim
            · exact congrArg zfNat (by have := sa.isLt; have := sb.isLt; omega)
          · intro a ha
            obtain ⟨sa, rfl⟩ := index_cases ha
            by_cases ha' : sa.val < r₁
            · rw [apply_snocTuple_lt hx hx₁ hdX (index_mem ⟨sa.val, ha'⟩)]
              exact ha₁ (zfNat sa.val) (index_mem ⟨sa.val, ha'⟩)
            · rw [show sa.val = r₁ by have := sa.isLt; omega,
                apply_snocTuple_last hx hx₁ hdX]; exact hdD
          · intro j
            have := apply_snocTuple_lt hx hx₁ hdX (index_mem (inc₁ j))
            change apply (snocTuple r₁ x₁ d) (zfNat (inc₁ j).val) = apply x (zfNat j.val)
            exact this.trans (hinc₁ j)
          · intro j
            dsimp only
            by_cases h : j.val < k
            · rw [dite_eq_left h]
              have := apply_snocTuple_lt hx hx₁ hdX (index_mem (map₁ ⟨j.val, h⟩))
              change apply (snocTuple r₁ x₁ d) (zfNat (map₁ ⟨j.val, h⟩).val) = _
              rw [this, hmap₁ ⟨j.val, h⟩,
                tuple_apply (fun i : Fin k ↦ apply w (zfNat i.val)) ⟨j.val, h⟩]
            · rw [dite_eq_right h, show j.val = k by have := j.isLt; omega]
              exact apply_snocTuple_last hx hx₁ hdX
    obtain ⟨r, x, inc, map, hxt, hxd, hxa, hinc, hmap⟩ :=
      hadd_one m r₀ x₀ hx₀ hd₀ ha₀ u hu hu_av
    refine ⟨r, x, fun i ↦
      if h : i.val = 0 then map else fun j ↦ inc (π₀ ⟨i.val - 1, by
        have := i.isLt; change i.val < us.length + 1 at this; omega⟩ j),
      hxt, hxd, hxa, fun i ↦ ?_⟩
    by_cases h : i.val = 0
    · simp only [dite_eq_left h]
      refine func_ext ((mem_tuples hx (zfNat_mem_omega m)).mp
          (reindexTuple_mem_tuples hx map hxt))
        ((mem_tuples hx (zfNat_mem_omega m)).mp (by simpa [h] using hu)) fun idx hidx ↦ ?_
      obtain ⟨q, rfl⟩ := index_cases hidx
      rw [apply_reindexTuple map x q, hmap q]
      simp [h]
    · simp only [dite_eq_right h]
      have hi_lt : i.val - 1 < us.length := by
        have := i.isLt; change i.val < us.length + 1 at this; omega
      have hidx_eq : (u :: us)[i.val] = us[i.val - 1]'hi_lt := by
        cases i with
        | mk n hn =>
          cases n with
          | zero => exact (h rfl).elim
          | succ k => rfl
      rw [hidx_eq, ← hrec₀ ⟨i.val - 1, hi_lt⟩]
      refine func_ext ((mem_tuples hx (zfNat_mem_omega m)).mp
          (reindexTuple_mem_tuples hx (fun j ↦ inc (π₀ ⟨i.val - 1, hi_lt⟩ j)) hxt))
        ((mem_tuples hx (zfNat_mem_omega m)).mp
          (reindexTuple_mem_tuples hx (π₀ ⟨i.val - 1, hi_lt⟩) hx₀)) fun idx hidx ↦ ?_
      obtain ⟨q, rfl⟩ := index_cases hidx
      rw [apply_reindexTuple _ x q, apply_reindexTuple _ x₀ q, hinc]

set_option linter.longDeclaration false in
/-- Helper: given a countable family of tuples `R ∈ borel V X (zfNat (m + l))`,
build a single countable exclusion set `D_all ⊆ X` covering Statement 3's `D₀`
for EVERY finite conjunction of `R(x ∘ π_i, z)` over all finite patterns `π`. -/
private theorem exists_pattern_exclusion (hx : X ∈ V) {m l : ℕ} {B R : ZFSet.{u}}
    (hBm : B ∈ V) (hBsub : B ⊆ tuples V X (zfNat l))
    (hR : R ∈ borel V X (zfNat (m + l)))
    (hpos_ext : ∀ (r : ℕ) (S : ZFSet.{u}), S ∈ borel V X (zfNat (r + l)) →
      ∃ D₀ ∈ V, D₀ ⊆ X ∧ IsCountableIn V D₀ ∧
        ∀ x ∈ tuples V X (zfNat r),
          Positive V X (zfNat l) (ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S) B) ↔
            ∃ y ∈ tuples V X (zfNat l), Distinct (zfNat l) y ∧
              CaptureVertices.Avoids (zfNat l) y D₀ ∧
              (∀ i ∈ zfNat r, ∀ j ∈ zfNat l, apply x i ≠ apply y j) ∧
              concatTuple r l x y ∈ S) :
    ∃ D_all ∈ V, D_all ⊆ X ∧ IsCountableIn V D_all ∧
      ∀ (r p : ℕ) (π : Fin p → Fin m → Fin r),
        ∀ x ∈ tuples V X (zfNat r), ∀ z₀ ∈ tuples V X (zfNat l),
          Distinct (zfNat l) z₀ → CaptureVertices.Avoids (zfNat l) z₀ D_all →
          (∀ i ∈ zfNat r, ∀ j ∈ zfNat l, apply x i ≠ apply z₀ j) →
          (∀ i : Fin p, concatTuple m l (reindexTuple r m (π i) x) z₀ ∈ R) →
          Positive V X (zfNat l) (ZFSet.sep (fun z ↦
            ∀ i : Fin p, concatTuple m l (reindexTuple r m (π i) x) z ∈ R) B) := by
  let P := patternSet V m
  have hPm : P ∈ V := by
    have hω : ZFSet.omega.{u} ∈ V := omega_mem
    have hmV : zfNat.{u} m ∈ V := zfNat_mem_Vbgs m
    have hpow := powersetIn_mem (prod_mem (prod_mem hω hmV) hω)
    have hdef : Definable1 V fun w ↦ ∃ p ∈ ZFSet.omega.{u}, ∃ r ∈ ZFSet.omega.{u},
        ∃ f ∈ powersetIn V (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} m)) ZFSet.omega.{u}),
          w = ZFSet.pair (ZFSet.pair p r) f ∧
          ∃ pm ∈ V, (∀ z ∈ V, z ∈ pm ↔ ∃ i ∈ p, ∃ j ∈ zfNat.{u} m, z = ZFSet.pair i j) ∧
            ZFSet.IsFunc pm r f := by
      have hf : Definable3 V fun f A C ↦ ZFSet.IsFunc A C f := by
        have h1 : Definable3 V fun f A C ↦ ∀ z ∈ f, ∃ a ∈ A, ∃ c ∈ C, z = ZFSet.pair a c := by
          zfdef
        have h2 : Definable3 V fun f A C ↦
            ∀ a ∈ A, ∃ b ∈ C, ZFSet.pair a b ∈ f ∧
              ∀ b' ∈ C, ZFSet.pair a b' ∈ f → b' = b := by zfdef
        exact (h1.and h2).of_iff fun _ _ ↦ ⟨fun ⟨hs, hu⟩ ↦
          ⟨fun z hz ↦ by
            obtain ⟨a, ha, c, hc, rfl⟩ := hs z hz
            exact ZFSet.pair_mem_prod.mpr ⟨ha, hc⟩,
           fun a ha ↦ by
            obtain ⟨b, hb, hab, huniq⟩ := hu a ha
            exact ⟨b, hab, fun b' hb' ↦ huniq b' (by
              obtain ⟨a', _, c', hc', he⟩ := hs _ hb'
              obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp he; exact hc') hb'⟩⟩,
          fun ⟨hs, hu⟩ ↦ ⟨fun z hz ↦ by
            obtain ⟨a, ha, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
            exact ⟨a, ha, c, hc, rfl⟩,
           fun a ha ↦ by
            obtain ⟨b, hab, huniq⟩ := hu a ha
            exact ⟨b, (ZFSet.pair_mem_prod.mp (hs hab)).2, hab, fun b' _ hb' ↦ huniq b' hb'⟩⟩⟩
      zfdef [hf]
    have hdom_Pm : ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
        (powersetIn V (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} m))
          ZFSet.omega.{u})) ∈ V :=
      prod_mem (prod_mem hω hω) hpow
    exact sep_mem_of_definable (hdef.of_iff fun ρ _ ↦ exists_congr fun p ↦
      and_congr_right fun hp ↦ exists_congr fun r ↦ and_congr_right fun hr ↦
      ⟨fun ⟨f, hfP, h1, pm, hpmm, hpm, h2⟩ ↦ by
        have hpm_eq : pm = ZFSet.prod p (zfNat.{u} m) := ZFSet.ext fun z ↦ by
          by_cases hz : z ∈ V
          · rw [hpm z hz, ZFSet.mem_prod]
          · exact ⟨fun h' ↦ (hz (TransitiveModel.trans hpmm h')).elim,
              fun h' ↦ (hz (TransitiveModel.trans
                (prod_mem (TransitiveModel.trans hω hp) hmV) h')).elim⟩
        exact ⟨f, ((mem_powersetIn (prod_mem (prod_mem hω hmV) hω)).mp hfP).1, h1, hpm_eq ▸ h2⟩,
       fun ⟨f, hfm, h1, h2⟩ ↦ ⟨f, (mem_powersetIn (prod_mem (prod_mem hω hmV) hω)).mpr
         ⟨hfm, fun z hz ↦ by
           obtain ⟨a, ha, c, hc, rfl⟩ := ZFSet.mem_prod.mp (h2.1 hz)
           obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp ha
           exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
             ⟨isOrdinal_omega.isTransitive _ hp hi, hj⟩,
             isOrdinal_omega.isTransitive _ hr hc⟩⟩, h1,
         ZFSet.prod p (zfNat.{u} m), prod_mem (TransitiveModel.trans hω hp) hmV,
         fun _ _ ↦ ZFSet.mem_prod, h2⟩⟩)
      hdom_Pm
  -- Actually `P` is a countable set in `V`: every `(p, r, f)` with `p, r ∈ ω` and
  -- `f : p × m → r` is uniquely determined by `(p, r)` and a finite function in `V`.
  have hPc : IsCountableIn V P := by
    have hω := omega_mem (M := V)
    have hpair_c : IsCountableIn V (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) :=
      isCountableIn_of_hasInjectionIn (prod_mem hω hω) hω hasInjectionIn_omega_prod_omega
        isCountableIn_omega
    let fiber (pr : ZFSet.{u}) := ZFSet.sep (fun w ↦
      ∃ p ∈ ZFSet.omega.{u}, ∃ r ∈ ZFSet.omega.{u}, pr = ZFSet.pair p r ∧
        ∃ f ∈ funsIn V (ZFSet.prod p (zfNat.{u} m)) r, w = ZFSet.pair pr f) P
    have hfib_c : ∀ pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
        IsCountableIn V (fiber pr) := by
      intro pr hpr
      obtain ⟨pω, hpω, rω, hrω, rfl⟩ := ZFSet.mem_prod.mp hpr
      obtain ⟨p, rfl⟩ := mem_omega_iff.mp hpω
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp hrω
      have hfin_c : IsCountableIn V (funsIn V (ZFSet.prod (zfNat.{u} p) (zfNat.{u} m))
          (zfNat.{u} r)) := by
        have hdom_m : ZFSet.prod (zfNat.{u} p) (zfNat.{u} m) ∈ V :=
          prod_mem (zfNat_mem_Vbgs p) (zfNat_mem_Vbgs m)
        have hcod_m : zfNat.{u} r ∈ V := zfNat_mem_Vbgs r
        have hpm_fin : ∀ (k : ℕ), IsCountableIn V (funsIn V (zfNat.{u} k) (zfNat.{u} r)) := by
          intro k
          induction k with
          | zero =>
            exact isCountableIn_of_hasInjectionIn (funsIn_mem (zfNat_mem_Vbgs 0) hcod_m)
              hω ⟨ZFSet.pairSep (fun _ n ↦ n = ∅) (funsIn V (zfNat.{u} 0) (zfNat.{u} r))
                ZFSet.omega.{u},
                pairSep_mem (show Definable2 V fun _ n ↦ n = ∅ from by
                    have _ : (∅ : ZFSet.{u}) ∈ V := empty_mem V; zfdef)
                  (funsIn_mem (zfNat_mem_Vbgs 0) hcod_m) hω,
                ⟨Filling.pairSep_subset, fun f hf ↦
                  ⟨∅, Filling.pair_mem_pairSep.mpr ⟨hf, ZFSet.omega_zero, rfl⟩,
                    fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩,
                fun f₁ hf₁ f₂ hf₂ _ _ _ _ ↦ by
                  have h1 := ((mem_funsIn (zfNat_mem_Vbgs 0) hcod_m).mp hf₁).2
                  have h2 := ((mem_funsIn (zfNat_mem_Vbgs 0) hcod_m).mp hf₂).2
                  exact func_ext h1 h2 fun i hi ↦
                    (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim⟩
              (isCountableIn_omega (M := V))
          | succ k ihk =>
            have hkm := zfNat_mem_Vbgs (V := V) k
            have hk1m := zfNat_mem_Vbgs (V := V) (k + 1)
            have hprod_m := prod_mem (funsIn_mem hkm hcod_m) hcod_m
            have hprod_c : IsCountableIn V (ZFSet.prod (funsIn V (zfNat.{u} k) (zfNat.{u} r))
                (zfNat.{u} r)) := by
              obtain ⟨a, ham, hai⟩ := ihk
              have hrc : IsCountableIn V (zfNat.{u} r) :=
                isCountableIn_of_subset hcod_m hω
                  (fun _ h ↦ isOrdinal_omega.isTransitive _ hrω h) isCountableIn_omega
              obtain ⟨b, hbm, hbi⟩ := hrc
              exact hasInjectionIn_trans hprod_m (prod_mem hω hω) hω
                ⟨ZFSet.pairSep (fun q t ↦ ∃ f ∈ funsIn V (zfNat.{u} k) (zfNat.{u} r),
                    ∃ c ∈ zfNat.{u} r, q = ZFSet.pair f c ∧
                      t = ZFSet.pair (apply a f) (apply b c))
                    (ZFSet.prod (funsIn V (zfNat.{u} k) (zfNat.{u} r)) (zfNat.{u} r))
                    (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
                  by have _ := ham; have _ := hbm
                     have _ : funsIn V (zfNat.{u} k) (zfNat.{u} r) ∈ V := funsIn_mem hkm hcod_m
                     have _ : (funsIn V (zfNat.{u} k) (zfNat.{u} r)).prod (zfNat.{u} r) ∈ V :=
                       hprod_m
                     exact pairSep_mem
                       (by zfdef [def_app (V := V), app_mem (V := V)])
                       hprod_m (prod_mem hω hω),
                  ⟨Filling.pairSep_subset, fun q hq ↦ by
                    obtain ⟨f, hf, c, hc, rfl⟩ := ZFSet.mem_prod.mp hq
                    refine ⟨_, Filling.pair_mem_pairSep.mpr ⟨hq, ZFSet.pair_mem_prod.mpr
                      ⟨apply_mem_codomain hai.1 hf, apply_mem_codomain hbi.1 hc⟩,
                      f, hf, c, hc, rfl, rfl⟩, fun t ht ↦ ?_⟩
                    obtain ⟨_, _, f', _, c', _, he, rfl⟩ := Filling.pair_mem_pairSep.mp ht
                    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl⟩,
                  fun q₁ _ q₂ _ _ _ h1 h2 ↦ by
                    obtain ⟨_, _, f₁, hf₁, c₁, hc₁, rfl, rfl⟩ := Filling.pair_mem_pairSep.mp h1
                    obtain ⟨_, _, f₂, hf₂, c₂, hc₂, rfl, he⟩ := Filling.pair_mem_pairSep.mp h2
                    obtain ⟨hef, hec⟩ := ZFSet.pair_inj.mp he
                    rw [hai.2 f₁ hf₁ f₂ hf₂ _ (apply_mem_codomain hai.1 hf₁)
                        (CaptureVertices.graph hai.1 hf₁) (hef ▸ CaptureVertices.graph hai.1 hf₂),
                      hbi.2 c₁ hc₁ c₂ hc₂ _ (apply_mem_codomain hbi.1 hc₁)
                        (CaptureVertices.graph hbi.1 hc₁) (hec ▸ CaptureVertices.graph hbi.1 hc₂)]⟩
                hasInjectionIn_omega_prod_omega
            let res := ZFSet.pairSep (fun f q ↦
              q = ZFSet.pair (restrict f (zfNat.{u} k)) (apply f (zfNat.{u} k)))
              (funsIn V (zfNat.{u} (k + 1)) (zfNat.{u} r))
              (ZFSet.prod (funsIn V (zfNat.{u} k) (zfNat.{u} r)) (zfNat.{u} r))
            have hresm : res ∈ V := by
              have _ := hkm
              have hdef_r : Definable2 V fun f q ↦
                  ∃ g ∈ V, (∀ z ∈ V, z ∈ g ↔ z ∈ f ∧ ∃ a ∈ zfNat.{u} k, ∃ b ∈ V,
                    z = ZFSet.pair a b) ∧ q = ZFSet.pair g (apply f (zfNat.{u} k)) := by
                zfdef [def_app (V := V), app_mem (V := V)]
              refine pairSep_mem (hdef_r.of_iff fun ρ hρ ↦ by
                have hrm : restrict (ρ 0) (zfNat.{u} k) ∈ V := restrict_mem (hρ 0) hkm
                constructor
                · rintro ⟨g, hgm, hg, hq⟩
                  have hge : g = restrict (ρ 0) (zfNat.{u} k) := ZFSet.ext fun z ↦ by
                    by_cases hz : z ∈ V
                    · rw [hg z hz, mem_restrict]
                      exact and_congr_right fun h1 ↦ exists_congr fun a ↦
                        and_congr_right fun _ ↦
                        ⟨fun ⟨b, _, he⟩ ↦ ⟨b, he⟩,
                         fun ⟨b, he⟩ ↦ ⟨b, TransitiveModel.trans (ran_mem (hρ 0))
                           (mem_ran.mpr ⟨a, he ▸ h1⟩), he⟩⟩
                    · exact ⟨fun h1 ↦ (hz (TransitiveModel.trans hgm h1)).elim,
                        fun h1 ↦ (hz (TransitiveModel.trans hrm h1)).elim⟩
                  exact hge ▸ hq
                · intro hq
                  exact ⟨restrict (ρ 0) (zfNat.{u} k), hrm,
                    fun z _ ↦ by
                      rw [mem_restrict]
                      exact and_congr_right fun h1 ↦ exists_congr fun a ↦
                        and_congr_right fun _ ↦
                        ⟨fun ⟨b, he⟩ ↦ ⟨b, TransitiveModel.trans (ran_mem (hρ 0))
                           (mem_ran.mpr ⟨a, he ▸ h1⟩), he⟩,
                         fun ⟨b, _, he⟩ ↦ ⟨b, he⟩⟩, hq⟩)
                (funsIn_mem hk1m hcod_m) hprod_m
            have hresi : IsInjection (funsIn V (zfNat.{u} (k + 1)) (zfNat.{u} r))
                (ZFSet.prod (funsIn V (zfNat.{u} k) (zfNat.{u} r)) (zfNat.{u} r)) res := by
              refine ⟨⟨Filling.pairSep_subset, fun f hf ↦ ?_⟩,
                fun f₁ hf₁ f₂ hf₂ _ _ h1 h2 ↦ ?_⟩
              · have hff := ((mem_funsIn hk1m hcod_m).mp hf).2
                have hrf : ZFSet.IsFunc (zfNat.{u} k) (zfNat.{u} r) (restrict f (zfNat.{u} k)) :=
                  ⟨fun z hz ↦ by
                    obtain ⟨hzf, a, ha, b, rfl⟩ := mem_restrict.mp hz
                    exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.pair_mem_prod.mp (hff.1 hzf)).2⟩,
                   fun a ha ↦ by
                    obtain ⟨b, hab, hu⟩ := hff.2 a (ZFSet.mem_insert_of_mem _ ha)
                    exact ⟨b, mem_restrict.mpr ⟨hab, a, ha, b, rfl⟩,
                      fun b' hb' ↦ hu b' (mem_restrict.mp hb').1⟩⟩
                have hrm := (mem_funsIn hkm hcod_m).mpr
                  ⟨restrict_mem ((mem_funsIn hk1m hcod_m).mp hf).1 hkm, hrf⟩
                have hcm := apply_mem_codomain hff (ZFSet.mem_insert _ _)
                exact ⟨_, Filling.pair_mem_pairSep.mpr
                    ⟨hf, ZFSet.pair_mem_prod.mpr ⟨hrm, hcm⟩, rfl⟩,
                  fun _ hq ↦ (Filling.pair_mem_pairSep.mp hq).2.2⟩
              · obtain ⟨hr_eq, hc_eq⟩ := ZFSet.pair_inj.mp
                  ((Filling.pair_mem_pairSep.mp h1).2.2.symm.trans
                    (Filling.pair_mem_pairSep.mp h2).2.2)
                have h1f := ((mem_funsIn hk1m hcod_m).mp hf₁).2
                have h2f := ((mem_funsIn hk1m hcod_m).mp hf₂).2
                refine func_ext h1f h2f fun a ha ↦ ?_
                rcases ZFSet.mem_insert_iff.mp ha with rfl | hak
                · exact hc_eq
                · have hpa_mem : a ∈ dom f₁ := by
                    rw [dom_eq_of_isFunc h1f]
                    exact ZFSet.mem_insert_of_mem _ hak
                  have hp1 : ZFSet.pair a (apply f₁ a) ∈ restrict f₁ (zfNat.{u} k) :=
                    mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc h1f) hpa_mem,
                      a, hak, apply f₁ a, rfl⟩
                  have hp2 : ZFSet.pair a (apply f₁ a) ∈ restrict f₂ (zfNat.{u} k) := hr_eq ▸ hp1
                  exact (apply_eq_of_mem (isFunction_of_isFunc h2f) (mem_restrict.mp hp2).1).symm
            exact isCountableIn_of_hasInjectionIn (funsIn_mem hk1m hcod_m) hprod_m
              ⟨res, hresm, hresi⟩ hprod_c
        -- Induction on `p`: `funsIn V (p × m) r` is countable in `V`.
        have hrow_c : IsCountableIn V (funsIn V (zfNat.{u} m) (zfNat.{u} r)) := hpm_fin m
        have hprod_c_p : ∀ q : ℕ,
            IsCountableIn V (funsIn V (ZFSet.prod (zfNat.{u} q) (zfNat.{u} m)) (zfNat.{u} r)) := by
          intro q
          induction q with
          | zero =>
            have h0m := prod_mem (zfNat_mem_Vbgs (V := V) 0) (zfNat_mem_Vbgs (V := V) m)
            exact isCountableIn_of_hasInjectionIn (funsIn_mem h0m hcod_m) hω
              ⟨ZFSet.pairSep (fun _ n ↦ n = ∅)
                  (funsIn V (ZFSet.prod (zfNat.{u} 0) (zfNat.{u} m)) (zfNat.{u} r)) ZFSet.omega.{u},
                pairSep_mem (by zfdef) (funsIn_mem h0m hcod_m) hω,
                ⟨Filling.pairSep_subset, fun f hf ↦
                  ⟨∅, Filling.pair_mem_pairSep.mpr ⟨hf, ZFSet.omega_zero, rfl⟩,
                    fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩,
                fun f₁ hf₁ f₂ hf₂ _ _ _ _ ↦ by
                  have h1 := ((mem_funsIn h0m hcod_m).mp hf₁).2
                  have h2 := ((mem_funsIn h0m hcod_m).mp hf₂).2
                  exact func_ext h1 h2 fun w hw ↦ by
                    obtain ⟨i, hi, _, _, _⟩ := ZFSet.mem_prod.mp hw
                    exact (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim⟩
              (isCountableIn_omega (M := V))
          | succ q ihq =>
            have hqm := prod_mem (zfNat_mem_Vbgs (V := V) q) (zfNat_mem_Vbgs (V := V) m)
            have hq1m := prod_mem (zfNat_mem_Vbgs (V := V) (q + 1)) (zfNat_mem_Vbgs (V := V) m)
            have hF1 := funsIn_mem hq1m hcod_m
            have hF0 := funsIn_mem hqm hcod_m
            have hFm := funsIn_mem (zfNat_mem_Vbgs (V := V) m) hcod_m
            have hpr_m := prod_mem hF0 hFm
            obtain ⟨a, ham, hai⟩ := ihq
            obtain ⟨b, hbm, hbi⟩ := hrow_c
            have hpr_c : IsCountableIn V
                (ZFSet.prod (funsIn V (ZFSet.prod (zfNat.{u} q) (zfNat.{u} m)) (zfNat.{u} r))
                  (funsIn V (zfNat.{u} m) (zfNat.{u} r))) :=
              hasInjectionIn_trans hpr_m (prod_mem hω hω) hω
                ⟨ZFSet.pairSep (fun s t ↦
                    ∃ f₁ ∈ funsIn V (ZFSet.prod (zfNat.{u} q) (zfNat.{u} m)) (zfNat.{u} r),
                    ∃ f₂ ∈ funsIn V (zfNat.{u} m) (zfNat.{u} r),
                      s = ZFSet.pair f₁ f₂ ∧ t = ZFSet.pair (apply a f₁) (apply b f₂))
                  (ZFSet.prod (funsIn V (ZFSet.prod (zfNat.{u} q) (zfNat.{u} m)) (zfNat.{u} r))
                    (funsIn V (zfNat.{u} m) (zfNat.{u} r)))
                  (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
                 by have _ := ham; have _ := hbm
                    have _ := hF0; have _ := hFm; have _ := hpr_m
                    exact pairSep_mem (by zfdef [def_app (V := V), app_mem (V := V)])
                      hpr_m (prod_mem hω hω),
                 ⟨Filling.pairSep_subset, fun s hs ↦ by
                    obtain ⟨f₁, hf₁, f₂, hf₂, rfl⟩ := ZFSet.mem_prod.mp hs
                    refine ⟨_, Filling.pair_mem_pairSep.mpr ⟨hs, ZFSet.pair_mem_prod.mpr
                      ⟨apply_mem_codomain hai.1 hf₁, apply_mem_codomain hbi.1 hf₂⟩,
                      f₁, hf₁, f₂, hf₂, rfl, rfl⟩, fun t ht ↦ ?_⟩
                    obtain ⟨_, _, f₁', _, f₂', _, he, rfl⟩ := Filling.pair_mem_pairSep.mp ht
                    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl⟩,
                 fun _ _ _ _ _ _ h1 h2 ↦ by
                    obtain ⟨_, _, f₁, hf₁, f₂, hf₂, rfl, rfl⟩ := Filling.pair_mem_pairSep.mp h1
                    obtain ⟨_, _, f₁', hf₁', f₂', hf₂', rfl, he⟩ := Filling.pair_mem_pairSep.mp h2
                    obtain ⟨he1, he2⟩ := ZFSet.pair_inj.mp he
                    rw [hai.2 f₁ hf₁ f₁' hf₁' _ (apply_mem_codomain hai.1 hf₁)
                        (CaptureVertices.graph hai.1 hf₁) (he1 ▸ CaptureVertices.graph hai.1 hf₁'),
                      hbi.2 f₂ hf₂ f₂' hf₂' _ (apply_mem_codomain hbi.1 hf₂)
                        (CaptureVertices.graph hbi.1 hf₂)
                        (he2 ▸ CaptureVertices.graph hbi.1 hf₂')]⟩
                hasInjectionIn_omega_prod_omega
            let splitF := ZFSet.pairSep (fun f s ↦
              s = ZFSet.pair (restrict f (ZFSet.prod (zfNat.{u} q) (zfNat.{u} m)))
                (ZFSet.pairSep (fun j c ↦ ZFSet.pair (ZFSet.pair (zfNat.{u} q) j) c ∈ f)
                  (zfNat.{u} m) (zfNat.{u} r)))
              (funsIn V (ZFSet.prod (zfNat.{u} (q + 1)) (zfNat.{u} m)) (zfNat.{u} r))
              (ZFSet.prod (funsIn V (ZFSet.prod (zfNat.{u} q) (zfNat.{u} m)) (zfNat.{u} r))
                (funsIn V (zfNat.{u} m) (zfNat.{u} r)))
            have hspl_m : splitF ∈ V := by
              have _ := hqm; have _ : zfNat.{u} q ∈ V := zfNat_mem_Vbgs q
              have _ : zfNat.{u} m ∈ V := zfNat_mem_Vbgs m
              have hdef_s : Definable2 V fun f s ↦
                  ∃ g₁ ∈ V, (∀ z ∈ V, z ∈ g₁ ↔ z ∈ f ∧
                    ∃ a ∈ ZFSet.prod (zfNat.{u} q) (zfNat.{u} m), ∃ c ∈ V, z = ZFSet.pair a c) ∧
                  ∃ g₂ ∈ V, (∀ z ∈ V, z ∈ g₂ ↔ ∃ j ∈ zfNat.{u} m, ∃ c ∈ zfNat.{u} r,
                    z = ZFSet.pair j c ∧ ZFSet.pair (ZFSet.pair (zfNat.{u} q) j) c ∈ f) ∧
                  s = ZFSet.pair g₁ g₂ := by
                zfdef
              refine pairSep_mem (hdef_s.of_iff fun ρ hρ ↦ by
                let g₁ := restrict (ρ 0) (ZFSet.prod (zfNat.{u} q) (zfNat.{u} m))
                let g₂ := ZFSet.pairSep (fun j c ↦ ZFSet.pair (ZFSet.pair (zfNat.{u} q) j) c ∈ ρ 0)
                  (zfNat.{u} m) (zfNat.{u} r)
                have hg₁m : g₁ ∈ V := restrict_mem (hρ 0) hqm
                have hg₂m : g₂ ∈ V :=
                  pairSep_mem (by
                    have _ := hρ 0; have _ : zfNat.{u} q ∈ V := zfNat_mem_Vbgs q; zfdef)
                    (zfNat_mem_Vbgs m) hcod_m
                constructor
                · rintro ⟨g₁', hg₁'m, hg₁', g₂', hg₂'m, hg₂', hs⟩
                  have he1 : g₁' = g₁ := ZFSet.ext fun z ↦ by
                    by_cases hz : z ∈ V
                    · rw [hg₁' z hz, mem_restrict]
                      exact and_congr_right fun h1 ↦ exists_congr fun a ↦
                        and_congr_right fun _ ↦
                        ⟨fun ⟨c, _, he⟩ ↦ ⟨c, he⟩,
                         fun ⟨c, he⟩ ↦ ⟨c, TransitiveModel.trans (ran_mem (hρ 0))
                           (mem_ran.mpr ⟨a, he ▸ h1⟩), he⟩⟩
                    · exact ⟨fun h1 ↦ (hz (TransitiveModel.trans hg₁'m h1)).elim,
                        fun h1 ↦ (hz (TransitiveModel.trans hg₁m h1)).elim⟩
                  have he2 : g₂' = g₂ := ZFSet.ext fun z ↦ by
                    by_cases hz : z ∈ V
                    · rw [hg₂' z hz]
                      constructor
                      · rintro ⟨j, hj, c, hc, rfl, hjm⟩
                        exact Filling.pair_mem_pairSep.mpr ⟨hj, hc, hjm⟩
                      · intro hmem
                        obtain ⟨j, hj, c, hc, rfl⟩ :=
                          ZFSet.mem_prod.mp (Filling.pairSep_subset hmem)
                        exact ⟨j, hj, c, hc, rfl, (Filling.pair_mem_pairSep.mp hmem).2.2⟩
                    · exact ⟨fun h1 ↦ (hz (TransitiveModel.trans hg₂'m h1)).elim,
                        fun h1 ↦ (hz (TransitiveModel.trans hg₂m h1)).elim⟩
                  change ρ 1 = ZFSet.pair g₁ g₂
                  rw [← he1, ← he2]; exact hs
                · intro hs
                  exact ⟨g₁, hg₁m, fun z _ ↦ by
                      rw [mem_restrict]
                      exact and_congr_right fun h1 ↦ exists_congr fun a ↦
                        and_congr_right fun _ ↦
                        ⟨fun ⟨c, he⟩ ↦ ⟨c, TransitiveModel.trans (ran_mem (hρ 0))
                           (mem_ran.mpr ⟨a, he ▸ h1⟩), he⟩,
                         fun ⟨c, _, he⟩ ↦ ⟨c, he⟩⟩,
                    g₂, hg₂m, fun z _ ↦
                      ⟨fun hm ↦ by
                        obtain ⟨j, hj, c, hc, rfl⟩ :=
                          ZFSet.mem_prod.mp (Filling.pairSep_subset hm)
                        exact ⟨j, hj, c, hc, rfl, (Filling.pair_mem_pairSep.mp hm).2.2⟩,
                       fun ⟨j, hj, c, hc, hze, hjm⟩ ↦
                         hze ▸ Filling.pair_mem_pairSep.mpr ⟨hj, hc, hjm⟩⟩, hs⟩) hF1 hpr_m
            have hspl_i : IsInjection
                (funsIn V (ZFSet.prod (zfNat.{u} (q + 1)) (zfNat.{u} m)) (zfNat.{u} r))
                (ZFSet.prod (funsIn V (ZFSet.prod (zfNat.{u} q) (zfNat.{u} m)) (zfNat.{u} r))
                  (funsIn V (zfNat.{u} m) (zfNat.{u} r))) splitF := by
              refine ⟨⟨Filling.pairSep_subset, fun f hf ↦ ?_⟩,
                fun f₁ hf₁ f₂ hf₂ _ _ h1 h2 ↦ ?_⟩
              · obtain ⟨hfm, hff⟩ := (mem_funsIn hq1m hcod_m).mp hf
                let g₁ := restrict f (ZFSet.prod (zfNat.{u} q) (zfNat.{u} m))
                let g₂ := ZFSet.pairSep (fun j c ↦ ZFSet.pair (ZFSet.pair (zfNat.{u} q) j) c ∈ f)
                  (zfNat.{u} m) (zfNat.{u} r)
                have hg₁f : ZFSet.IsFunc (ZFSet.prod (zfNat.{u} q) (zfNat.{u} m))
                    (zfNat.{u} r) g₁ :=
                  ⟨fun z hz ↦ by
                      obtain ⟨hzf, a, ha, c, rfl⟩ := mem_restrict.mp hz
                      exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.pair_mem_prod.mp (hff.1 hzf)).2⟩,
                   fun a ha ↦ by
                      obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp ha
                      obtain ⟨c, hc, hu⟩ := hff.2 _ (ZFSet.pair_mem_prod.mpr
                        ⟨ZFSet.mem_insert_of_mem _ hi, hj⟩)
                      exact ⟨c, mem_restrict.mpr ⟨hc, _, ha, c, rfl⟩,
                        fun c' hc' ↦ hu c' (mem_restrict.mp hc').1⟩⟩
                have hg₂f : ZFSet.IsFunc (zfNat.{u} m) (zfNat.{u} r) g₂ :=
                  ⟨Filling.pairSep_subset, fun j hj ↦ by
                      obtain ⟨c, hc, hu⟩ := hff.2 _ (ZFSet.pair_mem_prod.mpr
                        ⟨ZFSet.mem_insert _ _, hj⟩)
                      have hcr := (ZFSet.pair_mem_prod.mp (hff.1 hc)).2
                      exact ⟨c, Filling.pair_mem_pairSep.mpr ⟨hj, hcr, hc⟩,
                        fun c' hc' ↦ hu c' (Filling.pair_mem_pairSep.mp hc').2.2⟩⟩
                have hg₁m := (mem_funsIn hqm hcod_m).mpr ⟨restrict_mem hfm hqm, hg₁f⟩
                have hg₂m := (mem_funsIn (zfNat_mem_Vbgs m) hcod_m).mpr
                  ⟨pairSep_mem (by
                      have _ := hfm; have _ : zfNat.{u} q ∈ V := zfNat_mem_Vbgs q; zfdef)
                    (zfNat_mem_Vbgs m) hcod_m, hg₂f⟩
                exact ⟨_, Filling.pair_mem_pairSep.mpr
                    ⟨hf, ZFSet.pair_mem_prod.mpr ⟨hg₁m, hg₂m⟩, rfl⟩,
                  fun _ hs ↦ (Filling.pair_mem_pairSep.mp hs).2.2⟩
              · obtain ⟨he1, he2⟩ := ZFSet.pair_inj.mp
                  ((Filling.pair_mem_pairSep.mp h1).2.2.symm.trans
                    (Filling.pair_mem_pairSep.mp h2).2.2)
                have h1f := ((mem_funsIn hq1m hcod_m).mp hf₁).2
                have h2f := ((mem_funsIn hq1m hcod_m).mp hf₂).2
                refine func_ext h1f h2f fun w hw ↦ ?_
                obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hw
                have hp1 := pair_apply_mem (isFunction_of_isFunc h1f)
                  ((dom_eq_of_isFunc h1f).symm ▸ hw)
                have hcr := (ZFSet.pair_mem_prod.mp (h1f.1 hp1)).2
                rcases ZFSet.mem_insert_iff.mp hi with rfl | hiq
                · have hg : ZFSet.pair j (apply f₁ (ZFSet.pair (zfNat q) j)) ∈
                      ZFSet.pairSep (fun j c ↦ ZFSet.pair (ZFSet.pair (zfNat.{u} q) j) c ∈ f₁)
                        (zfNat.{u} m) (zfNat.{u} r) :=
                    Filling.pair_mem_pairSep.mpr ⟨hj, hcr, hp1⟩
                  rw [he2] at hg
                  exact (apply_eq_of_mem (isFunction_of_isFunc h2f)
                    (Filling.pair_mem_pairSep.mp hg).2.2).symm
                · have hp' := ZFSet.pair_mem_prod.mpr ⟨hiq, hj⟩
                  have hg := mem_restrict.mpr ⟨hp1, _, hp', _, rfl⟩
                  rw [he1] at hg
                  exact (apply_eq_of_mem (isFunction_of_isFunc h2f) (mem_restrict.mp hg).1).symm
            exact isCountableIn_of_hasInjectionIn hF1 hpr_m ⟨splitF, hspl_m, hspl_i⟩ hpr_c
        exact hprod_c_p p
      have hfm_c : IsCountableIn V (fiber (ZFSet.pair (zfNat p) (zfNat r))) := by
        let fm := ZFSet.pairSep (fun w f ↦ w = ZFSet.pair (ZFSet.pair (zfNat p) (zfNat r)) f)
          (fiber (ZFSet.pair (zfNat p) (zfNat r)))
          (funsIn V (ZFSet.prod (zfNat.{u} p) (zfNat.{u} m)) (zfNat.{u} r))
        have hfib_m : fiber (ZFSet.pair (zfNat p) (zfNat r)) ∈ V := by
          have _ : ZFSet.pair (zfNat.{u} p) (zfNat.{u} r) ∈ V :=
            pair_mem (zfNat_mem_Vbgs p) (zfNat_mem_Vbgs r)
          have _ : funsIn V (ZFSet.prod (zfNat.{u} p) (zfNat.{u} m)) (zfNat.{u} r) ∈ V :=
            funsIn_mem (prod_mem (zfNat_mem_Vbgs p) (zfNat_mem_Vbgs m)) (zfNat_mem_Vbgs r)
          have hdef_f : Definable1 V fun w ↦
              ∃ p' ∈ ZFSet.omega.{u}, ∃ r' ∈ ZFSet.omega.{u},
                ZFSet.pair (zfNat p) (zfNat r) = ZFSet.pair p' r' ∧
                ∃ f ∈ funsIn V (ZFSet.prod (zfNat.{u} p) (zfNat.{u} m)) (zfNat.{u} r),
                  w = ZFSet.pair (ZFSet.pair (zfNat p) (zfNat r)) f := by zfdef
          refine sep_mem_of_definable (hdef_f.of_iff fun _ _ ↦ exists_congr fun p' ↦
            and_congr_right fun _ ↦ exists_congr fun r' ↦ and_congr_right fun _ ↦
            and_congr_right fun he ↦ by
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl) hPm
        exact isCountableIn_of_hasInjectionIn hfib_m
          (funsIn_mem (prod_mem (zfNat_mem_Vbgs p) (zfNat_mem_Vbgs m)) (zfNat_mem_Vbgs r))
          ⟨fm, pairSep_mem (by
              have _ : ZFSet.pair (zfNat.{u} p) (zfNat.{u} r) ∈ V :=
                pair_mem (zfNat_mem_Vbgs p) (zfNat_mem_Vbgs r)
              zfdef) hfib_m
              (funsIn_mem (prod_mem (zfNat_mem_Vbgs p) (zfNat_mem_Vbgs m)) (zfNat_mem_Vbgs r)),
            ⟨Filling.pairSep_subset, fun w hw ↦ by
              obtain ⟨_, p', _, r', _, he, f, hf, rfl⟩ := ZFSet.mem_sep.mp hw
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
              exact ⟨f, Filling.pair_mem_pairSep.mpr ⟨hw, hf, rfl⟩,
                fun _ hq ↦ (ZFSet.pair_inj.mp (Filling.pair_mem_pairSep.mp hq).2.2).2.symm⟩⟩,
            fun _ _ _ _ _ _ h1 h2 ↦
              (Filling.pair_mem_pairSep.mp h1).2.2.trans (Filling.pair_mem_pairSep.mp h2).2.2.symm⟩
          hfin_c
      exact hfm_c
    have hP_eq : P = ZFSet.sUnion (ZFSet.sep (fun S ↦
        ∃ pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, S = fiber pr)
      (powersetIn V P)) := ZFSet.ext fun w ↦ by
      rw [ZFSet.mem_sUnion]; constructor
      · intro hw
        obtain ⟨-, p, hp, r, hr, f, hfm, rfl, hff⟩ := ZFSet.mem_sep.mp hw
        have hpr := ZFSet.pair_mem_prod.mpr ⟨hp, hr⟩
        have hfib_m : fiber (ZFSet.pair p r) ∈ V := by
          have _ : p ∈ V := TransitiveModel.trans hω hp
          have _ : r ∈ V := TransitiveModel.trans hω hr
          have _ : ZFSet.pair p r ∈ V := pair_mem (TransitiveModel.trans hω hp)
            (TransitiveModel.trans hω hr)
          have _ : funsIn V (ZFSet.prod p (zfNat.{u} m)) r ∈ V :=
            funsIn_mem (prod_mem (TransitiveModel.trans hω hp) (zfNat_mem_Vbgs m))
              (TransitiveModel.trans hω hr)
          have hdef_f : Definable1 V fun w ↦
              ∃ p' ∈ ZFSet.omega.{u}, ∃ r' ∈ ZFSet.omega.{u},
                ZFSet.pair p r = ZFSet.pair p' r' ∧
                ∃ f ∈ funsIn V (ZFSet.prod p (zfNat.{u} m)) r,
                  w = ZFSet.pair (ZFSet.pair p r) f := by zfdef
          refine sep_mem_of_definable (hdef_f.of_iff fun _ _ ↦ exists_congr fun p' ↦
            and_congr_right fun _ ↦ exists_congr fun r' ↦ and_congr_right fun _ ↦
            and_congr_right fun he ↦ by
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl) hPm
        exact ⟨fiber (ZFSet.pair p r),
          ZFSet.mem_sep.mpr ⟨(mem_powersetIn hPm).mpr ⟨hfib_m, ZFSet.sep_subset⟩,
            ZFSet.pair p r, hpr, rfl⟩,
          ZFSet.mem_sep.mpr ⟨hw, p, hp, r, hr, rfl, f,
            (mem_funsIn (prod_mem (TransitiveModel.trans hω hp) (zfNat_mem_Vbgs m))
              (TransitiveModel.trans hω hr)).mpr ⟨hfm, hff⟩, rfl⟩⟩
      · rintro ⟨S, hS, hwS⟩
        exact ((mem_powersetIn hPm).mp (ZFSet.mem_sep.mp hS).1).2 hwS
    have hdef_fiber : Definable2 V fun pr S ↦ S = fiber pr := by
      have _ := hPm; have _ := hω
      have hdef : Definable2 V fun pr S ↦ ∀ w ∈ V, w ∈ S ↔
          w ∈ P ∧ ∃ p ∈ ZFSet.omega.{u}, ∃ r ∈ ZFSet.omega.{u}, pr = ZFSet.pair p r ∧
            ∃ f ∈ V, (∃ pm ∈ V, (∀ z ∈ V, z ∈ pm ↔
              ∃ i ∈ p, ∃ j ∈ zfNat.{u} m, z = ZFSet.pair i j) ∧
              ZFSet.IsFunc pm r f) ∧
              w = ZFSet.pair pr f := by
        have hf : Definable3 V fun f A C ↦ ZFSet.IsFunc A C f := by
          have h1 : Definable3 V fun f A C ↦ ∀ z ∈ f, ∃ a ∈ A, ∃ c ∈ C, z = ZFSet.pair a c := by
            zfdef
          have h2 : Definable3 V fun f A C ↦
              ∀ a ∈ A, ∃ b ∈ C, ZFSet.pair a b ∈ f ∧
                ∀ b' ∈ C, ZFSet.pair a b' ∈ f → b' = b := by zfdef
          exact (h1.and h2).of_iff fun _ _ ↦ ⟨fun ⟨hs, hu⟩ ↦
            ⟨fun z hz ↦ by
              obtain ⟨a, ha, c, hc, rfl⟩ := hs z hz
              exact ZFSet.pair_mem_prod.mpr ⟨ha, hc⟩,
             fun a ha ↦ by
              obtain ⟨b, hb, hab, huniq⟩ := hu a ha
              exact ⟨b, hab, fun b' hb' ↦ huniq b' (by
                obtain ⟨a', _, c', hc', he⟩ := hs _ hb'
                obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp he; exact hc') hb'⟩⟩,
            fun ⟨hs, hu⟩ ↦ ⟨fun z hz ↦ by
              obtain ⟨a, ha, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
              exact ⟨a, ha, c, hc, rfl⟩,
             fun a ha ↦ by
              obtain ⟨b, hab, huniq⟩ := hu a ha
              exact ⟨b, (ZFSet.pair_mem_prod.mp (hs hab)).2, hab,
                fun b' _ hb' ↦ huniq b' hb'⟩⟩⟩
        have _ := hPm; have _ := hω; have _ : zfNat.{u} m ∈ V := zfNat_mem_Vbgs m
        zfdef [hf]
      exact hdef.of_iff fun ρ hρ ↦ by
        by_cases hpr : ρ 0 ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}
        · obtain ⟨p, hp, r, hr, hpre⟩ := ZFSet.mem_prod.mp hpr
          have hfm_m : fiber (ρ 0) ∈ V := by
            rw [hpre]
            have _ : p ∈ V := TransitiveModel.trans hω hp
            have _ : r ∈ V := TransitiveModel.trans hω hr
            have _ : ZFSet.pair p r ∈ V := pair_mem (TransitiveModel.trans hω hp)
              (TransitiveModel.trans hω hr)
            have _ : funsIn V (ZFSet.prod p (zfNat.{u} m)) r ∈ V :=
              funsIn_mem (prod_mem (TransitiveModel.trans hω hp) (zfNat_mem_Vbgs m))
                (TransitiveModel.trans hω hr)
            have hdef_f : Definable1 V fun w ↦
                ∃ p' ∈ ZFSet.omega.{u}, ∃ r' ∈ ZFSet.omega.{u},
                  ZFSet.pair p r = ZFSet.pair p' r' ∧
                  ∃ f ∈ funsIn V (ZFSet.prod p (zfNat.{u} m)) r,
                    w = ZFSet.pair (ZFSet.pair p r) f := by zfdef
            refine sep_mem_of_definable (hdef_f.of_iff fun _ _ ↦ exists_congr fun p' ↦
              and_congr_right fun _ ↦ exists_congr fun r' ↦ and_congr_right fun _ ↦
              and_congr_right fun he ↦ by
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl) hPm
          have hpm_iff : ∀ {p' r' f : ZFSet.{u}}, p' ∈ ZFSet.omega.{u} → r' ∈ ZFSet.omega.{u} →
              ((∃ pm ∈ V, (∀ z ∈ V, z ∈ pm ↔ ∃ i ∈ p', ∃ j ∈ zfNat.{u} m, z = ZFSet.pair i j) ∧
                  ZFSet.IsFunc pm r' f) ↔
               ZFSet.IsFunc (ZFSet.prod p' (zfNat.{u} m)) r' f) :=
            fun {p' r' f} hp' _ ↦
              ⟨fun ⟨pm, hpmm, hpm, hff⟩ ↦ by
                  have heq : pm = ZFSet.prod p' (zfNat.{u} m) := ZFSet.ext fun z ↦ by
                    by_cases hz : z ∈ V
                    · rw [hpm z hz, ZFSet.mem_prod]
                    · exact ⟨fun h1 ↦ (hz (TransitiveModel.trans hpmm h1)).elim,
                        fun h1 ↦ (hz (TransitiveModel.trans
                          (prod_mem (TransitiveModel.trans hω hp') (zfNat_mem_Vbgs m)) h1)).elim⟩
                  exact heq ▸ hff,
               fun hff ↦ ⟨ZFSet.prod p' (zfNat.{u} m),
                  prod_mem (TransitiveModel.trans hω hp') (zfNat_mem_Vbgs m),
                  fun _ _ ↦ ZFSet.mem_prod, hff⟩⟩
          constructor
          · intro hall; refine ZFSet.ext fun w ↦ ?_
            by_cases hw : w ∈ V
            · rw [hall w hw, ZFSet.mem_sep]
              exact and_congr_right fun _ ↦ exists_congr fun p' ↦ and_congr_right fun hp' ↦
                exists_congr fun r' ↦ and_congr_right fun hr' ↦ and_congr_right fun _ ↦
                exists_congr fun f ↦
                  ⟨fun ⟨hfm, hff, hw⟩ ↦ ⟨(mem_funsIn
                      (prod_mem (TransitiveModel.trans hω hp') (zfNat_mem_Vbgs m))
                      (TransitiveModel.trans hω hr')).mpr ⟨hfm, (hpm_iff hp' hr').mp hff⟩, hw⟩,
                   fun ⟨hf, hw⟩ ↦ ⟨((mem_funsIn
                      (prod_mem (TransitiveModel.trans hω hp') (zfNat_mem_Vbgs m))
                      (TransitiveModel.trans hω hr')).mp hf).1,
                      (hpm_iff hp' hr').mpr ((mem_funsIn
                        (prod_mem (TransitiveModel.trans hω hp') (zfNat_mem_Vbgs m))
                        (TransitiveModel.trans hω hr')).mp hf).2, hw⟩⟩
            · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 1) h1)).elim,
                fun h1 ↦ (hw (TransitiveModel.trans hfm_m h1)).elim⟩
          · intro he w _; rw [he, ZFSet.mem_sep]
            exact and_congr_right fun _ ↦ exists_congr fun p' ↦ and_congr_right fun hp' ↦
              exists_congr fun r' ↦ and_congr_right fun hr' ↦ and_congr_right fun _ ↦
              exists_congr fun f ↦
                ⟨fun ⟨hf, hw⟩ ↦ ⟨((mem_funsIn
                    (prod_mem (TransitiveModel.trans hω hp') (zfNat_mem_Vbgs m))
                    (TransitiveModel.trans hω hr')).mp hf).1,
                    (hpm_iff hp' hr').mpr ((mem_funsIn
                      (prod_mem (TransitiveModel.trans hω hp') (zfNat_mem_Vbgs m))
                      (TransitiveModel.trans hω hr')).mp hf).2, hw⟩,
                 fun ⟨hfm, hff, hw⟩ ↦ ⟨(mem_funsIn
                    (prod_mem (TransitiveModel.trans hω hp') (zfNat_mem_Vbgs m))
                    (TransitiveModel.trans hω hr')).mpr ⟨hfm, (hpm_iff hp' hr').mp hff⟩, hw⟩⟩
        · constructor
          · intro hall; refine ZFSet.ext fun w ↦ ?_
            by_cases hw : w ∈ V
            · rw [hall w hw, ZFSet.mem_sep]
              exact ⟨fun ⟨_, p, hp, r, hr, hpe, _⟩ ↦
                  (hpr (hpe ▸ ZFSet.pair_mem_prod.mpr ⟨hp, hr⟩)).elim,
                fun ⟨_, p, hp, r, hr, hpe, _⟩ ↦
                  (hpr (hpe ▸ ZFSet.pair_mem_prod.mpr ⟨hp, hr⟩)).elim⟩
            · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 1) h1)).elim,
                fun h1 ↦ (hw (TransitiveModel.trans hPm (ZFSet.mem_sep.mp h1).1)).elim⟩
          · intro he w _; rw [he, ZFSet.mem_sep]
            exact ⟨fun ⟨_, p, hp, r, hr, hpe, _⟩ ↦
                (hpr (hpe ▸ ZFSet.pair_mem_prod.mpr ⟨hp, hr⟩)).elim,
              fun ⟨_, p, hp, r, hr, hpe, _⟩ ↦
                (hpr (hpe ▸ ZFSet.pair_mem_prod.mpr ⟨hp, hr⟩)).elim⟩
    obtain ⟨g, hgm, hgf, hgspec⟩ := exists_selector_of_definable (prod_mem hω hω)
      (powersetIn_mem hPm) hdef_fiber
      fun pr hpr ↦ by
        obtain ⟨p, hp, r, hr, rfl⟩ := ZFSet.mem_prod.mp hpr
        have hfib_m : fiber (ZFSet.pair p r) ∈ V := by
          have _ : p ∈ V := TransitiveModel.trans hω hp
          have _ : r ∈ V := TransitiveModel.trans hω hr
          have _ : ZFSet.pair p r ∈ V := pair_mem (TransitiveModel.trans hω hp)
            (TransitiveModel.trans hω hr)
          have _ : funsIn V (ZFSet.prod p (zfNat.{u} m)) r ∈ V :=
            funsIn_mem (prod_mem (TransitiveModel.trans hω hp) (zfNat_mem_Vbgs m))
              (TransitiveModel.trans hω hr)
          have hdef_f : Definable1 V fun w ↦
              ∃ p' ∈ ZFSet.omega.{u}, ∃ r' ∈ ZFSet.omega.{u},
                ZFSet.pair p r = ZFSet.pair p' r' ∧
                ∃ f ∈ funsIn V (ZFSet.prod p (zfNat.{u} m)) r,
                  w = ZFSet.pair (ZFSet.pair p r) f := by zfdef
          refine sep_mem_of_definable (hdef_f.of_iff fun _ _ ↦ exists_congr fun p' ↦
            and_congr_right fun _ ↦ exists_congr fun r' ↦ and_congr_right fun _ ↦
            and_congr_right fun he ↦ by
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl) hPm
        exact ⟨fiber (ZFSet.pair p r), (mem_powersetIn hPm).mpr ⟨hfib_m, ZFSet.sep_subset⟩, rfl⟩
    have hP_sub : P ⊆ ZFSet.sUnion (ran g) := fun w hw ↦ by
      obtain ⟨-, p, hp, r, hr, f, hfm, rfl, hff⟩ := ZFSet.mem_sep.mp hw
      have hpr := ZFSet.pair_mem_prod.mpr ⟨hp, hr⟩
      exact ZFSet.mem_sUnion.mpr ⟨apply g (ZFSet.pair p r),
        mem_ran.mpr ⟨ZFSet.pair p r, CaptureVertices.graph hgf hpr⟩,
        by rw [hgspec _ hpr]; exact ZFSet.mem_sep.mpr ⟨hw, p, hp, r, hr, rfl, f,
            (mem_funsIn (prod_mem (TransitiveModel.trans hω hp) (zfNat_mem_Vbgs m))
              (TransitiveModel.trans hω hr)).mpr ⟨hfm, hff⟩, rfl⟩⟩
    obtain ⟨g₀, hg₀m, hg₀r⟩ := exists_funsIn_ran_eq_of_isCountableIn (ran_mem hgm) (ran_mem hgm)
      (fun _ h ↦ h) (countable_range (prod_mem hω hω) hpair_c hgm hgf)
      (mem_ran.mpr ⟨ZFSet.pair (zfNat 0) (zfNat 0),
        CaptureVertices.graph hgf (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, zfNat_mem_omega 0⟩)⟩)
    obtain ⟨hg₀V, hg₀f⟩ := (mem_funsIn hω (ran_mem hgm)).mp hg₀m
    exact isCountableIn_of_subset hPm (sUnion_mem (ran_mem hgm)) hP_sub
      (by rw [← hg₀r]
          exact hasInjectionIn_sUnion_of_indexed_countable hω hasInjectionIn_omega_prod_omega
            hg₀V (isFunction_of_isFunc hg₀f) (dom_eq_of_isFunc hg₀f) fun k hk ↦ by
              have hmem : apply g₀ k ∈ ran g :=
                hg₀r ▸ mem_ran.mpr ⟨k, CaptureVertices.graph hg₀f hk⟩
              obtain ⟨pr, hpr⟩ := mem_ran.mp hmem
              have hpr' := (ZFSet.pair_mem_prod.mp (hgf.1 hpr)).1
              rw [← apply_eq_of_mem (isFunction_of_isFunc hgf) hpr, hgspec pr hpr']
              exact hfib_c pr hpr')
  -- For each `w = ((p, r), f) ∈ P`, build the conjunction Borel set `R_w ∈ borel V X (r + l)`.
  let Rpat (w : ZFSet.{u}) : ZFSet.{u} :=
    let p := kfst (kfst w)
    let r := ksnd (kfst w)
    let f := ksnd w
    ZFSet.sep (fun t ↦ ∀ i ∈ p,
      ∃ u ∈ tuples V X (zfNat m),
        (∀ j ∈ zfNat m, apply u j = apply t (apply f (ZFSet.pair i j))) ∧
        ∃ z ∈ tuples V X (zfNat l),
          (∀ q ∈ zfNat l, apply z q = apply t (ordAdd r q)) ∧
          ∃ uz ∈ tuples V X (ordAdd (zfNat m) (zfNat l)),
            (∀ j ∈ zfNat m, apply uz j = apply u j) ∧
            (∀ q ∈ zfNat l, apply uz (ordAdd (zfNat m) q) = apply z q) ∧
            uz ∈ R)
      (tuples V X (ordAdd r (zfNat l)))
  have hdef_Rpat_rel : Definable2 V fun w S ↦ w ∈ P ∧ S = Rpat w := by
    have _ := hPm; have _ := hR
    have _ : zfNat.{u} m ∈ V := zfNat_mem_Vbgs m
    have _ : zfNat.{u} l ∈ V := zfNat_mem_Vbgs l
    have _ : tuples V X (zfNat m) ∈ V := tuples_mem _ hx _ (zfNat_mem_Vbgs m)
    have _ : tuples V X (zfNat l) ∈ V := tuples_mem _ hx _ (zfNat_mem_Vbgs l)
    have _ : tuples V X (ordAdd (zfNat m) (zfNat l)) ∈ V :=
      tuples_mem _ hx _ (ordAdd_mem (zfNat_mem_Vbgs m) (zfNat_mem_Vbgs l))
    have hT := def_tuples_eq hx
    have hTm : ∀ a ∈ V, tuples V X a ∈ V := fun _ ha ↦ tuples_mem _ hx _ ha
    have hadd := definable3_ordAdd (M := V)
    have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
    have hV : V.Nonempty := ⟨∅, empty_mem V⟩
    have hadd_eq : Definable3 V fun z α β ↦ z = ordAdd α β :=
      (hadd.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    let zcons (x : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : ℕ → ZFSet.{u}
      | 0 => x
      | k + 1 => ρ k
    have hall_c : ∀ {A : ZFSet.{u}} {Q : (ℕ → ZFSet.{u}) → Prop},
        A ∈ V → DefinablePred V Q →
        DefinablePred V fun ρ ↦ ∀ x ∈ A, Q (zcons x ρ) := by
      intro A Q hA hQ
      have h1 := DefinablePred.all' (P := fun x ρ ↦ x ∈ A → Q (zcons x ρ))
        (((DefinablePred.mem_const hA 0).imp hQ).of_iff fun ρ _ ↦ by
          have : zcons (ρ 0) (fun k ↦ ρ (k + 1)) = ρ := by funext n; cases n <;> rfl
          simp [this])
      exact h1.of_iff fun ρ _ ↦
        ⟨fun h x hx ↦ h x (TransitiveModel.trans hA hx) hx, fun h x _ hx ↦ h x hx⟩
    have hex_c : ∀ {A : ZFSet.{u}} {Q : (ℕ → ZFSet.{u}) → Prop},
        A ∈ V → DefinablePred V Q →
        DefinablePred V fun ρ ↦ ∃ x ∈ A, Q (zcons x ρ) := by
      intro A Q hA hQ
      have h1 := DefinablePred.ex' (P := fun x ρ ↦ x ∈ A ∧ Q (zcons x ρ))
        (((DefinablePred.mem_const hA 0).and hQ).of_iff fun ρ _ ↦ by
          have : zcons (ρ 0) (fun k ↦ ρ (k + 1)) = ρ := by funext n; cases n <;> rfl
          simp [this])
      exact h1.of_iff fun ρ _ ↦
        ⟨fun ⟨x, _, hx, hq⟩ ↦ ⟨x, hx, hq⟩,
         fun ⟨x, hx, hq⟩ ↦ ⟨x, TransitiveModel.trans hA hx, hx, hq⟩⟩
    have hex_v : ∀ {Q : (ℕ → ZFSet.{u}) → Prop}, DefinablePred V Q →
        DefinablePred V fun ρ ↦ ∃ x ∈ V, Q (zcons x ρ) := by
      intro Q hQ
      exact (DefinablePred.ex' (P := fun x ρ ↦ Q (zcons x ρ))
        (hQ.of_iff fun ρ _ ↦ by
          have : zcons (ρ 0) (fun k ↦ ρ (k + 1)) = ρ := by funext n; cases n <;> rfl
          simp [this])).of_iff fun _ _ ↦ Iff.rfl
    have hall_v : ∀ {Q : (ℕ → ZFSet.{u}) → Prop}, DefinablePred V Q →
        DefinablePred V fun ρ ↦ ∀ x ∈ V, Q (zcons x ρ) := by
      intro Q hQ
      exact (DefinablePred.all' (P := fun x ρ ↦ Q (zcons x ρ))
        (hQ.of_iff fun ρ _ ↦ by
          have : zcons (ρ 0) (fun k ↦ ρ (k + 1)) = ρ := by funext n; cases n <;> rfl
          simp [this])).of_iff fun _ _ ↦ Iff.rfl
    have hbody_def : DefinablePred V fun ρ ↦
        ∀ i ∈ ρ 0, ∃ u ∈ tuples V X (zfNat m),
          (∀ j ∈ zfNat m, ∃ ij ∈ V, ij = ZFSet.pair i j ∧
            ∃ fj ∈ V, ZFSet.pair ij fj ∈ ρ 2 ∧
              ∃ y ∈ V, ZFSet.pair j y ∈ u ∧ ZFSet.pair fj y ∈ ρ 3) ∧
          ∃ z ∈ tuples V X (zfNat l),
            (∀ q ∈ zfNat l, ∃ rq ∈ V, rq = ordAdd (ρ 1) q ∧
              ∃ y ∈ V, ZFSet.pair q y ∈ z ∧ ZFSet.pair rq y ∈ ρ 3) ∧
            ∃ uz ∈ tuples V X (ordAdd (zfNat m) (zfNat l)),
              (∀ j ∈ zfNat m, ∃ y ∈ V, ZFSet.pair j y ∈ uz ∧ ZFSet.pair j y ∈ u) ∧
              (∀ q ∈ zfNat l, ∃ mq ∈ V, mq = ordAdd (zfNat m) q ∧
                ∃ y ∈ V, ZFSet.pair mq y ∈ uz ∧ ZFSet.pair q y ∈ z) ∧
              uz ∈ R := by
      have h_j_cond : DefinablePred V fun ρ ↦
          ∃ ij ∈ V, ij = ZFSet.pair (ρ 2) (ρ 4) ∧
            ∃ fj ∈ V, ZFSet.pair ij fj ∈ ρ 0 ∧
              ∃ y ∈ V, ZFSet.pair (ρ 4) y ∈ ρ 3 ∧ ZFSet.pair fj y ∈ ρ 1 := by zfdef
      have h_q_cond : DefinablePred V fun ρ ↦
          ∃ rq ∈ V, rq = ordAdd (ρ 0) (ρ 3) ∧
            ∃ y ∈ V, ZFSet.pair (ρ 3) y ∈ ρ 2 ∧ ZFSet.pair rq y ∈ ρ 1 := by
        zfdef [hadd_eq]
      have h_j_uz : DefinablePred V fun ρ ↦
          ∃ y ∈ V, ZFSet.pair (ρ 2) y ∈ ρ 1 ∧ ZFSet.pair (ρ 2) y ∈ ρ 0 := by zfdef
      have h_q_uz : DefinablePred V fun ρ ↦
          ∃ mq ∈ V, mq = ordAdd (zfNat m) (ρ 2) ∧
            ∃ y ∈ V, ZFSet.pair mq y ∈ ρ 1 ∧ ZFSet.pair (ρ 2) y ∈ ρ 0 := by
        zfdef [hadd_eq]
      have hjc := hall_c (zfNat_mem_Vbgs m)
        (h_j_cond.reindex (fun | 0 => 5 | 1 => 6 | 2 => 2 | 3 => 1 | _ => 0))
      have hqc := hall_c (zfNat_mem_Vbgs l)
        (h_q_cond.reindex (fun | 0 => 5 | 1 => 7 | 2 => 1 | _ => 0))
      have hju := hall_c (zfNat_mem_Vbgs m)
        (h_j_uz.reindex (fun | 0 => 3 | 1 => 1 | _ => 0))
      have hqu := hall_c (zfNat_mem_Vbgs l)
        (h_q_uz.reindex (fun | 0 => 2 | 1 => 1 | _ => 0))
      have hRm : R ∈ V := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_Vbgs (m + l))) hR
      have huz := hex_c (tuples_mem _ hx _ (ordAdd_mem (zfNat_mem_Vbgs m) (zfNat_mem_Vbgs l)))
        (hju.and (hqu.and (DefinablePred.mem_const hRm 0)))
      have hz := hex_c (tuples_mem _ hx _ (zfNat_mem_Vbgs l)) (hqc.and huz)
      have hu := hex_c (tuples_mem _ hx _ (zfNat_mem_Vbgs m)) (hjc.and hz)
      exact (DefinablePred.all' (P := fun i ρ ↦ i ∈ ρ 0 →
        ∃ u ∈ tuples V X (zfNat m),
          (∀ j ∈ zfNat m, ∃ ij ∈ V, ij = ZFSet.pair i j ∧
            ∃ fj ∈ V, ZFSet.pair ij fj ∈ ρ 2 ∧
              ∃ y ∈ V, ZFSet.pair j y ∈ u ∧ ZFSet.pair fj y ∈ ρ 3) ∧
          ∃ z ∈ tuples V X (zfNat l),
            (∀ q ∈ zfNat l, ∃ rq ∈ V, rq = ordAdd (ρ 1) q ∧
              ∃ y ∈ V, ZFSet.pair q y ∈ z ∧ ZFSet.pair rq y ∈ ρ 3) ∧
            ∃ uz ∈ tuples V X (ordAdd (zfNat m) (zfNat l)),
              (∀ j ∈ zfNat m, ∃ y ∈ V, ZFSet.pair j y ∈ uz ∧ ZFSet.pair j y ∈ u) ∧
              (∀ q ∈ zfNat l, ∃ mq ∈ V, mq = ordAdd (zfNat m) q ∧
                ∃ y ∈ V, ZFSet.pair mq y ∈ uz ∧ ZFSet.pair q y ∈ z) ∧
              uz ∈ R)
        (((DefinablePred.mem hV 0 1).imp hu).of_iff fun _ _ ↦ by
          simp only [zcons, Function.comp_apply])).of_iff fun ρ hρ ↦
        ⟨fun h i hi ↦ h i (TransitiveModel.trans (hρ 0) hi) hi, fun h i _ hi ↦ h i hi⟩
    have hdef' : Definable2 V fun w S ↦ w ∈ P ∧
        ∃ p ∈ ZFSet.omega.{u}, ∃ r ∈ ZFSet.omega.{u}, ∃ f ∈ V,
          w = ZFSet.pair (ZFSet.pair p r) f ∧
          ∃ rl ∈ V, rl = ordAdd r (zfNat.{u} l) ∧
          ∃ Trl ∈ V, Trl = tuples V X rl ∧
          ∀ t ∈ V, t ∈ S ↔ t ∈ Trl ∧
            ∀ i ∈ p, ∃ u ∈ tuples V X (zfNat m),
              (∀ j ∈ zfNat m, ∃ ij ∈ V, ij = ZFSet.pair i j ∧
                ∃ fj ∈ V, ZFSet.pair ij fj ∈ f ∧
                  ∃ y ∈ V, ZFSet.pair j y ∈ u ∧ ZFSet.pair fj y ∈ t) ∧
              ∃ z ∈ tuples V X (zfNat l),
                (∀ q ∈ zfNat l, ∃ rq ∈ V, rq = ordAdd r q ∧
                  ∃ y ∈ V, ZFSet.pair q y ∈ z ∧ ZFSet.pair rq y ∈ t) ∧
                ∃ uz ∈ tuples V X (ordAdd (zfNat m) (zfNat l)),
                  (∀ j ∈ zfNat m, ∃ y ∈ V, ZFSet.pair j y ∈ uz ∧ ZFSet.pair j y ∈ u) ∧
                  (∀ q ∈ zfNat l, ∃ mq ∈ V, mq = ordAdd (zfNat m) q ∧
                    ∃ y ∈ V, ZFSet.pair mq y ∈ uz ∧ ZFSet.pair q y ∈ z) ∧
                  uz ∈ R := by
      have hω : ZFSet.omega.{u} ∈ V := omega_mem
      have h_pair_w : DefinablePred V fun ρ ↦
          ρ 3 = ZFSet.pair (ZFSet.pair (ρ 2) (ρ 1)) (ρ 0) := by zfdef
      have h_rl : DefinablePred V fun ρ ↦ ρ 0 = ordAdd (ρ 2) (zfNat.{u} l) :=
        hadd_eq.app (.var 0) (.var 2) (.const (zfNat_mem_Vbgs l))
      have h_Trl : DefinablePred V fun ρ ↦ ρ 0 = tuples V X (ρ 1) :=
        hT.app (.var 0) (.var 1)
      have h_t_iff : DefinablePred V fun ρ ↦
          ρ 0 ∈ ρ 7 ↔ ρ 0 ∈ ρ 1 ∧
            (∀ i ∈ ρ 5, ∃ u ∈ tuples V X (zfNat m),
              (∀ j ∈ zfNat m, ∃ ij ∈ V, ij = ZFSet.pair i j ∧
                ∃ fj ∈ V, ZFSet.pair ij fj ∈ ρ 3 ∧
                  ∃ y ∈ V, ZFSet.pair j y ∈ u ∧ ZFSet.pair fj y ∈ ρ 0) ∧
              ∃ z ∈ tuples V X (zfNat l),
                (∀ q ∈ zfNat l, ∃ rq ∈ V, rq = ordAdd (ρ 4) q ∧
                  ∃ y ∈ V, ZFSet.pair q y ∈ z ∧ ZFSet.pair rq y ∈ ρ 0) ∧
                ∃ uz ∈ tuples V X (ordAdd (zfNat m) (zfNat l)),
                  (∀ j ∈ zfNat m, ∃ y ∈ V, ZFSet.pair j y ∈ uz ∧ ZFSet.pair j y ∈ u) ∧
                  (∀ q ∈ zfNat l, ∃ mq ∈ V, mq = ordAdd (zfNat m) q ∧
                    ∃ y ∈ V, ZFSet.pair mq y ∈ uz ∧ ZFSet.pair q y ∈ z) ∧
                  uz ∈ R) :=
        (DefinablePred.mem hV 0 7).iff ((DefinablePred.mem hV 0 1).and
          (hbody_def.reindex (fun | 0 => 5 | 1 => 4 | 2 => 3 | _ => 0)))
      have h_in := hex_c hω (hex_c hω
        (hex_v
          (h_pair_w.and (hex_v (h_rl.and (hex_v
            (h_Trl.and (hall_v h_t_iff))))))))
      exact ((DefinablePred.mem_const hPm 0).and h_in).of_iff fun _ _ ↦ by
        simp only [zcons]
    exact hdef'.of_iff fun ρ hρ ↦ and_congr_right fun hwP ↦ by
      obtain ⟨-, p, hp, r, hr, f, hfm, hwe, hff⟩ := ZFSet.mem_sep.mp hwP
      have hpm : p ∈ V := TransitiveModel.trans omega_mem hp
      have hrm : r ∈ V := TransitiveModel.trans omega_mem hr
      have hk1 : kfst (kfst (ρ 0)) = p := by rw [hwe, kfst_pair, kfst_pair]
      have hk2 : ksnd (kfst (ρ 0)) = r := by rw [hwe, kfst_pair, ksnd_pair]
      have hk3 : ksnd (ρ 0) = f := by rw [hwe, ksnd_pair]
      have hpred_iff : ∀ t, t ∈ tuples V X (ordAdd r (zfNat l)) →
          ((∀ i ∈ p, ∃ u ∈ tuples V X (zfNat m),
            (∀ j ∈ zfNat m, ∃ ij ∈ V, ij = ZFSet.pair i j ∧
              ∃ fj ∈ V, ZFSet.pair ij fj ∈ f ∧ ∃ y ∈ V, ZFSet.pair j y ∈ u ∧ ZFSet.pair fj y ∈ t) ∧
            ∃ z ∈ tuples V X (zfNat l),
              (∀ q ∈ zfNat l, ∃ rq ∈ V, rq = ordAdd r q ∧
                ∃ y ∈ V, ZFSet.pair q y ∈ z ∧ ZFSet.pair rq y ∈ t) ∧
              ∃ uz ∈ tuples V X (ordAdd (zfNat m) (zfNat l)),
                (∀ j ∈ zfNat m, ∃ y ∈ V, ZFSet.pair j y ∈ uz ∧ ZFSet.pair j y ∈ u) ∧
                (∀ q ∈ zfNat l, ∃ mq ∈ V, mq = ordAdd (zfNat m) q ∧
                  ∃ y ∈ V, ZFSet.pair mq y ∈ uz ∧ ZFSet.pair q y ∈ z) ∧
                uz ∈ R) ↔
          (∀ i ∈ p, ∃ u ∈ tuples V X (zfNat m),
            (∀ j ∈ zfNat m, apply u j = apply t (apply f (ZFSet.pair i j))) ∧
            ∃ z ∈ tuples V X (zfNat l),
              (∀ q ∈ zfNat l, apply z q = apply t (ordAdd r q)) ∧
              ∃ uz ∈ tuples V X (ordAdd (zfNat m) (zfNat l)),
                (∀ j ∈ zfNat m, apply uz j = apply u j) ∧
                (∀ q ∈ zfNat l, apply uz (ordAdd (zfNat m) q) = apply z q) ∧
                uz ∈ R)) := fun t ht ↦ by
        obtain ⟨rn, rfl⟩ := mem_omega_iff.mp hr
        rw [ordAdd_zfNat] at ht
        have hft := (mem_tuples hx (zfNat_mem_omega (rn + l))).mp ht
        refine forall_congr' fun i ↦ imp_congr_right fun hi ↦
          exists_congr fun u ↦ and_congr_right fun hu ↦ ?_
        have hfu := (mem_tuples hx (zfNat_mem_omega m)).mp hu
        refine and_congr
          (forall_congr' fun j ↦ imp_congr_right fun hj ↦ by
            have hij := ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩
            have hfj := apply_mem_codomain hff hij
            have hfj_rl : apply f (ZFSet.pair i j) ∈ zfNat (rn + l) := by
              obtain ⟨k, hk⟩ := index_cases
                (by rw [← (show zfNat rn = zfNat rn from rfl)]; exact hfj)
              rw [hk]; exact index_mem ⟨k.val, by omega⟩
            have hij_m := TransitiveModel.trans (prod_mem hpm (zfNat_mem_Vbgs m)) hij
            have hfj_m := TransitiveModel.trans hrm hfj
            have hp_f := pair_apply_mem (isFunction_of_isFunc hff)
              ((dom_eq_of_isFunc hff).symm ▸ hij)
            have hp_u := pair_apply_mem (isFunction_of_isFunc hfu)
              ((dom_eq_of_isFunc hfu).symm ▸ hj)
            have hp_t := pair_apply_mem (isFunction_of_isFunc hft)
              ((dom_eq_of_isFunc hft).symm ▸ hfj_rl)
            have hy_m : apply u j ∈ V :=
              TransitiveModel.trans hx (apply_mem_codomain hfu hj)
            constructor
            · rintro ⟨_, _, rfl, fj, _, hpf, y, _, hpu, hpt⟩
              have hfe := apply_eq_of_mem (isFunction_of_isFunc hff) hpf
              rw [← hfe] at hpt
              exact (apply_eq_of_mem (isFunction_of_isFunc hfu) hpu).trans
                (apply_eq_of_mem (isFunction_of_isFunc hft) hpt).symm
            · intro he
              exact ⟨_, hij_m, rfl, _, hfj_m, hp_f, _, hy_m, hp_u, he ▸ hp_t⟩)
          (exists_congr fun z ↦ and_congr_right fun hz ↦ by
            have hfz := (mem_tuples hx (zfNat_mem_omega l)).mp hz
            refine and_congr
              (forall_congr' fun q ↦ imp_congr_right fun hq ↦ by
                obtain ⟨sq, rfl⟩ := index_cases hq
                have hrq_m : ordAdd (zfNat rn) (zfNat sq.val) ∈ V :=
                  ordAdd_mem (zfNat_mem_Vbgs rn) (zfNat_mem_Vbgs sq.val)
                have hrq_rl : ordAdd (zfNat rn) (zfNat sq.val) ∈ zfNat (rn + l) := by
                  rw [ordAdd_zfNat]; exact index_mem ⟨rn + sq.val, by have := sq.isLt; omega⟩
                have hp_z := pair_apply_mem (isFunction_of_isFunc hfz)
                  ((dom_eq_of_isFunc hfz).symm ▸ hq)
                have hp_t := pair_apply_mem (isFunction_of_isFunc hft)
                  ((dom_eq_of_isFunc hft).symm ▸ hrq_rl)
                have hy_m : apply z (zfNat sq.val) ∈ V :=
                  TransitiveModel.trans hx (apply_mem_codomain hfz hq)
                constructor
                · rintro ⟨_, _, rfl, y, _, hpz, hpt⟩
                  exact (apply_eq_of_mem (isFunction_of_isFunc hfz) hpz).trans
                    (apply_eq_of_mem (isFunction_of_isFunc hft) hpt).symm
                · intro he
                  exact ⟨_, hrq_m, rfl, _, hy_m, hp_z, he ▸ hp_t⟩)
              (exists_congr fun uz ↦ and_congr_right fun huz ↦ by
                have hfuz := (mem_tuples hx (zfNat_mem_omega (m + l))).mp
                  (by rwa [ordAdd_zfNat] at huz)
                refine and_congr
                  (forall_congr' fun j ↦ imp_congr_right fun hj ↦ by
                    obtain ⟨sj, rfl⟩ := index_cases hj
                    have hj_ml : zfNat sj.val ∈ zfNat (m + l) :=
                      index_mem ⟨sj.val, by have := sj.isLt; omega⟩
                    have hp_uz := pair_apply_mem (isFunction_of_isFunc hfuz)
                      ((dom_eq_of_isFunc hfuz).symm ▸ hj_ml)
                    have hp_u := pair_apply_mem (isFunction_of_isFunc hfu)
                      ((dom_eq_of_isFunc hfu).symm ▸ hj)
                    have hy_m : apply uz (zfNat sj.val) ∈ V :=
                      TransitiveModel.trans hx (apply_mem_codomain hfuz hj_ml)
                    constructor
                    · rintro ⟨y, _, h1, h2⟩
                      exact (apply_eq_of_mem (isFunction_of_isFunc hfuz) h1).trans
                        (apply_eq_of_mem (isFunction_of_isFunc hfu) h2).symm
                    · intro he
                      exact ⟨_, hy_m, hp_uz, he ▸ hp_u⟩)
                  (and_congr_left fun _ ↦ forall_congr' fun q ↦ imp_congr_right fun hq ↦ by
                    obtain ⟨sq, rfl⟩ := index_cases hq
                    have hmq_m : ordAdd (zfNat m) (zfNat sq.val) ∈ V :=
                      ordAdd_mem (zfNat_mem_Vbgs m) (zfNat_mem_Vbgs sq.val)
                    have hmq_ml : ordAdd (zfNat m) (zfNat sq.val) ∈ zfNat (m + l) := by
                      rw [ordAdd_zfNat]; exact index_mem ⟨m + sq.val, by have := sq.isLt; omega⟩
                    have hp_uz := pair_apply_mem (isFunction_of_isFunc hfuz)
                      ((dom_eq_of_isFunc hfuz).symm ▸ hmq_ml)
                    have hp_z := pair_apply_mem (isFunction_of_isFunc hfz)
                      ((dom_eq_of_isFunc hfz).symm ▸ hq)
                    have hy_m : apply z (zfNat sq.val) ∈ V :=
                      TransitiveModel.trans hx (apply_mem_codomain hfz hq)
                    constructor
                    · rintro ⟨_, _, rfl, y, _, h1, h2⟩
                      exact (apply_eq_of_mem (isFunction_of_isFunc hfuz) h1).trans
                        (apply_eq_of_mem (isFunction_of_isFunc hfz) h2).symm
                    · intro he
                      exact ⟨_, hmq_m, rfl, _, hy_m, he ▸ hp_uz, hp_z⟩)))
      have hRpm : Rpat (ρ 0) ∈ V := by
        dsimp only [Rpat]; rw [hk1, hk2, hk3]
        have hd : Definable1 V fun t ↦ t ∈ tuples V X (ordAdd r (zfNat l)) ∧
            ∀ i ∈ p, ∃ u ∈ tuples V X (zfNat m),
              (∀ j ∈ zfNat m, ∃ ij ∈ V, ij = ZFSet.pair i j ∧
                ∃ fj ∈ V, ZFSet.pair ij fj ∈ f ∧
                  ∃ y ∈ V, ZFSet.pair j y ∈ u ∧ ZFSet.pair fj y ∈ t) ∧
              ∃ z ∈ tuples V X (zfNat l),
                (∀ q ∈ zfNat l, ∃ rq ∈ V, rq = ordAdd r q ∧
                  ∃ y ∈ V, ZFSet.pair q y ∈ z ∧ ZFSet.pair rq y ∈ t) ∧
                ∃ uz ∈ tuples V X (ordAdd (zfNat m) (zfNat l)),
                  (∀ j ∈ zfNat m, ∃ y ∈ V, ZFSet.pair j y ∈ uz ∧ ZFSet.pair j y ∈ u) ∧
                  (∀ q ∈ zfNat l, ∃ mq ∈ V, mq = ordAdd (zfNat m) q ∧
                    ∃ y ∈ V, ZFSet.pair mq y ∈ uz ∧ ZFSet.pair q y ∈ z) ∧
                  uz ∈ R := by
          have _ : tuples V X (ordAdd r (zfNat l)) ∈ V :=
            tuples_mem _ hx _ (ordAdd_mem hrm (zfNat_mem_Vbgs l))
          have h_app_body : Definable1 V fun t ↦
              ∀ i ∈ p, ∃ u ∈ tuples V X (zfNat m),
                (∀ j ∈ zfNat m, ∃ ij ∈ V, ij = ZFSet.pair i j ∧
                  ∃ fj ∈ V, ZFSet.pair ij fj ∈ f ∧
                    ∃ y ∈ V, ZFSet.pair j y ∈ u ∧ ZFSet.pair fj y ∈ t) ∧
                ∃ z ∈ tuples V X (zfNat l),
                  (∀ q ∈ zfNat l, ∃ rq ∈ V, rq = ordAdd r q ∧
                    ∃ y ∈ V, ZFSet.pair q y ∈ z ∧ ZFSet.pair rq y ∈ t) ∧
                  ∃ uz ∈ tuples V X (ordAdd (zfNat m) (zfNat l)),
                    (∀ j ∈ zfNat m, ∃ y ∈ V, ZFSet.pair j y ∈ uz ∧ ZFSet.pair j y ∈ u) ∧
                    (∀ q ∈ zfNat l, ∃ mq ∈ V, mq = ordAdd (zfNat m) q ∧
                      ∃ y ∈ V, ZFSet.pair mq y ∈ uz ∧ ZFSet.pair q y ∈ z) ∧
                    uz ∈ R :=
            (hex_v ((DefinablePred.eq_const hpm 0).and
              (hex_v ((DefinablePred.eq_const hrm 0).and
                (hex_v ((DefinablePred.eq_const hfm 0).and
                  (hbody_def.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | _ => 3))))))))
              |>.of_iff fun ρ _ ↦ by
                simp only [zcons]
                exact ⟨fun ⟨p', _, hp', r', _, hr', f', _, hf', h⟩ ↦ by
                    rw [hp', hr', hf'] at h; exact h,
                  fun h ↦ ⟨p, hpm, rfl, r, hrm, rfl, f, hfm, rfl, h⟩⟩
          exact (DefinablePred.mem_const
            (tuples_mem _ hx _ (ordAdd_mem hrm (zfNat_mem_Vbgs l))) 0).and
            h_app_body
        have hEq_R : ZFSet.sep (fun t ↦ ∀ i ∈ p, ∃ u ∈ tuples V X (zfNat m),
            (∀ j ∈ zfNat m, apply u j = apply t (apply f (ZFSet.pair i j))) ∧
            ∃ z ∈ tuples V X (zfNat l),
              (∀ q ∈ zfNat l, apply z q = apply t (ordAdd r q)) ∧
              ∃ uz ∈ tuples V X (ordAdd (zfNat m) (zfNat l)),
                (∀ j ∈ zfNat m, apply uz j = apply u j) ∧
                (∀ q ∈ zfNat l, apply uz (ordAdd (zfNat m) q) = apply z q) ∧ uz ∈ R)
            (tuples V X (ordAdd r (zfNat l))) =
          ZFSet.sep (fun t ↦ t ∈ tuples V X (ordAdd r (zfNat l)) ∧
            ∀ i ∈ p, ∃ u ∈ tuples V X (zfNat m),
              (∀ j ∈ zfNat m, ∃ ij ∈ V, ij = ZFSet.pair i j ∧
                ∃ fj ∈ V, ZFSet.pair ij fj ∈ f ∧
                  ∃ y ∈ V, ZFSet.pair j y ∈ u ∧ ZFSet.pair fj y ∈ t) ∧
              ∃ z ∈ tuples V X (zfNat l),
                (∀ q ∈ zfNat l, ∃ rq ∈ V, rq = ordAdd r q ∧
                  ∃ y ∈ V, ZFSet.pair q y ∈ z ∧ ZFSet.pair rq y ∈ t) ∧
                ∃ uz ∈ tuples V X (ordAdd (zfNat m) (zfNat l)),
                  (∀ j ∈ zfNat m, ∃ y ∈ V, ZFSet.pair j y ∈ uz ∧ ZFSet.pair j y ∈ u) ∧
                  (∀ q ∈ zfNat l, ∃ mq ∈ V, mq = ordAdd (zfNat m) q ∧
                    ∃ y ∈ V, ZFSet.pair mq y ∈ uz ∧ ZFSet.pair q y ∈ z) ∧ uz ∈ R)
            (tuples V X (ordAdd r (zfNat l))) :=
          ZFSet.ext fun t ↦ by
            simp only [ZFSet.mem_sep]
            exact and_congr_right fun ht ↦ ⟨fun h ↦ ⟨ht, (hpred_iff t ht).mpr h⟩,
              fun ⟨_, h⟩ ↦ (hpred_iff t ht).mp h⟩
        rw [hEq_R]
        exact sep_mem_of_definable hd (tuples_mem _ hx _ (ordAdd_mem hrm (zfNat_mem_Vbgs l)))
      constructor
      · rintro ⟨p', -, r', -, f', -, hwe', rl, -, rfl, Trl, -, rfl, hall⟩
        obtain ⟨hpr_eq, rfl⟩ := ZFSet.pair_inj.mp (hwe'.symm.trans hwe)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr_eq
        refine ZFSet.ext fun t ↦ ?_
        by_cases ht : t ∈ V
        · rw [hall t ht]; dsimp only [Rpat]; rw [hk1, hk2, hk3, ZFSet.mem_sep]
          exact and_congr_right fun htm ↦ hpred_iff t htm
        · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (hρ 1) h1)).elim,
            fun h1 ↦ (ht (TransitiveModel.trans hRpm h1)).elim⟩
      · intro he
        refine ⟨p, hp, r, hr, f, hfm, hwe, ordAdd r (zfNat l),
          ordAdd_mem hrm (zfNat_mem_Vbgs l), rfl,
          tuples V X (ordAdd r (zfNat l)),
          tuples_mem _ hx _ (ordAdd_mem hrm (zfNat_mem_Vbgs l)), rfl, fun t _ ↦ ?_⟩
        rw [he]; dsimp only [Rpat]; rw [hk1, hk2, hk3, ZFSet.mem_sep]
        exact and_congr_right fun htm ↦ (hpred_iff t htm).symm
  have hRpat_eq : ∀ (r p : ℕ) (π : Fin p → Fin m → Fin r) {f : ZFSet.{u}},
      ZFSet.IsFunc (ZFSet.prod (zfNat.{u} p) (zfNat.{u} m)) (zfNat.{u} r) f →
      (∀ (i : Fin p) (j : Fin m),
        apply f (ZFSet.pair (zfNat i.val) (zfNat j.val)) = zfNat (π i j).val) →
      Rpat (ZFSet.pair (ZFSet.pair (zfNat p) (zfNat r)) f) =
        ZFSet.sep (fun t ↦ ∀ i : Fin p,
          concatTuple m l (reindexTuple r m (π i) (zfFinSeq r fun j ↦ apply t (zfNat j.val)))
            (zfFinSeq l fun q ↦ apply t (zfNat (r + q.val))) ∈ R)
          (tuples V X (zfNat (r + l))) := by
    intro r p π f _ hfapp
    ext t; dsimp only [Rpat]
    rw [kfst_pair, kfst_pair, ksnd_pair, ksnd_pair, ordAdd_zfNat, ordAdd_zfNat,
      ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun ht ↦ ?_
    have hft := (mem_tuples hx (zfNat_mem_omega (r + l))).mp ht
    have htx : (zfFinSeq r fun j ↦ apply t (zfNat j.val)) ∈ tuples V X (zfNat r) :=
      (mem_tuples hx (zfNat_mem_omega r)).mpr (tuple_func fun j ↦
        apply_mem_codomain hft (index_mem ⟨j.val, by omega⟩))
    have htz : (zfFinSeq l fun q ↦ apply t (zfNat (r + q.val))) ∈ tuples V X (zfNat l) :=
      (mem_tuples hx (zfNat_mem_omega l)).mpr (tuple_func fun q ↦
        apply_mem_codomain hft (index_mem ⟨r + q.val, by omega⟩))
    constructor
    · intro hall i
      obtain ⟨u, hu, huf, z, hz, hzf, uz, huz, huz1, huz2, huzR⟩ :=
        hall (zfNat i.val) (index_mem i)
      have hu_eq : u = reindexTuple r m (π i) (zfFinSeq r fun j ↦ apply t (zfNat j.val)) :=
        func_ext ((mem_tuples hx (zfNat_mem_omega m)).mp hu)
          ((mem_tuples hx (zfNat_mem_omega m)).mp (reindexTuple_mem_tuples hx (π i) htx))
          fun idx hidx ↦ by
            obtain ⟨j, rfl⟩ := index_cases hidx
            rw [huf _ (index_mem j), hfapp i j, apply_reindexTuple (π i) _ j,
              tuple_apply (fun k : Fin r ↦ apply t (zfNat k.val)) (π i j)]
      have hz_eq : z = zfFinSeq l fun q ↦ apply t (zfNat (r + q.val)) :=
        func_ext ((mem_tuples hx (zfNat_mem_omega l)).mp hz)
          ((mem_tuples hx (zfNat_mem_omega l)).mp htz) fun idx hidx ↦ by
            obtain ⟨q, rfl⟩ := index_cases hidx
            rw [hzf _ (index_mem q), ordAdd_zfNat, tuple_apply _ q]
      subst hu_eq hz_eq
      have hct := concatTuple_mem_tuples hx (reindexTuple_mem_tuples hx (π i) htx) htz
      have huz_eq : uz = concatTuple m l
          (reindexTuple r m (π i) (zfFinSeq r fun j ↦ apply t (zfNat j.val)))
          (zfFinSeq l fun q ↦ apply t (zfNat (r + q.val))) :=
        func_ext ((mem_tuples hx (zfNat_mem_omega (m + l))).mp huz)
          ((mem_tuples hx (zfNat_mem_omega (m + l))).mp hct) fun idx hidx ↦ by
            obtain ⟨s, rfl⟩ := index_cases hidx
            change _ = apply (zfFinSeq (m + l) fun w : Fin (m + l) ↦
              if w.val < m then
                apply (reindexTuple r m (π i) (zfFinSeq r fun j ↦ apply t (zfNat j.val)))
                  (zfNat w.val)
              else apply (zfFinSeq l fun q ↦ apply t (zfNat (r + q.val))) (zfNat (w.val - m)))
              (zfNat s.val)
            rw [tuple_apply _ s]
            by_cases hlt : s.val < m
            · rw [ite_eq_left hlt]; exact huz1 (zfNat s.val) (index_mem ⟨s.val, hlt⟩)
            · rw [ite_eq_right hlt]
              have hq := huz2 (zfNat (s.val - m)) (index_mem ⟨s.val - m, by omega⟩)
              rwa [ordAdd_zfNat, show m + (s.val - m) = s.val by omega] at hq
      exact huz_eq ▸ huzR
    · intro hall iω hiω
      obtain ⟨i, rfl⟩ := index_cases hiω
      let u := reindexTuple r m (π i) (zfFinSeq r fun j ↦ apply t (zfNat j.val))
      let z := zfFinSeq l fun q ↦ apply t (zfNat (r + q.val))
      have hu : u ∈ tuples V X (zfNat m) := reindexTuple_mem_tuples hx (π i) htx
      refine ⟨u, hu, fun jω hjω ↦ by
          obtain ⟨j, rfl⟩ := index_cases hjω
          rw [hfapp i j, apply_reindexTuple (π i) _ j,
            tuple_apply (fun k : Fin r ↦ apply t (zfNat k.val)) (π i j)],
        z, htz, fun qω hqω ↦ by
          obtain ⟨q, rfl⟩ := index_cases hqω
          rw [ordAdd_zfNat, tuple_apply _ q],
        concatTuple m l u z, concatTuple_mem_tuples hx hu htz,
        fun jω hjω ↦ by
          obtain ⟨j, rfl⟩ := index_cases hjω
          change apply (zfFinSeq (m + l) fun w : Fin (m + l) ↦
            if w.val < m then apply u (zfNat w.val) else apply z (zfNat (w.val - m)))
            (zfNat j.val) = _
          have hj' : (⟨j.val, by omega⟩ : Fin (m + l)).val = j.val := rfl
          rw [← hj', tuple_apply _ ⟨j.val, by omega⟩, ite_eq_left j.isLt],
        fun qω hqω ↦ by
          obtain ⟨q, rfl⟩ := index_cases hqω
          rw [ordAdd_zfNat]
          change apply (zfFinSeq (m + l) fun w : Fin (m + l) ↦
            if w.val < m then apply u (zfNat w.val) else apply z (zfNat (w.val - m)))
            (zfNat (m + q.val)) = _
          have hq' : (⟨m + q.val, by omega⟩ : Fin (m + l)).val = m + q.val := rfl
          rw [← hq', tuple_apply _ ⟨m + q.val, by omega⟩,
            ite_eq_right (by omega : ¬ m + q.val < m), show m + q.val - m = q.val by omega],
        hall i⟩
  -- Use `exists_selector_of_definable` to pick `D_w` for each `w ∈ P`.
  have hGood_def : Definable2 V fun w D ↦ w ∈ P ∧ D ∈ powersetIn V X ∧ IsCountableIn V D ∧
      ∃ r ∈ ZFSet.omega.{u},
        (∃ p ∈ ZFSet.omega.{u}, ∃ f ∈ V, w = ZFSet.pair (ZFSet.pair p r) f) ∧
      ∃ rl ∈ V, rl = ordAdd r (zfNat l) ∧
      ∃ Trl ∈ V, Trl = tuples V X rl ∧
      ∃ S ∈ V, (w ∈ P ∧ S = Rpat w) ∧
      ∀ x ∈ tuples V X r,
        (∀ D' ∈ powersetIn V X, IsCountableIn V D' →
          ∃ z ∈ B, Distinct (zfNat l) z ∧ CaptureVertices.Avoids (zfNat l) z D' ∧
            ∃ xz ∈ Trl,
              (∀ i ∈ r, apply xz i = apply x i) ∧
              (∀ q ∈ zfNat l, ∃ rq ∈ V, rq = ordAdd r q ∧ apply xz rq = apply z q) ∧ xz ∈ S) ↔
        ∃ y ∈ tuples V X (zfNat l), Distinct (zfNat l) y ∧
          CaptureVertices.Avoids (zfNat l) y D ∧
          (∀ i ∈ r, ∀ j ∈ zfNat l, apply x i ≠ apply y j) ∧
          ∃ xy ∈ Trl,
            (∀ i ∈ r, apply xy i = apply x i) ∧
            (∀ q ∈ zfNat l, ∃ rq ∈ V, rq = ordAdd r q ∧ apply xy rq = apply y q) ∧ xy ∈ S := by
    have _ := hPm; have _ := hBm; have _ := powersetIn_mem hx
    have _ : zfNat.{u} l ∈ V := zfNat_mem_Vbgs l
    have _ : tuples V X (zfNat l) ∈ V := tuples_mem _ hx _ (zfNat_mem_Vbgs l)
    have hcnt := definable1_isCountableIn (M := V)
    have hdist : Definable1 V (Distinct (zfNat l)) := by
      unfold Distinct; zfdef [def_app (V := V), app_mem (V := V)]
    have hav : Definable2 V (CaptureVertices.Avoids (zfNat l)) := by
      unfold CaptureVertices.Avoids; zfdef [def_app (V := V), app_mem (V := V)]
    have hT := def_tuples_eq hx
    have hTm : ∀ a ∈ V, tuples V X a ∈ V := fun _ ha ↦ tuples_mem _ hx _ ha
    have hadd := definable3_ordAdd (M := V)
    have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
    zfdef [hcnt, hdist, hav, hT, hTm, hadd, hadd_m, hdef_Rpat_rel,
      def_app (V := V), app_mem (V := V)]
  have hct_iff : ∀ (r : ℕ) {x z : ZFSet.{u}},
      x ∈ tuples V X (zfNat r) → z ∈ tuples V X (zfNat l) →
      ∀ xz ∈ tuples V X (ordAdd (zfNat r) (zfNat l)),
        ((∀ i ∈ zfNat.{u} r, apply xz i = apply x i) ∧
         (∀ q ∈ zfNat.{u} l, ∃ rq ∈ V, rq = ordAdd (zfNat r) q ∧ apply xz rq = apply z q)) ↔
        xz = concatTuple r l x z := by
    intro r x z hxt hzt xz hxz
    rw [ordAdd_zfNat] at hxz
    have hct := concatTuple_mem_tuples hx hxt hzt
    constructor
    · rintro ⟨h1, h2⟩
      refine func_ext ((mem_tuples hx (zfNat_mem_omega (r + l))).mp hxz)
        ((mem_tuples hx (zfNat_mem_omega (r + l))).mp hct) fun idx hidx ↦ ?_
      obtain ⟨s, rfl⟩ := index_cases hidx
      change _ = apply (zfFinSeq (r + l) fun w : Fin (r + l) ↦
        if w.val < r then apply x (zfNat w.val) else apply z (zfNat (w.val - r))) (zfNat s.val)
      rw [tuple_apply _ s]
      by_cases hlt : s.val < r
      · rw [ite_eq_left hlt]; exact h1 (zfNat s.val) (index_mem ⟨s.val, hlt⟩)
      · rw [ite_eq_right hlt]
        obtain ⟨rq, -, rfl, hq⟩ := h2 (zfNat (s.val - r)) (index_mem ⟨s.val - r, by omega⟩)
        rwa [ordAdd_zfNat, show r + (s.val - r) = s.val by omega] at hq
    · rintro rfl
      refine ⟨fun i hi ↦ ?_, fun q hq ↦ ?_⟩
      · obtain ⟨s, rfl⟩ := index_cases hi
        change apply (zfFinSeq (r + l) fun w : Fin (r + l) ↦
          if w.val < r then apply x (zfNat w.val) else apply z (zfNat (w.val - r)))
          (zfNat s.val) = _
        have hs' : (⟨s.val, by omega⟩ : Fin (r + l)).val = s.val := rfl
        rw [← hs', tuple_apply _ ⟨s.val, by omega⟩, ite_eq_left s.isLt]
      · obtain ⟨s, rfl⟩ := index_cases hq
        refine ⟨ordAdd (zfNat r) (zfNat s.val),
          ordAdd_mem (zfNat_mem_Vbgs r) (zfNat_mem_Vbgs s.val), rfl, ?_⟩
        rw [ordAdd_zfNat]
        change apply (zfFinSeq (r + l) fun w : Fin (r + l) ↦
          if w.val < r then apply x (zfNat w.val) else apply z (zfNat (w.val - r)))
          (zfNat (r + s.val)) = _
        have hs' : (⟨r + s.val, by omega⟩ : Fin (r + l)).val = r + s.val := rfl
        rw [← hs', tuple_apply _ ⟨r + s.val, by omega⟩,
          ite_eq_right (by omega : ¬ r + s.val < r), show r + s.val - r = s.val by omega]
  have hencode : ∀ (r p : ℕ) (π : Fin p → Fin m → Fin r),
      ∃ f ∈ V, ZFSet.IsFunc (ZFSet.prod (zfNat.{u} p) (zfNat.{u} m)) (zfNat.{u} r) f ∧
        ∀ (i : Fin p) (j : Fin m),
          apply f (ZFSet.pair (zfNat i.val) (zfNat j.val)) = zfNat (π i j).val := by
    intro r p π
    have hbuild : ∀ (k : ℕ) (g : Fin k → ZFSet.{u} × ZFSet.{u}),
        (∀ s, (g s).1 ∈ V ∧ (g s).2 ∈ V) →
        ∃ S ∈ V, ∀ z, z ∈ S ↔ ∃ s : Fin k, z = ZFSet.pair (g s).1 (g s).2 := by
      intro k
      induction k with
      | zero =>
        intro g _
        exact ⟨∅, empty_mem V, fun z ↦ ⟨fun h ↦ (ZFSet.notMem_empty z h).elim,
          fun ⟨s, _⟩ ↦ s.elim0⟩⟩
      | succ k ih =>
        intro g hg
        obtain ⟨S, hSm, hS⟩ := ih (fun s ↦ g s.castSucc) (fun s ↦ hg s.castSucc)
        refine ⟨insert (ZFSet.pair (g (Fin.last k)).1 (g (Fin.last k)).2) S,
          insert_mem (pair_mem (hg (Fin.last k)).1 (hg (Fin.last k)).2) hSm, fun z ↦ ?_⟩
        rw [ZFSet.mem_insert_iff, hS]
        constructor
        · rintro (rfl | ⟨s, rfl⟩)
          · exact ⟨Fin.last k, rfl⟩
          · exact ⟨s.castSucc, rfl⟩
        · rintro ⟨s, rfl⟩
          by_cases h : s.val = k
          · exact .inl (by have : s = Fin.last k := Fin.ext h; rw [this])
          · exact .inr ⟨⟨s.val, by omega⟩, rfl⟩
    let g : Fin (p * m) → ZFSet.{u} × ZFSet.{u} := fun s ↦
      if hm0 : m = 0 then (∅, ∅)
      else
        let hmpos : 0 < m := Nat.pos_of_ne_zero hm0
        let i : Fin p := ⟨s.val / m, Nat.div_lt_of_lt_mul (by simpa [Nat.mul_comm] using s.isLt)⟩
        let j : Fin m := ⟨s.val % m, Nat.mod_lt _ hmpos⟩
        (ZFSet.pair (zfNat i.val) (zfNat j.val), zfNat (π i j).val)
    obtain ⟨f, hfm, hfmem⟩ := hbuild (p * m) g fun s ↦ by
      dsimp only [g]
      split_ifs
      · exact ⟨empty_mem V, empty_mem V⟩
      · exact ⟨pair_mem (zfNat_mem_Vbgs _) (zfNat_mem_Vbgs _), zfNat_mem_Vbgs _⟩
    have hm_pair : ∀ (i : Fin p) (j : Fin m),
        ZFSet.pair (ZFSet.pair (zfNat i.val) (zfNat j.val)) (zfNat (π i j).val) ∈ f :=
      fun i j ↦ by
        have hmpos : 0 < m := Nat.lt_of_le_of_lt (Nat.zero_le _) j.isLt
        have hm0 : m ≠ 0 := Nat.ne_of_gt hmpos
        have hlt : i.val * m + j.val < p * m := by
          have h1' : (i.val + 1) * m ≤ p * m := Nat.mul_le_mul_right m i.isLt
          rw [Nat.add_mul, Nat.one_mul] at h1'; have := j.isLt; omega
        refine (hfmem _).mpr ⟨⟨i.val * m + j.val, hlt⟩, ?_⟩
        dsimp only [g]; rw [dite_eq_right hm0]
        have hdiv : (i.val * m + j.val) / m = i.val := by
          rw [Nat.mul_comm, Nat.mul_add_div hmpos, Nat.div_eq_of_lt j.isLt, Nat.add_zero]
        have hmod : (i.val * m + j.val) % m = j.val := by
          rw [Nat.mul_comm, Nat.mul_add_mod, Nat.mod_eq_of_lt j.isLt]
        have hi_eq : (⟨(i.val * m + j.val) / m,
            Nat.div_lt_of_lt_mul (by simpa [Nat.mul_comm] using hlt)⟩ : Fin p) = i :=
          Fin.ext hdiv
        have hj_eq : (⟨(i.val * m + j.val) % m, Nat.mod_lt _ hmpos⟩ : Fin m) = j :=
          Fin.ext hmod
        refine ZFSet.pair_inj.mpr ⟨ZFSet.pair_inj.mpr ⟨by rw [hdiv], by rw [hmod]⟩, ?_⟩
        rw [hi_eq, hj_eq]
    have hff : ZFSet.IsFunc (ZFSet.prod (zfNat.{u} p) (zfNat.{u} m)) (zfNat.{u} r) f :=
      ⟨fun z hz ↦ by
          obtain ⟨s, rfl⟩ := (hfmem z).mp hz
          dsimp only [g]
          by_cases hm0 : m = 0
          · subst hm0; exact (Nat.not_lt_zero s.val (by simpa using s.isLt)).elim
          · rw [dite_eq_right hm0]
            have hmpos : 0 < m := Nat.pos_of_ne_zero hm0
            exact ZFSet.pair_mem_prod.mpr
              ⟨ZFSet.pair_mem_prod.mpr
                ⟨index_mem (⟨s.val / m,
                    Nat.div_lt_of_lt_mul (by simpa [Nat.mul_comm] using s.isLt)⟩ : Fin p),
                 index_mem (⟨s.val % m, Nat.mod_lt _ hmpos⟩ : Fin m)⟩,
               index_mem _⟩,
       fun q hq ↦ by
          obtain ⟨iω, hiω, jω, hjω, rfl⟩ := ZFSet.mem_prod.mp hq
          obtain ⟨i, rfl⟩ := index_cases hiω
          obtain ⟨j, rfl⟩ := index_cases hjω
          have hmpos : 0 < m := Nat.lt_of_le_of_lt (Nat.zero_le _) j.isLt
          have hm0 : m ≠ 0 := Nat.ne_of_gt hmpos
          refine ⟨zfNat (π i j).val, hm_pair i j, fun c hc ↦ ?_⟩
          obtain ⟨s, hs⟩ := (hfmem _).mp hc
          dsimp only [g] at hs; rw [dite_eq_right hm0] at hs
          obtain ⟨hp_eq, hc_eq⟩ := ZFSet.pair_inj.mp hs
          obtain ⟨hi_eq, hj_eq⟩ := ZFSet.pair_inj.mp hp_eq
          have hi' : (⟨s.val / m,
              Nat.div_lt_of_lt_mul (by simpa [Nat.mul_comm] using s.isLt)⟩ : Fin p) = i :=
            Fin.ext (zfNat_injective hi_eq.symm)
          have hj' : (⟨s.val % m, Nat.mod_lt _ hmpos⟩ : Fin m) = j :=
            Fin.ext (zfNat_injective hj_eq.symm)
          simp [hc_eq, hi', hj']⟩
    exact ⟨f, hfm, hff, fun i j ↦ apply_eq_of_mem (isFunction_of_isFunc hff) (hm_pair i j)⟩
  have hRpat_borel : ∀ (r p : ℕ) (π : Fin p → Fin m → Fin r),
      ZFSet.sep (fun t ↦ ∀ i : Fin p,
        concatTuple m l (reindexTuple r m (π i) (zfFinSeq r fun j ↦ apply t (zfNat j.val)))
          (zfFinSeq l fun q ↦ apply t (zfNat (r + q.val))) ∈ R)
        (tuples V X (zfNat (r + l))) ∈ borel V X (zfNat (r + l)) := by
    intro r p π
    have hstep : ∀ i : Fin p,
        ZFSet.sep (fun t ↦
          concatTuple m l (reindexTuple r m (π i) (zfFinSeq r fun j ↦ apply t (zfNat j.val)))
            (zfFinSeq l fun q ↦ apply t (zfNat (r + q.val))) ∈ R)
          (tuples V X (zfNat (r + l))) ∈ borel V X (zfNat (r + l)) := fun i ↦ by
      let σ : Fin (m + l) → Fin (r + l) := fun q ↦
        if h : q.val < m then ⟨(π i ⟨q.val, h⟩).val, by omega⟩ else ⟨r + (q.val - m), by omega⟩
      have hEq : ZFSet.sep (fun t ↦
            concatTuple m l (reindexTuple r m (π i) (zfFinSeq r fun j ↦ apply t (zfNat j.val)))
              (zfFinSeq l fun q ↦ apply t (zfNat (r + q.val))) ∈ R)
            (tuples V X (zfNat (r + l))) =
          ZFSet.sep (fun t ↦ reindexTuple (r + l) (m + l) σ t ∈ R)
            (tuples V X (zfNat (r + l))) := by
        ext t; simp only [ZFSet.mem_sep]
        refine and_congr_right fun ht ↦ ?_
        have hft := (mem_tuples hx (zfNat_mem_omega (r + l))).mp ht
        have htx : (zfFinSeq r fun j ↦ apply t (zfNat j.val)) ∈ tuples V X (zfNat r) :=
          (mem_tuples hx (zfNat_mem_omega r)).mpr (tuple_func fun j ↦
            apply_mem_codomain hft (index_mem ⟨j.val, by omega⟩))
        have htz : (zfFinSeq l fun q ↦ apply t (zfNat (r + q.val))) ∈ tuples V X (zfNat l) :=
          (mem_tuples hx (zfNat_mem_omega l)).mpr (tuple_func fun q ↦
            apply_mem_codomain hft (index_mem ⟨r + q.val, by omega⟩))
        have heq_t : concatTuple m l
            (reindexTuple r m (π i) (zfFinSeq r fun j ↦ apply t (zfNat j.val)))
            (zfFinSeq l fun q ↦ apply t (zfNat (r + q.val))) =
            reindexTuple (r + l) (m + l) σ t :=
          func_ext ((mem_tuples hx (zfNat_mem_omega (m + l))).mp
              (concatTuple_mem_tuples hx (reindexTuple_mem_tuples hx (π i) htx) htz))
            ((mem_tuples hx (zfNat_mem_omega (m + l))).mp (reindexTuple_mem_tuples hx σ ht))
            fun idx hidx ↦ by
              obtain ⟨q, rfl⟩ := index_cases hidx
              rw [apply_reindexTuple σ t q]
              change apply (zfFinSeq (m + l) fun w : Fin (m + l) ↦
                if w.val < m then
                  apply (reindexTuple r m (π i) (zfFinSeq r fun j ↦ apply t (zfNat j.val)))
                    (zfNat w.val)
                else apply (zfFinSeq l fun q' ↦ apply t (zfNat (r + q'.val))) (zfNat (w.val - m)))
                (zfNat q.val) = _
              rw [tuple_apply _ q]
              by_cases hqm : q.val < m
              · simp only [σ, dite_eq_left hqm, ite_eq_left hqm]
                rw [apply_reindexTuple (π i) _ ⟨q.val, hqm⟩,
                  tuple_apply (fun j : Fin r ↦ apply t (zfNat j.val)) (π i ⟨q.val, hqm⟩)]
              · simp only [σ, dite_eq_right hqm, ite_eq_right hqm]
                exact tuple_apply (fun q' : Fin l ↦ apply t (zfNat (r + q'.val)))
                  ⟨q.val - m, by omega⟩
        rw [heq_t]
      rw [hEq]; exact borel_reindex hx σ hR
    have hfin : ∀ k ≤ p,
        ZFSet.sep (fun t ↦ ∀ (i : Fin p), i.val < k →
          concatTuple m l (reindexTuple r m (π i) (zfFinSeq r fun j ↦ apply t (zfNat j.val)))
            (zfFinSeq l fun q ↦ apply t (zfNat (r + q.val))) ∈ R)
          (tuples V X (zfNat (r + l))) ∈ borel V X (zfNat (r + l)) := by
      intro k
      induction k with
      | zero =>
        intro _
        have : ZFSet.sep (fun t ↦ ∀ (i : Fin p), i.val < 0 →
            concatTuple m l (reindexTuple r m (π i) (zfFinSeq r fun j ↦ apply t (zfNat j.val)))
              (zfFinSeq l fun q ↦ apply t (zfNat (r + q.val))) ∈ R)
            (tuples V X (zfNat (r + l))) = tuples V X (zfNat (r + l)) := by
          ext t; simp
        rw [this]; exact tuples_mem_borel' hx (r + l)
      | succ k ihk =>
        intro hkp
        have hEq' : ZFSet.sep (fun t ↦ ∀ (i : Fin p), i.val < k + 1 →
            concatTuple m l (reindexTuple r m (π i) (zfFinSeq r fun j ↦ apply t (zfNat j.val)))
              (zfFinSeq l fun q ↦ apply t (zfNat (r + q.val))) ∈ R)
            (tuples V X (zfNat (r + l))) =
          ZFSet.sep (fun t ↦ ∀ (i : Fin p), i.val < k →
            concatTuple m l (reindexTuple r m (π i) (zfFinSeq r fun j ↦ apply t (zfNat j.val)))
              (zfFinSeq l fun q ↦ apply t (zfNat (r + q.val))) ∈ R)
            (tuples V X (zfNat (r + l))) ∩
          ZFSet.sep (fun t ↦
            concatTuple m l (reindexTuple r m (π ⟨k, by omega⟩)
              (zfFinSeq r fun j ↦ apply t (zfNat j.val)))
              (zfFinSeq l fun q ↦ apply t (zfNat (r + q.val))) ∈ R)
            (tuples V X (zfNat (r + l))) := by
          ext t; simp only [ZFSet.mem_sep, ZFSet.mem_inter]
          constructor
          · rintro ⟨ht, hall⟩
            exact ⟨⟨ht, fun i hi ↦ hall i (by omega)⟩, ht,
              hall ⟨k, by omega⟩ (by dsimp only; omega)⟩
          · rintro ⟨⟨ht, hprev⟩, _, hlast⟩
            exact ⟨ht, fun i hi ↦ by
              by_cases h : i.val < k
              · exact hprev i h
              · have : i = ⟨k, by omega⟩ := Fin.ext (by dsimp only; omega)
                exact this ▸ hlast⟩
        rw [hEq']
        exact borel_inter hx (zfNat_mem_Vbgs (r + l)) (ihk (by omega)) (hstep ⟨k, by omega⟩)
    have hEq_p : ZFSet.sep (fun t ↦ ∀ i : Fin p,
          concatTuple m l (reindexTuple r m (π i) (zfFinSeq r fun j ↦ apply t (zfNat j.val)))
            (zfFinSeq l fun q ↦ apply t (zfNat (r + q.val))) ∈ R)
          (tuples V X (zfNat (r + l))) =
        ZFSet.sep (fun t ↦ ∀ (i : Fin p), i.val < p →
          concatTuple m l (reindexTuple r m (π i) (zfFinSeq r fun j ↦ apply t (zfNat j.val)))
            (zfFinSeq l fun q ↦ apply t (zfNat (r + q.val))) ∈ R)
          (tuples V X (zfNat (r + l))) := by
      ext t; simp only [ZFSet.mem_sep]
      exact and_congr_right fun _ ↦ ⟨fun ha i _ ↦ ha i, fun ha i ↦ ha i i.isLt⟩
    rw [hEq_p]; exact hfin p le_rfl
  obtain ⟨sel, hsel_m, hsel_f, hsel_spec⟩ :=
    exists_selector_of_definable hPm (powersetIn_mem hx) hGood_def fun w hw ↦ by
      obtain ⟨-, pω, hpω, rω, hrω, f, hfm, rfl, hff⟩ := ZFSet.mem_sep.mp hw
      obtain ⟨p, rfl⟩ := mem_omega_iff.mp hpω
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp hrω
      have hπ_ex : ∀ (i : Fin p) (j : Fin m), ∃ k : Fin r,
          apply f (ZFSet.pair (zfNat i.val) (zfNat j.val)) = zfNat k.val := fun i j ↦
        index_cases (apply_mem_codomain hff (ZFSet.pair_mem_prod.mpr ⟨index_mem i, index_mem j⟩))
      let π : Fin p → Fin m → Fin r := fun i j ↦ (hπ_ex i j).choose
      have hπ_app : ∀ (i : Fin p) (j : Fin m),
          apply f (ZFSet.pair (zfNat i.val) (zfNat j.val)) = zfNat (π i j).val :=
        fun i j ↦ (hπ_ex i j).choose_spec
      have hS_eq := hRpat_eq r p π hff hπ_app
      have hS_bor : Rpat (ZFSet.pair (ZFSet.pair (zfNat p) (zfNat r)) f) ∈
          borel V X (zfNat (r + l)) := by
        rw [hS_eq]; exact hRpat_borel r p π
      have hS_m := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_Vbgs (r + l))) hS_bor
      obtain ⟨D₀, hD₀m, hD₀X, hD₀c, hext⟩ := hpos_ext r _ hS_bor
      refine ⟨D₀, (mem_powersetIn hx).mpr ⟨hD₀m, hD₀X⟩, hw, (mem_powersetIn hx).mpr ⟨hD₀m, hD₀X⟩,
        hD₀c, zfNat r, zfNat_mem_omega r, ⟨zfNat p, zfNat_mem_omega p, f, hfm, rfl⟩,
        ordAdd (zfNat r) (zfNat l), ordAdd_mem (zfNat_mem_Vbgs r) (zfNat_mem_Vbgs l), rfl,
        tuples V X (ordAdd (zfNat r) (zfNat l)),
        tuples_mem _ hx _ (ordAdd_mem (zfNat_mem_Vbgs r) (zfNat_mem_Vbgs l)), rfl,
        Rpat (ZFSet.pair (ZFSet.pair (zfNat p) (zfNat r)) f), hS_m, ⟨hw, rfl⟩, fun x hxt ↦ ?_⟩
      have hiff_pos : (∀ D' ∈ powersetIn V X, IsCountableIn V D' →
          ∃ z ∈ B, Distinct (zfNat l) z ∧ CaptureVertices.Avoids (zfNat l) z D' ∧
            ∃ xz ∈ tuples V X (ordAdd (zfNat r) (zfNat l)),
              (∀ i ∈ zfNat r, apply xz i = apply x i) ∧
              (∀ q ∈ zfNat l, ∃ rq ∈ V, rq = ordAdd (zfNat r) q ∧ apply xz rq = apply z q) ∧
              xz ∈ Rpat (ZFSet.pair (ZFSet.pair (zfNat p) (zfNat r)) f)) ↔
          Positive V X (zfNat l) (ZFSet.sep (fun z ↦
            concatTuple r l x z ∈ Rpat (ZFSet.pair (ZFSet.pair (zfNat p) (zfNat r)) f)) B) :=
        ⟨fun hall D' hD'm hD'X hD'c ↦ by
            obtain ⟨z, hzB, hzd, hza, xz, hxz, h1, h2, hxzS⟩ :=
              hall D' ((mem_powersetIn hx).mpr ⟨hD'm, hD'X⟩) hD'c
            have he := (hct_iff r hxt (hBsub hzB) xz hxz).mp ⟨h1, h2⟩
            exact ⟨z, hBsub hzB, hzd, hza, ZFSet.mem_sep.mpr ⟨hzB, he ▸ hxzS⟩⟩,
         fun hp D' hD'P hD'c ↦ by
            obtain ⟨hD'm, hD'X⟩ := (mem_powersetIn hx).mp hD'P
            obtain ⟨z, _, hzd, hza, hzS⟩ := hp D' hD'm hD'X hD'c
            obtain ⟨hzB, hctS⟩ := ZFSet.mem_sep.mp hzS
            have hct := concatTuple_mem_tuples hx hxt (hBsub hzB)
            have h12 := (hct_iff r hxt (hBsub hzB) _ (by rw [ordAdd_zfNat]; exact hct)).mpr rfl
            exact ⟨z, hzB, hzd, hza, concatTuple r l x z,
              by rw [ordAdd_zfNat]; exact hct, h12.1, h12.2, hctS⟩⟩
      rw [hiff_pos, hext x hxt]
      exact exists_congr fun y ↦ and_congr_right fun hyt ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦
        ⟨fun h ↦
            ⟨concatTuple r l x y, by rw [ordAdd_zfNat]; exact concatTuple_mem_tuples hx hxt hyt,
            ((hct_iff r hxt hyt _
              (by rw [ordAdd_zfNat]; exact concatTuple_mem_tuples hx hxt hyt)).mpr rfl).1,
            ((hct_iff r hxt hyt _
              (by rw [ordAdd_zfNat]; exact concatTuple_mem_tuples hx hxt hyt)).mpr rfl).2, h⟩,
         fun ⟨xy, hxy, h1, h2, hxyS⟩ ↦
            ((hct_iff r hxt hyt xy hxy).mp ⟨h1, h2⟩) ▸ hxyS⟩
  let D_all := ZFSet.sUnion (ran sel)
  have hDm : D_all ∈ V := sUnion_mem (ran_mem hsel_m)
  have hDX : D_all ⊆ X := fun d hd ↦ by
    obtain ⟨D, hD, hdD⟩ := ZFSet.mem_sUnion.mp hd
    obtain ⟨w, hw⟩ := mem_ran.mp hD
    have hwP := (ZFSet.pair_mem_prod.mp (hsel_f.1 hw)).1
    have hDP := (hsel_spec w hwP).2.1
    rw [apply_eq_of_mem (isFunction_of_isFunc hsel_f) hw] at hDP
    exact ((mem_powersetIn hx).mp hDP).2 hdD
  have hDc : IsCountableIn V D_all := by
    have hrc : IsCountableIn V (ran sel) := countable_range hPm hPc hsel_m hsel_f
    by_cases hne : ∃ a, a ∈ ran sel
    · obtain ⟨a₀, ha₀⟩ := hne
      obtain ⟨g, hgm, hgr⟩ :=
        exists_funsIn_ran_eq_of_isCountableIn (ran_mem hsel_m) (ran_mem hsel_m) (fun _ h ↦ h)
          hrc ha₀
      obtain ⟨hgV, hgf⟩ := (mem_funsIn omega_mem (ran_mem hsel_m)).mp hgm
      change IsCountableIn V (ZFSet.sUnion (ran sel))
      rw [← hgr]
      exact hasInjectionIn_sUnion_of_indexed_countable omega_mem hasInjectionIn_omega_prod_omega
        hgV (isFunction_of_isFunc hgf) (dom_eq_of_isFunc hgf) fun k hk ↦ by
          have hm : apply g k ∈ ran sel := hgr ▸ mem_ran.mpr ⟨k, CaptureVertices.graph hgf hk⟩
          obtain ⟨w, hw⟩ := mem_ran.mp hm
          have hwP := (ZFSet.pair_mem_prod.mp (hsel_f.1 hw)).1
          rw [← apply_eq_of_mem (isFunction_of_isFunc hsel_f) hw]
          exact (hsel_spec w hwP).2.2.1
    · push Not at hne
      have : D_all = ∅ := ZFSet.ext fun z ↦
        ⟨fun h ↦ by obtain ⟨D, hD, _⟩ := ZFSet.mem_sUnion.mp h; exact (hne D hD).elim,
         fun h ↦ (ZFSet.notMem_empty z h).elim⟩
      rw [this]; exact isCountableIn_empty
  refine ⟨D_all, hDm, hDX, hDc, fun r p π x hxt z₀ hzt hzd hza hdisj hall ↦ ?_⟩
  obtain ⟨f, hfm, hff, hfapp⟩ := hencode r p π
  let w := ZFSet.pair (ZFSet.pair (zfNat p) (zfNat r)) f
  have hwP : w ∈ P := ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega p, zfNat_mem_omega r⟩,
       (mem_powersetIn (prod_mem (prod_mem omega_mem (zfNat_mem_Vbgs m)) omega_mem)).mpr
        ⟨hfm, fun z hz ↦ by
          obtain ⟨a, ha, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
          obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp ha
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega p) hi, hj⟩,
            isOrdinal_omega.isTransitive _ (zfNat_mem_omega r) hc⟩⟩⟩,
     zfNat p, zfNat_mem_omega p, zfNat r, zfNat_mem_omega r, f, hfm, rfl, hff⟩
  have hS_eq := hRpat_eq r p π hff hfapp
  obtain ⟨_, _, _, r', hr'ω, ⟨p', _, f', _, hwe'⟩, rl', _, rfl, Trl', _, rfl, S, _,
      ⟨_, hSeq⟩, hiff_x⟩ := hsel_spec w hwP
  have hr' : r' = zfNat r := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hwe').1).2.symm
  subst hr' hSeq
  have hDw_sub : apply sel w ⊆ D_all := fun d hd ↦
    ZFSet.mem_sUnion.mpr ⟨apply sel w, mem_ran.mpr ⟨w, CaptureVertices.graph hsel_f hwP⟩, hd⟩
  have hza_w : CaptureVertices.Avoids (zfNat l) z₀ (apply sel w) := fun q hq hd ↦
    hza q hq (hDw_sub hd)
  have hct_mem : concatTuple r l x z₀ ∈ Rpat w := by
    rw [hS_eq, ZFSet.mem_sep]
    have hct := concatTuple_mem_tuples hx hxt hzt
    refine ⟨hct, fun i ↦ ?_⟩
    have hx_eq : (zfFinSeq r fun j : Fin r ↦ apply (concatTuple r l x z₀) (zfNat j.val)) = x :=
      func_ext (tuple_func fun j ↦
          apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega (r + l))).mp hct)
            (index_mem ⟨j.val, by omega⟩))
        ((mem_tuples hx (zfNat_mem_omega r)).mp hxt) fun idx hidx ↦ by
          obtain ⟨j, rfl⟩ := index_cases hidx
          rw [tuple_apply _ j]
          exact ((hct_iff r hxt hzt _ (by rw [ordAdd_zfNat]; exact hct)).mpr rfl).1
            (zfNat j.val) (index_mem j)
    have hz_eq :
        (zfFinSeq l fun q : Fin l ↦ apply (concatTuple r l x z₀) (zfNat (r + q.val))) = z₀ :=
      func_ext (tuple_func fun q ↦
          apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega (r + l))).mp hct)
            (index_mem ⟨r + q.val, by omega⟩))
        ((mem_tuples hx (zfNat_mem_omega l)).mp hzt) fun idx hidx ↦ by
          obtain ⟨q, rfl⟩ := index_cases hidx
          rw [tuple_apply _ q]
          obtain ⟨rq, -, rfl, hq⟩ :=
            ((hct_iff r hxt hzt _ (by rw [ordAdd_zfNat]; exact hct)).mpr rfl).2
              (zfNat q.val) (index_mem q)
          rwa [ordAdd_zfNat] at hq
    rw [hx_eq, hz_eq]; exact hall i
  have hpos_raw := (hiff_x x hxt).mpr ⟨z₀, hzt, hzd, hza_w, hdisj,
    concatTuple r l x z₀, by rw [ordAdd_zfNat]; exact concatTuple_mem_tuples hx hxt hzt,
    ((hct_iff r hxt hzt _
      (by rw [ordAdd_zfNat]; exact concatTuple_mem_tuples hx hxt hzt)).mpr rfl).1,
    ((hct_iff r hxt hzt _
      (by rw [ordAdd_zfNat]; exact concatTuple_mem_tuples hx hxt hzt)).mpr rfl).2,
    hct_mem⟩
  intro D' hD'm hD'X hD'c
  obtain ⟨z, hzB, hzd', hza', xz, hxz, h1, h2, hxzS⟩ :=
    hpos_raw D' ((mem_powersetIn hx).mpr ⟨hD'm, hD'X⟩) hD'c
  have hxz_eq := (hct_iff r hxt (hBsub hzB) xz hxz).mp ⟨h1, h2⟩
  rw [hxz_eq, hS_eq, ZFSet.mem_sep] at hxzS
  have hct := hxzS.1
  have hx_eq : (zfFinSeq r fun j : Fin r ↦ apply (concatTuple r l x z) (zfNat j.val)) = x :=
    func_ext (tuple_func fun j ↦
        apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega (r + l))).mp hct)
          (index_mem ⟨j.val, by omega⟩))
      ((mem_tuples hx (zfNat_mem_omega r)).mp hxt) fun idx hidx ↦ by
        obtain ⟨j, rfl⟩ := index_cases hidx
        rw [tuple_apply _ j]
        exact ((hct_iff r hxt (hBsub hzB) _ (by rw [ordAdd_zfNat]; exact hct)).mpr rfl).1
          (zfNat j.val) (index_mem j)
  have hz_eq : (zfFinSeq l fun q : Fin l ↦ apply (concatTuple r l x z) (zfNat (r + q.val))) = z :=
    func_ext (tuple_func fun q ↦
        apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega (r + l))).mp hct)
          (index_mem ⟨r + q.val, by omega⟩))
      ((mem_tuples hx (zfNat_mem_omega l)).mp (hBsub hzB)) fun idx hidx ↦ by
        obtain ⟨q, rfl⟩ := index_cases hidx
        rw [tuple_apply _ q]
        obtain ⟨rq, -, rfl, hq⟩ :=
          ((hct_iff r hxt (hBsub hzB) _ (by rw [ordAdd_zfNat]; exact hct)).mpr rfl).2
            (zfNat q.val) (index_mem q)
        rwa [ordAdd_zfNat] at hq
  refine ⟨z, hBsub hzB, hzd', hza', ZFSet.mem_sep.mpr ⟨hzB, fun i ↦ ?_⟩⟩
  have hi := hxzS.2 i
  rwa [hx_eq, hz_eq] at hi

set_option linter.longDeclaration false in
/-- **Lift-request seeding theorem** (`extensions.md` lines 273–285):
for any positive joint Borel test `R ∈ borel V X (zfNat (m + l))` with
`R ∩ (U^m × B)` positive in `U^{m+l}`, there exists a singleton request
family `𝒞₀ = { (zfNat m, R') } ⊆ reqFamilyPool V X l` satisfying
`BorelReqFIP` on `borelConeAlg` at `r = 0` and a positive Borel set
`S₀ ∈ positives V X (zfNat m)` such that for every
`op : BorelChoiceOp V X l B 𝒞₀`, `S₀ ∩ { u | u ∉ apply (op.Φ m) R }` is
NOT positive in `U^m`. -/
theorem exists_liftRequest_seed (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    (hsec : Sections V X) {m l : ℕ} {B R : ZFSet.{u}}
    (hB : B ∈ positives V X (zfNat l))
    (hR : R ∈ borel V X (zfNat (m + l)))
    (hRpos : Positive V X (zfNat (m + l))
      (ZFSet.sep (fun t ↦ zfFinSeq l (fun q ↦ apply t (zfNat (m + q.val))) ∈ B) R))
    (hpos_ext_B : ∀ (r : ℕ) (S : ZFSet.{u}), S ∈ borel V X (zfNat (r + l)) →
      ∃ D₀ ∈ V, D₀ ⊆ X ∧ IsCountableIn V D₀ ∧
        ∀ x ∈ tuples V X (zfNat r),
          Positive V X (zfNat l) (ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S) B) ↔
            ∃ y ∈ tuples V X (zfNat l), Distinct (zfNat l) y ∧
              CaptureVertices.Avoids (zfNat l) y D₀ ∧
              (∀ i ∈ zfNat r, ∀ j ∈ zfNat l, apply x i ≠ apply y j) ∧
              concatTuple r l x y ∈ S)
    (hpos_ext_swap : ∃ D₁ ∈ V, D₁ ⊆ X ∧ IsCountableIn V D₁ ∧
      ∀ z ∈ tuples V X (zfNat l),
        Positive V X (zfNat m)
          (ZFSet.sep (fun u ↦ concatTuple m l u z ∈ R) (tuples V X (zfNat m))) ↔
          ∃ u ∈ tuples V X (zfNat m), Distinct (zfNat m) u ∧
            CaptureVertices.Avoids (zfNat m) u D₁ ∧
            (∀ q ∈ zfNat l, ∀ i ∈ zfNat m, apply z q ≠ apply u i) ∧
            concatTuple m l u z ∈ R) :
    ∃ 𝒞₀ ∈ V, IsCountableIn V 𝒞₀ ∧ 𝒞₀ ⊆ reqFamilyPool V X l ∧
      ∃ S₀ ∈ positives V X (zfNat m),
        BorelReqFIP (borelConeAlg hx hreals hsec
          (TransitiveModel.trans
            (positives_mem hx (TransitiveModel.trans omega_mem (zfNat_mem_omega l))) hB)
          (borel_sub hx (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
            (mem_positives.mp hB).1)
          hpos_ext_B) 0 𝒞₀ ∧
        ∀ op : BorelChoiceOp V X l B 𝒞₀,
          ¬ Positive V X (zfNat m) (ZFSet.sep (fun u ↦ u ∉ apply (op.Φ m) R) S₀) := by
  have hBm : B ∈ V := TransitiveModel.trans (positives_mem hx (zfNat_mem_Vbgs l)) hB
  have hBsub : B ⊆ tuples V X (zfNat l) :=
    borel_sub hx (zfNat_mem_Vbgs l) (mem_positives.mp hB).1
  have hRm : R ∈ V := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_Vbgs (m + l))) hR
  have hRsub : R ⊆ tuples V X (zfNat (m + l)) := borel_sub hx (zfNat_mem_Vbgs (m + l)) hR
  -- Step 1: obtain the countable exclusion set `D_all` covering all finite patterns of `R`.
  obtain ⟨D_all, hDall_m, hDall_X, hDall_c, hDall_pos⟩ :=
    exists_pattern_exclusion hx hBm hBsub hR hpos_ext_B
  -- Step 2: obtain `D₁` for the reversed fiber test on `R`.
  obtain ⟨D₁, hD₁m, hD₁X, hD₁c, hext_swap⟩ := hpos_ext_swap
  -- Step 3: pick a distinct joint tuple `t₀ ∈ R ∩ (U^m × B)` avoiding `D_all ∪ D₁`.
  obtain ⟨t₀, ht₀, ht₀d, ht₀a, ht₀S⟩ :=
    hRpos (D_all ∪ D₁) (union_mem hDall_m hD₁m)
      (fun w hw ↦ (ZFSet.mem_union.mp hw).elim (hDall_X ·) (hD₁X ·))
      (isCountableIn_union hDall_m hD₁m hDall_c hD₁c)
  obtain ⟨ht₀R, hz₀B⟩ := ZFSet.mem_sep.mp ht₀S
  let u₀ := zfFinSeq m fun i : Fin m ↦ apply t₀ (zfNat i.val)
  let z₀ := zfFinSeq l fun q : Fin l ↦ apply t₀ (zfNat (m + q.val))
  have hft₀ := (mem_tuples hx (zfNat_mem_omega (m + l))).mp ht₀
  have hu₀t : u₀ ∈ tuples V X (zfNat m) :=
    (mem_tuples hx (zfNat_mem_omega m)).mpr (tuple_func fun i ↦
      apply_mem_codomain hft₀ (index_mem ⟨i.val, by omega⟩))
  have hz₀t : z₀ ∈ tuples V X (zfNat l) := hBsub hz₀B
  have hct₀ : concatTuple m l u₀ z₀ = t₀ :=
    func_ext ((mem_tuples hx (zfNat_mem_omega (m + l))).mp (concatTuple_mem_tuples hx hu₀t hz₀t))
      hft₀ fun idx hidx ↦ by
        obtain ⟨s, rfl⟩ := index_cases hidx
        change apply (zfFinSeq (m + l) fun w : Fin (m + l) ↦
          if w.val < m then apply u₀ (zfNat w.val) else apply z₀ (zfNat (w.val - m)))
          (zfNat s.val) = _
        rw [tuple_apply _ s]
        by_cases hlt : s.val < m
        · rw [ite_eq_left hlt]
          exact tuple_apply (fun i : Fin m ↦ apply t₀ (zfNat i.val)) ⟨s.val, hlt⟩
        · rw [ite_eq_right hlt]
          rw [tuple_apply (fun q : Fin l ↦ apply t₀ (zfNat (m + q.val))) ⟨s.val - m, by omega⟩]
          dsimp only; congr 2; omega
  have hu₀d : Distinct (zfNat m) u₀ := fun i hi j hj heq ↦ by
    obtain ⟨si, rfl⟩ := index_cases hi
    obtain ⟨sj, rfl⟩ := index_cases hj
    rw [tuple_apply (fun k : Fin m ↦ apply t₀ (zfNat k.val)) si,
      tuple_apply (fun k : Fin m ↦ apply t₀ (zfNat k.val)) sj] at heq
    exact congrArg zfNat (zfNat_injective (ht₀d _ (index_mem ⟨si.val, by have := si.isLt; omega⟩)
      _ (index_mem ⟨sj.val, by have := sj.isLt; omega⟩) heq))
  have hz₀d : Distinct (zfNat l) z₀ := fun i hi j hj heq ↦ by
    obtain ⟨si, rfl⟩ := index_cases hi
    obtain ⟨sj, rfl⟩ := index_cases hj
    rw [tuple_apply (fun k : Fin l ↦ apply t₀ (zfNat (m + k.val))) si,
      tuple_apply (fun k : Fin l ↦ apply t₀ (zfNat (m + k.val))) sj] at heq
    have hnat : m + si.val = m + sj.val := zfNat_injective
      (ht₀d _ (index_mem ⟨m + si.val, by have := si.isLt; omega⟩)
        _ (index_mem ⟨m + sj.val, by have := sj.isLt; omega⟩) heq)
    exact congrArg zfNat (by omega)
  have hu₀a : CaptureVertices.Avoids (zfNat m) u₀ D₁ := fun i hi hd ↦ by
    obtain ⟨si, rfl⟩ := index_cases hi
    rw [tuple_apply (fun k : Fin m ↦ apply t₀ (zfNat k.val)) si] at hd
    exact ht₀a _ (index_mem ⟨si.val, by have := si.isLt; omega⟩) (ZFSet.mem_union.mpr (.inr hd))
  have hz₀a : CaptureVertices.Avoids (zfNat l) z₀ D_all := fun q hq hd ↦ by
    obtain ⟨sq, rfl⟩ := index_cases hq
    rw [tuple_apply (fun k : Fin l ↦ apply t₀ (zfNat (m + k.val))) sq] at hd
    exact ht₀a _ (index_mem ⟨m + sq.val, by have := sq.isLt; omega⟩) (ZFSet.mem_union.mpr (.inl hd))
  have hdisj₀ : ∀ q ∈ zfNat l, ∀ i ∈ zfNat m, apply z₀ q ≠ apply u₀ i := fun q hq i hi heq ↦ by
    obtain ⟨sq, rfl⟩ := index_cases hq
    obtain ⟨si, rfl⟩ := index_cases hi
    rw [tuple_apply (fun k : Fin l ↦ apply t₀ (zfNat (m + k.val))) sq,
      tuple_apply (fun k : Fin m ↦ apply t₀ (zfNat k.val)) si] at heq
    have hnat : m + sq.val = si.val := zfNat_injective
      (ht₀d _ (index_mem ⟨m + sq.val, by have := sq.isLt; omega⟩)
        _ (index_mem ⟨si.val, by have := si.isLt; omega⟩) heq)
    have := si.isLt
    omega
  have hfib_pos : Positive V X (zfNat m)
      (ZFSet.sep (fun u ↦ concatTuple m l u z₀ ∈ R) (tuples V X (zfNat m))) :=
    (hext_swap z₀ hz₀t).mpr ⟨u₀, hu₀t, hu₀d, hu₀a, hdisj₀, hct₀ ▸ ht₀R⟩
  -- Step 4: define `D_excl = D_all ∪ ran z₀` and `S₀` (distinct, avoiding `D_excl`, `R(u, z₀)`).
  have hz₀m : z₀ ∈ V := TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_Vbgs l)) hz₀t
  let D_excl := D_all ∪ ran z₀
  have hDexcl_m : D_excl ∈ V := union_mem hDall_m (ran_mem hz₀m)
  have hDexcl_X : D_excl ⊆ X := fun w hw ↦ by
    rcases ZFSet.mem_union.mp hw with h1 | h2
    · exact hDall_X h1
    · obtain ⟨q, hq⟩ := mem_ran.mp h2
      exact (ZFSet.pair_mem_prod.mp (((mem_tuples hx (zfNat_mem_omega l)).mp hz₀t).1 hq)).2
  have hDexcl_c : IsCountableIn V D_excl :=
    isCountableIn_union hDall_m (ran_mem hz₀m) hDall_c
      (countable_range (zfNat_mem_Vbgs l)
        (isCountableIn_of_subset (zfNat_mem_Vbgs l) omega_mem
          (fun _ h ↦ isOrdinal_omega.isTransitive _ (zfNat_mem_omega l) h) isCountableIn_omega)
        hz₀m ((mem_tuples hx (zfNat_mem_omega l)).mp hz₀t))
  let S₀ := ZFSet.sep (fun u ↦ Distinct (zfNat m) u ∧
      CaptureVertices.Avoids (zfNat m) u D_excl ∧ concatTuple m l u z₀ ∈ R)
    (tuples V X (zfNat m))
  have hS₀_borel : S₀ ∈ borel V X (zfNat m) := by
    have h1 := borel_distinct hx hreals m
    have h2 := borel_avoids hx hreals m hDexcl_m hDexcl_X hDexcl_c
    have h3 := borel_fix_right hx hR hz₀t
    have hEq : S₀ = (ZFSet.sep (Distinct (zfNat m)) (tuples V X (zfNat m)) ∩
        ZFSet.sep (fun u ↦ CaptureVertices.Avoids (zfNat m) u D_excl) (tuples V X (zfNat m))) ∩
        ZFSet.sep (fun u ↦ concatTuple m l u z₀ ∈ R) (tuples V X (zfNat m)) := by
      ext u; simp only [S₀, ZFSet.mem_sep, ZFSet.mem_inter]; tauto
    rw [hEq]
    exact borel_inter hx (zfNat_mem_Vbgs m) (borel_inter hx (zfNat_mem_Vbgs m) h1 h2) h3
  have hS₀_pos : Positive V X (zfNat m) S₀ := fun D' hD'm hD'X hD'c ↦ by
    obtain ⟨u, hu, hud, hua, huf⟩ :=
      hfib_pos (D' ∪ D_excl) (union_mem hD'm hDexcl_m)
        (fun w hw ↦ (ZFSet.mem_union.mp hw).elim (hD'X ·) (hDexcl_X ·))
        (isCountableIn_union hD'm hDexcl_m hD'c hDexcl_c)
    exact ⟨u, hu, hud, fun i hi hd ↦ hua i hi (ZFSet.mem_union.mpr (.inl hd)),
      ZFSet.mem_sep.mpr ⟨hu, hud, fun i hi hd ↦ hua i hi (ZFSet.mem_union.mpr (.inr hd)),
        (ZFSet.mem_sep.mp huf).2⟩⟩
  have hS₀_m : S₀ ∈ V := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_Vbgs m)) hS₀_borel
  -- Step 5: define `R' = R ∪ ((U^m \ S₀) × U^l)` and singleton `𝒞₀ = {(zfNat m, R')}`.
  let S₀_lift := ZFSet.sep (fun t ↦
      reindexTuple (m + l) m (fun i ↦ ⟨i.val, by omega⟩) t ∈ tuples V X (zfNat m) \ S₀)
    (tuples V X (zfNat (m + l)))
  have hS₀_compl : tuples V X (zfNat m) \ S₀ ∈ borel V X (zfNat m) :=
    (borel_closed hx (zfNat_mem_Vbgs m)).compl S₀ hS₀_borel
  have hS₀_lift_b : S₀_lift ∈ borel V X (zfNat (m + l)) :=
    borel_reindex hx (fun i ↦ ⟨i.val, by omega⟩) hS₀_compl
  let R' := R ∪ S₀_lift
  have hR'_b : R' ∈ borel V X (zfNat (m + l)) :=
    borel_union' hx (zfNat_mem_Vbgs (m + l)) hR hS₀_lift_b
  have hR'_m : R' ∈ V := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_Vbgs (m + l))) hR'_b
  have hhead_ct : ∀ {u z : ZFSet.{u}}, u ∈ tuples V X (zfNat m) → z ∈ tuples V X (zfNat l) →
      reindexTuple (m + l) m (fun i ↦ ⟨i.val, by omega⟩) (concatTuple m l u z) = u :=
    fun {u z} hu hz ↦ func_ext
      ((mem_tuples hx (zfNat_mem_omega m)).mp
        (reindexTuple_mem_tuples hx _ (concatTuple_mem_tuples hx hu hz)))
      ((mem_tuples hx (zfNat_mem_omega m)).mp hu) fun idx hidx ↦ by
        obtain ⟨i, rfl⟩ := index_cases hidx
        rw [apply_reindexTuple _ _ i]
        change apply (zfFinSeq (m + l) fun w : Fin (m + l) ↦
          if w.val < m then apply u (zfNat w.val) else apply z (zfNat (w.val - m)))
          (zfNat i.val) = _
        have hi' : (⟨i.val, by omega⟩ : Fin (m + l)).val = i.val := rfl
        rw [← hi', tuple_apply _ ⟨i.val, by omega⟩, ite_eq_left i.isLt]
  have hR'_iff : ∀ {u z : ZFSet.{u}}, u ∈ tuples V X (zfNat m) → z ∈ tuples V X (zfNat l) →
      (concatTuple m l u z ∈ R' ↔ u ∈ S₀ → concatTuple m l u z ∈ R) := fun {u z} hu hz ↦ by
    simp only [R', ZFSet.mem_union, S₀_lift, ZFSet.mem_sep, ZFSet.mem_sdiff]
    rw [hhead_ct hu hz]
    constructor
    · rintro (h1 | ⟨_, _, hns⟩) hs
      · exact h1
      · exact (hns hs).elim
    · intro h
      by_cases hs : u ∈ S₀
      · exact .inl (h hs)
      · exact .inr ⟨concatTuple_mem_tuples hx hu hz, hu, hs⟩
  let 𝒞₀ : ZFSet.{u} := {ZFSet.pair (zfNat m) R'}
  have h𝒞₀m : 𝒞₀ ∈ V := singleton_mem (pair_mem (zfNat_mem_Vbgs m) hR'_m)
  have h𝒞₀c : IsCountableIn V 𝒞₀ :=
    isCountableIn_insert (pair_mem (zfNat_mem_Vbgs m) hR'_m) (empty_mem V) isCountableIn_empty
  have h𝒞₀sub : 𝒞₀ ⊆ reqFamilyPool V X l := fun p hp ↦ by
    rw [ZFSet.mem_singleton.mp hp]
    exact (mem_reqFamilyPool hx l).mpr ⟨m, R', hR'_b, rfl⟩
  have h0t : (∅ : ZFSet.{u}) ∈ tuples V X (zfNat 0) :=
    (mem_tuples hx (zfNat_mem_omega 0)).mpr
      ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
       fun i hi ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim⟩
  have h𝒞₀fip : BorelReqFIP (borelConeAlg hx hreals hsec hBm hBsub hpos_ext_B) 0 𝒞₀ := by
    refine ⟨fun p hp ↦ by
        rw [ZFSet.mem_singleton.mp hp]
        exact ⟨m, R', by simpa [Nat.zero_add] using hR'_b, rfl⟩,
      fun s hs a ha ↦ ?_⟩
    have ha0 : a = ∅ := ZFSet.ext fun w ↦ ⟨fun hw ↦ by
        obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp
          (((mem_tuples hx (zfNat_mem_omega 0)).mp ha).1 hw)
        exact (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim,
      fun hw ↦ (ZFSet.notMem_empty w hw).elim⟩
    subst ha0
    classical
    let active : List ZFSet.{u} :=
      (s.filter (fun e ↦ decide (e.2.2 ∈ S₀))).map (fun e ↦ e.2.2)
    have hact_ok : ∀ u ∈ active, u ∈ tuples V X (zfNat m) ∧
        CaptureVertices.Avoids (zfNat m) u D_excl := by
      intro u hu
      obtain ⟨e, he, rfl⟩ := List.mem_map.mp hu
      have heS : e.2.2 ∈ S₀ := of_decide_eq_true (List.mem_filter.mp he).2
      have hes : e ∈ s := (List.mem_filter.mp he).1
      obtain ⟨h1, _⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp (hs e hes).1)
      have he1 : e.1 = m := zfNat_injective h1
      subst he1
      exact ⟨(ZFSet.mem_sep.mp heS).1, (ZFSet.mem_sep.mp heS).2.2.1⟩
    obtain ⟨r, x, π, hxt, _, hxa, hrec⟩ := compress_tuples hx m active hact_ok
    have hdisj_x : ∀ i ∈ zfNat r, ∀ j ∈ zfNat l, apply x i ≠ apply z₀ j :=
      fun i hi j hj heq ↦ hxa i hi (ZFSet.mem_union.mpr (.inr
        (mem_ran.mpr ⟨j, heq ▸ pair_apply_mem
          (isFunction_of_isFunc ((mem_tuples hx (zfNat_mem_omega l)).mp hz₀t))
          ((dom_eq_of_isFunc ((mem_tuples hx (zfNat_mem_omega l)).mp hz₀t)).symm ▸ hj)⟩)))
    have hall_z₀ : ∀ i : Fin active.length,
        concatTuple m l (reindexTuple r m (π i) x) z₀ ∈ R := fun i ↦ by
      rw [hrec i]
      have hmem : active[i.val] ∈ active := List.getElem_mem i.isLt
      obtain ⟨e, he, heq⟩ := List.mem_map.mp hmem
      have heS : e.2.2 ∈ S₀ := by simpa using (List.mem_filter.mp he).2
      have hes : e ∈ s := (List.mem_filter.mp he).1
      obtain ⟨h1, _⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp (hs e hes).1)
      have he1 : e.1 = m := zfNat_injective h1
      subst he1
      rw [← heq]; exact (ZFSet.mem_sep.mp heS).2.2.2
    have hpos_r := hDall_pos r active.length π x hxt z₀ hz₀t hz₀d hz₀a hdisj_x hall_z₀
    refine positive_mono hpos_r fun z hz ↦ ?_
    obtain ⟨hzB, hall_i⟩ := ZFSet.mem_sep.mp hz
    have hzt := hBsub hzB
    have hcz : concatTuple 0 l ∅ z = z :=
      func_ext (by simpa [Nat.zero_add] using
          (mem_tuples hx (zfNat_mem_omega (0 + l))).mp (concatTuple_mem_tuples hx h0t hzt))
        ((mem_tuples hx (zfNat_mem_omega l)).mp hzt) fun idx hidx ↦ by
          obtain ⟨q, rfl⟩ := index_cases hidx
          change apply (zfFinSeq (0 + l) fun w : Fin (0 + l) ↦
            if w.val < 0 then apply ∅ (zfNat w.val) else apply z (zfNat (w.val - 0)))
            (zfNat q.val) = _
          have hq' : (⟨q.val, by omega⟩ : Fin (0 + l)).val = q.val := rfl
          rw [← hq', tuple_apply _ ⟨q.val, by omega⟩]; simp
    refine ZFSet.mem_sep.mpr ⟨hzB, ZFSet.mem_sep.mpr
      ⟨by simpa [Nat.zero_add, hcz] using hzt, fun e he ↦ ?_⟩⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp (hs e he).1)
    have he1 : e.1 = m := zfNat_injective h1
    have he2 : e.2.1 = R' := h2
    have heu : e.2.2 ∈ tuples V X (zfNat m) := he1 ▸ (hs e he).2
    have hce_u : concatTuple 0 e.1 ∅ e.2.2 = e.2.2 := by
      have hcf : ZFSet.IsFunc (zfNat e.1) X (concatTuple 0 e.1 ∅ e.2.2) := by
        simpa [Nat.zero_add] using
          (mem_tuples hx (zfNat_mem_omega (0 + e.1))).mp
            (concatTuple_mem_tuples hx h0t (hs e he).2)
      refine func_ext hcf ((mem_tuples hx (zfNat_mem_omega e.1)).mp (hs e he).2) fun idx hidx ↦ ?_
      obtain ⟨q, rfl⟩ := index_cases hidx
      change apply (zfFinSeq (0 + e.1) fun w : Fin (0 + e.1) ↦
        if w.val < 0 then apply ∅ (zfNat w.val) else apply e.2.2 (zfNat (w.val - 0)))
        (zfNat q.val) = _
      have hq' : (⟨q.val, by omega⟩ : Fin (0 + e.1)).val = q.val := rfl
      rw [← hq', tuple_apply _ ⟨q.val, by omega⟩]; simp
    have htail : (zfFinSeq l fun i ↦ apply (concatTuple 0 l ∅ z) (zfNat (0 + i.val))) = z := by
      rw [hcz]
      exact func_ext (tuple_func fun i ↦
          apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega l)).mp hzt)
            (by simp only [zero_add]; exact index_mem i))
        ((mem_tuples hx (zfNat_mem_omega l)).mp hzt) fun idx hidx ↦ by
          obtain ⟨q, rfl⟩ := index_cases hidx; rw [tuple_apply _ q]; simp
    rw [he2, hce_u, htail]
    have hgoal_m : concatTuple m l e.2.2 z ∈ R' := by
      rw [hR'_iff heu hzt]
      intro hS₀
      have hmem_act : e.2.2 ∈ active :=
        List.mem_map.mpr ⟨e, List.mem_filter.mpr ⟨he, by simpa using hS₀⟩, rfl⟩
      obtain ⟨j, hj, hje⟩ := List.getElem_of_mem hmem_act
      have hres := hall_i ⟨j, hj⟩
      rwa [hrec ⟨j, hj⟩, hje] at hres
    simpa [Nat.zero_add, he1] using hgoal_m
  refine ⟨𝒞₀, h𝒞₀m, h𝒞₀c, h𝒞₀sub, S₀, mem_positives.mpr ⟨hS₀_borel, hS₀_pos⟩, h𝒞₀fip,
    fun op hbad ↦ ?_⟩
  have hdis_nonpos := op.disagree_nonpos (hx := hx) (N := m) (m₁ := m) (m₂ := m)
    id id (U := S₀) hR'_b hR (borel_sub hx (zfNat_mem_Vbgs m) hS₀_borel) fun u hu z hzB ↦ by
      have hid : reindexTuple m m id u = u :=
        func_ext ((mem_tuples hx (zfNat_mem_omega m)).mp
            (reindexTuple_mem_tuples hx id (borel_sub hx (zfNat_mem_Vbgs m) hS₀_borel hu)))
          ((mem_tuples hx (zfNat_mem_omega m)).mp (borel_sub hx (zfNat_mem_Vbgs m) hS₀_borel hu))
          fun idx hidx ↦ by
            obtain ⟨q, rfl⟩ := index_cases hidx; exact apply_reindexTuple id u q
      rw [hid, hR'_iff (borel_sub hx (zfNat_mem_Vbgs m) hS₀_borel hu) (hBsub hzB)]
      exact ⟨fun h ↦ h hu, fun h _ ↦ h⟩
  -- For every `u ∈ S₀`, `u ∈ apply (op.Φ m) R'`.
  have hmem_R' : ∀ u ∈ S₀, u ∈ apply (op.Φ m) R' := fun u huS ↦ by
    by_contra hnot
    have hu := borel_sub hx (zfNat_mem_Vbgs m) hS₀_borel huS
    have hpos_z := op.𝒞_fip
      [⟨m, R', u⟩, ⟨m, signedFiber V X m l R' (apply (op.Φ m) R'), u⟩] fun e he ↦ by
        simp only [List.mem_cons, List.mem_nil_iff, or_false] at he
        rcases he with rfl | rfl
        · exact ⟨op.𝒞₀_sub (ZFSet.mem_singleton.mpr rfl), hu⟩
        · exact ⟨op.𝒞_has m R' hR'_b, hu⟩
    obtain ⟨z, _, _, _, hz⟩ := hpos_z ∅ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
    obtain ⟨hzB, hall⟩ := ZFSet.mem_sep.mp hz
    have hm1 := hall ⟨m, R', u⟩ (by simp)
    have hm2 := hall ⟨m, signedFiber V X m l R' (apply (op.Φ m) R'), u⟩ (by simp)
    dsimp only at hm1 hm2
    rw [mem_signedFiber_concat hx hu (hBsub hzB)] at hm2
    exact hnot (hm2.mpr hm1)
  refine hdis_nonpos (positive_mono hbad fun u hu ↦ ?_)
  obtain ⟨huS, hnotR⟩ := ZFSet.mem_sep.mp hu
  have hid : reindexTuple m m id u = u :=
    func_ext ((mem_tuples hx (zfNat_mem_omega m)).mp
        (reindexTuple_mem_tuples hx id (borel_sub hx (zfNat_mem_Vbgs m) hS₀_borel huS)))
      ((mem_tuples hx (zfNat_mem_omega m)).mp (borel_sub hx (zfNat_mem_Vbgs m) hS₀_borel huS))
      fun idx hidx ↦ by
        obtain ⟨q, rfl⟩ := index_cases hidx; exact apply_reindexTuple id u q
  exact ZFSet.mem_sep.mpr ⟨huS, by rw [hid]; exact fun h ↦ hnotR (h.mp (hmem_R' u huS))⟩

end TopologyByExample.Forcing.CaptureWideModels
