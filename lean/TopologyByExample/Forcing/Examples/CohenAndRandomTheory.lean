/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.RandomCichonBase
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.FieldSimp
import all TopologyByExample.Forcing.Examples.CichonCohen
import all TopologyByExample.Forcing.Examples.CichonInternal
import all TopologyByExample.Forcing.Examples.ModelProfiles
import all TopologyByExample.Forcing.Examples.RandomCichonBase
import all TopologyByExample.Forcing.Examples.RandomModel

/-!
# Random-Real Cichoń Certifications and Four-Universe Separation

This module completes the forcing certifications for the Random Model (`L[Random(ω₂)]`, Model 9)
and bundles the four flagship universes (`L`, Cohen `L[Add(ω, ω₂)]`, Random `L[Random(ω₂)]`, and
`MA(ℵ₁)`) into a single separation theorem across Cichoń's diagram, Luzin/Sierpiński sets, and
binary Souslin trees:

* **Null-code avoidance (`rndReal_avoids_nullCode`)**: if a `G_δ` null code `c ∈ M[G]` has a nice
  antichain map supported inside `e_I` disjoint from the random real block `J_α`, then `rndReal α`
  avoids the null set coded by `c`.
* **Random Sierpiński set (`randomPoset_existsSierpinskiSetIn`)**: the first `ℵ₁` random reals in
  `M[G]` form a Sierpiński set in `2^ω`.
* **Random `non(ℳ) > ℵ₁` (`randomPoset_not_meagreUniformityEqAleph1In`)**: any `ℵ₁`-sized set
  `X ⊆ 2^ω` in `L[Random(ω₂)]` is covered by the countable family of nowhere-dense Rothberger trees
  centered at a single fresh random real `r`, via `xorRothTree_inTreeBody_symm`; consequently
  `randomPoset_not_existsLuzinSetIn`.
* **Four-universe separation (`four_universes_cichon_separation`)**: certifies the complete truth
  table across Model 1 (`L`), Model 2 (Cohen), Model 9 (Random), and Model 4 (`MA(ℵ₁)`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver. Codex (OpenAI's AI model) extended the two forcing profiles under
the same direction.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ## Part 1: Complement-Density Predicates, `e_I`-Predensity, and Null-Code Avoidance -/

section NullCodeAvoidance

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Complement-density injection predicate inside `M`: asserts
`HasInjectionIn M (Fac × (L_L \ U)) L_L`, witnessed in `𝒫^M((FacBound × rndBinSeqs) × rndBinSeqs)`.
-/
private def rndComplInj (M : Set ZFSet.{u}) [TransitiveModel M]
    (FacBound Fac L U : ZFSet.{u}) : Prop :=
  let B := rndBinSeqs.{u}
  let ZSet := ZFSet.prod FacBound B
  let FSet := TransitiveModel.powersetIn M (ZFSet.prod ZSet B)
  ∃ f ∈ FSet,
    (∀ pr ∈ f, ∃ z ∈ ZSet, ∃ t ∈ B, pr = ZFSet.pair z t ∧ dom t = L ∧
      ∃ a ∈ Fac, ∃ s ∈ B, z = ZFSet.pair a s ∧ dom s = L ∧ s ∉ U) ∧
    (∀ a ∈ Fac, ∀ s ∈ B, dom s = L → s ∉ U →
      ∃ t ∈ B, ∃ z ∈ ZSet, z = ZFSet.pair a s ∧ ZFSet.pair z t ∈ f) ∧
    (∀ z ∈ ZSet, ∀ t₁ ∈ B, ∀ t₂ ∈ B,
      ZFSet.pair z t₁ ∈ f → ZFSet.pair z t₂ ∈ f → t₁ = t₂) ∧
    (∀ z₁ ∈ ZSet, ∀ z₂ ∈ ZSet, ∀ t ∈ B,
      ZFSet.pair z₁ t ∈ f → ZFSet.pair z₂ t ∈ f → z₁ = z₂)

/-- `PureDelta0` core for `rndComplInj M FacBound Fac L U`:
env indices `0=FSet, 1=ZSet, 2=B, 3=Fac, 4=L, 5=U`. -/
private theorem rnd_pureDelta0_complInj :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ f ∈ ρ 0,
        (∀ pr ∈ f, ∃ z ∈ ρ 1, ∃ t ∈ ρ 2, pr = ZFSet.pair z t ∧ dom t = ρ 4 ∧
          ∃ a ∈ ρ 3, ∃ s ∈ ρ 2, z = ZFSet.pair a s ∧ dom s = ρ 4 ∧ s ∉ ρ 5) ∧
        (∀ a ∈ ρ 3, ∀ s ∈ ρ 2, dom s = ρ 4 → s ∉ ρ 5 →
          ∃ t ∈ ρ 2, ∃ z ∈ ρ 1, z = ZFSet.pair a s ∧ ZFSet.pair z t ∈ f) ∧
        (∀ z ∈ ρ 1, ∀ t₁ ∈ ρ 2, ∀ t₂ ∈ ρ 2,
          ZFSet.pair z t₁ ∈ f → ZFSet.pair z t₂ ∈ f → t₁ = t₂) ∧
        (∀ z₁ ∈ ρ 1, ∀ z₂ ∈ ρ 1, ∀ t ∈ ρ 2,
          ZFSet.pair z₁ t ∈ f → ZFSet.pair z₂ t ∈ f → z₁ = z₂)) :=
  let c1 := PureDelta0.ball 0 (PureDelta0.bex 3 (PureDelta0.bex 5
    ((PureDelta0.isPair 1 0 2).and ((rnd_pureDelta0_domEq 0 8).and
      (PureDelta0.bex 7 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 3).and
        ((rnd_pureDelta0_domEq 0 10).and (PureDelta0.mem 0 11).not))))))))
  let c2 := PureDelta0.ball 4 (PureDelta0.ball 4 ((rnd_pureDelta0_domEq 0 7).imp
    ((PureDelta0.mem 0 8).not.imp (PureDelta0.bex 5 (PureDelta0.bex 5
      ((PureDelta0.isPair 3 2 0).and (PureDelta0.pair_mem 0 1 4)))))))
  let c3 := PureDelta0.ball 2 (PureDelta0.ball 4 (PureDelta0.ball 5
    ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.eq 1 0)))))
  let c4 := PureDelta0.ball 2 (PureDelta0.ball 3 (PureDelta0.ball 5
    ((PureDelta0.pair_mem 2 0 3).imp ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.eq 2 1)))))
  PureDelta0.bex 0 (c1.and (c2.and (c3.and c4)))

/-- Cardinality bridge for `rndComplInj`: if `Fac ⊆ FacBound` has finite enumeration
`g : Fin c ↪ M`, then `rndComplInj M FacBound Fac (zfNat L) U ↔ c * (2^L - |U ∩ L_L|) ≤ 2^L`. -/
private theorem rndComplInj_iff {FacBound Fac U : ZFSet.{u}} {c L : ℕ}
    (hFBM : FacBound ∈ M) (hFacM : Fac ∈ M) (hFacSub : Fac ⊆ FacBound) (hUM : U ∈ M)
    (g : Fin c → ZFSet.{u}) (hgInj : Function.Injective g) (hgRan : ∀ a, a ∈ Fac ↔ ∃ i, g i = a) :
    rndComplInj M FacBound Fac (zfNat.{u} L) U ↔
      c * (2 ^ L - (rndLevelSet U L).card) ≤ 2 ^ L := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hLM : rndLevel (zfNat.{u} L) ∈ M := rndLevel_mem (zfNat_mem_omega L)
  let Compl := ZFSet.sep (fun s => s ∉ U) (rndLevel (zfNat.{u} L))
  have hComplM : Compl ∈ M := by
    have hD1 := (PureDelta0.mem 0 1).not.toDefinable1 (M := M) [U] (by simp [hUM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hLM
  have hIffInj : rndComplInj M FacBound Fac (zfNat.{u} L) U ↔
      HasInjectionIn M (ZFSet.prod Fac Compl) (rndLevel (zfNat.{u} L)) := by
    let ZSet := ZFSet.prod FacBound rndBinSeqs.{u}
    have hZSetM : ZSet ∈ M := TransitiveModel.prod_mem hFBM hB
    constructor
    · rintro ⟨f, hfPow, h1, h2, h3, h4⟩
      obtain ⟨hfM, _⟩ :=
        (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hZSetM hB)).mp hfPow
      refine ⟨f, hfM, ⟨fun pr hpr => ?_, fun z hz => ?_⟩, fun z₁ hz₁ z₂ hz₂ t _ h1' h2' => ?_⟩
      · obtain ⟨z, _, t, htB, rfl, hDomT, a, haF, s, hsB, rfl, hDomS, hsU⟩ := h1 pr hpr
        exact ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨haF, ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr ⟨hsB, hDomS⟩, hsU⟩⟩,
           ZFSet.mem_sep.mpr ⟨htB, hDomT⟩⟩
      · obtain ⟨a, haF, s, hsC, rfl⟩ := ZFSet.mem_prod.mp hz
        obtain ⟨hsL, hsU⟩ := ZFSet.mem_sep.mp hsC
        obtain ⟨hsB, hDomS⟩ := ZFSet.mem_sep.mp hsL
        obtain ⟨t, htB, z', hz'Z, hzEq, hzt⟩ := h2 a haF s hsB hDomS hsU
        subst hzEq
        refine ⟨t, hzt, fun t' ht' => ?_⟩
        obtain ⟨_, _, t'', ht''B, hp, _⟩ := h1 _ ht'
        obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
        exact h3 _ hz'Z t' ht''B t htB ht' hzt
      · have hz₁Z : z₁ ∈ ZSet := by
          obtain ⟨a, ha, s, hs, rfl⟩ := ZFSet.mem_prod.mp hz₁
          exact ZFSet.pair_mem_prod.mpr ⟨hFacSub ha, ZFSet.sep_subset (ZFSet.sep_subset hs)⟩
        have hz₂Z : z₂ ∈ ZSet := by
          obtain ⟨a, ha, s, hs, rfl⟩ := ZFSet.mem_prod.mp hz₂
          exact ZFSet.pair_mem_prod.mpr ⟨hFacSub ha, ZFSet.sep_subset (ZFSet.sep_subset hs)⟩
        obtain ⟨_, _, t', ht'B, hp, _⟩ := h1 _ h1'
        obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
        exact h4 z₁ hz₁Z z₂ hz₂Z t ht'B h1' h2'
    · rintro ⟨f, hfM, hfFunc, hfInj⟩
      have hfSub : f ⊆ ZFSet.prod ZSet rndBinSeqs.{u} := fun pr hpr => by
        obtain ⟨z, hz, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hpr)
        obtain ⟨a, ha, s, hs, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hFacSub ha, ZFSet.sep_subset (ZFSet.sep_subset hs)⟩,
           ZFSet.sep_subset ht⟩
      refine ⟨f, (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hZSetM hB)).mpr
          ⟨hfM, hfSub⟩, fun pr hpr => ?_, fun a ha s hsB hDomS hsU => ?_,
        fun z _ t₁ _ t₂ _ h1 h2 => (isFunction_of_isFunc hfFunc).2 z t₁ t₂ h1 h2,
        fun z₁ _ z₂ _ t _ h1 h2 => ?_⟩
      · obtain ⟨z, hz, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hpr)
        obtain ⟨a, ha, s, hsC, rfl⟩ := ZFSet.mem_prod.mp hz
        obtain ⟨hsL, hsU⟩ := ZFSet.mem_sep.mp hsC
        obtain ⟨hsB, hDomS⟩ := ZFSet.mem_sep.mp hsL
        obtain ⟨htB, hDomT⟩ := ZFSet.mem_sep.mp ht
        exact ⟨ZFSet.pair a s, ZFSet.pair_mem_prod.mpr ⟨hFacSub ha, hsB⟩, t, htB, rfl, hDomT,
          a, ha, s, hsB, rfl, hDomS, hsU⟩
      · have hzFC : ZFSet.pair a s ∈ ZFSet.prod Fac Compl := ZFSet.pair_mem_prod.mpr
          ⟨ha, ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr ⟨hsB, hDomS⟩, hsU⟩⟩
        obtain ⟨t, hzt, _⟩ := hfFunc.2 _ hzFC
        exact ⟨t, ZFSet.sep_subset (ZFSet.pair_mem_prod.mp (hfFunc.1 hzt)).2,
          ZFSet.pair a s, ZFSet.pair_mem_prod.mpr ⟨hFacSub ha, hsB⟩, rfl, hzt⟩
      · exact hfInj z₁ (ZFSet.pair_mem_prod.mp (hfFunc.1 h1)).1
          z₂ (ZFSet.pair_mem_prod.mp (hfFunc.1 h2)).1
          t (ZFSet.pair_mem_prod.mp (hfFunc.1 h1)).2 h1 h2
  rw [hIffInj]
  let SCompl : Finset (Fin L → Bool) := Finset.univ \ rndLevelSet U L
  have hSComplCard : SCompl.card = 2 ^ L - (rndLevelSet U L).card := by
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, Fintype.card_pi,
      Fintype.card_bool, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
  let eDom := (Fintype.equivFin (Fin c × { v : Fin L → Bool // v ∈ SCompl })).symm
  let eCod := (Fintype.equivFin (Fin L → Bool)).symm
  have hCardDom : Fintype.card (Fin c × { v : Fin L → Bool // v ∈ SCompl }) =
      c * (2 ^ L - (rndLevelSet U L).card) := by
    simp only [Fintype.card_prod, Fintype.card_fin, Fintype.card_coe, hSComplCard]
  have hCardCod : Fintype.card (Fin L → Bool) = 2 ^ L := by
    simp only [Fintype.card_pi, Fintype.card_bool, Finset.prod_const, Finset.card_univ,
      Fintype.card_fin]
  rw [← hCardDom, ← hCardCod]
  refine rnd_hasInjectionIn_of_fin_card (TransitiveModel.prod_mem hFacM hComplM) hLM
    (fun i => ZFSet.pair (g (eDom i).1) (rndOfFinBool.{u} (eDom i).2.val))
    (fun i₁ i₂ hEq => eDom.injective (Prod.ext (hgInj (ZFSet.pair_inj.mp hEq).1)
      (Subtype.ext (rndOfFinBool_injective (ZFSet.pair_inj.mp hEq).2))))
    (fun z => ?_)
    (fun j => rndOfFinBool.{u} (eCod j)) (rndOfFinBool_injective.comp eCod.injective) (fun t => ?_)
  · constructor
    · intro hz
      obtain ⟨a, haF, s, hsC, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨i, rfl⟩ := (hgRan a).mp haF
      obtain ⟨hsL, hsU⟩ := ZFSet.mem_sep.mp hsC
      obtain ⟨v, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega L)).mp hsL)
      have hvS : v ∈ SCompl := Finset.mem_sdiff.mpr
        ⟨Finset.mem_univ v, fun hvU => hsU (mem_rndLevelSet.mp hvU)⟩
      exact ⟨eDom.symm (i, ⟨v, hvS⟩), by simp only [Equiv.apply_symm_apply]⟩
    · rintro ⟨j, rfl⟩
      have hv := (eDom j).2.property
      refine ZFSet.pair_mem_prod.mpr ⟨(hgRan _).mpr ⟨(eDom j).1, rfl⟩, ZFSet.mem_sep.mpr
        ⟨rndOfFinBool_mem_rndLevel _,
         fun hU => (Finset.mem_sdiff.mp hv).2 (mem_rndLevelSet.mpr hU)⟩⟩
  · constructor
    · intro ht
      obtain ⟨v, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega L)).mp ht)
      exact ⟨eCod.symm v, by simp only [Equiv.apply_symm_apply]⟩
    · rintro ⟨j, rfl⟩; exact rndOfFinBool_mem_rndLevel _

/-- Special case 1 of `rndComplInj`: `Fac = zfNat (k + 1)` encodes
`k * 2^n ≤ (k + 1) * |S ∩ L_n|`. -/
private theorem rndComplInj_null_iff {FacBound S : ZFSet.{u}} {k n : ℕ}
    (hFBM : FacBound ∈ M) (hSub : zfNat.{u} (k + 1) ⊆ FacBound) (hSM : S ∈ M) :
    rndComplInj M FacBound (zfNat.{u} (k + 1)) (zfNat.{u} n) S ↔
      k * 2 ^ n ≤ (k + 1) * (rndLevelSet S n).card := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hkM : zfNat.{u} (k + 1) ∈ M := TransitiveModel.trans hW (zfNat_mem_omega (k + 1))
  rw [rndComplInj_iff hFBM hkM hSub hSM (fun i : Fin (k + 1) => zfNat.{u} i.val)
    (fun _ _ h => Fin.ext (zfNat_injective h)) (fun a => by
      constructor
      · intro ha
        obtain ⟨av, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) ha)
        exact ⟨⟨av, zfNat_mem_iff.mp ha⟩, rfl⟩
      · rintro ⟨i, rfl⟩; exact zfNat_mem_iff.mpr i.isLt)]
  have hCardLe : (rndLevelSet S n).card ≤ 2 ^ n := by
    calc (rndLevelSet S n).card ≤ (Finset.univ : Finset (Fin n → Bool)).card :=
          Finset.card_le_card (Finset.subset_univ _)
      _ = 2 ^ n := by
          simp only [Finset.card_univ, Fintype.card_pi, Fintype.card_bool, Finset.prod_const,
            Fintype.card_fin]
  have hSplit : (k + 1) * (2 ^ n - (rndLevelSet S n).card) + (k + 1) * (rndLevelSet S n).card =
      k * 2 ^ n + 2 ^ n := by
    rw [← Nat.mul_add, Nat.sub_add_cancel hCardLe, Nat.add_mul, one_mul]
  omega

/-- Special case 2 of `rndComplInj`: `Fac = zfNat m × rndLevel n` encodes
`1 - 1 / (m * 2^n) ≤ rndDensity U L`. -/
private theorem rndComplInj_exhaust_iff {U : ZFSet.{u}} {m n L : ℕ}
    (hmPos : 0 < m) (hUM : U ∈ M) :
    rndComplInj M (ZFSet.prod (zfNat.{u} m) rndBinSeqs.{u})
      (ZFSet.prod (zfNat.{u} m) (rndLevel (zfNat.{u} n))) (zfNat.{u} L) U ↔
      1 - (1 : ℝ) / ((m : ℝ) * (2 : ℝ) ^ n) ≤ rndDensity U L := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hmM : zfNat.{u} m ∈ M := TransitiveModel.trans hW (zfNat_mem_omega m)
  have hLnM : rndLevel (zfNat.{u} n) ∈ M := rndLevel_mem (zfNat_mem_omega n)
  let eF := (Fintype.equivFin (Fin m × (Fin n → Bool))).symm
  have hCardF : Fintype.card (Fin m × (Fin n → Bool)) = m * 2 ^ n := by
    simp only [Fintype.card_prod, Fintype.card_fin, Fintype.card_pi, Fintype.card_bool,
      Finset.prod_const, Finset.card_univ]
  rw [rndComplInj_iff (TransitiveModel.prod_mem hmM hB) (TransitiveModel.prod_mem hmM hLnM)
    (fun z hz => let ⟨a, ha, s, hs, hE⟩ := ZFSet.mem_prod.mp hz
      hE ▸ ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.sep_subset hs⟩) hUM
    (fun i => ZFSet.pair (zfNat.{u} (eF i).1.val) (rndOfFinBool.{u} (eF i).2))
    (fun i₁ i₂ hEq => eF.injective (Prod.ext (Fin.ext (zfNat_injective (ZFSet.pair_inj.mp hEq).1))
      (rndOfFinBool_injective (ZFSet.pair_inj.mp hEq).2)))
    (fun z => by
      constructor
      · intro hz
        obtain ⟨a, ha, s, hs, rfl⟩ := ZFSet.mem_prod.mp hz
        obtain ⟨av, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) ha)
        obtain ⟨v, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega n)).mp hs)
        exact ⟨eF.symm (⟨av, zfNat_mem_iff.mp ha⟩, v), by simp only [Equiv.apply_symm_apply]⟩
      · rintro ⟨i, rfl⟩
        exact ZFSet.pair_mem_prod.mpr
          ⟨zfNat_mem_iff.mpr (eF i).1.isLt, rndOfFinBool_mem_rndLevel _⟩)]
  rw [hCardF]
  have hCardLe : (rndLevelSet U L).card ≤ 2 ^ L := by
    calc (rndLevelSet U L).card ≤ (Finset.univ : Finset (Fin L → Bool)).card :=
          Finset.card_le_card (Finset.subset_univ _)
      _ = 2 ^ L := by
          simp only [Finset.card_univ, Fintype.card_pi, Fintype.card_bool, Finset.prod_const,
            Fintype.card_fin]
  have h2L : (0 : ℝ) < (2 : ℝ) ^ L := by positivity
  have hm2n : (0 : ℝ) < (m : ℝ) * (2 : ℝ) ^ n := by positivity
  unfold rndDensity
  constructor
  · intro hNat
    have hR : ((m * 2 ^ n * (2 ^ L - (rndLevelSet U L).card) : ℕ) : ℝ) ≤ ((2 ^ L : ℕ) : ℝ) := by
      exact_mod_cast hNat
    rw [Nat.cast_mul, Nat.cast_mul, Nat.cast_sub hCardLe, Nat.cast_pow, Nat.cast_pow] at hR
    push_cast at hR
    have h1 : 1 - ((rndLevelSet U L).card : ℝ) / (2 : ℝ) ^ L =
        ((2 : ℝ) ^ L - ((rndLevelSet U L).card : ℝ)) / (2 : ℝ) ^ L := by field_simp
    rw [sub_le_iff_le_add, ← sub_le_iff_le_add', h1, div_le_div_iff₀ h2L hm2n]
    linarith
  · intro hReal
    have h1 : ((2 : ℝ) ^ L - ((rndLevelSet U L).card : ℝ)) / (2 : ℝ) ^ L ≤
        1 / ((m : ℝ) * (2 : ℝ) ^ n) := by
      have hEq : 1 - ((rndLevelSet U L).card : ℝ) / (2 : ℝ) ^ L =
          ((2 : ℝ) ^ L - ((rndLevelSet U L).card : ℝ)) / (2 : ℝ) ^ L := by field_simp
      linarith
    have h2 : ((m : ℝ) * (2 : ℝ) ^ n) * ((2 : ℝ) ^ L - ((rndLevelSet U L).card : ℝ)) ≤
        (2 : ℝ) ^ L := by
      have h3 := (div_le_div_iff₀ h2L hm2n).mp h1
      linarith
    have hR : ((m * 2 ^ n * (2 ^ L - (rndLevelSet U L).card) : ℕ) : ℝ) ≤ ((2 ^ L : ℕ) : ℝ) := by
      rw [Nat.cast_mul, Nat.cast_mul, Nat.cast_sub hCardLe, Nat.cast_pow, Nat.cast_pow]
      push_cast; linarith
    exact_mod_cast hR

/-- **Any dense family on a fixed support `e_I` is predense in all of `randomPoset M κ`**. -/
private theorem rnd_predense_of_dense_on_eI {κ e_I S : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (he_IF : e_I ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) (hCovI : ZFSet.omega.{u} ⊆ ran e_I)
    (hSM : S ∈ M) (hSSub : S ⊆ (randomPoset M κ hκM hωκ).P)
    (hSOnE : ∀ p ∈ S, ∃ R, p = ZFSet.pair e_I R)
    (hSDense : ∀ R₀ ∈ M, rndIsPrunedTree R₀ → 0 < rndMeas R₀ →
      ∃ R ∈ M, rndIsPrunedTree R ∧ R ⊆ R₀ ∧ 0 < rndMeas R ∧ ZFSet.pair e_I R ∈ S)
    {q : ZFSet.{u}} (hqP : q ∈ (randomPoset M κ hκM hωκ).P) :
    ∃ p ∈ S, (randomPoset M κ hκM hωκ).Compat q p := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨he_IM, _⟩ := (TransitiveModel.mem_funsIn hW hκM).mp he_IF
  obtain ⟨e_q, he_qF, T_q, _, rfl, he_qInj, hCovq, hPrq, hPosq⟩ :=
    (mem_randomPoset_P hκM hωκ).mp hqP
  have he_qM : e_q ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he_qF).1
  obtain ⟨j, R, _, hRPr, hRS, hRDisj, hUGt⟩ := rnd_exhaustion_on_eI hκM hωκ he_IF he_IInj hCovI
    hSM hSSub hSOnE hSDense (δ := rndMeas T_q / 2) (by linarith)
  have hRanCnt : ∀ f ∈ M, IsInjection ZFSet.omega.{u} κ f → IsCountableIn M (ran f) :=
    fun f hfM hfInj => isCountableIn_of_hasSurjectionIn (ran_mem hfM) hW ⟨f, hfM,
      ⟨fun pr hpr => let ⟨i, hi, _, _, hE⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hi, mem_ran.mpr ⟨i, hE ▸ hpr⟩⟩, hfInj.1.2⟩,
      fun y hy => let ⟨i, hiy⟩ := mem_ran.mp hy
        ⟨i, (ZFSet.pair_mem_prod.mp (hfInj.1.1 hiy)).1, hiy⟩⟩ isCountableIn_omega
  let U := ran e_q ∪ ran e_I
  have hUM : U ∈ M := TransitiveModel.union_mem (ran_mem he_qM) (ran_mem he_IM)
  have hUκ : U ⊆ κ := fun x hx => (ZFSet.mem_union.mp hx).elim
    (fun h => let ⟨_, hix⟩ := mem_ran.mp h; (ZFSet.pair_mem_prod.mp (he_qInj.1.1 hix)).2)
    (fun h => let ⟨_, hix⟩ := mem_ran.mp h; (ZFSet.pair_mem_prod.mp (he_IInj.1.1 hix)).2)
  obtain ⟨e, heF, heInj, hRanE⟩ := rnd_exists_enum_of_isCountableIn hκM hUM
    (fun x hx => ZFSet.mem_union.mpr (Or.inl (hCovq hx))) hUκ
    (isCountableIn_union (ran_mem he_qM) (ran_mem he_IM)
      (hRanCnt e_q he_qM he_qInj) (hRanCnt e_I he_IM he_IInj))
  have hRanQ : ran e_q ⊆ ran e := hRanE ▸ fun _ h => ZFSet.mem_union.mpr (Or.inl h)
  have hRanI : ran e_I ⊆ ran e := hRanE ▸ fun _ h => ZFSet.mem_union.mpr (Or.inr h)
  let Sq := rndPullbackTree e_q e T_q
  let SU := rndFinUnion (fun i : Fin j => rndPullbackTree e_I e (R i))
  have hSqPr := rndPullbackTree_isPrunedTree he_qInj heInj hPrq
  have hSqM : rndMeas Sq = rndMeas T_q := rndMeas_rndPullbackTree he_qInj heInj hRanQ hPrq
  have hPullDisj : ∀ a b : Fin j, a ≠ b →
      rndMeas (rndPullbackTree e_I e (R a) ∩ rndPullbackTree e_I e (R b)) = 0 := by
    intro a b hab
    apply le_antisymm _ (rndMeas_nonneg _)
    by_contra hPos; push Not at hPos
    have hComp := (randomPoset_compat_iff hκM hωκ (hSSub (hRS a)) (hSSub (hRS b)) heF heInj
      hRanI hRanI).mpr hPos
    have hPos0 := (randomPoset_compat_iff hκM hωκ (hSSub (hRS a)) (hSSub (hRS b)) he_IF he_IInj
      (fun _ h => h) (fun _ h => h)).mp hComp
    rw [rndPullbackTree_self he_IInj (hRPr a), rndPullbackTree_self he_IInj (hRPr b)] at hPos0
    linarith [hRDisj a b hab]
  have hSUMeas : rndMeas SU = rndMeas (rndFinUnion R) := by
    rw [rndMeas_rndFinUnion_eq_sum
        (fun i => (rndPullbackTree_isPrunedTree he_IInj heInj (hRPr i)).1) hPullDisj,
      rndMeas_rndFinUnion_eq_sum (fun i => (hRPr i).1) hRDisj]
    exact Finset.sum_congr rfl fun i _ => rndMeas_rndPullbackTree he_IInj heInj hRanI (hRPr i)
  have hInterPos : 0 < rndMeas (Sq ∩ SU) := by
    have hGe := rndMeas_inter_ge hSqPr.1
      (rndFinUnion_isTree fun i => (rndPullbackTree_isPrunedTree he_IInj heInj (hRPr i)).1)
    linarith
  have hInterEq : Sq ∩ SU = rndFinUnion (fun i : Fin j => Sq ∩ rndPullbackTree e_I e (R i)) := by
    ext s; simp only [SU, ZFSet.mem_inter, mem_rndFinUnion]
    exact ⟨fun ⟨h1, i, h2⟩ => ⟨i, h1, h2⟩, fun ⟨i, h1, h2⟩ => ⟨h1, i, h2⟩⟩
  have hExI : ∃ i : Fin j, 0 < rndMeas (Sq ∩ rndPullbackTree e_I e (R i)) := by
    by_contra hAll; push Not at hAll
    have hSumLe : ∑ i : Fin j, rndMeas (Sq ∩ rndPullbackTree e_I e (R i)) ≤ 0 :=
      Finset.sum_nonpos fun i _ => hAll i
    have hLe := rndMeas_rndFinUnion_le (f := fun i : Fin j => Sq ∩ rndPullbackTree e_I e (R i))
      fun i => rndIsTree_inter hSqPr.1 (rndPullbackTree_isPrunedTree he_IInj heInj (hRPr i)).1
    rw [← hInterEq] at hLe; linarith
  obtain ⟨i, hiPos⟩ := hExI
  exact ⟨ZFSet.pair e_I (R i), hRS i,
    (randomPoset_compat_iff hκM hωκ hqP (hSSub (hRS i)) heF heInj hRanQ hRanI).mpr hiPos⟩

/-- Shrinking on `e_I`: given a finite list of elements `xs : Fin m → Dom` and a nice antichain map
`Φ : Dom → antichainsIn M poset` supported inside `ran e_I`, every positive-measure pruned tree
`R₀ ∈ M` has a positive-measure pruned subtree `R ⊆ R₀` in `M` deciding every `xs i`. -/
private theorem rnd_shrink_decide_fin {κ Dom e_I Φ : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) (hDomM : Dom ∈ M)
    (he_IF : e_I ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) (hCovI : ZFSet.omega.{u} ⊆ ran e_I)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M Dom (antichainsIn M (randomPoset M κ hκM hωκ)))
    (hΦSupp : ∀ x ∈ Dom, ∀ u ∈ apply Φ x, ∃ e_u T_u, u = ZFSet.pair e_u T_u ∧ ran e_u ⊆ ran e_I) :
    ∀ {m : ℕ} (xs : Fin m → ZFSet.{u}), (∀ i, xs i ∈ Dom) →
      ∀ R₀ ∈ M, rndIsPrunedTree R₀ → 0 < rndMeas R₀ →
        ∃ R ∈ M, rndIsPrunedTree R ∧ R ⊆ R₀ ∧ 0 < rndMeas R ∧
          ∀ i : Fin m,
            (∃ u ∈ apply Φ (xs i), (randomPoset M κ hκM hωκ).Le (ZFSet.pair e_I R) u) ∨
            (∀ u ∈ apply Φ (xs i), ¬ (randomPoset M κ hκM hωκ).Compat (ZFSet.pair e_I R) u) := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  obtain ⟨he_IM, _⟩ := (TransitiveModel.mem_funsIn hW hκM).mp he_IF
  obtain ⟨_, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  intro m; induction m with
  | zero =>
    intro _ _ R₀ hR₀M hR₀Pr hR₀Pos
    exact ⟨R₀, hR₀M, hR₀Pr, fun _ h => h, hR₀Pos, fun i => Fin.elim0 i⟩
  | succ m ih =>
    intro xs hxs R₀ hR₀M hR₀Pr hR₀Pos
    obtain ⟨R₁, hR₁M, hR₁Pr, hR₁Sub, hR₁Pos, hR₁Dec⟩ :=
      ih (fun i => xs i.succ) (fun i => hxs i.succ) R₀ hR₀M hR₀Pr hR₀Pos
    have hp₁P : ZFSet.pair e_I R₁ ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
      ⟨e_I, he_IF, R₁, (TransitiveModel.mem_powersetIn hB).mpr ⟨hR₁M, hR₁Pr.1.1⟩, rfl,
       he_IInj, hCovI, hR₁Pr, hR₁Pos⟩
    by_cases hComp : ∃ u ∈ apply Φ (xs 0), poset.Compat (ZFSet.pair e_I R₁) u
    · obtain ⟨u, huΦ, huComp⟩ := hComp
      obtain ⟨e_u, T_u, rfl, hRanU⟩ := hΦSupp (xs 0) (hxs 0) u huΦ
      have huP : ZFSet.pair e_u T_u ∈ poset.P :=
        ((mem_antichainsIn poset).mp (apply_mem_codomain hΦFunc (hxs 0))).2.1 huΦ
      obtain ⟨_, he_uF, _, hT_uP, hEq, he_uInj, _, hPrU, _⟩ := (mem_randomPoset_P hκM hωκ).mp huP
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have he_uM : e_u ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he_uF).1
      have hT_uM : T_u ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hT_uP).1
      have hPosInter : 0 < rndMeas (R₁ ∩ rndPullbackTree e_u e_I T_u) := by
        have hc := (randomPoset_compat_iff hκM hωκ hp₁P huP he_IF he_IInj
          (fun _ h => h) hRanU).mp huComp
        rwa [rndPullbackTree_self he_IInj hR₁Pr] at hc
      let S := R₁ ∩ rndPullbackTree e_u e_I T_u
      have hSTree : rndIsTree S :=
        rndIsTree_inter hR₁Pr.1 (rndPullbackTree_isPrunedTree he_uInj he_IInj hPrU).1
      have hSM : S ∈ M := TransitiveModel.inter_mem hR₁M (rndPullbackTree_mem he_uM he_IM hT_uM)
      let R := rndPrune S
      have hRM : R ∈ M := rndPrune_mem hSM
      have hRPr : rndIsPrunedTree R := rndPrune_isPrunedTree_of_pos hSTree hPosInter
      have hRPos : 0 < rndMeas R := (rndMeas_rndPrune hSTree).symm ▸ hPosInter
      have hRSub1 : R ⊆ R₁ := fun s hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).1
      have hRSubU : R ⊆ rndPullbackTree e_u e_I T_u :=
        fun s hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).2
      have hpP : ZFSet.pair e_I R ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
        ⟨e_I, he_IF, R, (TransitiveModel.mem_powersetIn hB).mpr ⟨hRM, hRPr.1.1⟩, rfl,
         he_IInj, hCovI, hRPr, hRPos⟩
      have hLe1 : poset.Le (ZFSet.pair e_I R) (ZFSet.pair e_I R₁) :=
        (randomPoset_le_iff hκM hωκ).mpr
          ⟨hpP, hp₁P, fun _ h => h, (rndPullbackTree_self he_IInj hR₁Pr).symm ▸ hRSub1⟩
      have hLeU : poset.Le (ZFSet.pair e_I R) (ZFSet.pair e_u T_u) :=
        (randomPoset_le_iff hκM hωκ).mpr ⟨hpP, huP, hRanU, hRSubU⟩
      refine ⟨R, hRM, hRPr, fun s hs => hR₁Sub (hRSub1 hs), hRPos, fun i => ?_⟩
      refine Fin.cases (Or.inl ⟨ZFSet.pair e_u T_u, huΦ, hLeU⟩) (fun j => ?_) i
      rcases hR₁Dec j with ⟨v, hvΦ, hvLe⟩ | hInc
      · exact Or.inl ⟨v, hvΦ, poset.le_trans hLe1 hvLe⟩
      · exact Or.inr fun v hvΦ ⟨w, hwP, hwR, hwv⟩ =>
          hInc v hvΦ ⟨w, hwP, poset.le_trans hwR hLe1, hwv⟩
    · push Not at hComp
      exact ⟨R₁, hR₁M, hR₁Pr, hR₁Sub, hR₁Pos, Fin.cases (Or.inr hComp) hR₁Dec⟩

/-- Eventual level-subset implies `rndMeas` monotonicity. -/
private theorem rndMeas_le_of_eventually_level_sub {A B : ZFSet.{u}}
    (hB : rndIsTree B) {L₀ : ℕ}
    (hEv : ∀ L ≥ L₀, rndLevelSet A L ⊆ rndLevelSet B L) :
    rndMeas A ≤ rndMeas B := by
  refine le_rndMeas_iff.mpr fun n => ?_
  let L := max n L₀
  have h1 : rndMeas A ≤ rndDensity A L := rndMeas_le_density A L
  have h2 : rndDensity A L ≤ rndDensity B L := by
    unfold rndDensity
    exact div_le_div_of_nonneg_right
      (by exact_mod_cast Finset.card_le_card (hEv L (le_max_right _ _))) (by positivity)
  have h3 : rndDensity B L ≤ rndDensity B n := rndDensity_antitone hB (le_max_left _ _)
  linarith

/-- Helper: `PureDelta0` predicate expressing `s ∈ rndPullbackTree e_I e R`:
env indices `0=s, 1=ω, 2=R, 3=e_I, 4=e, 5=zfNat 2`. -/
private theorem rnd_pureDelta0_memPullback :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ n ∈ ρ 1, ∃ t ∈ ρ 2, dom t = n ∧
        ∀ j ∈ dom (ρ 0), ∀ i ∈ n, ∀ x ∈ ran (ρ 3),
          ZFSet.pair j x ∈ ρ 4 → ZFSet.pair i x ∈ ρ 3 →
          ∀ b ∈ ρ 5, ZFSet.pair j b ∈ ρ 0 → ZFSet.pair i b ∈ t) :=
  PureDelta0.ball 1 (PureDelta0.bex 3 ((rnd_pureDelta0_domEq 0 1).and
    (PureDelta0.ball_dom 2 (PureDelta0.ball 2 (PureDelta0.ball_ran 7
      ((PureDelta0.pair_mem 2 0 9).imp ((PureDelta0.pair_mem 1 0 8).imp
        (PureDelta0.ball 10 ((PureDelta0.pair_mem 3 0 6).imp
          (PureDelta0.pair_mem 2 0 4))))))))))

/-- Condition `w` forces every bit of `s ∈ rndBinSeqs` along block `α` under `π`. -/
private def rndForcesSeq (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ π α w s : ZFSet.{u}) : Prop :=
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  ∃ e_w ∈ ESet, ∃ T_w ∈ TSet, w = ZFSet.pair e_w T_w ∧
    ∀ m ∈ dom s, ∀ b ∈ zfNat.{u} 2, ZFSet.pair m b ∈ s →
      ∃ i ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α m ∧
        ∃ x ∈ κ, ZFSet.pair pa x ∈ π ∧ ZFSet.pair i x ∈ e_w ∧
          (b = zfNat.{u} 1 → ∀ t ∈ T_w, ZFSet.pair i (zfNat.{u} 0) ∉ t) ∧
          (b = zfNat.{u} 0 → ∀ t ∈ T_w, ZFSet.pair i (zfNat.{u} 1) ∉ t)

/-- `rndForcesSeq` is downward closed under `(randomPoset M κ).Le`. -/
private theorem rndForcesSeq_mono {κ π α w₁ w₂ s : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hLe : (randomPoset M κ hκM hωκ).Le w₁ w₂)
    (hF : rndForcesSeq M κ π α w₂ s) : rndForcesSeq M κ π α w₁ s := by
  obtain ⟨e₂, _, T₂, _, rfl, hSpec⟩ := hF
  have hw₁P : w₁ ∈ (randomPoset M κ hκM hωκ).P :=
    (ZFSet.pair_mem_prod.mp ((randomPoset M κ hκM hωκ).le_subset hLe)).1
  obtain ⟨e₁, he₁F, T₁, hT₁P, rfl, he₁Inj, _, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp hw₁P
  obtain ⟨_, _, hRanSub, hSubPull⟩ := (randomPoset_le_iff hκM hωκ).mp hLe
  refine ⟨e₁, he₁F, T₁, hT₁P, rfl, fun m hm b hb hmb => ?_⟩
  obtain ⟨i, hiW, pa, hpa, hpaEq, x, hxκ, hpaπ, hix, h1, h0⟩ := hSpec m hm b hb hmb
  obtain ⟨jW, hjx⟩ := mem_ran.mp (hRanSub (mem_ran.mpr ⟨i, hix⟩))
  have hjW : jW ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (he₁Inj.1.1 hjx)).1
  obtain ⟨iv, rfl⟩ := mem_omega_iff.mp hiW
  refine ⟨jW, hjW, pa, hpa, hpaEq, x, hxκ, hpaπ, hjx, fun hb1 t htT₁ hjt0 => ?_,
    fun hb0 t htT₁ hjt1 => ?_⟩
  · obtain ⟨t₂, ht₂T₂, _, ht₂Rel⟩ :=
      (ZFSet.mem_sep.mp (hSubPull htT₁)).2 (zfNat (iv + 1)) (zfNat_mem_omega (iv + 1))
    exact h1 hb1 t₂ ht₂T₂ (ht₂Rel jW (mem_dom.mpr ⟨zfNat 0, hjt0⟩) (zfNat iv)
      (zfNat_mem_iff.mpr (Nat.lt_succ_self iv)) x (mem_ran.mpr ⟨zfNat iv, hix⟩) hjx hix
      (zfNat 0) (zfNat_mem_iff.mpr (by omega)) hjt0)
  · obtain ⟨t₂, ht₂T₂, _, ht₂Rel⟩ :=
      (ZFSet.mem_sep.mp (hSubPull htT₁)).2 (zfNat (iv + 1)) (zfNat_mem_omega (iv + 1))
    exact h0 hb0 t₂ ht₂T₂ (ht₂Rel jW (mem_dom.mpr ⟨zfNat 1, hjt1⟩) (zfNat iv)
      (zfNat_mem_iff.mpr (Nat.lt_succ_self iv)) x (mem_ran.mpr ⟨zfNat iv, hix⟩) hjx hix
      (zfNat 1) (zfNat_mem_iff.mpr (by omega)) hjt1)

/-- Branch 1 of the null-code avoidance dense set: `q` forces `InTreeBody (rndReal α) (c k)`. -/
private def rndNullAvoidB1 (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ : ZFSet.{u}) (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (π α Φ q : ZFSet.{u}) : Prop :=
  let poset := randomPoset M κ hκM hωκ
  ∃ k ∈ ZFSet.omega.{u}, ∀ s ∈ rndBinSeqs.{u}, ∀ w ∈ poset.P, poset.Le w q →
    rndForcesSeq M κ π α w s →
    ∃ A ∈ ran Φ, ∃ ks ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}, ks = ZFSet.pair k s ∧
      ZFSet.pair ks A ∈ Φ ∧ ∃ u ∈ A, poset.Compat w u

/-- Branch 2 of the null-code avoidance dense set: `q` refutes either downward closure or the
level-`n` density bound `k * 2^n ≤ (k + 1) * |level_n(c k)|`. -/
private def rndNullAvoidB2 (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ : ZFSet.{u}) (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (Φ q : ZFSet.{u}) : Prop :=
  let poset := randomPoset M κ hκM hωκ
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let PowB := TransitiveModel.powersetIn M rndBinSeqs.{u}
  ∃ k ∈ ZFSet.omega.{u},
    (∃ s ∈ rndBinSeqs.{u}, ∃ t ∈ rndBinSeqs.{u}, t ⊆ s ∧
      (∃ A ∈ ran Φ, ∃ ks ∈ Dom, ks = ZFSet.pair k s ∧ ZFSet.pair ks A ∈ Φ ∧
        ∃ u ∈ A, poset.Le q u) ∧
      (∀ A ∈ ran Φ, ∀ kt ∈ Dom, kt = ZFSet.pair k t → ZFSet.pair kt A ∈ Φ →
        ∀ u ∈ A, ¬ poset.Compat q u)) ∨
    (∃ n ∈ ZFSet.omega.{u}, ∃ S ∈ PowB,
      (∀ s ∈ rndBinSeqs.{u}, dom s = n →
        (s ∈ S ∧ ∃ A ∈ ran Φ, ∃ ks ∈ Dom, ks = ZFSet.pair k s ∧ ZFSet.pair ks A ∈ Φ ∧
          ∃ u ∈ A, poset.Le q u) ∨
        (s ∉ S ∧ ∀ A ∈ ran Φ, ∀ ks ∈ Dom, ks = ZFSet.pair k s → ZFSet.pair ks A ∈ Φ →
          ∀ u ∈ A, ¬ poset.Compat q u)) ∧
      ¬ rndComplInj M ZFSet.omega.{u} (insert k k) n S)

/-- Helper: `PureDelta0` helper for `∃ A ∈ ran Φ, ∃ ks ∈ Dom, ks = pair k s ∧ pair ks A ∈ Φ ∧ ...`
with `u ∈ A` deciding `poset.Le q u` vs `poset.Compat q u`. -/
private theorem rndNullAvoid_dense_mem {κ π α Φ : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) (hπM : π ∈ M) (hαM : α ∈ M) (hΦM : Φ ∈ M) :
    ZFSet.sep (fun q => rndNullAvoidB1 M κ hκM hωκ π α Φ q ∨
      rndNullAvoidB2 M κ hκM hωκ Φ q) (randomPoset M κ hκM hωκ).P ∈ M := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h0M : zfNat.{u} 0 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 0)
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let κW := ZFSet.prod κ ZFSet.omega.{u}
  let ZSet := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let FSet := TransitiveModel.powersetIn M (ZFSet.prod ZSet rndBinSeqs.{u})
  have hESetM : ESet ∈ M := TransitiveModel.funsIn_mem hW hκM
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem hW hB
  have hκWM : κW ∈ M := TransitiveModel.prod_mem hκM hW
  have hFSetM : FSet ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hDomM hB)
  -- `rndNullAvoidB1` is `Definable1 M`.
  have hB1Def : Definable1 M (fun q => rndNullAvoidB1 M κ hκM hωκ π α Φ q) := by
    -- Env for `hRaw1`:
    -- `0=q, 1=ω, 2=B, 3=P, 4=le, 5=ESet, 6=TSet, 7=2, 8=κW, 9=α, 10=κ, 11=π, 12=1, 13=0, 14=Φ,
    -- 15=Dom`
    -- Inside `bex 1 (k), ball 3 (s), ball 5 (w)` (depth 3: `w=0, s=1, k=2, old i=i+3`):
    let fSeq : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ e_w ∈ ρ 8, ∃ T_w ∈ ρ 9, ρ 0 = ZFSet.pair e_w T_w ∧
          ∀ m ∈ dom (ρ 1), ∀ b ∈ ρ 10, ZFSet.pair m b ∈ ρ 1 →
            ∃ i ∈ ρ 4, ∃ pa ∈ ρ 11, pa = ZFSet.pair (ρ 12) m ∧
              ∃ x ∈ ρ 13, ZFSet.pair pa x ∈ ρ 14 ∧ ZFSet.pair i x ∈ e_w ∧
                (b = ρ 15 → ∀ t ∈ T_w, ZFSet.pair i (ρ 16) ∉ t) ∧
                (b = ρ 16 → ∀ t ∈ T_w, ZFSet.pair i (ρ 15) ∉ t)) :=
      PureDelta0.bex 8 (PureDelta0.bex 10 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball_dom 3 (PureDelta0.ball 13 ((PureDelta0.pair_mem 1 0 5).imp
          (PureDelta0.bex 8 (PureDelta0.bex 16 ((PureDelta0.isPair 18 3 0).and
            (PureDelta0.bex 19 ((PureDelta0.pair_mem 1 0 21).and ((PureDelta0.pair_mem 2 0 6).and
              (((PureDelta0.eq 3 22).imp (PureDelta0.ball 5 (PureDelta0.pair_mem 3 24 0).not)).and
               ((PureDelta0.eq 3 23).imp (PureDelta0.ball 5 (PureDelta0.pair_mem 3 23
                 0).not))))))))))))))
    let exCompat : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ A ∈ ran (ρ 17), ∃ ks ∈ ρ 18, ks = ZFSet.pair (ρ 2) (ρ 1) ∧ ZFSet.pair ks A ∈ ρ 17 ∧
          ∃ u ∈ A, ∃ r ∈ ρ 6, ZFSet.pair r (ρ 0) ∈ ρ 7 ∧ ZFSet.pair r u ∈ ρ 7) :=
      PureDelta0.bex_ran 17 (PureDelta0.bex 19 ((PureDelta0.isPair 4 3 0).and
        ((PureDelta0.pair_mem 0 1 19).and (PureDelta0.bex 1 (PureDelta0.bex 9
          ((PureDelta0.pair_mem 0 4 11).and (PureDelta0.pair_mem 0 1 11)))))))
    have hRaw1 := PureDelta0.bex 1 (PureDelta0.ball 3 (PureDelta0.ball 5
      ((PureDelta0.pair_mem 0 3 7).imp (fSeq.imp exCompat))))
    have hD1 := hRaw1.toDefinable1 (M := M)
      [ZFSet.omega.{u}, rndBinSeqs.{u}, poset.P, poset.le, ESet, TSet, zfNat.{u} 2, κW, α, κ, π,
        zfNat.{u} 1, zfNat.{u} 0, Φ, Dom]
      (by simp [hW, hB, poset.P_mem, poset.le_mem, hESetM, hTSetM, h2M, hκWM, hαM, hκM, hπM,
        h1M, h0M, hΦM, hDomM])
    exact hD1.of_iff fun _ _ => by
      simp only [rndNullAvoidB1, rndForcesSeq, poset, ESet, TSet, Dom, κW, ForcingPoset.Le,
        ForcingPoset.Compat, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]
  -- `rndNullAvoidB2` is `Definable1 M`.
  have hB2Def : Definable1 M (fun q => rndNullAvoidB2 M κ hκM hωκ Φ q) := by
    -- Env for `hRaw2`:
    -- `0=q, 1=ω, 2=B, 3=Φ, 4=Dom, 5=le, 6=P, 7=TSet, 8=FSet`
    let hasLe (iq ik is_ iΦ iDom ile : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ A ∈ ran (ρ iΦ), ∃ ks ∈ ρ iDom, ks = ZFSet.pair (ρ ik) (ρ is_) ∧ ZFSet.pair ks A ∈ ρ iΦ ∧
          ∃ u ∈ A, ZFSet.pair (ρ iq) u ∈ ρ ile) :=
      PureDelta0.bex_ran iΦ (PureDelta0.bex (iDom + 1) ((PureDelta0.isPair (ik + 2) (is_ + 2) 0).and
        ((PureDelta0.pair_mem 0 1 (iΦ + 2)).and
          (PureDelta0.bex 1 (PureDelta0.pair_mem (iq + 3) 0 (ile + 3))))))
    let allInc (iq ik is_ iΦ iDom iP ile : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ A ∈ ran (ρ iΦ), ∀ ks ∈ ρ iDom, ks = ZFSet.pair (ρ ik) (ρ is_) → ZFSet.pair ks A ∈ ρ iΦ →
          ∀ u ∈ A, ¬ ∃ r ∈ ρ iP, ZFSet.pair r (ρ iq) ∈ ρ ile ∧ ZFSet.pair r u ∈ ρ ile) :=
      PureDelta0.ball_ran iΦ (PureDelta0.ball (iDom + 1) ((PureDelta0.isPair (ik + 2) (is_ + 2)
        0).imp
        ((PureDelta0.pair_mem 0 1 (iΦ + 2)).imp (PureDelta0.ball 1 (PureDelta0.bex (iP + 3)
          ((PureDelta0.pair_mem 0 (iq + 4) (ile + 4)).and
            (PureDelta0.pair_mem 0 1 (ile + 4)))).not))))
    -- Under `bex 1 (k)` (depth 1: `k=0, q=1, ω=2, B=3, Φ=4, Dom=5, le=6, P=7, TSet=8, FSet=9`):
    let partA := PureDelta0.bex 3 (PureDelta0.bex 4 ((PureDelta0.subset 0 1).and
      ((hasLe 3 2 1 6 7 8).and (allInc 3 2 0 6 7 9 8))))
    -- Part B under `bex 1 (k), bex 2 (n), bex 9 (S)` (depth 3: `S=0, n=1, k=2, q=3, ω=4, B=5,
    -- Φ=6, Dom=7, le=8, P=9, TSet=10, FSet=11`):
    -- For `¬ rndComplInj M ω (insert k k) n S`, bind `k1 ∈ ω` with `k1 = insert k k`
    -- (`PureDelta0.isSucc`)!
    let shCompl : ℕ → ℕ := fun i => match i with
      | 0 => 12 | 1 => 8 | 2 => 6 | 3 => 0 | 4 => 2 | _ => 1
    let partB := PureDelta0.bex 2 (PureDelta0.bex 9 ((PureDelta0.ball 5
      ((rnd_pureDelta0_domEq 0 2).imp
        (((PureDelta0.mem 0 1).and (hasLe 4 3 0 7 8 9)).or
         ((PureDelta0.mem 0 1).not.and (allInc 4 3 0 7 8 10 9))))).and
      (PureDelta0.bex 4 ((PureDelta0.isSucc 3 0).and (rnd_pureDelta0_complInj.reindex
        shCompl).not))))
    have hRaw2 := PureDelta0.bex 1 (partA.or partB)
    have hD2 := hRaw2.toDefinable1 (M := M)
      [ZFSet.omega.{u}, rndBinSeqs.{u}, Φ, Dom, poset.le, poset.P, TSet, FSet]
      (by simp [hW, hB, hΦM, hDomM, poset.le_mem, poset.P_mem, hTSetM, hFSetM])
    refine hD2.of_iff fun ρ _ => ?_
    simp only [rndNullAvoidB2, rndComplInj, poset, Dom, TSet, FSet, ZSet, ForcingPoset.Le,
      ForcingPoset.Compat, Function.comp_apply, shCompl, envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun k => and_congr_right fun hkW => or_congr Iff.rfl
      (exists_congr fun n => and_congr_right fun _ => exists_congr fun S =>
        and_congr_right fun _ => and_congr_right fun _ => ?_)
    have hk1W : insert k k ∈ ZFSet.omega.{u} := by
      obtain ⟨kv, rfl⟩ := mem_omega_iff.mp hkW; exact zfNat_mem_omega (kv + 1)
    exact ⟨fun ⟨k1, _, hk1Eq, hNot⟩ => hk1Eq ▸ hNot, fun hNot => ⟨insert k k, hk1W, rfl, hNot⟩⟩
  exact TransitiveModel.sep_mem_of_definable ((hB1Def.or hB2Def).of_iff fun _ _ => Iff.rfl)
    poset.P_mem

/-- Predicate inside `M` characterizing a valid level-`n` finite antichain `F` on `e_I` deciding
`apply Φ (k, s)` for all `s ∈ rndLevel n` whose union tree satisfies the complement-density bound
for `1 - 1 / (8 * m₀ * 2^n)`. -/
private def rndExhaustGoodF (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ : ZFSet.{u}) (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (e_I Φ : ZFSet.{u}) (k m₀ : ℕ) (n F : ZFSet.{u}) : Prop :=
  let poset := randomPoset M κ hκM hωκ
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  let FacB := ZFSet.prod (zfNat.{u} (8 * m₀)) rndBinSeqs.{u}
  let EnumSet := TransitiveModel.powersetIn M (ZFSet.prod ZFSet.omega.{u} poset.P)
  (∀ p₁ ∈ F, ∀ p₂ ∈ F, p₁ ≠ p₂ → ¬ poset.Compat p₁ p₂) ∧
  (∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ EnumSet,
    (∀ p ∈ F, ∃ i ∈ j, ZFSet.pair i p ∈ b) ∧
    (∀ i ∈ j, ∀ p₁ ∈ F, ∀ p₂ ∈ F, ZFSet.pair i p₁ ∈ b → ZFSet.pair i p₂ ∈ b → p₁ = p₂)) ∧
  (∀ p ∈ F, ∃ R ∈ TSet, p = ZFSet.pair e_I R ∧
    ∀ s ∈ rndBinSeqs.{u}, dom s = n →
      (∃ A ∈ ran Φ, ∃ ks ∈ Dom, ks = ZFSet.pair (zfNat.{u} k) s ∧ ZFSet.pair ks A ∈ Φ ∧
        ∃ u ∈ A, poset.Le p u) ∨
      (∀ A ∈ ran Φ, ∀ ks ∈ Dom, ks = ZFSet.pair (zfNat.{u} k) s → ZFSet.pair ks A ∈ Φ →
        ∀ u ∈ A, ¬ poset.Compat p u)) ∧
  ∃ U ∈ TSet, (∀ s ∈ U, ∃ p ∈ F, ∃ R ∈ TSet, p = ZFSet.pair e_I R ∧ s ∈ R) ∧
    (∀ p ∈ F, ∀ R ∈ TSet, p = ZFSet.pair e_I R → ∀ s ∈ R, s ∈ U) ∧
    ∃ Fac ∈ TransitiveModel.powersetIn M FacB,
      (∀ z ∈ Fac, ∃ a ∈ zfNat.{u} (8 * m₀), ∃ s ∈ rndBinSeqs.{u},
        z = ZFSet.pair a s ∧ dom s = n) ∧
      (∀ a ∈ zfNat.{u} (8 * m₀), ∀ s ∈ rndBinSeqs.{u}, dom s = n → ZFSet.pair a s ∈ Fac) ∧
      ∀ L ∈ ZFSet.omega.{u}, rndComplInj M FacB Fac L U

/-- Helper: existence of a finite antichain `F ∈ 𝒫^M(poset.P)` satisfying `rndExhaustGoodF` at
level `n : ℕ`. -/
private theorem rnd_exhaust_goodF_exists {κ e_I Φ : ZFSet.{u}} {k m₀ : ℕ}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) (hm₀Pos : 0 < m₀)
    (he_IF : e_I ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) (hCovI : ZFSet.omega.{u} ⊆ ran e_I)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ)))
    (hΦSupp : ∀ x ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}, ∀ u ∈ apply Φ x,
      ∃ e_u T_u, u = ZFSet.pair e_u T_u ∧ ran e_u ⊆ ran e_I) (n : ℕ) :
    let poset := randomPoset M κ hκM hωκ
    ∃ F ∈ TransitiveModel.powersetIn M poset.P,
      rndExhaustGoodF M κ hκM hωκ e_I Φ k m₀ (zfNat.{u} n) F := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hkM : zfNat.{u} k ∈ M := TransitiveModel.trans hW (zfNat_mem_omega k)
  have h8mM : zfNat.{u} (8 * m₀) ∈ M := TransitiveModel.trans hW (zfNat_mem_omega (8 * m₀))
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  let FacB := ZFSet.prod (zfNat.{u} (8 * m₀)) rndBinSeqs.{u}
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem hW hB
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  have hFacBM : FacB ∈ M := TransitiveModel.prod_mem h8mM hB
  obtain ⟨he_IM, _⟩ := (TransitiveModel.mem_funsIn hW hκM).mp he_IF
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  let Sn := ZFSet.sep (fun p => ∃ R ∈ TSet, p = ZFSet.pair e_I R ∧
    ∀ s ∈ rndBinSeqs.{u}, dom s = zfNat.{u} n →
      (∃ A ∈ ran Φ, ∃ ks ∈ Dom, ks = ZFSet.pair (zfNat.{u} k) s ∧ ZFSet.pair ks A ∈ Φ ∧
        ∃ u ∈ A, poset.Le p u) ∨
      (∀ A ∈ ran Φ, ∀ ks ∈ Dom, ks = ZFSet.pair (zfNat.{u} k) s → ZFSet.pair ks A ∈ Φ →
        ∀ u ∈ A, ¬ poset.Compat p u)) poset.P
  have hSnM : Sn ∈ M := by
    let hasLe := PureDelta0.bex_ran 7 (PureDelta0.bex 9 ((PureDelta0.isPair 11 2 0).and
      ((PureDelta0.pair_mem 0 1 9).and (PureDelta0.bex 1 (PureDelta0.pair_mem 5 0 13)))))
    let allInc := PureDelta0.ball_ran 7 (PureDelta0.ball 9 ((PureDelta0.isPair 11 2 0).imp
      ((PureDelta0.pair_mem 0 1 9).imp (PureDelta0.ball 1 (PureDelta0.bex 14
        ((PureDelta0.pair_mem 0 6 14).and (PureDelta0.pair_mem 0 1 14))).not))))
    have hRaw := PureDelta0.bex 1 ((PureDelta0.isPair 3 0 1).and (PureDelta0.ball 4
      ((rnd_pureDelta0_domEq 0 6).imp (hasLe.or allInc))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TSet, e_I, rndBinSeqs.{u}, zfNat.{u} n, Φ, Dom, zfNat.{u} k, poset.le, poset.P]
      (by simp [hTSetM, he_IM, hB, TransitiveModel.trans hW (zfNat_mem_omega n), hΦM, hDomM,
        hkM, poset.le_mem, poset.P_mem])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [poset, ForcingPoset.Le, ForcingPoset.Compat, envCons_zero, envCons_succ,
        envOfList, List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
  have hSnDense : ∀ R₀ ∈ M, rndIsPrunedTree R₀ → 0 < rndMeas R₀ →
      ∃ R ∈ M, rndIsPrunedTree R ∧ R ⊆ R₀ ∧ 0 < rndMeas R ∧ ZFSet.pair e_I R ∈ Sn := by
    intro R₀ hR₀M hR₀Pr hR₀Pos
    let eV := (Fintype.equivFin (Fin n → Bool)).symm
    obtain ⟨R, hRM, hRPr, hRSub, hRPos, hRDec⟩ := rnd_shrink_decide_fin hκM hωκ hDomM he_IF
      he_IInj hCovI hΦFuns hΦSupp
      (fun i => ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} (eV i)))
      (fun i => ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k,
        (mem_rndLevel (zfNat_mem_omega n)).mp (rndOfFinBool_mem_rndLevel (eV i)) |>
          fun hF => mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, hF⟩⟩)
      R₀ hR₀M hR₀Pr hR₀Pos
    have hRPow : R ∈ TSet := (TransitiveModel.mem_powersetIn hB).mpr ⟨hRM, hRPr.1.1⟩
    have hpP : ZFSet.pair e_I R ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
      ⟨e_I, he_IF, R, hRPow, rfl, he_IInj, hCovI, hRPr, hRPos⟩
    refine ⟨R, hRM, hRPr, hRSub, hRPos,
      ZFSet.mem_sep.mpr ⟨hpP, R, hRPow, rfl, fun s hsB hDom => ?_⟩⟩
    obtain ⟨v, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega n)).mp
      (ZFSet.mem_sep.mpr ⟨hsB, hDom⟩))
    have hks : ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v) ∈ Dom :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hsB⟩
    have hPairΦ := pair_apply_mem (isFunction_of_isFunc hΦFunc)
      ((dom_eq_of_isFunc hΦFunc).symm ▸ hks)
    have hDec := hRDec (eV.symm v)
    simp only [Equiv.apply_symm_apply] at hDec
    rcases hDec with ⟨u, huΦ, huLe⟩ | hInc
    · exact Or.inl ⟨apply Φ _, mem_ran.mpr ⟨_, hPairΦ⟩, _, hks, rfl, hPairΦ, u, huΦ, huLe⟩
    · refine Or.inr fun A _ ks _ hksEq hksA u huA => ?_
      have hAEq : A = apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)) :=
        (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) (hksEq ▸ hksA)).symm
      exact hInc u (hAEq ▸ huA)
  have hδPos : (0 : ℝ) < 1 / ((8 * m₀ : ℝ) * (2 : ℝ) ^ n) := by positivity
  obtain ⟨j, R, hRM, hRPr, hRSn, hRDisj, hUGt⟩ := rnd_exhaustion_on_eI hκM hωκ he_IF he_IInj
    hCovI hSnM ZFSet.sep_subset
    (fun p hp => let ⟨R, _, hEq, _⟩ := (ZFSet.mem_sep.mp hp).2; ⟨R, hEq⟩) hSnDense hδPos
  have hBuildF : ∀ m : ℕ, m ≤ j → ∃ Fm ∈ M, ∃ bm ∈ M,
      (∀ p, p ∈ Fm ↔ ∃ i : Fin j, i.val < m ∧ p = ZFSet.pair e_I (R i)) ∧
      (∀ pr, pr ∈ bm ↔ ∃ i : Fin j, i.val < m ∧
        pr = ZFSet.pair (zfNat.{u} i.val) (ZFSet.pair e_I (R i))) := by
    intro m hm; induction m with
    | zero =>
      exact ⟨∅, TransitiveModel.empty_mem M, ∅, TransitiveModel.empty_mem M,
        fun _ => by simp only [ZFSet.notMem_empty, false_iff, not_exists]; intro i h; omega,
        fun _ => by simp only [ZFSet.notMem_empty, false_iff, not_exists]; intro i h; omega⟩
    | succ m ih =>
      obtain ⟨Fm, hFmM, bm, hbmM, hFm, hbm⟩ := ih (by omega)
      let im : Fin j := ⟨m, hm⟩
      have hpM : ZFSet.pair e_I (R im) ∈ M := TransitiveModel.pair_mem he_IM (hRM im)
      refine ⟨insert (ZFSet.pair e_I (R im)) Fm, TransitiveModel.insert_mem hpM hFmM,
        insert (ZFSet.pair (zfNat.{u} m) (ZFSet.pair e_I (R im))) bm,
        TransitiveModel.insert_mem (TransitiveModel.pair_mem
          (TransitiveModel.trans hW (zfNat_mem_omega m)) hpM) hbmM,
        fun p => ?_, fun pr => ?_⟩
      · rw [ZFSet.mem_insert_iff, hFm]; constructor
        · rintro (rfl | ⟨i, hi, rfl⟩)
          · exact ⟨im, Nat.lt_succ_self m, rfl⟩
          · exact ⟨i, Nat.lt_succ_of_lt hi, rfl⟩
        · rintro ⟨i, hi, rfl⟩; rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h | h
          · exact Or.inr ⟨i, h, rfl⟩
          · left; congr 1; exact congrArg R (Fin.ext h)
      · rw [ZFSet.mem_insert_iff, hbm]; constructor
        · rintro (rfl | ⟨i, hi, rfl⟩)
          · exact ⟨im, Nat.lt_succ_self m, rfl⟩
          · exact ⟨i, Nat.lt_succ_of_lt hi, rfl⟩
        · rintro ⟨i, hi, rfl⟩; rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h | h
          · exact Or.inr ⟨i, h, rfl⟩
          · left; rw [h]; congr 2; exact congrArg R (Fin.ext h)
  obtain ⟨F, hFM, b, hbM, hFMem, hbMem⟩ := hBuildF j le_rfl
  have hFSub : F ⊆ poset.P := fun p hp => by
    obtain ⟨i, _, rfl⟩ := (hFMem p).mp hp; exact ZFSet.sep_subset (hRSn i)
  have hbSub : b ⊆ ZFSet.prod ZFSet.omega.{u} poset.P := fun pr hpr => by
    obtain ⟨i, _, rfl⟩ := (hbMem pr).mp hpr
    exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i.val, ZFSet.sep_subset (hRSn i)⟩
  let U := rndFinUnion R
  have hUM : U ∈ M := rndFinUnion_mem hRM
  have hUSub : U ⊆ rndBinSeqs.{u} := (rndFinUnion_isTree fun i => (hRPr i).1).1
  let Fac := ZFSet.prod (zfNat.{u} (8 * m₀)) (rndLevel (zfNat.{u} n))
  have hFacM : Fac ∈ M := TransitiveModel.prod_mem h8mM (rndLevel_mem (zfNat_mem_omega n))
  refine ⟨F, (TransitiveModel.mem_powersetIn poset.P_mem).mpr ⟨hFM, hFSub⟩,
    fun p₁ hp₁ p₂ hp₂ hne hComp => ?_,
    ⟨zfNat j, zfNat_mem_omega j, b,
      (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hW poset.P_mem)).mpr ⟨hbM, hbSub⟩,
      fun p hp => let ⟨i, _, hEq⟩ := (hFMem p).mp hp
        ⟨zfNat i.val, zfNat_mem_iff.mpr i.isLt, (hbMem _).mpr ⟨i, i.isLt, hEq ▸ rfl⟩⟩,
      fun i _ p₁ _ p₂ _ h1 h2 => by
        obtain ⟨i₁, _, hE1⟩ := (hbMem _).mp h1
        obtain ⟨i₂, _, hE2⟩ := (hbMem _).mp h2
        obtain ⟨hi1, rfl⟩ := ZFSet.pair_inj.mp hE1
        obtain ⟨hi2, rfl⟩ := ZFSet.pair_inj.mp hE2
        have hEqI : i₁ = i₂ := Fin.ext (zfNat_injective (hi1.symm.trans hi2))
        rw [hEqI]⟩,
    fun p hp => let ⟨i, _, hEq⟩ := (hFMem p).mp hp; hEq ▸ (ZFSet.mem_sep.mp (hRSn i)).2,
    U, (TransitiveModel.mem_powersetIn hB).mpr ⟨hUM, hUSub⟩,
    fun s hs => let ⟨i, hi⟩ := mem_rndFinUnion.mp hs
      ⟨ZFSet.pair e_I (R i), (hFMem _).mpr ⟨i, i.isLt, rfl⟩, R i,
        (TransitiveModel.mem_powersetIn hB).mpr ⟨hRM i, (hRPr i).1.1⟩, rfl, hi⟩,
    fun p hp R' _ hpEq s hs => by
      obtain ⟨i, _, hEq⟩ := (hFMem p).mp hp
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hEq.symm.trans hpEq)
      exact mem_rndFinUnion.mpr ⟨i, hs⟩,
    Fac, (TransitiveModel.mem_powersetIn hFacBM).mpr ⟨hFacM, fun z hz =>
      let ⟨a, ha, s, hs, hE⟩ := ZFSet.mem_prod.mp hz
      hE ▸ ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.sep_subset hs⟩⟩,
    fun z hz => let ⟨a, ha, s, hs, hE⟩ := ZFSet.mem_prod.mp hz
      ⟨a, ha, s, (ZFSet.mem_sep.mp hs).1, hE, (ZFSet.mem_sep.mp hs).2⟩,
    fun a ha s hsB hDom => ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_sep.mpr ⟨hsB, hDom⟩⟩,
    fun LW hLW => ?_⟩
  · obtain ⟨i₁, _, rfl⟩ := (hFMem p₁).mp hp₁
    obtain ⟨i₂, _, rfl⟩ := (hFMem p₂).mp hp₂
    have hiNe : i₁ ≠ i₂ := fun h => hne (by rw [h])
    have hPos := (randomPoset_compat_iff hκM hωκ (ZFSet.sep_subset (hRSn i₁))
      (ZFSet.sep_subset (hRSn i₂)) he_IF he_IInj (fun _ h => h) (fun _ h => h)).mp hComp
    rw [rndPullbackTree_self he_IInj (hRPr i₁), rndPullbackTree_self he_IInj (hRPr i₂)] at hPos
    linarith [hRDisj i₁ i₂ hiNe]
  · obtain ⟨L, rfl⟩ := mem_omega_iff.mp hLW
    rw [rndComplInj_exhaust_iff (by omega : 0 < 8 * m₀) hUM]
    have hCast : ((8 * m₀ : ℕ) : ℝ) = (8 * m₀ : ℝ) := by push_cast; rfl
    rw [hCast]
    exact le_trans (le_of_lt hUGt) (rndMeas_le_density U L)

/-- Helper: `rndExhaustGoodF` is `Definable2 M`. -/
private theorem rnd_exhaust_goodF_def {κ e_I Φ : ZFSet.{u}} {k m₀ : ℕ}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) (he_IM : e_I ∈ M) (hΦM : Φ ∈ M) :
    Definable2 M (rndExhaustGoodF M κ hκM hωκ e_I Φ k m₀) := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hkM : zfNat.{u} k ∈ M := TransitiveModel.trans hW (zfNat_mem_omega k)
  have h8mM : zfNat.{u} (8 * m₀) ∈ M := TransitiveModel.trans hW (zfNat_mem_omega (8 * m₀))
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  let FacB := ZFSet.prod (zfNat.{u} (8 * m₀)) rndBinSeqs.{u}
  let ZSet := ZFSet.prod FacB rndBinSeqs.{u}
  let FSet := TransitiveModel.powersetIn M (ZFSet.prod ZSet rndBinSeqs.{u})
  let EnumSet := TransitiveModel.powersetIn M (ZFSet.prod ZFSet.omega.{u} poset.P)
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem hW hB
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  have hFacBM : FacB ∈ M := TransitiveModel.prod_mem h8mM hB
  have hZSetM : ZSet ∈ M := TransitiveModel.prod_mem hFacBM hB
  have hFSetM : FSet ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hZSetM hB)
  have hEnumSetM : EnumSet ∈ M :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hW poset.P_mem)
  let cAnti := PureDelta0.ball 1 (PureDelta0.ball 2 ((PureDelta0.eq 1 0).not.imp
    (PureDelta0.bex 4 ((PureDelta0.pair_mem 0 2 6).and (PureDelta0.pair_mem 0 1 6))).not))
  let cFin := PureDelta0.bex 4 (PureDelta0.bex 6
    ((PureDelta0.ball 3 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 2))).and
     (PureDelta0.ball 1 (PureDelta0.ball 4 (PureDelta0.ball 5
       ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.eq 1 0))))))))
  let hasLe := PureDelta0.bex_ran 12 (PureDelta0.bex 14 ((PureDelta0.isPair 16 2 0).and
    ((PureDelta0.pair_mem 0 1 14).and (PureDelta0.bex 1 (PureDelta0.pair_mem 5 0 9)))))
  let allInc := PureDelta0.ball_ran 12 (PureDelta0.ball 14 ((PureDelta0.isPair 16 2 0).imp
    ((PureDelta0.pair_mem 0 1 14).imp (PureDelta0.ball 1 (PureDelta0.bex 8
      ((PureDelta0.pair_mem 0 6 10).and (PureDelta0.pair_mem 0 1 10))).not))))
  let cDec := PureDelta0.ball 1 (PureDelta0.bex 7 ((PureDelta0.isPair 9 0 1).and
    (PureDelta0.ball 10 ((rnd_pureDelta0_domEq 0 3).imp (hasLe.or allInc)))))
  let shC : ℕ → ℕ := fun i => match i with
    | 0 => 17 | 1 => 18 | 2 => 11 | 3 => 1 | 4 => 0 | _ => 2
  let cU := PureDelta0.bex 6
    ((PureDelta0.ball 0 (PureDelta0.bex 3 (PureDelta0.bex 9 ((PureDelta0.isPair 11 0 1).and
      (PureDelta0.mem 2 0))))).and
     ((PureDelta0.ball 2 (PureDelta0.ball 8 ((PureDelta0.isPair 10 0 1).imp
        (PureDelta0.ball 0 (PureDelta0.mem 0 3))))).and
      (PureDelta0.bex 13
        ((PureDelta0.ball 0 (PureDelta0.bex 16 (PureDelta0.bex 12 ((PureDelta0.isPair 1 0 2).and
          (rnd_pureDelta0_domEq 0 5))))).and
         ((PureDelta0.ball 15 (PureDelta0.ball 11 ((rnd_pureDelta0_domEq 0 4).imp
            (PureDelta0.pair_mem 1 0 2)))).and
          (PureDelta0.ball 6 (rnd_pureDelta0_complInj.reindex shC)))))))
  have hRaw := cAnti.and (cFin.and (cDec.and cU))
  have hD2 := hRaw.toDefinable2 (M := M)
    [poset.P, poset.le, ZFSet.omega.{u}, EnumSet, TSet, e_I, rndBinSeqs.{u}, Φ, Dom, zfNat.{u} k,
      TransitiveModel.powersetIn M FacB, zfNat.{u} (8 * m₀), FSet, ZSet]
    (by simp [poset.P_mem, poset.le_mem, hW, hEnumSetM, hTSetM, he_IM, hB, hΦM, hDomM, hkM,
      TransitiveModel.powersetIn_mem hFacBM, h8mM, hFSetM, hZSetM])
  exact hD2.of_iff fun _ _ => by
    simp only [rndExhaustGoodF, rndComplInj, poset, EnumSet, TSet, Dom, FacB, ZSet, FSet,
      ForcingPoset.Le, ForcingPoset.Compat, Function.comp_apply, shC,
      envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]

/-- Helper: deduplicate a finite sequence `Rraw : Fin m → ZFSet`. -/
private theorem rnd_dedup_fin_seq {m : ℕ} (Rraw : Fin m → ZFSet.{u}) :
    ∃ (j' : ℕ) (R' : Fin j' → ZFSet.{u}),
      (∀ i, ∃ a : Fin m, R' i = Rraw a) ∧
      (∀ a b, a ≠ b → R' a ≠ R' b) ∧
      (∀ a : Fin m, ∃ i : Fin j', R' i = Rraw a) := by
  have hStep : ∀ k : ℕ, k ≤ m → ∃ (j' : ℕ) (R' : Fin j' → ZFSet.{u}),
      (∀ i, ∃ a : Fin m, R' i = Rraw a ∧ a.val < k) ∧
      (∀ a b, a ≠ b → R' a ≠ R' b) ∧
      (∀ a : Fin m, a.val < k → ∃ i : Fin j', R' i = Rraw a) := by
    intro k hk; induction k with
    | zero =>
      exact ⟨0, Fin.elim0, fun i => Fin.elim0 i, fun a => Fin.elim0 a, fun _ h => by omega⟩
    | succ k ih =>
      obtain ⟨j', R', hSub, hInj, hCov⟩ := ih (by omega)
      let ak : Fin m := ⟨k, hk⟩
      by_cases hIn : ∃ i : Fin j', R' i = Rraw ak
      · refine ⟨j', R', fun i => let ⟨a, ha, hlt⟩ := hSub i; ⟨a, ha, Nat.lt_succ_of_lt hlt⟩, hInj,
          fun a ha => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp ha with h | h
        · exact hCov a h
        · have : a = ak := Fin.ext h; rw [this]; exact hIn
      · let R'' : Fin (j' + 1) → ZFSet.{u} := fun i =>
          if h : i.val < j' then R' ⟨i.val, h⟩ else Rraw ak
        refine ⟨j' + 1, R'', fun i => ?_, fun a b hab => ?_, fun a ha => ?_⟩
        · dsimp only [R'']; split_ifs with h
          · obtain ⟨a, ha, hlt⟩ := hSub ⟨i.val, h⟩; exact ⟨a, ha, Nat.lt_succ_of_lt hlt⟩
          · exact ⟨ak, rfl, Nat.lt_succ_self k⟩
        · dsimp only [R'']
          by_cases ha : a.val < j' <;> by_cases hb : b.val < j' <;> simp only [ha, hb, ↓reduceDIte]
          · exact hInj _ _ fun h => hab (Fin.ext (Fin.mk.inj h))
          · exact fun h => hIn ⟨⟨a.val, ha⟩, h⟩
          · exact fun h => hIn ⟨⟨b.val, hb⟩, h.symm⟩
          · exfalso; exact hab (Fin.ext (by omega))
        · rcases Nat.lt_succ_iff_lt_or_eq.mp ha with h | h
          · obtain ⟨i, hi⟩ := hCov a h
            exact ⟨⟨i.val, Nat.lt_succ_of_lt i.isLt⟩, by simp only [R'', i.isLt, ↓reduceDIte, hi]⟩
          · have : a = ak := Fin.ext h
            exact ⟨⟨j', Nat.lt_succ_self j'⟩, by simp only [R'', lt_irrefl, ↓reduceDIte, this]⟩
  obtain ⟨j', R', hSub, hInj, hCov⟩ := hStep m le_rfl
  exact ⟨j', R', fun i => let ⟨a, ha, _⟩ := hSub i; ⟨a, ha⟩, hInj, fun a => hCov a a.isLt⟩

/-- Build inside `M` a sequence `FFun : ω → 𝒫^M(poset.P)` choosing for each level `n` a finite
pairwise-incompatible family `F_n` of conditions `(e_I, R)` deciding `apply Φ (k, s)` for all
`s ∈ rndLevel n`, whose union tree `U_n` has measure `≥ 1 - 1 / (8 * m₀ * 2^n)`. -/
private theorem rnd_build_exhaustion_fun {κ e_I Φ : ZFSet.{u}} {k m₀ : ℕ}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) (hm₀Pos : 0 < m₀)
    (he_IF : e_I ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) (hCovI : ZFSet.omega.{u} ⊆ ran e_I)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ)))
    (hΦSupp : ∀ x ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}, ∀ u ∈ apply Φ x,
      ∃ e_u T_u, u = ZFSet.pair e_u T_u ∧ ran e_u ⊆ ran e_I) :
    let poset := randomPoset M κ hκM hωκ
    ∃ FFun ∈ M, ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M poset.P) FFun ∧
      ∀ n : ℕ,
        let Fn := apply FFun (zfNat.{u} n)
        Fn ⊆ poset.P ∧ poset.IsAntichain Fn ∧
        (∃ (j : ℕ) (R : Fin j → ZFSet.{u}),
          (∀ i, R i ∈ M ∧ rndIsPrunedTree (R i)) ∧
          (∀ a b, a ≠ b → R a ≠ R b) ∧
          (∀ p, p ∈ Fn ↔ ∃ i : Fin j, p = ZFSet.pair e_I (R i)) ∧
          (∀ i, ∀ s ∈ rndLevel (zfNat.{u} n),
            (∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s), poset.Le (ZFSet.pair e_I (R i)) u) ∨
            (∀ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s),
              ¬ poset.Compat (ZFSet.pair e_I (R i)) u)) ∧
          1 - (1 : ℝ) / ((8 * m₀ : ℝ) * (2 : ℝ) ^ n) ≤ rndMeas (rndFinUnion R)) := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let PowP := TransitiveModel.powersetIn M poset.P
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem hW hB
  have hPowPM : PowP ∈ M := TransitiveModel.powersetIn_mem poset.P_mem
  obtain ⟨he_IM, _⟩ := (TransitiveModel.mem_funsIn hW hκM).mp he_IF
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  let GoodF := rndExhaustGoodF M κ hκM hωκ e_I Φ k m₀
  have hGoodEx : ∀ n : ℕ, ∃ F ∈ PowP, GoodF (zfNat.{u} n) F := fun n =>
    rnd_exhaust_goodF_exists hκM hωκ hm₀Pos he_IF he_IInj hCovI hΦFuns hΦSupp n
  have hGoodDef : Definable2 M GoodF := rnd_exhaust_goodF_def hκM hωκ he_IM hΦM
  obtain ⟨γ, hγM, hγOrd, eP, hePM, hePFunc, hePSurj⟩ := TransitiveModel.choice hPowPM
  -- Pick the `eP`-least `F ∈ PowP` satisfying `GoodF n F` for each `n ∈ ω`.
  let FFun := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ F ∈ PowP, pr = ZFSet.pair n F ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ F ∈ eP ∧ GoodF n F ∧
      ∀ ξ' ∈ ξ, ∀ F' ∈ PowP, ZFSet.pair ξ' F' ∈ eP → ¬ GoodF n F')
    (ZFSet.prod ZFSet.omega.{u} PowP)
  have hFFunM : FFun ∈ M := by
    have hT := TransitiveModel.trans (M := M); have hNe := TransitiveModel.nonempty (M := M)
    have hInner : DefinablePred M (fun ρ => ∃ ξ ∈ γ, ZFSet.pair ξ (ρ 0) ∈ eP ∧
        GoodF (ρ 1) (ρ 0) ∧ ∀ ξ' ∈ ξ, ∀ F' ∈ PowP, ZFSet.pair ξ' F' ∈ eP → ¬ GoodF (ρ 1) F') :=
      DefinablePred.bex_const hT hγM
        ((Delta0Pred.pair_mem_const hT hNe hePM 0 1).toDefinable.and
          ((hGoodDef.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
           (DefinablePred.ball hT 0 (DefinablePred.ball_const hT hPowPM
             ((Delta0Pred.pair_mem_const hT hNe hePM 1 0).toDefinable.imp
               (hGoodDef.reindex (fun | 0 => 4 | 1 => 0 | n => n)).not)))))
    have hDef1 : Definable1 M (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ F ∈ PowP, pr = ZFSet.pair n F ∧
        ∃ ξ ∈ γ, ZFSet.pair ξ F ∈ eP ∧ GoodF n F ∧
        ∀ ξ' ∈ ξ, ∀ F' ∈ PowP, ZFSet.pair ξ' F' ∈ eP → ¬ GoodF n F') :=
      (DefinablePred.bex_const hT hW (DefinablePred.bex_const hT hPowPM
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and hInner))).of_iff fun _ _ => Iff.rfl
    exact TransitiveModel.sep_mem_of_definable hDef1 (TransitiveModel.prod_mem hW hPowPM)
  have hFFunFunc : ZFSet.IsFunc ZFSet.omega.{u} PowP FFun := by
    refine ⟨ZFSet.sep_subset, fun nW hnW => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
    let SRk : Set Ordinal.{u} :=
      { rk | ∃ ξ ∈ γ, ZFSet.rank ξ = rk ∧ ∃ F ∈ PowP, ZFSet.pair ξ F ∈ eP ∧ GoodF (zfNat n) F }
    have hNE : SRk.Nonempty := by
      obtain ⟨F, hFP, hG⟩ := hGoodEx n
      obtain ⟨ξ, hξγ, hξF⟩ := hePSurj F hFP
      exact ⟨ZFSet.rank ξ, ξ, hξγ, rfl, F, hFP, hξF, hG⟩
    obtain ⟨ξ, hξγ, hξrk, F, hFP, hξF, hG⟩ := WellFounded.min_mem Ordinal.lt_wf SRk hNE
    have hMin : ∀ ξ' ∈ ξ, ∀ F' ∈ PowP, ZFSet.pair ξ' F' ∈ eP → ¬ GoodF (zfNat n) F' :=
      fun ξ' hξ' F' hF'P hξ'F' hG' =>
        WellFounded.not_lt_min Ordinal.lt_wf SRk
          ⟨ξ', hγOrd.isTransitive ξ hξγ hξ', rfl, F', hF'P, hξ'F', hG'⟩
          (hξrk ▸ ZFSet.rank_lt_of_mem hξ')
    refine ⟨F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hFP⟩,
      zfNat n, zfNat_mem_omega n, F, hFP, rfl, ξ, hξγ, hξF, hG, hMin⟩, fun F' hF' => ?_⟩
    obtain ⟨_, _, _, _, hF'P, hp, ξ', hξ'γ, hξ'F', hG', hMin'⟩ := ZFSet.mem_sep.mp hF'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξγ) with hlt | heq | hgt
    · exact (hMin ξ' hlt F' hF'P hξ'F' hG').elim
    · exact (isFunction_of_isFunc hePFunc).2 ξ F' F (heq ▸ hξ'F') hξF
    · exact (hMin' ξ hgt F hFP hξF hG).elim
  -- Unpack `GoodF (zfNat n) (apply FFun (zfNat n))` for each `n : ℕ`.
  refine ⟨FFun, hFFunM, hFFunFunc, fun n => ?_⟩
  have hPair := pair_apply_mem (isFunction_of_isFunc hFFunFunc)
    ((dom_eq_of_isFunc hFFunFunc).symm ▸ zfNat_mem_omega n)
  obtain ⟨_, _, _, Fn, hFnPow, hEq, _, _, _, ⟨hAnti, ⟨jW, hjW, b, hbE, hbSurj, hbFn⟩, hDec,
    U, hUPow, hU1, hU2, Fac, hFacP, hFac1, hFac2, hUCompl⟩, _⟩ := ZFSet.mem_sep.mp hPair
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  let Fn := apply FFun (zfNat.{u} n)
  change Fn ∈ PowP at hFnPow
  have hFnSub : Fn ⊆ poset.P := ((TransitiveModel.mem_powersetIn poset.P_mem).mp hFnPow).2
  obtain ⟨jv, rfl⟩ := mem_omega_iff.mp hjW
  -- Enumerate the finite set `Fn` without duplicates as `R : Fin j' → ZFSet`.
  let active := open Classical in
    (Finset.univ : Finset (Fin jv)).filter fun i => ∃ p ∈ Fn, ZFSet.pair (zfNat.{u} i.val) p ∈ b
  have hActEx : ∀ i : Fin jv, i ∈ active → ∃ R ∈ M, rndIsPrunedTree R ∧
      ZFSet.pair (zfNat.{u} i.val) (ZFSet.pair e_I R) ∈ b ∧ ZFSet.pair e_I R ∈ Fn := fun i hi => by
    obtain ⟨p, hpFn, hip⟩ := by open Classical in exact (Finset.mem_filter.mp hi).2
    obtain ⟨R, hRPow, rfl, _⟩ := hDec p hpFn
    obtain ⟨_, _, _, _, hEq', _, _, hRPr, _⟩ := (mem_randomPoset_P hκM hωκ).mp (hFnSub hpFn)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq'
    exact ⟨R, ((TransitiveModel.mem_powersetIn hB).mp hRPow).1, hRPr, hip, hpFn⟩
  let eAct := (Fintype.equivFinOfCardEq (Fintype.card_coe active)).symm
  let Rraw (i : Fin active.card) : ZFSet.{u} :=
    Classical.choose (hActEx (eAct i).val (eAct i).property)
  have hRrawSpec : ∀ i : Fin active.card, Rraw i ∈ M ∧ rndIsPrunedTree (Rraw i) ∧
      ZFSet.pair (zfNat.{u} (eAct i).val.val) (ZFSet.pair e_I (Rraw i)) ∈ b ∧
      ZFSet.pair e_I (Rraw i) ∈ Fn :=
        fun i => Classical.choose_spec (hActEx (eAct i).val (eAct i).property)
  obtain ⟨j', R', hR'Sub, hR'Inj, hR'Cov⟩ := rnd_dedup_fin_seq Rraw
  have hFnIff : ∀ p, p ∈ Fn ↔ ∃ i : Fin j', p = ZFSet.pair e_I (R' i) := by
    intro p; constructor
    · intro hp
      obtain ⟨iW, hiW, hip⟩ := hbSurj p hp
      obtain ⟨iv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega jv) hiW)
      have hiv : iv < jv := zfNat_mem_iff.mp hiW
      have hiAct : (⟨iv, hiv⟩ : Fin jv) ∈ active := by
        open Classical in exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, p, hp, hip⟩
      let idx := eAct.symm ⟨⟨iv, hiv⟩, hiAct⟩
      obtain ⟨i, hiEq⟩ := hR'Cov idx
      have hSpec := hRrawSpec idx
      simp only [idx, Equiv.apply_symm_apply] at hSpec
      exact ⟨i, (hbFn (zfNat iv) hiW p hp _ hSpec.2.2.2 hip hSpec.2.2.1).trans (by rw [hiEq])⟩
    · rintro ⟨i, rfl⟩
      obtain ⟨a, ha⟩ := hR'Sub i; exact ha ▸ (hRrawSpec a).2.2.2
  have hUEq : U = rndFinUnion R' := by
    ext s; constructor
    · intro hsU
      obtain ⟨p, hpFn, R, _, hpEq, hsR⟩ := hU1 s hsU
      obtain ⟨i, hiEq⟩ := (hFnIff p).mp hpFn
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hiEq.symm.trans hpEq)
      exact mem_rndFinUnion.mpr ⟨i, hsR⟩
    · intro hsU
      obtain ⟨i, hi⟩ := mem_rndFinUnion.mp hsU
      obtain ⟨a, ha⟩ := hR'Sub i
      exact hU2 _ ((hFnIff _).mpr ⟨i, rfl⟩) (R' i)
        ((TransitiveModel.mem_powersetIn hB).mpr ⟨ha ▸ (hRrawSpec a).1, ha ▸ (hRrawSpec a).2.1.1.1⟩)
        rfl s hi
  have hFacEq : Fac = ZFSet.prod (zfNat.{u} (8 * m₀)) (rndLevel (zfNat.{u} n)) := by
    ext z; rw [ZFSet.mem_prod]; constructor
    · intro hz
      obtain ⟨a, ha, s, hsB, rfl, hDom⟩ := hFac1 z hz
      exact ⟨a, ha, s, ZFSet.mem_sep.mpr ⟨hsB, hDom⟩, rfl⟩
    · rintro ⟨a, ha, s, hsL, rfl⟩
      exact hFac2 a ha s (ZFSet.mem_sep.mp hsL).1 (ZFSet.mem_sep.mp hsL).2
  refine ⟨hFnSub, ⟨hFnSub, hAnti⟩, j', R',
    fun i => let ⟨a, ha⟩ := hR'Sub i; ⟨ha ▸ (hRrawSpec a).1, ha ▸ (hRrawSpec a).2.1⟩,
    hR'Inj, hFnIff, fun i s hsL => ?_, le_rndMeas_iff.mpr fun L => ?_⟩
  · obtain ⟨hsB, hDom⟩ := ZFSet.mem_sep.mp hsL
    have hpFn : ZFSet.pair e_I (R' i) ∈ Fn := (hFnIff _).mpr ⟨i, rfl⟩
    obtain ⟨R'', _, hEq, hAll⟩ := hDec _ hpFn
    obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hks : ZFSet.pair (zfNat.{u} k) s ∈ Dom := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hsB⟩
    have hPairΦ :=
      pair_apply_mem (isFunction_of_isFunc hΦFunc) ((dom_eq_of_isFunc hΦFunc).symm ▸ hks)
    rcases hAll s hsB hDom with ⟨A, _, ks, _, hksEq, hksA, u, huA, huLe⟩ | hInc
    · have hAEq : A = apply Φ (ZFSet.pair (zfNat.{u} k) s) :=
        (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) (hksEq ▸ hksA)).symm
      exact Or.inl ⟨u, hAEq ▸ huA, huLe⟩
    · exact Or.inr fun u huΦ => hInc (apply Φ _) (mem_ran.mpr ⟨_, hPairΦ⟩) _ hks rfl hPairΦ u huΦ
  · have hUM : U ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hUPow).1
    have hL := hUCompl (zfNat L) (zfNat_mem_omega L)
    rw [hFacEq, hUEq] at hL
    have hR := (rndComplInj_exhaust_iff (by omega : 0 < 8 * m₀) (hUEq ▸ hUM)).mp hL
    have hCast : ((8 * m₀ : ℕ) : ℝ) = (8 * m₀ : ℝ) := by push_cast; rfl
    rwa [hCast] at hR

/-- Helper: geometric-sum bound `∑ m : Fin N, 1 / ((8 * m₀) * 2^m) ≤ 1 / (4 * m₀)`. -/
private theorem rnd_exhaust_err_sum_le (m₀ N : ℕ) (hm₀ : 0 < m₀) :
    ∑ m : Fin N, (1 : ℝ) / ((8 * m₀ : ℝ) * (2 : ℝ) ^ m.val) ≤ 1 / (4 * (m₀ : ℝ)) := by
  have hFactor : ∀ m : Fin N, (1 : ℝ) / ((8 * m₀ : ℝ) * (2 : ℝ) ^ m.val) =
      (1 / (8 * (m₀ : ℝ))) * (1 / (2 : ℝ) ^ m.val) := fun m => by ring
  simp_rw [hFactor, ← Finset.mul_sum]
  have hGeom : ∑ m : Fin N, (1 : ℝ) / (2 : ℝ) ^ m.val ≤ 2 := by
    cases N with
    | zero => rw [Fin.sum_univ_zero]; norm_num
    | succ N =>
      have hInd : ∀ k : ℕ, ∑ m : Fin (k + 1), (1 : ℝ) / (2 : ℝ) ^ m.val =
          2 - 1 / (2 : ℝ) ^ k := by
        intro k; induction k with
        | zero => simp; norm_num
        | succ k ihk =>
          rw [Fin.sum_univ_castSucc]
          simp only [Fin.val_castSucc, Fin.val_last]
          rw [ihk, pow_succ]
          have hPos : (2 : ℝ) ^ k ≠ 0 := by positivity
          field_simp; ring
      rw [hInd N]
      have : (0 : ℝ) ≤ 1 / (2 : ℝ) ^ N := by positivity
      linarith
  have hPos : (0 : ℝ) ≤ 1 / (8 * (m₀ : ℝ)) := by positivity
  calc (1 / (8 * (m₀ : ℝ))) * ∑ m : Fin N, (1 : ℝ) / (2 : ℝ) ^ m.val
      ≤ (1 / (8 * (m₀ : ℝ))) * 2 := mul_le_mul_of_nonneg_left hGeom hPos
    _ = 1 / (4 * (m₀ : ℝ)) := by ring

/-- Helper: if a condition `qa ≤ (e_I, R_n)` avoids `rndNullAvoidB2` and `R_n` decides all
level-`n` sequences for `apply Φ (k, ·)`, then the accepted pattern set `Ptop` has size at least
`k * 2^n / (k + 1)`. -/
private theorem rnd_avoid_nullCode_ptop_card {κ e_I Φ qa Rn : ZFSet.{u}} {k n : ℕ}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ)))
    (hqaLeRn : (randomPoset M κ hκM hωκ).Le qa (ZFSet.pair e_I Rn))
    (hNotB2 : ¬ rndNullAvoidB2 M κ hκM hωκ Φ qa)
    (hRDec : ∀ s ∈ rndLevel (zfNat.{u} n),
      (∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s),
        (randomPoset M κ hκM hωκ).Le (ZFSet.pair e_I Rn) u) ∨
      (∀ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s),
        ¬ (randomPoset M κ hκM hωκ).Compat (ZFSet.pair e_I Rn) u)) :
    let poset := randomPoset M κ hκM hωκ
    let Ptop : Finset (Fin n → Bool) := open Classical in
      Finset.univ.filter fun v =>
        ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)),
          poset.Le (ZFSet.pair e_I Rn) u
    k * 2 ^ n ≤ (k + 1) * Ptop.card := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem hW hB
  obtain ⟨_, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  let Ptop : Finset (Fin n → Bool) := open Classical in
    Finset.univ.filter fun v =>
      ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)),
        poset.Le (ZFSet.pair e_I Rn) u
  let S_top := rndCylTree.{u} (fun i : Fin n => i.val) Ptop ∩ rndLevel (zfNat.{u} n)
  have hSTopM : S_top ∈ M :=
    TransitiveModel.inter_mem (rndCylTree_mem _ _) (rndLevel_mem (zfNat_mem_omega n))
  have hSTopLev : rndLevelSet S_top n = Ptop := by
    ext v; rw [mem_rndLevelSet]; simp only [S_top, ZFSet.mem_inter, rndOfFinBool_mem_rndLevel,
      and_true]; unfold rndCylTree; rw [ZFSet.mem_sep]
    have hvB : rndOfFinBool.{u} v ∈ rndBinSeqs.{u} :=
      ZFSet.sep_subset (rndOfFinBool_mem_rndLevel v)
    have hAllD : ∀ r : Fin n, zfNat.{u} r.val ∈ dom (rndOfFinBool.{u} v) := fun r =>
      (dom_eq_of_isFunc (rndOfFinBool_isFunc v)).symm ▸ zfNat_mem_iff.mpr r.isLt
    simp only [hvB, hAllD, true_and, implies_true, true_implies]
    constructor
    · rintro ⟨w, hwP, hwV⟩
      have hEq : v = w := funext fun r => by
        obtain ⟨j', hj', hb⟩ := (pair_mem_rndOfFinBool_iff v _ _).mp (hwV r)
        have hEqj : j' = r := Fin.ext (zfNat_injective hj').symm
        subst hEqj
        cases h1 : v j' <;> cases h2 : w j'
        · rfl
        · simp only [h1, h2, Bool.false_eq_true, ↓reduceIte] at hb
          exact (zfNat_zero_ne_zfNat_one hb.symm).elim
        · simp only [h1, h2, Bool.false_eq_true, ↓reduceIte] at hb
          exact (zfNat_zero_ne_zfNat_one hb).elim
        · rfl
      exact hEq ▸ hwP
    · intro hvP; refine ⟨v, hvP, fun r => (pair_mem_rndOfFinBool_iff v _ _).mpr ⟨r, rfl, ?_⟩⟩
      cases v r <;> rfl
  have hComplOk : rndComplInj M ZFSet.omega.{u} (insert (zfNat.{u} k) (zfNat.{u} k))
      (zfNat.{u} n) S_top := by
    by_contra hNotOk
    refine hNotB2 ⟨zfNat k, zfNat_mem_omega k, Or.inr ⟨zfNat n, zfNat_mem_omega n, S_top,
      (TransitiveModel.mem_powersetIn hB).mpr ⟨hSTopM, fun _ h =>
        ZFSet.sep_subset (ZFSet.mem_inter.mp h).2⟩, fun s hsB hDom => ?_, hNotOk⟩⟩
    obtain ⟨v, rfl⟩ := exists_rndOfFinBool
      ((mem_rndLevel (zfNat_mem_omega n)).mp (ZFSet.mem_sep.mpr ⟨hsB, hDom⟩))
    have hks : ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v) ∈ Dom :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hsB⟩
    have hPairΦ := pair_apply_mem (isFunction_of_isFunc hΦFunc)
      ((dom_eq_of_isFunc hΦFunc).symm ▸ hks)
    by_cases hvP : v ∈ Ptop
    · left
      have hsIn : rndOfFinBool.{u} v ∈ S_top := mem_rndLevelSet.mp (hSTopLev.symm ▸ hvP)
      obtain ⟨u, huΦ, huLe⟩ := by classical exact (Finset.mem_filter.mp hvP).2
      exact ⟨hsIn, apply Φ _, mem_ran.mpr ⟨_, hPairΦ⟩, _, hks, rfl, hPairΦ, u, huΦ,
        poset.le_trans hqaLeRn huLe⟩
    · right
      have hsOut : rndOfFinBool.{u} v ∉ S_top :=
        fun h => hvP (hSTopLev ▸ mem_rndLevelSet.mpr h)
      refine ⟨hsOut, fun A _ ks _ hksEq hksA u huA hComp => ?_⟩
      have hAEq : A = apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)) :=
        (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) (hksEq ▸ hksA)).symm
      rcases hRDec (rndOfFinBool.{u} v) (rndOfFinBool_mem_rndLevel v) with ⟨u', hu'Φ, hu'Le⟩ | hInc
      · exact hvP (by classical exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, u', hu'Φ, hu'Le⟩)
      · obtain ⟨w, hwP, hwqa, hwu⟩ := hComp
        exact hInc u (hAEq ▸ huA) ⟨w, hwP, poset.le_trans hwqa hqaLeRn, hwu⟩
  have hNat := (rndComplInj_null_iff TransitiveModel.omega_mem
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1))) hSTopM).mp hComplOk
  rwa [hSTopLev] at hNat

/-- Helper: the empty tree has measure zero. -/
private theorem rndMeas_empty : rndMeas (∅ : ZFSet.{u}) = 0 := by
  have he0 : rndDensity (∅ : ZFSet.{u}) 0 = 0 := by
    unfold rndDensity rndLevelSet
    simp only [ZFSet.notMem_empty, Finset.filter_false, Finset.card_empty,
      Nat.cast_zero, zero_div]
  linarith [rndMeas_le_density ∅ 0, rndMeas_nonneg (∅ : ZFSet.{u})]

/-- Helper: arithmetic bound `|(Finset.univ \ Ptop)| / 2^n ≤ 1 / (k + 1)` from
`k * 2^n ≤ (k + 1) * Ptop.card`. -/
private theorem rnd_avoid_nullCode_pbad_frac {k n : ℕ} {Ptop : Finset (Fin n → Bool)}
    (hCard : k * 2 ^ n ≤ (k + 1) * Ptop.card) :
    (((Finset.univ \ Ptop).card : ℝ) / (2 : ℝ) ^ n) ≤ 1 / ((k : ℝ) + 1) := by
  have hCardLe : Ptop.card ≤ 2 ^ n := by
    calc Ptop.card ≤ (Finset.univ : Finset (Fin n → Bool)).card :=
          Finset.card_le_card (Finset.subset_univ _)
      _ = 2 ^ n := by
          simp only [Finset.card_univ, Fintype.card_pi, Fintype.card_bool,
            Finset.prod_const, Fintype.card_fin]
  have hPbadCard : (Finset.univ \ Ptop).card = 2 ^ n - Ptop.card := by
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ,
      Fintype.card_pi, Fintype.card_bool, Finset.prod_const, Finset.card_univ,
      Fintype.card_fin]
  have hNat : (k + 1) * (Finset.univ \ Ptop).card ≤ 2 ^ n := by
    rw [hPbadCard]
    have hSplit : (k + 1) * (2 ^ n - Ptop.card) + (k + 1) * Ptop.card = k * 2 ^ n + 2 ^ n := by
      rw [← Nat.mul_add, Nat.sub_add_cancel hCardLe, Nat.add_mul, one_mul]
    omega
  have hR : (((k + 1) * (Finset.univ \ Ptop).card : ℕ) : ℝ) ≤ ((2 ^ n : ℕ) : ℝ) := by
    exact_mod_cast hNat
  push_cast at hR
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  linarith

/-- Helper: covering inequality `rndMeas (S₀ ∩ PullW) ≤ rndMeas (S₀ ∩ PullW ∩ Cyl Ptop) +
rndMeas (PullW ∩ Cyl (univ \ Ptop))`. -/
private theorem rnd_avoid_nullCode_split_cyl {S₀ PullW : ZFSet.{u}} {n : ℕ}
    (hS₀Tree : rndIsTree S₀) (hPullTree : rndIsTree PullW)
    (idxN : Fin n → ℕ) (Ptop : Finset (Fin n → Bool)) :
    rndMeas (S₀ ∩ PullW) ≤
      rndMeas (S₀ ∩ PullW ∩ rndCylTree idxN Ptop) +
      rndMeas (PullW ∩ rndCylTree idxN (Finset.univ \ Ptop)) := by
  let L₀ := Finset.univ.sup (fun r : Fin n => idxN r + 1)
  have hSTree := rndIsTree_inter hS₀Tree hPullTree
  have hEvCov : ∀ L ≥ L₀, rndLevelSet (S₀ ∩ PullW) L ⊆
      rndLevelSet ((S₀ ∩ PullW ∩ rndCylTree idxN Ptop) ∪
        (PullW ∩ rndCylTree idxN (Finset.univ \ Ptop))) L := by
    intro L hL v hv
    obtain ⟨hvS, hvP⟩ := ZFSet.mem_inter.mp (mem_rndLevelSet.mp hv)
    have hLtN : ∀ r : Fin n, idxN r < L := fun r => by
      have : idxN r + 1 ≤ L₀ :=
        Finset.le_sup (f := fun r : Fin n => idxN r + 1) (Finset.mem_univ r)
      omega
    let wv : Fin n → Bool := fun r => v ⟨idxN r, hLtN r⟩
    refine mem_rndLevelSet.mpr (ZFSet.mem_union.mpr ?_)
    by_cases hwv : wv ∈ Ptop
    · left
      refine ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr ⟨hvS, hvP⟩, ZFSet.mem_sep.mpr
        ⟨ZFSet.sep_subset (rndOfFinBool_mem_rndLevel v), fun _ => ⟨wv, hwv, fun r => ?_⟩⟩⟩
      refine (pair_mem_rndOfFinBool_iff v _ _).mpr ⟨⟨idxN r, hLtN r⟩, rfl, ?_⟩
      cases h : wv r <;> simp only [wv, h, Bool.false_eq_true, ↓reduceIte]
      · rfl
    · right
      refine ZFSet.mem_inter.mpr ⟨hvP, ZFSet.mem_sep.mpr
        ⟨ZFSet.sep_subset (rndOfFinBool_mem_rndLevel v), fun _ =>
          ⟨wv, Finset.mem_sdiff.mpr ⟨Finset.mem_univ _, hwv⟩, fun r => ?_⟩⟩⟩
      refine (pair_mem_rndOfFinBool_iff v _ _).mpr ⟨⟨idxN r, hLtN r⟩, rfl, ?_⟩
      cases h : wv r <;> simp only [wv, h, Bool.false_eq_true, ↓reduceIte]
      · rfl
  have hCovLe := rndMeas_le_of_eventually_level_sub
    (rndIsTree_union (rndIsTree_inter hSTree (rndCylTree_isTree idxN Ptop))
      (rndIsTree_inter hPullTree (rndCylTree_isTree idxN (Finset.univ \ Ptop)))) hEvCov
  have hAddLe := rndMeas_union_le_add
    (rndIsTree_inter hSTree (rndCylTree_isTree idxN Ptop))
    (rndIsTree_inter hPullTree (rndCylTree_isTree idxN (Finset.univ \ Ptop)))
  linarith

/-- Helper: single-cell measure bound `rndMeas (S₀ ∩ PullW) ≤ rndMeas (S₀ ∩ PullW ∩ FinG) +
rndMeas W / (k + 1)` in `rnd_avoid_nullCode_level_meas`. -/
private theorem rnd_avoid_nullCode_term_le {κ e₀ T₀ e_I e Φ W PullW : ZFSet.{u}} {k n : ℕ}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hp₀ : ZFSet.pair e₀ T₀ ∈ (randomPoset M κ hκM hωκ).P)
    (he_IF : e_I ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) (hCovI : ZFSet.omega.{u} ⊆ ran e_I)
    (heF : e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (heInj : IsInjection ZFSet.omega.{u} κ e)
    (hRan0 : ran e₀ ⊆ ran e) (hRanI : ran e_I ⊆ ran e)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ)))
    (hNoB2 : ∀ q ∈ (randomPoset M κ hκM hωκ).P,
      (randomPoset M κ hκM hωκ).Le q (ZFSet.pair e₀ T₀) → ¬ rndNullAvoidB2 M κ hκM hωκ Φ q)
    (idx : (m : ℕ) → Fin m → ℕ)
    (hIdxInj : ∀ m, Function.Injective (idx m))
    (hIdxDisj : ∀ m (r : Fin m), apply e (zfNat.{u} (idx m r)) ∉ ran e_I)
    (hIdxCompat : ∀ m m' (hmm : m ≤ m') (r : Fin m),
      idx m r = idx m' ⟨r.val, lt_of_lt_of_le r.isLt hmm⟩)
    (j : ℕ → ℕ) (R : (m : ℕ) → Fin (j m) → ZFSet.{u})
    (hRM : ∀ m i, R m i ∈ M) (hRPr : ∀ m i, rndIsPrunedTree (R m i))
    (hRPos : ∀ m i, 0 < rndMeas (R m i))
    (hRDec : ∀ m i, ∀ s ∈ rndLevel (zfNat.{u} m),
      (∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s),
        (randomPoset M κ hκM hωκ).Le (ZFSet.pair e_I (R m i)) u) ∨
      (∀ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s),
        ¬ (randomPoset M κ hκM hωκ).Compat (ZFSet.pair e_I (R m i)) u))
    (σ : (m : Fin (n + 1)) → Fin (j m.val))
    (hWM : W ∈ M) (hWTree : rndIsTree W)
    (hWSubR : ∀ m : Fin (n + 1), W ⊆ R m.val (σ m))
    (hPullDef : PullW = if 0 < rndMeas W then rndPullbackTree e_I e (rndPrune W) else ∅) :
    let poset := randomPoset M κ hκM hωκ
    let S₀ := rndPullbackTree e₀ e T₀
    let Pat (m : ℕ) (i : Fin (j m)) : Finset (Fin m → Bool) := open Classical in
      Finset.univ.filter fun v =>
        ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)),
          poset.Le (ZFSet.pair e_I (R m i)) u
    let G (m : ℕ) : ZFSet.{u} :=
      rndFinUnion fun i : Fin (j m) => rndPullbackTree e_I e (R m i) ∩ rndCylTree (idx m) (Pat m i)
    rndMeas (S₀ ∩ PullW) ≤
      rndMeas (S₀ ∩ PullW ∩ rndFinInter S₀ G (n + 1)) + rndMeas W * ((1 : ℝ) / ((k : ℝ) + 1)) := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem hW hB
  obtain ⟨_, he₀F, _, hT₀P, h0Eq, he₀Inj, hCov₀, hPr₀, _⟩ := (mem_randomPoset_P hκM hωκ).mp hp₀
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0Eq
  have he₀M : e₀ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₀F).1
  have hT₀M : T₀ ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hT₀P).1
  have he_IM : e_I ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he_IF).1
  have heM : e ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp heF).1
  obtain ⟨_, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  let S₀ := rndPullbackTree e₀ e T₀
  have hS₀M : S₀ ∈ M := rndPullbackTree_mem he₀M heM hT₀M
  have hS₀Pr : rndIsPrunedTree S₀ := rndPullbackTree_isPrunedTree he₀Inj heInj hPr₀
  let Pat (m : ℕ) (i : Fin (j m)) : Finset (Fin m → Bool) := open Classical in
    Finset.univ.filter fun v =>
      ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)),
        poset.Le (ZFSet.pair e_I (R m i)) u
  let G (m : ℕ) : ZFSet.{u} :=
    rndFinUnion fun i : Fin (j m) => rndPullbackTree e_I e (R m i) ∩ rndCylTree (idx m) (Pat m i)
  have hGTree : ∀ m, rndIsTree (G m) := fun m => rndFinUnion_isTree fun i =>
    rndIsTree_inter (rndPullbackTree_isPrunedTree he_IInj heInj (hRPr m i)).1
      (rndCylTree_isTree (idx m) (Pat m i))
  let FinG := rndFinInter S₀ G (n + 1)
  have hFinGTree : rndIsTree FinG := rndFinInter_isTree hS₀Pr.1 hGTree (n + 1)
  have hPullTree : rndIsTree PullW := by
    rw [hPullDef]; split_ifs with h
    · exact (rndPullbackTree_isPrunedTree he_IInj heInj (rndPrune_isPrunedTree_of_pos hWTree h)).1
    · exact ⟨fun _ hx => (ZFSet.notMem_empty _ hx).elim, fun _ hx => (ZFSet.notMem_empty _ hx).elim⟩
  have hPullMeas : rndMeas PullW = rndMeas W := by
    rw [hPullDef]; split_ifs with h
    · rw [rndMeas_rndPullbackTree he_IInj heInj hRanI (rndPrune_isPrunedTree_of_pos hWTree h),
        rndMeas_rndPrune hWTree]
    · have h0 : rndMeas W = 0 := le_antisymm (not_lt.mp h) (rndMeas_nonneg _)
      rw [h0, rndMeas_empty]
  by_cases hPos : 0 < rndMeas (S₀ ∩ PullW)
  · have hWPos : 0 < rndMeas W := by
      have h1 := lt_of_lt_of_le hPos (rndMeas_mono fun s hs => (ZFSet.mem_inter.mp hs).2)
      rwa [hPullMeas] at h1
    have hPullEq : PullW = rndPullbackTree e_I e (rndPrune W) := by
      simp only [hPullDef, hWPos, ↓reduceIte]
    have hWpPr : rndIsPrunedTree (rndPrune W) := rndPrune_isPrunedTree_of_pos hWTree hWPos
    have hWpM : rndPrune W ∈ M := rndPrune_mem hWM
    let Qa := rndPrune (S₀ ∩ PullW)
    have hSTree := rndIsTree_inter hS₀Pr.1 hPullTree
    have hQaM : Qa ∈ M := rndPrune_mem (TransitiveModel.inter_mem hS₀M
      (hPullEq ▸ rndPullbackTree_mem he_IM heM hWpM))
    have hQaPr : rndIsPrunedTree Qa := rndPrune_isPrunedTree_of_pos hSTree hPos
    have hQaPos : 0 < rndMeas Qa := (rndMeas_rndPrune hSTree).symm ▸ hPos
    have hqaP : ZFSet.pair e Qa ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
      ⟨e, heF, Qa, (TransitiveModel.mem_powersetIn hB).mpr ⟨hQaM, hQaPr.1.1⟩, rfl,
       heInj, fun x hx => hRan0 (hCov₀ hx), hQaPr, hQaPos⟩
    have hqaLe0 : poset.Le (ZFSet.pair e Qa) (ZFSet.pair e₀ T₀) :=
      (randomPoset_le_iff hκM hωκ).mpr ⟨hqaP, hp₀, hRan0, fun s hs =>
        (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).1⟩
    have hqaLeR : ∀ m : Fin (n + 1),
        poset.Le (ZFSet.pair e Qa) (ZFSet.pair e_I (R m.val (σ m))) := fun m => by
      have hpR : ZFSet.pair e_I (R m.val (σ m)) ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
        ⟨e_I, he_IF, R m.val (σ m), (TransitiveModel.mem_powersetIn hB).mpr
          ⟨hRM _ _, (hRPr _ _).1.1⟩, rfl, he_IInj, hCovI, hRPr _ _, hRPos _ _⟩
      refine (randomPoset_le_iff hκM hωκ).mpr ⟨hqaP, hpR, hRanI, fun s hs => ?_⟩
      exact rndPullbackTree_mono (fun t ht => hWSubR m (ZFSet.sep_subset ht))
        (hPullEq ▸ (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).2)
    have hNotB2 := hNoB2 (ZFSet.pair e Qa) hqaP hqaLe0
    let Ptop := Pat n (σ ⟨n, Nat.lt_succ_self n⟩)
    have hResIn : ∀ (m : Fin (n + 1)) (v : Fin n → Bool), v ∈ Ptop →
        (fun r : Fin m.val => v ⟨r.val, lt_of_lt_of_le r.isLt (Nat.le_of_lt_succ m.isLt)⟩) ∈
          Pat m.val (σ m) := by
      intro m v hvP
      have hmn : m.val ≤ n := Nat.le_of_lt_succ m.isLt
      let s := rndOfFinBool.{u} v
      let t := rndOfFinBool.{u} (fun r : Fin m.val => v ⟨r.val, lt_of_lt_of_le r.isLt hmn⟩)
      have htSub : t ⊆ s := by
        dsimp only [t, s]; rw [← rndOfFinBool_restrict hmn v]
        exact fun _ h => (mem_restrict.mp h).1
      obtain ⟨u, huΦ, huLe⟩ : ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s),
          poset.Le (ZFSet.pair e_I (R n (σ ⟨n, Nat.lt_succ_self n⟩))) u := by
        classical exact (Finset.mem_filter.mp hvP).2
      have htL : t ∈ rndLevel (zfNat.{u} m.val) := rndOfFinBool_mem_rndLevel _
      rcases hRDec m.val (σ m) t htL with ⟨u', hu'Φ, hu'Le⟩ | hInc
      · classical exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, u', hu'Φ, hu'Le⟩
      · exfalso; refine hNotB2 ⟨zfNat k, zfNat_mem_omega k, Or.inl ⟨s,
          ZFSet.sep_subset (rndOfFinBool_mem_rndLevel v), t, ZFSet.sep_subset htL, htSub,
          ?_, fun A _ kt _ hktEq hktA u' hu'A hComp => ?_⟩⟩
        · have hks : ZFSet.pair (zfNat.{u} k) s ∈ Dom :=
            ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k,
              ZFSet.sep_subset (rndOfFinBool_mem_rndLevel v)⟩
          have hPairΦ := pair_apply_mem (isFunction_of_isFunc hΦFunc)
            ((dom_eq_of_isFunc hΦFunc).symm ▸ hks)
          exact ⟨apply Φ _, mem_ran.mpr ⟨_, hPairΦ⟩, _, hks, rfl, hPairΦ, u, huΦ,
            poset.le_trans (hqaLeR ⟨n, Nat.lt_succ_self n⟩) huLe⟩
        · have hAEq : A = apply Φ (ZFSet.pair (zfNat.{u} k) t) :=
            (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) (hktEq ▸ hktA)).symm
          obtain ⟨w, hwP, hwqa, hwu'⟩ := hComp
          exact hInc u' (hAEq ▸ hu'A) ⟨w, hwP, poset.le_trans hwqa (hqaLeR m), hwu'⟩
    have hPtopCard : k * 2 ^ n ≤ (k + 1) * Ptop.card :=
      rnd_avoid_nullCode_ptop_card hκM hωκ hΦFuns (hqaLeR ⟨n, Nat.lt_succ_self n⟩) hNotB2
        (hRDec n (σ ⟨n, Nat.lt_succ_self n⟩))
    let L₀ := Finset.univ.sup (fun r : Fin n => idx n r + 1)
    have hEvSub : ∀ L ≥ L₀,
        rndLevelSet (S₀ ∩ PullW ∩ rndCylTree (idx n) Ptop) L ⊆
          rndLevelSet (S₀ ∩ PullW ∩ FinG) L := by
      intro L hL v hv
      obtain ⟨hv1, hvC⟩ := ZFSet.mem_inter.mp (mem_rndLevelSet.mp hv)
      obtain ⟨hvS, hvP⟩ := ZFSet.mem_inter.mp hv1
      refine mem_rndLevelSet.mpr (ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr ⟨hvS, hvP⟩,
        mem_rndFinInter.mpr ⟨hvS, fun m hm => ?_⟩⟩)
      have hLtN : ∀ r : Fin n, idx n r < L := fun r => by
        have : idx n r + 1 ≤ L₀ :=
          Finset.le_sup (f := fun r : Fin n => idx n r + 1) (Finset.mem_univ r)
        omega
      have hAllDn : ∀ r : Fin n, zfNat.{u} (idx n r) ∈ dom (rndOfFinBool.{u} v) := fun r =>
        (dom_eq_of_isFunc (rndOfFinBool_isFunc v)).symm ▸ zfNat_mem_iff.mpr (hLtN r)
      obtain ⟨w, hwPtop, hwMatch⟩ := (ZFSet.mem_sep.mp hvC).2 hAllDn
      have hmn : m ≤ n := Nat.le_of_lt_succ hm
      refine mem_rndFinUnion.mpr ⟨σ ⟨m, hm⟩, ZFSet.mem_inter.mpr ⟨?_, ?_⟩⟩
      · exact rndPullbackTree_mono (fun t ht => hWSubR ⟨m, hm⟩ (ZFSet.sep_subset ht))
          (hPullEq ▸ hvP)
      · refine ZFSet.mem_sep.mpr ⟨ZFSet.sep_subset (rndOfFinBool_mem_rndLevel v), fun _ => ?_⟩
        refine ⟨fun r : Fin m => w ⟨r.val, lt_of_lt_of_le r.isLt hmn⟩,
          hResIn ⟨m, hm⟩ w hwPtop, fun r => ?_⟩
        rw [hIdxCompat m n hmn r]
        exact hwMatch ⟨r.val, lt_of_lt_of_le r.isLt hmn⟩
    have hGoodLe : rndMeas (S₀ ∩ PullW ∩ rndCylTree (idx n) Ptop) ≤ rndMeas (S₀ ∩ PullW ∩ FinG) :=
      rndMeas_le_of_eventually_level_sub (rndIsTree_inter hSTree hFinGTree) hEvSub
    have hSplitLe := rnd_avoid_nullCode_split_cyl hS₀Pr.1 hPullTree (idx n) Ptop
    have hBadMeas : rndMeas (PullW ∩ rndCylTree (idx n) (Finset.univ \ Ptop)) =
        rndMeas W * (((Finset.univ \ Ptop).card : ℝ) / (2 : ℝ) ^ n) := by
      rw [hPullEq, rndMeas_pullback_inter_cyl he_IInj heInj hRanI hWpPr (idx n) (hIdxInj n)
        (hIdxDisj n) (Finset.univ \ Ptop), rndMeas_rndPrune hWTree]
    have hBadLe : rndMeas (PullW ∩ rndCylTree (idx n) (Finset.univ \ Ptop)) ≤
        rndMeas W * (1 / ((k : ℝ) + 1)) := by
      rw [hBadMeas]
      exact mul_le_mul_of_nonneg_left (rnd_avoid_nullCode_pbad_frac hPtopCard) (rndMeas_nonneg _)
    linarith
  · have h0 : rndMeas (S₀ ∩ PullW) = 0 := le_antisymm (not_lt.mp hPos) (rndMeas_nonneg _)
    dsimp only
    rw [show rndMeas (rndPullbackTree e₀ e T₀ ∩ PullW) = 0 from h0]
    have h1 : 0 ≤ rndMeas (rndPullbackTree e₀ e T₀ ∩ PullW ∩ rndFinInter S₀ G (n + 1)) :=
      rndMeas_nonneg _
    have h2 : 0 ≤ rndMeas W * ((1 : ℝ) / ((k : ℝ) + 1)) :=
      mul_nonneg (rndMeas_nonneg _) (by positivity)
    linarith

/-- Helper: finite-intersection lower bound `1 - 1 / (4 * m₀) ≤ rndMeas (⋂_{m < N} U_m)`. -/
private theorem rnd_avoid_nullCode_uall_meas {m₀ : ℕ} (hm₀Pos : 0 < m₀)
    (j : ℕ → ℕ) (R : (m : ℕ) → Fin (j m) → ZFSet.{u})
    (hRPr : ∀ m i, rndIsPrunedTree (R m i))
    (hUMeas : ∀ m : ℕ, 1 - (1 : ℝ) / ((8 * m₀ : ℝ) * (2 : ℝ) ^ m) ≤ rndMeas (rndFinUnion (R m)))
    (N : ℕ) :
    1 - 1 / (4 * (m₀ : ℝ)) ≤
      rndMeas (rndFinInter rndBinSeqs.{u} (fun m => rndFinUnion (R m)) N) := by
  have hInd : ∀ t : ℕ,
      1 - ∑ m : Fin t, (1 : ℝ) / ((8 * m₀ : ℝ) * (2 : ℝ) ^ m.val) ≤
        rndMeas (rndFinInter rndBinSeqs.{u} (fun m => rndFinUnion (R m)) t) := by
    intro t; induction t with
    | zero => dsimp only [rndFinInter]; rw [Fin.sum_univ_zero, rndMeas_rndBinSeqs]; linarith
    | succ t ih =>
      dsimp only [rndFinInter]; rw [Fin.sum_univ_castSucc]
      simp only [Fin.val_castSucc, Fin.val_last]
      have hTree1 := rndFinInter_isTree rndBinSeqs_isPrunedTree.1 fun m =>
        rndFinUnion_isTree fun i => (hRPr m i).1
      have hGe := rndMeas_inter_ge (hTree1 t) (rndFinUnion_isTree fun i => (hRPr t i).1)
      have hUt := hUMeas t
      linarith
  linarith [hInd N, rnd_exhaust_err_sum_le m₀ N hm₀Pos]

/-- Helper: if two trees `A, B ∈ M` have `rndMeas (A ∩ B) = 0`, then their pruned pullbacks from
`e_I` to `e` also have measure-zero intersection. -/
private theorem rnd_pullback_prune_disj {κ e_I e A B : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (he_IF : e_I ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) (hCovI : ZFSet.omega.{u} ⊆ ran e_I)
    (heF : e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (heInj : IsInjection ZFSet.omega.{u} κ e) (hRanI : ran e_I ⊆ ran e)
    (hAM : A ∈ M) (hATree : rndIsTree A) (hBM : B ∈ M) (hBTree : rndIsTree B)
    (hDisj : rndMeas (A ∩ B) = 0) :
    rndMeas
      ((if 0 < rndMeas A then rndPullbackTree e_I e (rndPrune A) else ∅) ∩
       (if 0 < rndMeas B then rndPullbackTree e_I e (rndPrune B) else ∅)) = 0 := by
  let poset := randomPoset M κ hκM hωκ
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  split_ifs with ha hb
  · apply le_antisymm _ (rndMeas_nonneg _)
    by_contra hPos; push Not at hPos
    have hpA : ZFSet.pair e_I (rndPrune A) ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
      ⟨e_I, he_IF, rndPrune A, (TransitiveModel.mem_powersetIn hB).mpr
        ⟨rndPrune_mem hAM, (rndPrune_isPrunedTree_of_pos hATree ha).1.1⟩, rfl,
        he_IInj, hCovI, rndPrune_isPrunedTree_of_pos hATree ha, (rndMeas_rndPrune hATree).symm ▸ ha⟩
    have hpB : ZFSet.pair e_I (rndPrune B) ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
      ⟨e_I, he_IF, rndPrune B, (TransitiveModel.mem_powersetIn hB).mpr
        ⟨rndPrune_mem hBM, (rndPrune_isPrunedTree_of_pos hBTree hb).1.1⟩, rfl,
        he_IInj, hCovI, rndPrune_isPrunedTree_of_pos hBTree hb, (rndMeas_rndPrune hBTree).symm ▸ hb⟩
    have hComp := (randomPoset_compat_iff hκM hωκ hpA hpB heF heInj hRanI hRanI).mpr hPos
    have hPos0 := (randomPoset_compat_iff hκM hωκ hpA hpB he_IF he_IInj
      (fun _ h => h) (fun _ h => h)).mp hComp
    rw [rndPullbackTree_self he_IInj (rndPrune_isPrunedTree_of_pos hATree ha),
      rndPullbackTree_self he_IInj (rndPrune_isPrunedTree_of_pos hBTree hb)] at hPos0
    have hSub : rndPrune A ∩ rndPrune B ⊆ A ∩ B := fun s hs =>
      ZFSet.mem_inter.mpr ⟨ZFSet.sep_subset (ZFSet.mem_inter.mp hs).1,
        ZFSet.sep_subset (ZFSet.mem_inter.mp hs).2⟩
    linarith [rndMeas_mono hSub]
  · have hE : ∀ X, X ∩ (∅ : ZFSet.{u}) = ∅ := fun _ => ZFSet.ext fun _ => by simp
    rw [hE, rndMeas_empty]
  · have hE' : ∀ X, (∅ : ZFSet.{u}) ∩ X = ∅ := fun _ => ZFSet.ext fun _ => by simp
    rw [hE', rndMeas_empty]
  · have hE : ∀ X, X ∩ (∅ : ZFSet.{u}) = ∅ := fun _ => ZFSet.ext fun _ => by simp
    rw [hE, rndMeas_empty]

/-- Core finite-intersection measure lower bound for null-code avoidance: if no extension of
`p₀ = (e₀, T₀)` lies in `rndNullAvoidB2`, then every finite intersection `rndFinInter S₀ G N`
has measure `≥ rndMeas T₀ / 2`. -/
private theorem rnd_avoid_nullCode_level_meas {κ e₀ T₀ e_I e Φ : ZFSet.{u}} {k m₀ : ℕ}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) (hm₀Pos : 0 < m₀)
    (hp₀ : ZFSet.pair e₀ T₀ ∈ (randomPoset M κ hκM hωκ).P)
    (he_IF : e_I ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) (hCovI : ZFSet.omega.{u} ⊆ ran e_I)
    (heF : e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (heInj : IsInjection ZFSet.omega.{u} κ e)
    (hRan0 : ran e₀ ⊆ ran e) (hRanI : ran e_I ⊆ ran e)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ)))
    (hNoB2 : ∀ q ∈ (randomPoset M κ hκM hωκ).P,
      (randomPoset M κ hκM hωκ).Le q (ZFSet.pair e₀ T₀) → ¬ rndNullAvoidB2 M κ hκM hωκ Φ q)
    (hkSmall : (1 : ℝ) / ((k : ℝ) + 1) < rndMeas T₀ / 4)
    (hmSmall : (1 : ℝ) / (4 * (m₀ : ℝ)) < rndMeas T₀ / 4)
    (idx : (m : ℕ) → Fin m → ℕ)
    (hIdxInj : ∀ m, Function.Injective (idx m))
    (hIdxDisj : ∀ m (r : Fin m), apply e (zfNat.{u} (idx m r)) ∉ ran e_I)
    (hIdxCompat : ∀ m n (hmn : m ≤ n) (r : Fin m), idx m r = idx n ⟨r.val,
      lt_of_lt_of_le r.isLt hmn⟩)
    (j : ℕ → ℕ) (R : (m : ℕ) → Fin (j m) → ZFSet.{u})
    (hRM : ∀ m i, R m i ∈ M) (hRPr : ∀ m i, rndIsPrunedTree (R m i))
    (hRPos : ∀ m i, 0 < rndMeas (R m i))
    (hRDisj : ∀ m a b, a ≠ b → rndMeas (R m a ∩ R m b) = 0)
    (hRDec : ∀ m i, ∀ s ∈ rndLevel (zfNat.{u} m),
      (∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s),
        (randomPoset M κ hκM hωκ).Le (ZFSet.pair e_I (R m i)) u) ∨
      (∀ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s),
        ¬ (randomPoset M κ hκM hωκ).Compat (ZFSet.pair e_I (R m i)) u))
    (hUMeas : ∀ m : ℕ, 1 - (1 : ℝ) / ((8 * m₀ : ℝ) * (2 : ℝ) ^ m) ≤ rndMeas (rndFinUnion (R m))) :
    let poset := randomPoset M κ hκM hωκ
    let S₀ := rndPullbackTree e₀ e T₀
    let Pat (m : ℕ) (i : Fin (j m)) : Finset (Fin m → Bool) := open Classical in
      Finset.univ.filter fun v =>
        ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)),
          poset.Le (ZFSet.pair e_I (R m i)) u
    let G (m : ℕ) : ZFSet.{u} :=
      rndFinUnion fun i : Fin (j m) => rndPullbackTree e_I e (R m i) ∩ rndCylTree (idx m) (Pat m i)
    ∀ N : ℕ, rndMeas T₀ / 2 ≤ rndMeas (rndFinInter S₀ G N) := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem hW hB
  obtain ⟨_, he₀F, _, hT₀P, h0Eq, he₀Inj, hCov₀, hPr₀, hPos₀⟩ := (mem_randomPoset_P hκM hωκ).mp hp₀
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0Eq
  have he₀M : e₀ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₀F).1
  have hT₀M : T₀ ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hT₀P).1
  have he_IM : e_I ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he_IF).1
  have heM : e ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp heF).1
  obtain ⟨_, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  let S₀ := rndPullbackTree e₀ e T₀
  have hS₀M : S₀ ∈ M := rndPullbackTree_mem he₀M heM hT₀M
  have hS₀Pr : rndIsPrunedTree S₀ := rndPullbackTree_isPrunedTree he₀Inj heInj hPr₀
  have hS₀Meas : rndMeas S₀ = rndMeas T₀ := rndMeas_rndPullbackTree he₀Inj heInj hRan0 hPr₀
  let Pat (m : ℕ) (i : Fin (j m)) : Finset (Fin m → Bool) := open Classical in
    Finset.univ.filter fun v =>
      ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)),
        poset.Le (ZFSet.pair e_I (R m i)) u
  let G (m : ℕ) : ZFSet.{u} :=
    rndFinUnion fun i : Fin (j m) => rndPullbackTree e_I e (R m i) ∩ rndCylTree (idx m) (Pat m i)
  have hGTree : ∀ m, rndIsTree (G m) := fun m => rndFinUnion_isTree fun i =>
    rndIsTree_inter (rndPullbackTree_isPrunedTree he_IInj heInj (hRPr m i)).1
      (rndCylTree_isTree (idx m) (Pat m i))
  dsimp only; intro N; cases N with
  | zero => dsimp only [rndFinInter]; rw [hS₀Meas]; linarith
  | succ n =>
    -- Form the product index `IdxProd = (m : Fin (n+1)) → Fin (j m)` and intersections `W σ`.
    let IdxProd := (m : Fin (n + 1)) → Fin (j m)
    let W (σ : IdxProd) : ZFSet.{u} :=
      rndFinInter rndBinSeqs.{u} (fun m =>
        if h : m < n + 1 then R m (σ ⟨m, h⟩) else rndBinSeqs.{u}) (n + 1)
    have hWM : ∀ σ : IdxProd, W σ ∈ M := fun σ => by
      have hStep : ∀ t : ℕ, rndFinInter rndBinSeqs.{u}
          (fun m => if h : m < n + 1 then R m (σ ⟨m, h⟩) else rndBinSeqs.{u}) t ∈ M := by
        intro t; induction t with
        | zero => exact hB
        | succ t ih =>
          dsimp only [rndFinInter]
          refine TransitiveModel.inter_mem ih ?_
          split_ifs
          · exact hRM _ _
          · exact hB
      exact hStep (n + 1)
    have hWTree : ∀ σ : IdxProd, rndIsTree (W σ) := fun σ =>
      rndFinInter_isTree rndBinSeqs_isPrunedTree.1 (fun m => by
        split_ifs
        · exact (hRPr _ _).1
        · exact rndBinSeqs_isPrunedTree.1) (n + 1)
    have hWSubR : ∀ (σ : IdxProd) (m : Fin (n + 1)), W σ ⊆ R m.val (σ m) := fun σ m s hs => by
      have hm := (mem_rndFinInter.mp hs).2 m.val m.isLt
      simpa only [m.isLt, ↓reduceDIte] using hm
    have hWDisj : ∀ σ₁ σ₂ : IdxProd, σ₁ ≠ σ₂ → rndMeas (W σ₁ ∩ W σ₂) = 0 := fun σ₁ σ₂ hne => by
      have hExM : ∃ m : Fin (n + 1), σ₁ m ≠ σ₂ m := by
        by_contra hAll; push Not at hAll; exact hne (funext hAll)
      obtain ⟨m, hmNe⟩ := hExM
      apply le_antisymm _ (rndMeas_nonneg _)
      have hSub : W σ₁ ∩ W σ₂ ⊆ R m.val (σ₁ m) ∩ R m.val (σ₂ m) := fun s hs =>
        ZFSet.mem_inter.mpr ⟨hWSubR σ₁ m (ZFSet.mem_inter.mp hs).1,
          hWSubR σ₂ m (ZFSet.mem_inter.mp hs).2⟩
      exact le_trans (rndMeas_mono hSub) (le_of_eq (hRDisj m.val _ _ hmNe))
    -- Union of all `W σ` equals `U_all = ⋂_{m ≤ n} U_m`, whose measure is `≥ 1 - 1 / (4 * m₀)`.
    let eProd := (Fintype.equivFin IdxProd).symm
    let jProd := Fintype.card IdxProd
    let Uall := rndFinInter rndBinSeqs.{u} (fun m => rndFinUnion (R m)) (n + 1)
    have hUallEq : Uall = rndFinUnion (fun a : Fin jProd => W (eProd a)) := by
      ext s; rw [mem_rndFinInter, mem_rndFinUnion]; constructor
      · rintro ⟨hsB, hAll⟩
        have hPick : ∀ m : Fin (n + 1), ∃ i : Fin (j m.val), s ∈ R m.val i :=
          fun m => mem_rndFinUnion.mp (hAll m.val m.isLt)
        let σ : IdxProd := fun m => Classical.choose (hPick m)
        refine ⟨eProd.symm σ, ?_⟩
        rw [Equiv.apply_symm_apply, mem_rndFinInter]
        refine ⟨hsB, fun m hm => ?_⟩
        simp only [hm, ↓reduceDIte]
        exact Classical.choose_spec (hPick ⟨m, hm⟩)
      · rintro ⟨a, ha⟩
        refine ⟨(mem_rndFinInter.mp ha).1, fun m hm =>
          mem_rndFinUnion.mpr ⟨eProd a ⟨m, hm⟩, hWSubR (eProd a) ⟨m, hm⟩ ha⟩⟩
    have hUallGe : 1 - 1 / (4 * (m₀ : ℝ)) ≤ rndMeas Uall :=
      rnd_avoid_nullCode_uall_meas hm₀Pos j R hRPr hUMeas (n + 1)
    -- Prune each positive-measure `W σ` to preserve measure under pullback!
    let Wp (a : Fin jProd) : ZFSet.{u} := rndPrune (W (eProd a))
    have hWpMeas : ∀ a, rndMeas (Wp a) = rndMeas (W (eProd a)) :=
      fun a => rndMeas_rndPrune (hWTree (eProd a))
    let PullW (a : Fin jProd) : ZFSet.{u} :=
      if 0 < rndMeas (W (eProd a)) then rndPullbackTree e_I e (Wp a) else ∅
    have hPullWTree : ∀ a, rndIsTree (PullW a) := fun a => by
      dsimp only [PullW]; split_ifs with hPos
      · exact (rndPullbackTree_isPrunedTree he_IInj heInj
          (rndPrune_isPrunedTree_of_pos (hWTree (eProd a)) hPos)).1
      · exact ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
    have hPullWMeas : ∀ a, rndMeas (PullW a) = rndMeas (W (eProd a)) := fun a => by
      dsimp only [PullW]; split_ifs with hPos
      · rw [rndMeas_rndPullbackTree he_IInj heInj hRanI
          (rndPrune_isPrunedTree_of_pos (hWTree (eProd a)) hPos), hWpMeas a]
      · have h0 : rndMeas (W (eProd a)) = 0 := le_antisymm (not_lt.mp hPos) (rndMeas_nonneg _)
        rw [h0, rndMeas_empty]
    have hPullWDisj : ∀ a b : Fin jProd, a ≠ b → rndMeas (PullW a ∩ PullW b) = 0 :=
      fun a b hab => rnd_pullback_prune_disj hκM hωκ he_IF he_IInj hCovI heF heInj hRanI
        (hWM (eProd a)) (hWTree (eProd a)) (hWM (eProd b)) (hWTree (eProd b))
        (hWDisj (eProd a) (eProd b) fun h => hab (eProd.injective h))
    -- Now bound each term `rndMeas (S₀ ∩ PullW a)` against `rndFinInter S₀ G (n + 1)`!
    let FinG := rndFinInter S₀ G (n + 1)
    have hFinGTree : rndIsTree FinG := rndFinInter_isTree hS₀Pr.1 hGTree (n + 1)
    have hTermLe : ∀ a : Fin jProd,
        rndMeas (S₀ ∩ PullW a) ≤
          rndMeas (S₀ ∩ PullW a ∩ FinG) + rndMeas (W (eProd a)) * ((1 : ℝ) / ((k : ℝ) + 1)) :=
      fun a => rnd_avoid_nullCode_term_le hκM hωκ hp₀ he_IF he_IInj hCovI heF heInj hRan0 hRanI
        hΦFuns hNoB2 idx hIdxInj hIdxDisj hIdxCompat j R hRM hRPr hRPos hRDec (eProd a)
        (hWM (eProd a)) (hWTree (eProd a)) (hWSubR (eProd a)) rfl
    -- Sum `hTermLe` over all `a : Fin jProd`!
    let PU := rndFinUnion PullW
    have hPUMeas : rndMeas PU = rndMeas Uall := by
      rw [rndMeas_rndFinUnion_eq_sum hPullWTree hPullWDisj, hUallEq,
        rndMeas_rndFinUnion_eq_sum (fun a => hWTree (eProd a))
          (fun a b hab => hWDisj (eProd a) (eProd b) (fun h => hab (eProd.injective h)))]
      exact Finset.sum_congr rfl fun a _ => hPullWMeas a
    have hSumDisj : ∀ a b : Fin jProd, a ≠ b → rndMeas ((S₀ ∩ PullW a) ∩ (S₀ ∩ PullW b)) = 0 :=
      fun a b hab => le_antisymm
        (le_trans (rndMeas_mono fun s hs => ZFSet.mem_inter.mpr
          ⟨(ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hs).1).2,
           (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hs).2).2⟩) (le_of_eq (hPullWDisj a b hab)))
        (rndMeas_nonneg _)
    have hSumDisjG : ∀ a b : Fin jProd, a ≠ b →
        rndMeas ((S₀ ∩ PullW a ∩ FinG) ∩ (S₀ ∩ PullW b ∩ FinG)) = 0 :=
      fun a b hab => le_antisymm
        (le_trans (rndMeas_mono fun s hs => ZFSet.mem_inter.mpr
          ⟨(ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hs).1).1,
           (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hs).2).1⟩) (le_of_eq (hSumDisj a b hab)))
        (rndMeas_nonneg _)
    have hLHS : rndMeas (S₀ ∩ PU) = ∑ a : Fin jProd, rndMeas (S₀ ∩ PullW a) := by
      have hEq : S₀ ∩ PU = rndFinUnion (fun a : Fin jProd => S₀ ∩ PullW a) := by
        ext s; simp only [PU, ZFSet.mem_inter, mem_rndFinUnion]
        exact ⟨fun ⟨h1, a, h2⟩ => ⟨a, h1, h2⟩, fun ⟨a, h1, h2⟩ => ⟨h1, a, h2⟩⟩
      rw [hEq]
      exact rndMeas_rndFinUnion_eq_sum (fun a => rndIsTree_inter hS₀Pr.1 (hPullWTree a)) hSumDisj
    have hRHS1 : ∑ a : Fin jProd, rndMeas (S₀ ∩ PullW a ∩ FinG) ≤ rndMeas FinG := by
      rw [← rndMeas_rndFinUnion_eq_sum
        (fun a => rndIsTree_inter (rndIsTree_inter hS₀Pr.1 (hPullWTree a)) hFinGTree) hSumDisjG]
      exact rndMeas_mono fun s hs => by
        obtain ⟨a, ha⟩ := mem_rndFinUnion.mp hs; exact (ZFSet.mem_inter.mp ha).2
    have hRHS2 : ∑ a : Fin jProd, rndMeas (W (eProd a)) * ((1 : ℝ) / ((k : ℝ) + 1)) ≤
        1 / ((k : ℝ) + 1) := by
      rw [← Finset.sum_mul, ← rndMeas_rndFinUnion_eq_sum (fun a => hWTree (eProd a))
        (fun a b hab => hWDisj (eProd a) (eProd b) (fun h => hab (eProd.injective h))), ← hUallEq]
      have hLe1 : rndMeas Uall ≤ 1 := rndMeas_le_one Uall
      have hPos : (0 : ℝ) ≤ 1 / ((k : ℝ) + 1) := by positivity
      linarith [mul_le_mul_of_nonneg_right hLe1 hPos]
    have hSumLe : ∑ a : Fin jProd, rndMeas (S₀ ∩ PullW a) ≤
        ∑ a : Fin jProd,
          (rndMeas (S₀ ∩ PullW a ∩ FinG) + rndMeas (W (eProd a)) * ((1 : ℝ) / ((k : ℝ) + 1))) :=
      Finset.sum_le_sum fun a _ => hTermLe a
    rw [Finset.sum_add_distrib] at hSumLe
    have hS₀Inter := rndMeas_inter_ge hS₀Pr.1 (rndFinUnion_isTree hPullWTree)
    linarith

/-- `rndPullbackTree e₁ e₂ A` is always downward-closed (a binary tree). -/
private theorem rndPullbackTree_isTree (e₁ e₂ A : ZFSet.{u}) :
    rndIsTree (rndPullbackTree e₁ e₂ A) := by
  refine ⟨fun _ h => (ZFSet.mem_sep.mp h).1, fun t ht l hlW hlt => ?_⟩
  obtain ⟨htB, htSpec⟩ := ZFSet.mem_sep.mp ht
  refine ZFSet.mem_sep.mpr ⟨rndBinSeqs_isPrunedTree.1.2 t htB l hlW hlt, fun n hn => ?_⟩
  obtain ⟨s, hsA, hDomS, hAg⟩ := htSpec n hn
  exact ⟨s, hsA, hDomS, fun j hj i hi x hx hje hie b hb hjb =>
    hAg j (ZFSet.mem_inter.mp (dom_restrict ▸ hj)).1 i hi x hx hje hie b hb (mem_restrict.mp hjb).1⟩

/-- Pullback of a union of two trees is contained in the union of their pullbacks. -/
private theorem rndPullbackTree_union_subset {e₁ e₂ A B : ZFSet.{u}}
    (hA : rndIsTree A) (hB : rndIsTree B) :
    rndPullbackTree e₁ e₂ (A ∪ B) ⊆ rndPullbackTree e₁ e₂ A ∪ rndPullbackTree e₁ e₂ B := by
  intro t ht
  obtain ⟨htB, htSpec⟩ := ZFSet.mem_sep.mp ht
  by_contra hNot
  rw [ZFSet.mem_union, not_or] at hNot
  have hNoA : ∃ k₁ : ℕ, ¬ ∃ s ∈ A, dom s = zfNat.{u} k₁ ∧
      ∀ j ∈ dom t, ∀ i ∈ zfNat.{u} k₁, ∀ x ∈ ran e₁,
        ZFSet.pair j x ∈ e₂ → ZFSet.pair i x ∈ e₁ →
        ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ t → ZFSet.pair i b ∈ s := by
    by_contra hAll; push Not at hAll
    exact hNot.1 (ZFSet.mem_sep.mpr ⟨htB, fun n hn => by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn; exact hAll k⟩)
  have hNoB : ∃ k₂ : ℕ, ¬ ∃ s ∈ B, dom s = zfNat.{u} k₂ ∧
      ∀ j ∈ dom t, ∀ i ∈ zfNat.{u} k₂, ∀ x ∈ ran e₁,
        ZFSet.pair j x ∈ e₂ → ZFSet.pair i x ∈ e₁ →
        ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ t → ZFSet.pair i b ∈ s := by
    by_contra hAll; push Not at hAll
    exact hNot.2 (ZFSet.mem_sep.mpr ⟨htB, fun n hn => by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn; exact hAll k⟩)
  obtain ⟨k₁, hk₁⟩ := hNoA
  obtain ⟨k₂, hk₂⟩ := hNoB
  obtain ⟨s, hsAB, hDomS, hAg⟩ := htSpec (zfNat (max k₁ k₂)) (zfNat_mem_omega _)
  rcases ZFSet.mem_union.mp hsAB with hsA | hsB
  · have hSub1 : zfNat.{u} k₁ ⊆ dom s := hDomS ▸ zfNat_subset_of_le (le_max_left k₁ k₂)
    refine hk₁ ⟨restrict s (zfNat.{u} k₁), hA.2 s hsA (zfNat k₁) (zfNat_mem_omega k₁) hSub1,
      ?_, fun j hj i hi x hx hje hie b hb hjb =>
        mem_restrict.mpr ⟨hAg j hj i (zfNat_subset_of_le (le_max_left k₁ k₂) hi) x hx hje hie b hb
          hjb,
          i, hi, b, rfl⟩⟩
    rw [dom_restrict]; ext x; rw [ZFSet.mem_inter]; exact ⟨fun h => h.2, fun h => ⟨hSub1 h, h⟩⟩
  · have hSub2 : zfNat.{u} k₂ ⊆ dom s := hDomS ▸ zfNat_subset_of_le (le_max_right k₁ k₂)
    refine hk₂ ⟨restrict s (zfNat.{u} k₂), hB.2 s hsB (zfNat k₂) (zfNat_mem_omega k₂) hSub2,
      ?_, fun j hj i hi x hx hje hie b hb hjb =>
        mem_restrict.mpr ⟨hAg j hj i (zfNat_subset_of_le (le_max_right k₁ k₂) hi) x hx hje hie b
          hb hjb,
          i, hi, b, rfl⟩⟩
    rw [dom_restrict]; ext x; rw [ZFSet.mem_inter]; exact ⟨fun h => h.2, fun h => ⟨hSub2 h, h⟩⟩

/-- Pullback of a finite union of trees is contained in the finite union of their pullbacks. -/
private theorem rndPullbackTree_finUnion_subset {e₁ e₂ : ZFSet.{u}} :
    ∀ {m : ℕ} {f : Fin m → ZFSet.{u}}, (∀ i, rndIsTree (f i)) →
      rndPullbackTree e₁ e₂ (rndFinUnion f) ⊆
        rndFinUnion (fun i => rndPullbackTree e₁ e₂ (f i)) := by
  intro m; induction m with
  | zero =>
    intro f _ t ht
    obtain ⟨_, htSpec⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨s, hs, _, _⟩ := htSpec (zfNat 0) (zfNat_mem_omega 0)
    exact (ZFSet.notMem_empty s hs).elim
  | succ m ih =>
    intro f hf t ht
    have hU : rndFinUnion f = rndFinUnion (fun i : Fin m => f i.castSucc) ∪ f (Fin.last m) := by
      ext s; simp only [mem_rndFinUnion, ZFSet.mem_union]
      exact ⟨fun ⟨i, hi⟩ => i.lastCases (motive := fun i => s ∈ f i → _)
          (fun h => Or.inr h) (fun j h => Or.inl ⟨j, h⟩) hi,
        fun h => h.elim (fun ⟨j, hj⟩ => ⟨j.castSucc, hj⟩) (fun hl => ⟨Fin.last m, hl⟩)⟩
    rw [hU] at ht
    rcases ZFSet.mem_union.mp (rndPullbackTree_union_subset
        (rndFinUnion_isTree fun j => hf j.castSucc) (hf (Fin.last m)) ht) with hInit | hLast
    · obtain ⟨j, hj⟩ := mem_rndFinUnion.mp (ih (fun j => hf j.castSucc) hInit)
      exact mem_rndFinUnion.mpr ⟨j.castSucc, hj⟩
    · exact mem_rndFinUnion.mpr ⟨Fin.last m, hLast⟩

/-- Helper: build a common enumeration `e : ω ↪ κ` in `M` covering `ran e₀ ∪ ran e_I ∪ J_α`,
together with an injective coordinate map `idxOf : ℕ → ℕ` locating `J_α` inside `e`. -/
private theorem rnd_avoid_nullCode_common_enum {κ π α e₀ e_I : ZFSet.{u}}
    (hκM : κ ∈ M) (hπM : π ∈ M)
    (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π) (hακ : α ∈ κ)
    (he₀F : e₀ ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (he₀Inj : IsInjection ZFSet.omega.{u} κ e₀) (hCov₀ : ZFSet.omega.{u} ⊆ ran e₀)
    (he_IF : e_I ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) :
    ∃ e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ,
      IsInjection ZFSet.omega.{u} κ e ∧ ran e₀ ⊆ ran e ∧ ran e_I ⊆ ran e ∧
      ∃ idxOf : ℕ → ℕ, Function.Injective idxOf ∧
        ∀ r : ℕ, apply e (zfNat.{u} (idxOf r)) = apply π (ZFSet.pair α (zfNat.{u} r)) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hαM : α ∈ M := TransitiveModel.trans hκM hακ
  have he₀M : e₀ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₀F).1
  have he_IM : e_I ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he_IF).1
  let Jα := ZFSet.sep (fun x => ∃ n ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u},
      pa = ZFSet.pair α n ∧ ZFSet.pair pa x ∈ π) κ
  have hJαM : Jα ∈ M := by
    have hRaw := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 5 1 0).and
      (PureDelta0.pair_mem 0 2 6)))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, ZFSet.prod κ ZFSet.omega.{u}, α, π]
      (by simp [hW, TransitiveModel.prod_mem hκM hW, hαM, hπM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hκM
  have hJαCnt : IsCountableIn M Jα := by
    let sur := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ Jα, pr = ZFSet.pair n x ∧
        ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α n ∧ ZFSet.pair pa x ∈ π)
      (ZFSet.prod ZFSet.omega.{u} Jα)
    have hSurM : sur ∈ M := by
      have hRaw := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.isPair 7 2 0).and (PureDelta0.pair_mem 0 1 8)))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [ZFSet.omega.{u}, Jα, ZFSet.prod κ ZFSet.omega.{u}, α, π]
        (by simp [hW, hJαM, TransitiveModel.prod_mem hκM hW, hαM, hπM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hW hJαM)
    refine isCountableIn_of_hasSurjectionIn hJαM hW ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun n hn => ?_⟩,
        fun x hx => ?_⟩ isCountableIn_omega
    · have hpa := ZFSet.pair_mem_prod.mpr ⟨hακ, hn⟩
      have hxπ := pair_apply_mem (isFunction_of_isFunc hπInj.1)
        ((dom_eq_of_isFunc hπInj.1).symm ▸ hpa)
      have hxJ : apply π (ZFSet.pair α n) ∈ Jα := ZFSet.mem_sep.mpr
        ⟨apply_mem_codomain hπInj.1 hpa, n, hn, _, hpa, rfl, hxπ⟩
      refine ⟨apply π (ZFSet.pair α n), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hxJ⟩,
        n, hn, _, hxJ, rfl, _, hpa, rfl, hxπ⟩, fun x' hx' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, _, _, rfl, hπ'⟩ := ZFSet.mem_sep.mp hx'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact (isFunction_of_isFunc hπInj.1).2 _ _ _ hπ' hxπ
    · obtain ⟨_, n, hn, pa, hpa, rfl, hπx⟩ := ZFSet.mem_sep.mp hx
      exact ⟨n, hn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hx⟩, n, hn, x, hx, rfl,
        _, hpa, rfl, hπx⟩⟩
  have hRanCnt : ∀ f ∈ M, IsInjection ZFSet.omega.{u} κ f → IsCountableIn M (ran f) :=
    fun f hfM hfInj => isCountableIn_of_hasSurjectionIn (ran_mem hfM) hW ⟨f, hfM,
      ⟨fun pr hpr => let ⟨i, hi, _, _, hE⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hi, mem_ran.mpr ⟨i, hE ▸ hpr⟩⟩, hfInj.1.2⟩,
      fun y hy => let ⟨i, hiy⟩ := mem_ran.mp hy
        ⟨i, (ZFSet.pair_mem_prod.mp (hfInj.1.1 hiy)).1, hiy⟩⟩ isCountableIn_omega
  let U := (ran e₀ ∪ ran e_I) ∪ Jα
  have hUM : U ∈ M := TransitiveModel.union_mem
    (TransitiveModel.union_mem (ran_mem he₀M) (ran_mem he_IM)) hJαM
  have hUκ : U ⊆ κ := fun x hx => (ZFSet.mem_union.mp hx).elim
    (fun h => (ZFSet.mem_union.mp h).elim
      (fun h0 => let ⟨_, hix⟩ := mem_ran.mp h0; (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hix)).2)
      (fun hI => let ⟨_, hix⟩ := mem_ran.mp hI; (ZFSet.pair_mem_prod.mp (he_IInj.1.1 hix)).2))
    (fun hJ => ZFSet.sep_subset hJ)
  obtain ⟨e, heF, heInj, hRanE⟩ := rnd_exists_enum_of_isCountableIn hκM hUM
    (fun x hx => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl (hCov₀ hx))))) hUκ
    (isCountableIn_union (TransitiveModel.union_mem (ran_mem he₀M) (ran_mem he_IM)) hJαM
      (isCountableIn_union (ran_mem he₀M) (ran_mem he_IM)
        (hRanCnt e₀ he₀M he₀Inj) (hRanCnt e_I he_IM he_IInj)) hJαCnt)
  have hRan0 : ran e₀ ⊆ ran e :=
    hRanE ▸ fun _ h => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl h)))
  have hRanI : ran e_I ⊆ ran e :=
    hRanE ▸ fun _ h => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr h)))
  have hJαSub : Jα ⊆ ran e := hRanE ▸ fun _ h => ZFSet.mem_union.mpr (Or.inr h)
  have hIdxEx : ∀ r : ℕ, ∃ l : ℕ, apply e (zfNat.{u} l) = apply π (ZFSet.pair α (zfNat.{u} r)) := by
    intro r
    have hpa := ZFSet.pair_mem_prod.mpr ⟨hακ, zfNat_mem_omega r⟩
    have hxπ := pair_apply_mem (isFunction_of_isFunc hπInj.1) ((dom_eq_of_isFunc hπInj.1).symm ▸
      hpa)
    have hxRan : apply π (ZFSet.pair α (zfNat.{u} r)) ∈ ran e := hJαSub (ZFSet.mem_sep.mpr
      ⟨apply_mem_codomain hπInj.1 hpa, zfNat r, zfNat_mem_omega r, _, hpa, rfl, hxπ⟩)
    obtain ⟨lW, hlx⟩ := mem_ran.mp hxRan
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (heInj.1.1 hlx)).1
    exact ⟨l, apply_eq_of_mem (isFunction_of_isFunc heInj.1) hlx⟩
  let idxOf (r : ℕ) : ℕ := Classical.choose (hIdxEx r)
  have hIdxSpec : ∀ r : ℕ, apply e (zfNat.{u} (idxOf r)) = apply π (ZFSet.pair α (zfNat.{u} r)) :=
    fun r => Classical.choose_spec (hIdxEx r)
  have hIdxInjAll : Function.Injective idxOf := fun r₁ r₂ hEq => by
    have h1 : apply π (ZFSet.pair α (zfNat.{u} r₁)) =
        apply π (ZFSet.pair α (zfNat.{u} r₂)) := by
      rw [← hIdxSpec r₁, hEq, hIdxSpec r₂]
    have h2 := hπInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hακ, zfNat_mem_omega r₁⟩)
      (ZFSet.pair_mem_prod.mpr ⟨hακ, zfNat_mem_omega r₂⟩) h1
    exact zfNat_injective (ZFSet.pair_inj.mp h2).2
  exact ⟨e, heF, heInj, hRan0, hRanI, idxOf, hIdxInjAll, hIdxSpec⟩

/-- Helper: verify the `rndNullAvoidB1` compatibility condition for a pruned tree `Q ⊆ ⋂_n G n`. -/
private theorem rnd_avoid_nullCode_b1_step {κ π α e_I e Φ Q : ZFSet.{u}} {k : ℕ}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π) (_hακ : α ∈ κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I)
    (heInj : IsInjection ZFSet.omega.{u} κ e) (hRanI : ran e_I ⊆ ran e)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ)))
    (idxOf : ℕ → ℕ)
    (hIdxSpec : ∀ r : ℕ, apply e (zfNat.{u} (idxOf r)) = apply π (ZFSet.pair α (zfNat.{u} r)))
    (jSeq : ℕ → ℕ) (RSeq : (m : ℕ) → Fin (jSeq m) → ZFSet.{u})
    (hRPr : ∀ m i, rndIsPrunedTree (RSeq m i))
    (hRP : ∀ m i, ZFSet.pair e_I (RSeq m i) ∈ (randomPoset M κ hκM hωκ).P)
    (hQSubG : ∀ m : ℕ, Q ⊆ rndFinUnion fun i : Fin (jSeq m) =>
      rndPullbackTree e_I e (RSeq m i) ∩ rndCylTree (fun r : Fin m => idxOf r.val)
        (open Classical in Finset.univ.filter fun v =>
          ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)),
            (randomPoset M κ hκM hωκ).Le (ZFSet.pair e_I (RSeq m i)) u)) :
    rndNullAvoidB1 M κ hκM hωκ π α Φ (ZFSet.pair e Q) := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem hW hB
  obtain ⟨_, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  let idx (m : ℕ) (r : Fin m) : ℕ := idxOf r.val
  let Pat (m : ℕ) (i : Fin (jSeq m)) : Finset (Fin m → Bool) := open Classical in
    Finset.univ.filter fun v =>
      ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)),
        poset.Le (ZFSet.pair e_I (RSeq m i)) u
  let G (m : ℕ) : ZFSet.{u} :=
    rndFinUnion fun i : Fin (jSeq m) =>
      rndPullbackTree e_I e (RSeq m i) ∩ rndCylTree (idx m) (Pat m i)
  refine ⟨zfNat k, zfNat_mem_omega k, fun s hsB w hwP hwLe hwFSeq => ?_⟩
  obtain ⟨nW, hnW, hsF⟩ := mem_finSeqs.mp hsB
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
  obtain ⟨v, rfl⟩ := exists_rndOfFinBool hsF
  obtain ⟨e_w, he_wF, T_w, hT_wP, rfl, he_wInj, _, hPrw, hPosw⟩ :=
    (mem_randomPoset_P hκM hωκ).mp hwP
  obtain ⟨_, _, hRanEw, hTwSub⟩ := (randomPoset_le_iff hκM hωκ).mp hwLe
  let Piece (i : Fin (jSeq n)) : ZFSet.{u} :=
    T_w ∩ rndPullbackTree e e_w (rndPullbackTree e_I e (RSeq n i) ∩ rndCylTree (idx n) (Pat n i))
  have hPieceTree : ∀ i : Fin (jSeq n), rndIsTree (Piece i) :=
    fun i => rndIsTree_inter hPrw.1 (rndPullbackTree_isTree _ _ _)
  have hTwCov : T_w ⊆ rndFinUnion Piece := fun t ht => by
    have htGn : t ∈ rndPullbackTree e e_w (G n) := rndPullbackTree_mono (hQSubG n) (hTwSub ht)
    obtain ⟨i, hi⟩ := mem_rndFinUnion.mp (rndPullbackTree_finUnion_subset
      (fun i => rndIsTree_inter (rndPullbackTree_isPrunedTree he_IInj heInj (hRPr n i)).1
        (rndCylTree_isTree _ _)) htGn)
    exact mem_rndFinUnion.mpr ⟨i, ZFSet.mem_inter.mpr ⟨ht, hi⟩⟩
  have hExPos : ∃ i : Fin (jSeq n), 0 < rndMeas (Piece i) := by
    by_contra hAll; push Not at hAll
    have hLe0 : rndMeas T_w ≤ 0 := calc
      rndMeas T_w ≤ rndMeas (rndFinUnion Piece) := rndMeas_mono hTwCov
      _ ≤ ∑ i : Fin (jSeq n), rndMeas (Piece i) := rndMeas_rndFinUnion_le hPieceTree
      _ ≤ ∑ _ : Fin (jSeq n), (0 : ℝ) := Finset.sum_le_sum fun i _ => hAll i
      _ = 0 := by simp
    linarith
  obtain ⟨i, hiPos⟩ := hExPos
  have hIdxWEx : ∀ r : Fin n, ∃ l : ℕ,
      apply e_w (zfNat.{u} l) = apply π (ZFSet.pair α (zfNat.{u} r.val)) := fun r => by
    have hxRan : apply π (ZFSet.pair α (zfNat.{u} r.val)) ∈ ran e_w :=
      hRanEw (hIdxSpec r.val ▸ mem_ran.mpr ⟨zfNat (idxOf r.val),
        pair_apply_mem (isFunction_of_isFunc heInj.1)
          ((dom_eq_of_isFunc heInj.1).symm ▸ zfNat_mem_omega _)⟩)
    obtain ⟨lW, hlx⟩ := mem_ran.mp hxRan
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (he_wInj.1.1 hlx)).1
    exact ⟨l, apply_eq_of_mem (isFunction_of_isFunc he_wInj.1) hlx⟩
  let idxW (r : Fin n) : ℕ := Classical.choose (hIdxWEx r)
  have hIdxWSpec : ∀ r : Fin n,
      apply e_w (zfNat.{u} (idxW r)) = apply π (ZFSet.pair α (zfNat.{u} r.val)) :=
    fun r => Classical.choose_spec (hIdxWEx r)
  let Lw : ℕ := Finset.univ.sup (fun r : Fin n => idxW r + 1)
  let Le_ : ℕ := Finset.univ.sup (fun r : Fin n => idx n r + 1)
  have hPrPiece : rndIsPrunedTree (rndPrune (Piece i)) :=
    rndPrune_isPrunedTree_of_pos (hPieceTree i) hiPos
  have hExNode : ∀ L : ℕ, ∃ t ∈ rndPrune (Piece i), dom t = zfNat.{u} L := by
    intro L; induction L with
    | zero =>
      refine ⟨∅, hPrPiece.2.1, ?_⟩
      ext x; simp only [mem_dom, zfNat, ZFSet.notMem_empty, exists_false]
    | succ L ih =>
      obtain ⟨t, ht, hDomT⟩ := ih
      obtain ⟨b, _, hExt⟩ := hPrPiece.2.2 t ht
      refine ⟨insert (ZFSet.pair (dom t) b) t, hExt, ?_⟩
      ext x; rw [mem_dom]; change _ ↔ x ∈ insert (zfNat.{u} L) (zfNat.{u} L)
      rw [ZFSet.mem_insert_iff, ← hDomT, mem_dom]
      constructor
      · rintro ⟨y, hy⟩
        rcases ZFSet.mem_insert_iff.mp hy with hEq | hyt
        · exact Or.inl (ZFSet.pair_inj.mp hEq).1
        · exact Or.inr ⟨y, hyt⟩
      · rintro (rfl | ⟨y, hyt⟩)
        · exact ⟨b, ZFSet.mem_insert _ _⟩
        · exact ⟨y, ZFSet.mem_insert_of_mem _ hyt⟩
  obtain ⟨t, htPr, hDomT⟩ := hExNode Lw
  obtain ⟨htTw, htPull⟩ := ZFSet.mem_inter.mp (ZFSet.sep_subset htPr)
  obtain ⟨s, hsBoth, hDomS, hAg⟩ := (ZFSet.mem_sep.mp htPull).2 (zfNat Le_) (zfNat_mem_omega Le_)
  obtain ⟨_, hsCyl⟩ := ZFSet.mem_inter.mp hsBoth
  have hDomAllS : ∀ r : Fin n, zfNat.{u} (idx n r) ∈ dom s := fun r =>
    hDomS.symm ▸ zfNat_mem_iff.mpr (Nat.lt_of_succ_le
      (Finset.le_sup (f := fun r : Fin n => idx n r + 1) (Finset.mem_univ r)))
  obtain ⟨wp, hwpPat, hwpS⟩ := (ZFSet.mem_sep.mp hsCyl).2 hDomAllS
  have hvEq : v = wp := by
    funext r
    have hLtW : idxW r < Lw := Nat.lt_of_succ_le
      (Finset.le_sup (f := fun r : Fin n => idxW r + 1) (Finset.mem_univ r))
    have hInDomT : zfNat.{u} (idxW r) ∈ dom t := hDomT.symm ▸ zfNat_mem_iff.mpr hLtW
    obtain ⟨b, hbT⟩ := mem_dom.mp hInDomT
    obtain ⟨_, _, htF⟩ := mem_finSeqs.mp (hPrw.1.1 htTw)
    have hb2 : b ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (htF.1 hbT)).2
    obtain ⟨e_w', _, T_w', _, hPairW, hFAll⟩ := hwFSeq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPairW
    have hMemV : ZFSet.pair (zfNat.{u} r.val) (if v r then zfNat.{u} 1 else zfNat.{u} 0) ∈
        rndOfFinBool.{u} v := (pair_mem_rndOfFinBool_iff v _ _).mpr ⟨r, rfl, rfl⟩
    have hDomV : zfNat.{u} r.val ∈ dom (rndOfFinBool.{u} v) :=
      (dom_eq_of_isFunc (rndOfFinBool_isFunc v)).symm ▸ zfNat_mem_iff.mpr r.isLt
    have hBv2 : (if v r then zfNat.{u} 1 else zfNat.{u} 0) ∈ zfNat.{u} 2 := by
      cases v r <;> simp [zfNat_mem_iff]
    obtain ⟨iw, hiwW, pa, _, rfl, x, _, hπx, hiwx, hForb0, hForb1⟩ :=
      hFAll (zfNat r.val) hDomV _ hBv2 hMemV
    have hxEq : apply π (ZFSet.pair α (zfNat.{u} r.val)) = x :=
      apply_eq_of_mem (isFunction_of_isFunc hπInj.1) hπx
    have hiwEq : iw = zfNat.{u} (idxW r) :=
      he_wInj.apply_inj hiwW (zfNat_mem_omega _)
        ((apply_eq_of_mem (isFunction_of_isFunc he_wInj.1) hiwx).trans
          (hxEq.symm.trans (hIdxWSpec r).symm))
    subst hiwEq
    have hbEqV : b = if v r then zfNat.{u} 1 else zfNat.{u} 0 := by
      rcases mem_zfNat_two.mp hb2 with rfl | rfl
      · cases hvr : v r
        · rfl
        · exfalso; simp only [hvr, ↓reduceIte] at hForb0; exact hForb0 trivial t htTw hbT
      · cases hvr : v r
        · exfalso; simp only [hvr, Bool.false_eq_true, ↓reduceIte] at hForb1
          exact hForb1 trivial t htTw hbT
        · rfl
    have hxEqE : apply e (zfNat.{u} (idxOf r.val)) = x := (hIdxSpec r.val).trans hxEq
    have hxRanE : x ∈ ran e := hxEqE ▸ mem_ran.mpr ⟨zfNat (idxOf r.val),
      pair_apply_mem (isFunction_of_isFunc heInj.1)
        ((dom_eq_of_isFunc heInj.1).symm ▸ zfNat_mem_omega _)⟩
    have hieE : ZFSet.pair (zfNat.{u} (idx n r)) x ∈ e :=
      hxEqE ▸ pair_apply_mem (isFunction_of_isFunc heInj.1)
        ((dom_eq_of_isFunc heInj.1).symm ▸ zfNat_mem_omega _)
    have hbS := hAg (zfNat (idxW r)) hInDomT (zfNat (idx n r))
      (hDomS ▸ hDomAllS r) x hxRanE hiwx hieE b hb2 hbT
    obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp (ZFSet.sep_subset hsCyl)
    have hEqWp := (isFunction_of_isFunc hsF).2 _ b _ hbS (hwpS r)
    rw [hbEqV] at hEqWp
    cases hvr : v r <;> cases hwp : wp r <;>
      simp only [hvr, hwp, Bool.false_eq_true, ↓reduceIte] at hEqWp ⊢
    · exact (zfNat_injective.ne (by decide) hEqWp).elim
    · exact (zfNat_injective.ne (by decide) hEqWp).elim
  subst hvEq
  obtain ⟨u, huΦ, huLe⟩ := by classical exact (Finset.mem_filter.mp hwpPat).2
  have hks : ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v) ∈ Dom :=
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, ZFSet.sep_subset (rndOfFinBool_mem_rndLevel v)⟩
  have hPairΦ := pair_apply_mem (isFunction_of_isFunc hΦFunc) ((dom_eq_of_isFunc hΦFunc).symm ▸ hks)
  have hPieceSub : Piece i ⊆ T_w ∩ rndPullbackTree e_I e_w (RSeq n i) := fun q hq => by
    obtain ⟨hq1, hq2⟩ := ZFSet.mem_inter.mp hq
    refine ZFSet.mem_inter.mpr ⟨hq1, rndPullbackTree_trans he_IInj heInj hRanI (fun _ h => h)
      (rndPullbackTree_mono (fun _ h => (ZFSet.mem_inter.mp h).1) hq2)⟩
  have hPosInter : 0 < rndMeas (rndPullbackTree e_w e_w T_w ∩ rndPullbackTree e_I e_w (RSeq n i))
    := by
    rw [rndPullbackTree_self he_wInj hPrw]
    exact lt_of_lt_of_le hiPos (rndMeas_mono hPieceSub)
  obtain ⟨r, hrP, hrW, hrR⟩ := (randomPoset_compat_iff hκM hωκ hwP (hRP n i)
    he_wF he_wInj (fun _ h => h) (fun _ h => hRanEw (hRanI h))).mpr hPosInter
  exact ⟨apply Φ _, mem_ran.mpr ⟨_, hPairΦ⟩, _, hks, rfl, hPairΦ, u, huΦ,
    r, hrP, hrW, poset.le_trans hrR huLe⟩

/-- Helper: construct the infinite intersection tree `Q₀ = S₀ ∩ ⋂_m G m` inside `M`. -/
private theorem rnd_avoid_nullCode_Q0_mem_and_char {κ π α e_I e Φ FFun S₀ : ZFSet.{u}} {k : ℕ}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hπM : π ∈ M) (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π) (hακ : α ∈ κ)
    (he_IM : e_I ∈ M) (heM : e ∈ M) (heInj : IsInjection ZFSet.omega.{u} κ e)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ)))
    (hFFunM : FFun ∈ M)
    (hFFunFunc : ZFSet.IsFunc ZFSet.omega.{u}
      (TransitiveModel.powersetIn M (randomPoset M κ hκM hωκ).P) FFun)
    (hS₀M : S₀ ∈ M) (hS₀Pr : rndIsPrunedTree S₀)
    (idxOf : ℕ → ℕ)
    (hIdxSpec : ∀ r : ℕ, apply e (zfNat.{u} (idxOf r)) = apply π (ZFSet.pair α (zfNat.{u} r)))
    (jSeq : ℕ → ℕ) (RSeq : (m : ℕ) → Fin (jSeq m) → ZFSet.{u})
    (hRSeqM : ∀ m i, RSeq m i ∈ M ∧ rndIsPrunedTree (RSeq m i))
    (hRSeqIff : ∀ m p, p ∈ apply FFun (zfNat.{u} m) ↔
      ∃ i : Fin (jSeq m), p = ZFSet.pair e_I (RSeq m i)) :
    let poset := randomPoset M κ hκM hωκ
    let idx (m : ℕ) (r : Fin m) : ℕ := idxOf r.val
    let Pat (m : ℕ) (i : Fin (jSeq m)) : Finset (Fin m → Bool) := open Classical in
      Finset.univ.filter fun v =>
        ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)),
          poset.Le (ZFSet.pair e_I (RSeq m i)) u
    let G (m : ℕ) : ZFSet.{u} :=
      rndFinUnion fun i : Fin (jSeq m) =>
        rndPullbackTree e_I e (RSeq m i) ∩ rndCylTree (idx m) (Pat m i)
    ∃ Q₀ ∈ M, ∀ s, s ∈ Q₀ ↔ s ∈ S₀ ∧ ∀ m : ℕ, s ∈ G m := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hαM : α ∈ M := TransitiveModel.trans hκM hακ
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  let PowP := TransitiveModel.powersetIn M poset.P
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem hW hB
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  have hPowPM : PowP ∈ M := TransitiveModel.powersetIn_mem poset.P_mem
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  let Q₀ := ZFSet.sep (fun s => ∀ n ∈ ZFSet.omega.{u}, ∀ Fn ∈ PowP, ZFSet.pair n Fn ∈ FFun →
      ∃ p ∈ Fn, ∃ R ∈ TSet, p = ZFSet.pair e_I R ∧
        (∀ l ∈ ZFSet.omega.{u}, ∃ t ∈ R, dom t = l ∧
          ∀ j ∈ dom s, ∀ i ∈ l, ∀ x ∈ ran e_I,
            ZFSet.pair j x ∈ e → ZFSet.pair i x ∈ e_I →
            ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ s → ZFSet.pair i b ∈ t) ∧
        ((∀ r ∈ n, ∃ i ∈ dom s, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α r ∧
            ∃ x ∈ κ, ZFSet.pair pa x ∈ π ∧ ZFSet.pair i x ∈ e) →
          ∃ t ∈ rndBinSeqs.{u}, dom t = n ∧
            (∃ A ∈ ran Φ, ∃ kt ∈ Dom, kt = ZFSet.pair (zfNat.{u} k) t ∧ ZFSet.pair kt A ∈ Φ ∧
              ∃ u ∈ A, poset.Le p u) ∧
            ∀ r ∈ n, ∀ i ∈ dom s, ∀ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α r →
              ∀ x ∈ κ, ZFSet.pair pa x ∈ π → ZFSet.pair i x ∈ e →
                ∀ b ∈ zfNat.{u} 2, ZFSet.pair i b ∈ s → ZFSet.pair r b ∈ t)) S₀
  have hQ₀M : Q₀ ∈ M := by
    let shPull : ℕ → ℕ := fun i => match i with
      | 0 => 4 | 1 => 5 | 2 => 0 | 3 => 9 | 4 => 10 | _ => 11
    let covCond := PureDelta0.ball 3 (PureDelta0.bex_dom 5 (PureDelta0.bex 14
      ((PureDelta0.isPair 16 2 0).and (PureDelta0.bex 17
        ((PureDelta0.pair_mem 1 0 19).and (PureDelta0.pair_mem 2 0 14))))))
    let hasLeT := PureDelta0.bex_ran 18 (PureDelta0.bex 20 ((PureDelta0.isPair 22 2 0).and
      ((PureDelta0.pair_mem 0 1 20).and (PureDelta0.bex 1 (PureDelta0.pair_mem 5 0 24)))))
    let matchT := PureDelta0.ball 4 (PureDelta0.ball_dom 6 (PureDelta0.ball 15
      ((PureDelta0.isPair 17 2 0).imp (PureDelta0.ball 18 ((PureDelta0.pair_mem 1 0 20).imp
        ((PureDelta0.pair_mem 2 0 15).imp (PureDelta0.ball 16
          ((PureDelta0.pair_mem 3 0 10).imp (PureDelta0.pair_mem 4 0 5)))))))))
    have hRaw := PureDelta0.ball 1 (PureDelta0.ball 3 ((PureDelta0.pair_mem 1 0 5).imp
      (PureDelta0.bex 0 (PureDelta0.bex 7 ((PureDelta0.isPair 9 0 1).and
        ((rnd_pureDelta0_memPullback.reindex shPull).and
         (covCond.imp (PureDelta0.bex 16 ((rnd_pureDelta0_domEq 0 4).and
           (hasLeT.and matchT))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, PowP, FFun, TSet, e_I, e, zfNat.{u} 2, ZFSet.prod κ ZFSet.omega.{u},
        α, κ, π, rndBinSeqs.{u}, Φ, Dom, zfNat.{u} k, poset.le]
      (by simp [hW, hPowPM, hFFunM, hTSetM, he_IM, heM, h2M, TransitiveModel.prod_mem hκM hW,
        hαM, hκM, hπM, hB, hΦM, hDomM, TransitiveModel.trans hW (zfNat_mem_omega k), poset.le_mem])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [poset, ForcingPoset.Le, Function.comp_apply,
        shPull, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      hS₀M
  refine ⟨Q₀, hQ₀M, fun s => ?_⟩
  rw [ZFSet.mem_sep]
  refine and_congr_right fun hsS₀ => ⟨fun hAll m => ?_, fun hAll n hn Fn _ hFn => ?_⟩
  · have hPair := pair_apply_mem (isFunction_of_isFunc hFFunFunc)
      ((dom_eq_of_isFunc hFFunFunc).symm ▸ zfNat_mem_omega m)
    obtain ⟨p, hpFn, R, _, hpEq, hsPull, hCyl⟩ :=
      hAll (zfNat m) (zfNat_mem_omega m) _ (apply_mem_codomain hFFunFunc (zfNat_mem_omega m)) hPair
    obtain ⟨i, hiEq⟩ := (hRSeqIff m p).mp hpFn
    obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hiEq.symm.trans hpEq)
    refine mem_rndFinUnion.mpr ⟨i, ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr ⟨hS₀Pr.1.1 hsS₀, hsPull⟩,
      ZFSet.mem_sep.mpr ⟨hS₀Pr.1.1 hsS₀, fun hDomAll => ?_⟩⟩⟩
    have hCov : ∀ r ∈ zfNat.{u} m, ∃ i_s ∈ dom s, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u},
        pa = ZFSet.pair α r ∧ ∃ x ∈ κ, ZFSet.pair pa x ∈ π ∧ ZFSet.pair i_s x ∈ e := by
      intro r hr
      obtain ⟨rv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hr)
      have hrv : rv < m := zfNat_mem_iff.mp hr
      have hpa := ZFSet.pair_mem_prod.mpr ⟨hακ, zfNat_mem_omega rv⟩
      have hπx := pair_apply_mem (isFunction_of_isFunc hπInj.1)
        ((dom_eq_of_isFunc hπInj.1).symm ▸ hpa)
      have hex := (hIdxSpec rv).symm ▸ pair_apply_mem (isFunction_of_isFunc heInj.1)
        ((dom_eq_of_isFunc heInj.1).symm ▸ zfNat_mem_omega (idxOf rv))
      exact ⟨zfNat (idxOf rv), hDomAll ⟨rv, hrv⟩, _, hpa, rfl, _, apply_mem_codomain hπInj.1 hpa,
        hπx, hex⟩
    obtain ⟨t, htB, hDomT, ⟨A, _, kt, _, hktEq, hktA, u, huA, huLe⟩, hMatch⟩ := hCyl hCov
    obtain ⟨w, rfl⟩ := exists_rndOfFinBool
      ((mem_rndLevel (zfNat_mem_omega m)).mp (ZFSet.mem_sep.mpr ⟨htB, hDomT⟩))
    have hAEq : A = apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} w)) :=
      (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) (hktEq ▸ hktA)).symm
    have hwPat : w ∈ (open Classical in Finset.univ.filter fun v =>
        ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)),
          poset.Le (ZFSet.pair e_I (RSeq m i)) u) := by
      classical exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, u, hAEq ▸ huA, hiEq ▸ huLe⟩
    refine ⟨w, hwPat, fun r => ?_⟩
    obtain ⟨b, hbS⟩ := mem_dom.mp (hDomAll r)
    obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp (hS₀Pr.1.1 hsS₀)
    have hb2 : b ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (hsF.1 hbS)).2
    have hpa := ZFSet.pair_mem_prod.mpr ⟨hακ, zfNat_mem_omega r.val⟩
    have hπx := pair_apply_mem (isFunction_of_isFunc hπInj.1) ((dom_eq_of_isFunc hπInj.1).symm ▸
      hpa)
    have hex := (hIdxSpec r.val).symm ▸ pair_apply_mem (isFunction_of_isFunc heInj.1)
      ((dom_eq_of_isFunc heInj.1).symm ▸ zfNat_mem_omega (idxOf r.val))
    have hInW := hMatch (zfNat r.val) (zfNat_mem_iff.mpr r.isLt) (zfNat (idxOf r.val))
      (hDomAll r) _ hpa rfl _ (apply_mem_codomain hπInj.1 hpa) hπx hex b hb2 hbS
    obtain ⟨r', hr', hbEq⟩ := (pair_mem_rndOfFinBool_iff w _ _).mp hInW
    have hEqR : r = r' := Fin.ext (zfNat_injective hr')
    subst hEqR; rw [hbEq] at hbS
    cases hwr : w r <;> simp only [hwr, Bool.false_eq_true, ↓reduceIte] at hbS ⊢
    · exact hbS
    · exact hbS
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    have hFnEq : Fn = apply FFun (zfNat.{u} m) :=
      (apply_eq_of_mem (isFunction_of_isFunc hFFunFunc) hFn).symm
    subst hFnEq
    obtain ⟨i, hi⟩ := mem_rndFinUnion.mp (hAll m)
    obtain ⟨hsPull, hsCyl⟩ := ZFSet.mem_inter.mp hi
    refine ⟨ZFSet.pair e_I (RSeq m i), (hRSeqIff m _).mpr ⟨i, rfl⟩, RSeq m i,
      (TransitiveModel.mem_powersetIn hB).mpr ⟨(hRSeqM m i).1, (hRSeqM m i).2.1.1⟩,
      rfl, (ZFSet.mem_sep.mp hsPull).2, fun hCov => ?_⟩
    have hDomAll : ∀ r : Fin m, zfNat.{u} (idxOf r.val) ∈ dom s := fun r => by
      obtain ⟨i_s, hi_s, pa, _, rfl, x, _, hπx, hi_sx⟩ :=
        hCov (zfNat r.val) (zfNat_mem_iff.mpr r.isLt)
      have hxEq : apply π (ZFSet.pair α (zfNat.{u} r.val)) = x :=
        apply_eq_of_mem (isFunction_of_isFunc hπInj.1) hπx
      have hiEq : i_s = zfNat.{u} (idxOf r.val) :=
        heInj.apply_inj (ZFSet.pair_mem_prod.mp (heInj.1.1 hi_sx)).1 (zfNat_mem_omega _)
          ((apply_eq_of_mem (isFunction_of_isFunc heInj.1) hi_sx).trans
            (hxEq.symm.trans (hIdxSpec r.val).symm))
      exact hiEq ▸ hi_s
    obtain ⟨w, hwPat, hwS⟩ := (ZFSet.mem_sep.mp hsCyl).2 hDomAll
    obtain ⟨u, huΦ, huLe⟩ := by classical exact (Finset.mem_filter.mp hwPat).2
    have hks : ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} w) ∈ Dom :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, ZFSet.sep_subset (rndOfFinBool_mem_rndLevel w)⟩
    have hPairΦ :=
      pair_apply_mem (isFunction_of_isFunc hΦFunc) ((dom_eq_of_isFunc hΦFunc).symm ▸ hks)
    refine ⟨rndOfFinBool.{u} w, ZFSet.sep_subset (rndOfFinBool_mem_rndLevel w),
      dom_eq_of_isFunc (rndOfFinBool_isFunc w),
      ⟨apply Φ _, mem_ran.mpr ⟨_, hPairΦ⟩, _, hks, rfl, hPairΦ, u, huΦ, huLe⟩,
      fun r hr i_s hi_s pa _ hpaEq x _ hπx hi_sx b _ hsb => ?_⟩
    subst hpaEq
    obtain ⟨rv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hr)
    have hrv : rv < m := zfNat_mem_iff.mp hr
    have hxEq := apply_eq_of_mem (isFunction_of_isFunc hπInj.1) hπx
    have hiEq : i_s = zfNat.{u} (idxOf rv) :=
      heInj.apply_inj (ZFSet.pair_mem_prod.mp (heInj.1.1 hi_sx)).1 (zfNat_mem_omega _)
        ((apply_eq_of_mem (isFunction_of_isFunc heInj.1) hi_sx).trans
          (hxEq.symm.trans (hIdxSpec rv).symm))
    subst hiEq
    obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp (hS₀Pr.1.1 hsS₀)
    have hEqb := (isFunction_of_isFunc hsF).2 _ b _ hsb (hwS ⟨rv, hrv⟩)
    rw [hEqb]
    refine (pair_mem_rndOfFinBool_iff w _ _).mpr ⟨⟨rv, hrv⟩, rfl, ?_⟩
    cases w ⟨rv, hrv⟩ <;> rfl

/-- Density of `rndNullAvoidB1 ∨ rndNullAvoidB2` whenever `J_α` is disjoint from `ran e_I`. -/
private theorem rnd_avoid_nullCode_dense {κ π α e_I Φ : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hπM : π ∈ M) (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π) (hακ : α ∈ κ)
    (he_IF : e_I ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) (hCovI : ZFSet.omega.{u} ⊆ ran e_I)
    (hDisj : ∀ n ∈ ZFSet.omega.{u}, apply π (ZFSet.pair α n) ∉ ran e_I)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ)))
    (hΦSupp : ∀ x ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}, ∀ u ∈ apply Φ x,
      ∃ e_u T_u, u = ZFSet.pair e_u T_u ∧ ran e_u ⊆ ran e_I) :
    (randomPoset M κ hκM hωκ).IsDense
      (ZFSet.sep (fun q => rndNullAvoidB1 M κ hκM hωκ π α Φ q ∨
        rndNullAvoidB2 M κ hκM hωκ Φ q) (randomPoset M κ hκM hωκ).P) := by
  let poset := randomPoset M κ hκM hωκ
  intro p₀ hp₀
  by_cases hB2 : ∃ q ∈ poset.P, poset.Le q p₀ ∧ rndNullAvoidB2 M κ hκM hωκ Φ q
  · obtain ⟨q, hqP, hqLe, hqB2⟩ := hB2
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr hqB2⟩, hqLe⟩
  · push Not at hB2
    have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
    have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
    have hαM : α ∈ M := TransitiveModel.trans hκM hακ
    let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
    let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
    let PowP := TransitiveModel.powersetIn M poset.P
    have hDomM : Dom ∈ M := TransitiveModel.prod_mem hW hB
    have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
    have hPowPM : PowP ∈ M := TransitiveModel.powersetIn_mem poset.P_mem
    obtain ⟨e₀, he₀F, T₀, hT₀P, rfl, he₀Inj, hCov₀, hPr₀, hPos₀⟩ :=
      (mem_randomPoset_P hκM hωκ).mp hp₀
    have he₀M : e₀ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₀F).1
    have hT₀M : T₀ ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hT₀P).1
    have he_IM : e_I ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he_IF).1
    obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
    -- Choose `k, m₀ : ℕ` so `1 / (k + 1) < rndMeas T₀ / 4` and `1 / (4 * m₀) < rndMeas T₀ / 4`.
    obtain ⟨k, hkGt⟩ := exists_nat_gt (4 / rndMeas T₀)
    have hkSmall : (1 : ℝ) / ((k : ℝ) + 1) < rndMeas T₀ / 4 := by
      rw [div_lt_div_iff₀ (by positivity) (by positivity)]
      have := (div_lt_iff₀ hPos₀).mp hkGt; linarith
    obtain ⟨m₀, hm₀Gt⟩ := exists_nat_gt (1 / rndMeas T₀)
    have hm₀Pos : 0 < m₀ := by
      by_contra h0; push Not at h0
      have hm0 : m₀ = 0 := Nat.eq_zero_of_le_zero h0
      rw [hm0] at hm₀Gt; simp only [Nat.cast_zero] at hm₀Gt
      have : (0 : ℝ) < 1 / rndMeas T₀ := by positivity
      linarith
    have hmSmall : (1 : ℝ) / (4 * (m₀ : ℝ)) < rndMeas T₀ / 4 := by
      rw [div_lt_div_iff₀ (by positivity) (by positivity)]
      have := (div_lt_iff₀ hPos₀).mp hm₀Gt; linarith
    -- Build common support `e : ω ↪ κ` covering `ran e₀ ∪ ran e_I ∪ J_α`.
    obtain ⟨e, heF, heInj, hRan0, hRanI, idxOf, hIdxInjAll, hIdxSpec⟩ :=
      rnd_avoid_nullCode_common_enum hκM hπM hπInj hακ he₀F he₀Inj hCov₀ he_IF he_IInj
    have heM : e ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp heF).1
    -- Build `FFun : ω → PowP` inside `M` via `rnd_build_exhaustion_fun`.
    obtain ⟨FFun, hFFunM, hFFunFunc, hFFunSpec⟩ :=
      rnd_build_exhaustion_fun (k := k) (m₀ := m₀) hκM hωκ hm₀Pos he_IF he_IInj hCovI hΦFuns hΦSupp
    let S₀ := rndPullbackTree e₀ e T₀
    have hS₀M : S₀ ∈ M := rndPullbackTree_mem he₀M heM hT₀M
    have hS₀Pr : rndIsPrunedTree S₀ := rndPullbackTree_isPrunedTree he₀Inj heInj hPr₀
    -- Unpack `FFun` into concrete `j m`, `R m`, `Pat m`, `G m` and build `Q₀ ⊆ S₀` inside `M`.
    let jSeq (m : ℕ) : ℕ := Classical.choose (hFFunSpec m).2.2
    let RSeq (m : ℕ) : Fin (jSeq m) → ZFSet.{u} :=
      Classical.choose (Classical.choose_spec (hFFunSpec m).2.2)
    have hRSeqSpec : ∀ m,
        (∀ i, RSeq m i ∈ M ∧ rndIsPrunedTree (RSeq m i)) ∧
        (∀ a b, a ≠ b → RSeq m a ≠ RSeq m b) ∧
        (∀ p, p ∈ apply FFun (zfNat.{u} m) ↔ ∃ i : Fin (jSeq m), p = ZFSet.pair e_I (RSeq m i)) ∧
        (∀ i, ∀ s ∈ rndLevel (zfNat.{u} m),
          (∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s), poset.Le (ZFSet.pair e_I (RSeq m i)) u) ∨
          (∀ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s),
            ¬ poset.Compat (ZFSet.pair e_I (RSeq m i)) u)) ∧
        1 - (1 : ℝ) / ((8 * m₀ : ℝ) * (2 : ℝ) ^ m) ≤ rndMeas (rndFinUnion (RSeq m)) :=
      fun m => Classical.choose_spec (Classical.choose_spec (hFFunSpec m).2.2)
    let idx (m : ℕ) (r : Fin m) : ℕ := idxOf r.val
    let Pat (m : ℕ) (i : Fin (jSeq m)) : Finset (Fin m → Bool) := open Classical in
      Finset.univ.filter fun v =>
        ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)),
          poset.Le (ZFSet.pair e_I (RSeq m i)) u
    let G (m : ℕ) : ZFSet.{u} :=
      rndFinUnion fun i : Fin (jSeq m) =>
        rndPullbackTree e_I e (RSeq m i) ∩ rndCylTree (idx m) (Pat m i)
    obtain ⟨Q₀, hQ₀M, hQ₀Char⟩ := rnd_avoid_nullCode_Q0_mem_and_char (k := k) hκM hωκ hπM hπInj
      hακ he_IM heM heInj hΦFuns hFFunM hFFunFunc hS₀M hS₀Pr idxOf hIdxSpec jSeq RSeq
      (fun m i => (hRSeqSpec m).1 i) (fun m => (hRSeqSpec m).2.2.1)
    -- `Q₀` is a tree of measure `≥ rndMeas T₀ / 2 > 0`!
    have hQ₀Tree : rndIsTree Q₀ :=
      ⟨fun s h => hS₀Pr.1.1 ((hQ₀Char s).mp h).1, fun s hs l hl hsub => by
        obtain ⟨hsS₀, hAll⟩ := (hQ₀Char s).mp hs
        exact (hQ₀Char _).mpr ⟨hS₀Pr.1.2 s hsS₀ l hl hsub, fun m =>
          (rndFinUnion_isTree fun i => rndIsTree_inter
            (rndPullbackTree_isPrunedTree he_IInj heInj (hRSeqSpec m |>.1 i |>.2)).1
            (rndCylTree_isTree _ _)).2 s (hAll m) l hl hsub⟩⟩
    have hQ₀Meas : rndMeas T₀ / 2 ≤ rndMeas Q₀ := rndMeas_iInter_ge hQ₀Char
      (rnd_avoid_nullCode_level_meas hκM hωκ hm₀Pos hp₀ he_IF he_IInj hCovI heF heInj hRan0 hRanI
        hΦFuns hB2 hkSmall hmSmall idx (fun _ _ _ h => Fin.ext (hIdxInjAll h))
        (fun _ r => (hIdxSpec r.val).symm ▸ hDisj (zfNat r.val) (zfNat_mem_omega r.val))
        (fun _ _ _ _ => rfl) jSeq RSeq (fun m i => (hRSeqSpec m).1 i |>.1)
        (fun m i => (hRSeqSpec m).1 i |>.2)
        (fun m i => by
          obtain ⟨_, _, _, _, hEq, _, _, _, hP⟩ := (mem_randomPoset_P hκM hωκ).mp
            ((hFFunSpec m).1 ((hRSeqSpec m).2.2.1 _ |>.mpr ⟨i, rfl⟩))
          obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hP)
        (fun m a b hab => by
          apply le_antisymm _ (rndMeas_nonneg _)
          by_contra hPos; push Not at hPos
          have hpA := (hRSeqSpec m).2.2.1 _ |>.mpr ⟨a, rfl⟩
          have hpB := (hRSeqSpec m).2.2.1 _ |>.mpr ⟨b, rfl⟩
          have hComp := (randomPoset_compat_iff hκM hωκ ((hFFunSpec m).1 hpA) ((hFFunSpec m).1 hpB)
            he_IF he_IInj (fun _ h => h) (fun _ h => h)).mpr (by
              rwa [rndPullbackTree_self he_IInj (hRSeqSpec m |>.1 a |>.2),
                rndPullbackTree_self he_IInj (hRSeqSpec m |>.1 b |>.2)])
          exact (hFFunSpec m).2.1.2 _ hpA _ hpB (fun h =>
            (hRSeqSpec m).2.1 a b hab (ZFSet.pair_inj.mp h).2)
            hComp)
        (fun m => (hRSeqSpec m).2.2.2.1) (fun m => (hRSeqSpec m).2.2.2.2))
    let Q := rndPrune Q₀
    have hQPos0 : 0 < rndMeas Q₀ := by linarith
    have hQM : Q ∈ M := rndPrune_mem hQ₀M
    have hQPr : rndIsPrunedTree Q := rndPrune_isPrunedTree_of_pos hQ₀Tree hQPos0
    have hQPos : 0 < rndMeas Q := (rndMeas_rndPrune hQ₀Tree).symm ▸ hQPos0
    have hQP : ZFSet.pair e Q ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
      ⟨e, heF, Q, (TransitiveModel.mem_powersetIn hB).mpr ⟨hQM, hQPr.1.1⟩, rfl,
       heInj, fun x hx => hRan0 (hCov₀ hx), hQPr, hQPos⟩
    have hQLe : poset.Le (ZFSet.pair e Q) (ZFSet.pair e₀ T₀) :=
      (randomPoset_le_iff hκM hωκ).mpr ⟨hQP, hp₀, hRan0, fun s hs =>
        ((hQ₀Char s).mp (ZFSet.sep_subset hs)).1⟩
    -- Prove `(e, Q)` satisfies `rndNullAvoidB1` with witness `zfNat k`!
    exact ⟨ZFSet.pair e Q, ZFSet.mem_sep.mpr ⟨hQP, Or.inl (rnd_avoid_nullCode_b1_step hκM hωκ hπInj
      hακ he_IInj heInj hRanI hΦFuns idxOf hIdxSpec jSeq RSeq (fun m i => (hRSeqSpec m).1 i |>.2)
      (fun m i => (hFFunSpec m).1 ((hRSeqSpec m).2.2.1 _ |>.mpr ⟨i, rfl⟩))
      (fun m s hs => ((hQ₀Char s).mp (ZFSet.sep_subset hs)).2 m))⟩, hQLe⟩

end NullCodeAvoidance

/-! ### Part 2: `rndReal_avoids_nullCode` and `randomPoset_existsSierpinskiSetIn` -/

section RandomSierpinski

/-- For any finite prefix `s ⊆ rndReal α` and any condition `q ∈ G`, there is an extension
`w ∈ G` of `q` that forces every bit of `s` along `J_α`. -/
private theorem rndReal_exists_forcesSeq (M : CTM.{u}) {κ π α : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hπM : π ∈ M.carrier) (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π) (hακ : α ∈ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G)
    {q s : ZFSet.{u}} (hqG : q ∈ G) (hsB : s ∈ rndBinSeqs.{u})
    (hsSub : s ⊆ rndReal M hκM hωκ π G α) :
    let poset := randomPoset M.carrier κ hκM hωκ
    ∃ w ∈ G, poset.Le w q ∧ rndForcesSeq M.carrier κ π α w s := by
  have : TransitiveModel M.carrier := M.model
  let poset := randomPoset M.carrier κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  obtain ⟨nW, hnW, hsF⟩ := mem_finSeqs.mp hsB
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
  have hRealSpec := rndReal_mem_cantorRealsIn M hκM hωκ hπM hπInj hακ hG
  have hStep : ∀ m : ℕ, m ≤ n → ∃ w ∈ G, poset.Le w q ∧
      rndForcesSeq M.carrier κ π α w (restrict s (zfNat.{u} m)) := by
    intro m; induction m with
    | zero =>
      intro _
      obtain ⟨eq, heqF, Tq, hTqP, hqEq, _, _, _, _⟩ :=
        (mem_randomPoset_P hκM hωκ).mp (hG.toIsFilter.subset hqG)
      refine ⟨q, hqG, poset.le_refl q (hG.toIsFilter.subset hqG), eq, heqF, Tq, hTqP, hqEq,
        fun r hr => ?_⟩
      exfalso; exact ZFSet.notMem_empty r (ZFSet.mem_inter.mp (dom_restrict ▸ hr)).2
    | succ m ih =>
      intro hm
      obtain ⟨w₁, hw₁G, hw₁Le, hw₁F⟩ := ih (Nat.le_of_succ_le hm)
      have hpa := ZFSet.pair_mem_prod.mpr ⟨hακ, zfNat_mem_omega m⟩
      let x := apply π (ZFSet.pair α (zfNat.{u} m))
      have hxκ : x ∈ κ := apply_mem_codomain hπInj.1 hpa
      have hπx : ZFSet.pair (ZFSet.pair α (zfNat.{u} m)) x ∈ π :=
        pair_apply_mem (isFunction_of_isFunc hπInj.1) ((dom_eq_of_isFunc hπInj.1).symm ▸ hpa)
      obtain ⟨hDM, hDDense⟩ := rnd_decide_bit_dense (M := M.carrier) hκM hωκ hxκ
      obtain ⟨p, hpG, hpD⟩ := hG.meets_dense _ hDM hDDense
      obtain ⟨w, hwG, hww₁, hwp⟩ := hG.toIsFilter.directed hw₁G hpG
      have hwP := hG.toIsFilter.subset hwG
      obtain ⟨ew, hewF, Tw, hTwP, rfl, hewInj, _, hPrw, _⟩ := (mem_randomPoset_P hκM hωκ).mp hwP
      obtain ⟨_, ep, hepF, Tp, hTpP, rfl, ip, hipW, hipx, hForb⟩ := ZFSet.mem_sep.mp hpD
      obtain ⟨_, _, hRanP, hTwSubP⟩ := (randomPoset_le_iff hκM hωκ).mp hwp
      obtain ⟨_, _, _, _, _, hepInj, _, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp
        (hG.toIsFilter.subset hpG)
      have hxRanW : x ∈ ran ew := hRanP (mem_ran.mpr ⟨ip, hipx⟩)
      obtain ⟨iw, hiwx⟩ := mem_ran.mp hxRanW
      have hiwW : iw ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (hewInj.1.1 hiwx)).1
      have hForbW : ∀ b₀ ∈ zfNat.{u} 2, (∀ t ∈ Tp, ZFSet.pair ip b₀ ∉ t) →
          ∀ t ∈ Tw, ZFSet.pair iw b₀ ∉ t := fun b₀ hb₀ hTp t htTw hMem => by
        obtain ⟨ipV, rfl⟩ := mem_omega_iff.mp hipW
        obtain ⟨u, huTp, hDomU, hAg⟩ :=
          (ZFSet.mem_sep.mp (hTwSubP htTw)).2 (zfNat (ipV + 1)) (zfNat_mem_omega _)
        exact hTp u huTp (hAg iw (mem_dom.mpr ⟨b₀, hMem⟩) (zfNat ipV)
          (zfNat_mem_iff.mpr (Nat.lt_succ_self ipV)) x (mem_ran.mpr ⟨zfNat ipV, hipx⟩)
          hiwx hipx b₀ hb₀ hMem)
      have hF₁ := rndForcesSeq_mono hκM hωκ hww₁ hw₁F
      obtain ⟨_, _, _, _, hEqW, hF₁All⟩ := hF₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqW
      refine ⟨ZFSet.pair ew Tw, hwG, poset.le_trans hww₁ hw₁Le, ew, hewF, Tw, hTwP, rfl,
        fun r hr b hb hrb => ?_⟩
      have hrSucc : r ∈ insert (zfNat.{u} m) (zfNat.{u} m) :=
        (ZFSet.mem_inter.mp (dom_restrict ▸ hr)).2
      rcases ZFSet.mem_insert_iff.mp hrSucc with rfl | hrm
      · have hRealF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) (rndReal M hκM hωκ π G α) := by
          have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
          exact ((mem_cantorRealsIn (M := (M.extend poset hG).carrier)).mp hRealSpec.1).2
        have hrbReal : ZFSet.pair (zfNat.{u} m) b ∈ rndReal M hκM hωκ π G α :=
          hsSub (mem_restrict.mp hrb).1
        refine ⟨iw, hiwW, _, hpa, rfl, x, hxκ, hπx, hiwx, fun hb1 => ?_, fun hb0 => ?_⟩
        · rcases hForb with hF0 | hF1
          · exact hForbW (zfNat 0) (zfNat_mem_iff.mpr (by omega)) hF0
          · exfalso
            have h0Real := hRealSpec.2.2 ep Tp ip (zfNat m) x hpG hipW (zfNat_mem_omega m)
              hπx hipx hF1
            exact zfNat_zero_ne_zfNat_one
              ((isFunction_of_isFunc hRealF).2 _ (zfNat 0) (zfNat 1) h0Real (hb1 ▸ hrbReal))
        · rcases hForb with hF0 | hF1
          · exfalso
            have h1Real := hRealSpec.2.1 ep Tp ip (zfNat m) x hpG hipW (zfNat_mem_omega m)
              hπx hipx hF0
            exact zfNat_zero_ne_zfNat_one
              ((isFunction_of_isFunc hRealF).2 _ (zfNat 0) (zfNat 1) (hb0 ▸ hrbReal) h1Real)
          · exact hForbW (zfNat 1) (zfNat_mem_iff.mpr (by omega)) hF1
      · have hrDom1 : r ∈ dom (restrict s (zfNat.{u} m)) :=
          dom_restrict.symm ▸ ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp (dom_restrict ▸ hr)).1, hrm⟩
        exact hF₁All r hrDom1 b hb (mem_restrict.mpr ⟨(mem_restrict.mp hrb).1, r, hrm, b, rfl⟩)
  obtain ⟨w, hwG, hwLe, hwF⟩ := hStep n le_rfl
  have hResEq : restrict s (zfNat.{u} n) = s := by
    ext pr; rw [mem_restrict]; constructor
    · exact fun h => h.1
    · intro hpr
      obtain ⟨r, hr, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
      exact ⟨hpr, r, hr, b, rfl⟩
  exact ⟨w, hwG, hwLe, hResEq ▸ hwF⟩

/-- **Unified Null-Code Avoidance Theorem**: if `c ∈ M[G]` is a `G_δ` null code whose membership
relation `(k, s) ↦ s ∈ c(k)` is represented by a nice antichain map `Φ : (ω × 2^{<ω}) → A(P)`
supported on `ran e_I` disjoint from `J_α = { π(α, n) | n ∈ ω }`, then `rndReal α` avoids the
null set coded by `c`. -/
private theorem rndReal_avoids_nullCode (M : CTM.{u}) {κ π α e_I Φ c : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hπM : π ∈ M.carrier) (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π) (hακ : α ∈ κ)
    (he_IF : e_I ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) (hCovI : ZFSet.omega.{u} ⊆ ran e_I)
    (hDisj : ∀ n ∈ ZFSet.omega.{u}, apply π (ZFSet.pair α n) ∉ ran e_I)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M.carrier (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
      (antichainsIn M.carrier (randomPoset M.carrier κ hκM hωκ)))
    (hΦSupp : ∀ x ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}, ∀ u ∈ apply Φ x,
      ∃ e_u T_u, u = ZFSet.pair e_u T_u ∧ ran e_u ⊆ ran e_I)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G)
    (hcNull : letI := (M.extend (randomPoset M.carrier κ hκM hωκ) hG).model
      IsNullCodeIn (M.extend (randomPoset M.carrier κ hκM hωκ) hG).carrier c)
    (hΦRep : ∀ k ∈ ZFSet.omega.{u}, ∀ s ∈ rndBinSeqs.{u},
      s ∈ apply c k ↔ ∃ u ∈ apply Φ (ZFSet.pair k s), u ∈ G) :
    ¬ InNullCode (rndReal M hκM hωκ π G α) c := by
  have : TransitiveModel M.carrier := M.model
  let poset := randomPoset M.carrier κ hκM hωκ
  let MG := (M.extend poset hG).carrier
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hDomM : ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u} ∈ M.carrier :=
    TransitiveModel.prod_mem hW hB
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  have hαM : α ∈ M.carrier := TransitiveModel.trans hκM hακ
  obtain ⟨q, hqG, hqD⟩ := hG.meets_dense _
    (rndNullAvoid_dense_mem (M := M.carrier) hκM hωκ hπM hαM hΦM)
    (rnd_avoid_nullCode_dense (M := M.carrier) hκM hωκ hπM hπInj hακ he_IF he_IInj hCovI hDisj
      hΦFuns hΦSupp)
  rcases (ZFSet.mem_sep.mp hqD).2 with ⟨kW, hkW, hB1⟩ | ⟨kW, hkW, hB2⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
    intro hInNull
    refine hInNull k fun s hsB hsSub => ?_
    obtain ⟨w, hwG, hwLe, hwF⟩ := rndReal_exists_forcesSeq M hκM hωκ hπM hπInj hακ hG hqG hsB hsSub
    obtain ⟨A, _, ks, _, hksEq, hksA, u, huA, hComp⟩ :=
      hB1 s hsB w (hG.toIsFilter.subset hwG) hwLe hwF
    have hAEq : A = apply Φ (ZFSet.pair (zfNat.{u} k) s) :=
      (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) (hksEq ▸ hksA)).symm
    -- Show `u` is compatible with `w` and lies in `apply Φ (k, s)` (wait: `w` might not be ≤ `u`!
    -- Instead use a dense set below `q`? Wait: `u` is compatible with EVERY `w ≤ q` forcing `s`,
    -- and since `rndForcesSeq` is preserved under extensions, `u ∈ apply Φ (k, s)` is PREDENSE
    -- below `w`!)
    have hPred : ∀ w' ∈ poset.P, poset.Le w' w →
        ∃ u' ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s), poset.Compat w' u' := fun w' hw'P hw'Le => by
      obtain ⟨A', _, ks', _, hks'Eq, hks'A, u', hu'A, hComp'⟩ :=
        hB1 s hsB w' hw'P (poset.le_trans hw'Le hwLe)
          (rndForcesSeq_mono hκM hωκ hw'Le hwF)
      have hA'Eq : A' = apply Φ (ZFSet.pair (zfNat.{u} k) s) :=
        (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) (hks'Eq ▸ hks'A)).symm
      exact ⟨u', hA'Eq ▸ hu'A, hComp'⟩
    -- Meet the dense set `D_hit = { r ∈ P | (∃ u' ∈ apply Φ (k, s), Le r u') ∨ ¬ Compat r w }`!
    let A0 := apply Φ (ZFSet.pair (zfNat.{u} k) s)
    have hA0M : A0 ∈ M.carrier :=
      ((mem_antichainsIn poset).mp (apply_mem_codomain hΦFunc
        (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hsB⟩))).1
    have hwM : w ∈ M.carrier := TransitiveModel.trans poset.P_mem (hG.toIsFilter.subset hwG)
    let Dhit := ZFSet.sep (fun r => (∃ u' ∈ A0, poset.Le r u') ∨ ¬ poset.Compat r w) poset.P
    have hDhitM : Dhit ∈ M.carrier := by
      have hRaw := (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)).or
        (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 5 3))).not
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [A0, poset.le, poset.P, w]
        (by simp [hA0M, poset.le_mem, poset.P_mem, hwM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [poset, ForcingPoset.Le, ForcingPoset.Compat, envCons_zero, envCons_succ,
          envOfList, List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
    have hDhitDense : poset.IsDense Dhit := fun p hp => by
      by_cases hC : poset.Compat p w
      · obtain ⟨w', hw'P, hw'p, hw'w⟩ := hC
        obtain ⟨u', hu'A0, r, hrP, hrw', hru'⟩ := hPred w' hw'P hw'w
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl ⟨u', hu'A0, hru'⟩⟩, poset.le_trans hrw' hw'p⟩
      · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, Or.inr hC⟩, poset.le_refl p hp⟩
    obtain ⟨r, hrG, hrD⟩ := hG.meets_dense Dhit hDhitM hDhitDense
    rcases (ZFSet.mem_sep.mp hrD).2 with ⟨u', hu'A0, hru'⟩ | hInc
    · exact (hΦRep (zfNat k) (zfNat_mem_omega k) s hsB).mpr
        ⟨u', hu'A0, hG.toIsFilter.upward hrG
          (((mem_antichainsIn poset).mp (apply_mem_codomain hΦFunc
            (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hsB⟩))).2.1 hu'A0) hru'⟩
    · exact (hInc (hG.toIsFilter.compat hrG hwG)).elim
  · exfalso
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
    rcases hB2 with ⟨s, hsB, t, htB, hts, ⟨A, _, ks, _, hksEq, hksA, u, huA, hqu⟩, hIncT⟩ |
      ⟨nW, hnW, S, hSPow, hDecS, hNotCompl⟩
    · have hAEq : A = apply Φ (ZFSet.pair (zfNat.{u} k) s) :=
        (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) (hksEq ▸ hksA)).symm
      have huP : u ∈ poset.P :=
        ((mem_antichainsIn poset).mp (apply_mem_codomain hΦFunc
          (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hsB⟩))).2.1 (hAEq ▸ huA)
      have hsIn : s ∈ apply c (zfNat.{u} k) :=
        (hΦRep (zfNat k) (zfNat_mem_omega k) s hsB).mpr
          ⟨u, hAEq ▸ huA, hG.toIsFilter.upward hqG huP hqu⟩
      have hPrK := (hcNull.2 k).1
      obtain ⟨mW, hmW, htF⟩ := mem_finSeqs.mp htB
      have hDomT : dom t = mW := dom_eq_of_isFunc htF
      have htSubDom : mW ⊆ dom s := fun x hx => by
        obtain ⟨y, hxy⟩ := mem_dom.mp (hDomT.symm ▸ hx)
        exact mem_dom.mpr ⟨y, hts hxy⟩
      have htEqRes : t = restrict s mW := by
        obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp hsB
        ext pr; rw [mem_restrict]; constructor
        · intro hpr
          obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hpr)
          exact ⟨hts hpr, x, hx, y, rfl⟩
        · rintro ⟨hprs, x, hx, y, rfl⟩
          obtain ⟨y', hxy'⟩ := mem_dom.mp (hDomT.symm ▸ hx)
          exact (isFunction_of_isFunc hsF).2 x y y' hprs (hts hxy') ▸ hxy'
      have htIn : t ∈ apply c (zfNat.{u} k) := htEqRes ▸ hPrK.1.2 s hsIn mW hmW htSubDom
      obtain ⟨u', hu'Φ, hu'G⟩ := (hΦRep (zfNat k) (zfNat_mem_omega k) t htB).mp htIn
      have hkt := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, htB⟩
      have hPairΦ :=
        pair_apply_mem (isFunction_of_isFunc hΦFunc) ((dom_eq_of_isFunc hΦFunc).symm ▸ hkt)
      exact hIncT _ (mem_ran.mpr ⟨_,
        hPairΦ⟩) _ hkt rfl hPairΦ u' hu'Φ (hG.toIsFilter.compat hqG hu'G)
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
      have hSM : S ∈ M.carrier := ((TransitiveModel.mem_powersetIn hB).mp hSPow).1
      have hLevEq : rndLevelSet S n = cantorLevelSet (apply c (zfNat.{u} k)) n := by
        ext v
        have hvB : rndOfFinBool.{u} v ∈ rndBinSeqs.{u} :=
          ZFSet.sep_subset (rndOfFinBool_mem_rndLevel v)
        have hvDom : dom (rndOfFinBool.{u} v) = zfNat.{u} n :=
          dom_eq_of_isFunc (rndOfFinBool_isFunc v)
        have hEqDef : rndOfFinBool.{u} v = ZFSet.sep (fun pr => ∃ i : Fin n,
            pr = ZFSet.pair (zfNat.{u} i.val) (if v i then zfNat.{u} 1 else ∅))
            (ZFSet.prod (zfNat.{u} n) (zfNat.{u} 2)) := by
          ext pr; rw [ZFSet.mem_sep]; constructor
          · intro hpr
            obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((rndOfFinBool_isFunc v).1 hpr)
            obtain ⟨i, hi, rfl⟩ := (pair_mem_rndOfFinBool_iff v a b).mp hpr
            refine ⟨(rndOfFinBool_isFunc v).1 hpr, i, ?_⟩
            cases v i <;> simp [hi]
          · rintro ⟨_, i, rfl⟩
            refine (pair_mem_rndOfFinBool_iff v _ _).mpr ⟨i, rfl, ?_⟩
            cases v i <;> rfl
        have hMemCant : v ∈ cantorLevelSet (apply c (zfNat.{u} k)) n ↔
            rndOfFinBool.{u} v ∈ apply c (zfNat.{u} k) := by
          classical simp only [cantorLevelSet, Finset.mem_filter, Finset.mem_univ, true_and, hEqDef]
        rw [mem_rndLevelSet, hMemCant]
        rcases hDecS (rndOfFinBool.{u} v) hvB hvDom with
            ⟨hInS, A, _, ks, _, hksEq, hksA, u, huA, hqu⟩ | ⟨hOutS, hInc⟩
        · have hAEq : A = apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)) :=
            (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) (hksEq ▸ hksA)).symm
          have huP : u ∈ poset.P :=
            ((mem_antichainsIn poset).mp (apply_mem_codomain hΦFunc
              (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hvB⟩))).2.1 (hAEq ▸ huA)
          exact ⟨fun _ => (hΦRep (zfNat k) (zfNat_mem_omega k) _ hvB).mpr
            ⟨u, hAEq ▸ huA, hG.toIsFilter.upward hqG huP hqu⟩, fun _ => hInS⟩
        · refine ⟨fun h => (hOutS h).elim, fun hInC => ?_⟩
          obtain ⟨u, huΦ, huG⟩ := (hΦRep (zfNat k) (zfNat_mem_omega k) _ hvB).mp hInC
          have hks := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hvB⟩
          have hPairΦ := pair_apply_mem (isFunction_of_isFunc hΦFunc)
            ((dom_eq_of_isFunc hΦFunc).symm ▸ hks)
          exact (hInc _ (mem_ran.mpr ⟨_, hPairΦ⟩) _ hks rfl hPairΦ u huΦ
            (hG.toIsFilter.compat hqG huG)).elim
      have hCard := (hcNull.2 k).2 n
      rw [← hLevEq] at hCard
      exact hNotCompl ((rndComplInj_null_iff (M := M.carrier) hW
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1))) hSM).mpr hCard)

/-- Helper: given a pairing injection `π : κ × ω ↪ κ` and a subset `J ∈ M` injecting into `lam`,
the set of coordinates `α ∈ A` whose `π`-block meets `J` lies in `M` and injects into `lam`. -/
private theorem rnd_bad_coords_inj {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ π A J lam : ZFSet.{u}}
    (hκM : κ ∈ M) (hπM : π ∈ M) (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π)
    (hAM : A ∈ M) (hJM : J ∈ M) (hLamM : lam ∈ M) (hJInj : HasInjectionIn M J lam) :
    let Bad := ZFSet.sep (fun α => ∃ n ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u},
      pa = ZFSet.pair α n ∧ ∃ y ∈ J, ZFSet.pair pa y ∈ π) A
    Bad ∈ M ∧ HasInjectionIn M Bad lam := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hκWM : ZFSet.prod κ ZFSet.omega.{u} ∈ M := TransitiveModel.prod_mem hκM hW
  let Bad := ZFSet.sep (fun α => ∃ n ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u},
      pa = ZFSet.pair α n ∧ ∃ y ∈ J, ZFSet.pair pa y ∈ π) A
  have hBadM : Bad ∈ M := by
    have hRaw := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 2 1 0).and
      (PureDelta0.bex 5 (PureDelta0.pair_mem 1 0 7))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, ZFSet.prod κ ZFSet.omega.{u}, J, π]
      (by simp [hW, hκWM, hJM, hπM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hAM
  let sur := ZFSet.sep (fun pr => ∃ y ∈ J, ∃ α ∈ Bad, pr = ZFSet.pair y α ∧
      ∃ n ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u},
        pa = ZFSet.pair α n ∧ ZFSet.pair pa y ∈ π) (ZFSet.prod J Bad)
  have hSurM : sur ∈ M := by
    have hRaw := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 2 1 0).and
        (PureDelta0.pair_mem 0 3 9))))))
    have hD1 := hRaw.toDefinable1 (M :=
      M) [J, Bad, ZFSet.omega.{u}, ZFSet.prod κ ZFSet.omega.{u}, π]
      (by simp [hJM, hBadM, hW, hκWM, hπM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hJM hBadM)
  have hDomSurM : dom sur ∈ M := dom_mem hSurM
  have hDomSurInj : HasInjectionIn M (dom sur) lam :=
    hasInjectionIn_trans hDomSurM hJM hLamM
      (hasInjectionIn_of_subset hDomSurM fun y hy =>
        let ⟨α, hyα⟩ := mem_dom.mp hy; (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hyα)).1) hJInj
  refine ⟨hBadM, hasInjectionIn_trans hBadM hDomSurM hLamM
    (hasInjectionIn_of_hasSurjectionIn hBadM hDomSurM ⟨sur, hSurM,
      ⟨fun pr hpr => let ⟨y, _, α, hα, hE⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨α, hE ▸ hpr⟩, hα⟩,
       fun y hy => ?_⟩, fun α hα => ?_⟩) hDomSurInj⟩
  · obtain ⟨α, hyα⟩ := mem_dom.mp hy
    refine ⟨α, hyα, fun α' hyα' => ?_⟩
    obtain ⟨_, _, _, _, _, hp1, n1, _, pa1, hpa1, rfl, hπ1⟩ := ZFSet.mem_sep.mp hyα
    obtain ⟨_, _, _, _, _, hp2, n2, _, pa2, hpa2, rfl, hπ2⟩ := ZFSet.mem_sep.mp hyα'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    exact (ZFSet.pair_inj.mp (hπInj.2 _ hpa2 _ hpa1 _
      (ZFSet.pair_mem_prod.mp (hπInj.1.1 hπ1)).2 hπ2 hπ1)).1
  · obtain ⟨_, n, hn, pa, hpa, rfl, y, hyJ, hπy⟩ := ZFSet.mem_sep.mp hα
    have hyα : ZFSet.pair y α ∈ sur := ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hyJ, hα⟩, y, hyJ, α, hα, rfl, n, hn, _, hpa, rfl, hπy⟩
    exact ⟨y, mem_dom.mpr ⟨α, hyα⟩, hyα⟩

/-- Helper: build the injective enumeration `e : ℵ₁^{MG} ↪ cantorRealsIn MG` sending
`α ↦ rndReal α`. -/
private theorem rnd_exists_sierpinski_enum (M : CTM.{u}) {κ π : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ) (h1Sub : aleph1In M.carrier ⊆ κ)
    (hπM : π ∈ M.carrier) (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G) :
    let poset := randomPoset M.carrier κ hκM hωκ
    let MG := (M.extend poset hG).carrier
    letI : TransitiveModel MG := (M.extend poset hG).model
    ∃ e ∈ MG, IsInjection (aleph1In MG) (cantorRealsIn MG) e ∧
      ∀ α ∈ aleph1In MG, ∀ x ∈ cantorRealsIn MG,
        ZFSet.pair α x ∈ e ↔ x = rndReal M hκM hωκ π G α := by
  have : TransitiveModel M.carrier := M.model
  let poset := randomPoset M.carrier κ hκM hωκ
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hccc : HasCCC M.carrier poset := randomPoset_hasCCC (M := M.carrier) hκM hωκ
  have hSubMG : M.carrier ⊆ MG := fun x hx => subset_genericExtension poset hG.one_mem hx
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  have hω1MG : aleph1In MG ∈ MG := aleph1In_mem
  have hWMG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  let GSet := genericSet poset G
  have hGSetMG : GSet ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  let ESet := TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}
  have hESetM : ESet ∈ M.carrier := TransitiveModel.funsIn_mem hW hκM
  have hTSetM : TSet ∈ M.carrier := TransitiveModel.powersetIn_mem hB
  have hκWM : ZFSet.prod κ ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.prod_mem hκM hW
  have h0M : zfNat.{u} 0 ∈ M.carrier := TransitiveModel.trans hW (zfNat_mem_omega 0)
  have h1M : zfNat.{u} 1 ∈ M.carrier := TransitiveModel.trans hW (zfNat_mem_omega 1)
  let e := ZFSet.sep (fun pr => ∃ α ∈ aleph1In MG, ∃ x ∈ cantorRealsIn MG,
      pr = ZFSet.pair α x ∧ ∀ n ∈ ZFSet.omega.{u},
        (ZFSet.pair n (zfNat.{u} 1) ∈ x ↔
          ∃ p ∈ GSet, ∃ e₀ ∈ ESet, ∃ T₀ ∈ TSet, p = ZFSet.pair e₀ T₀ ∧
            ∃ i ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α n ∧
              ∃ y ∈ κ, ZFSet.pair pa y ∈ π ∧ ZFSet.pair i y ∈ e₀ ∧
                ∀ s ∈ T₀, ZFSet.pair i (zfNat.{u} 0) ∉ s))
    (ZFSet.prod (aleph1In MG) (cantorRealsIn MG))
  have heMG : e ∈ MG := by
    let oneBit := PureDelta0.bex 8 (PureDelta0.bex 10 (PureDelta0.bex 12
      ((PureDelta0.isPair 1 0 2).and (PureDelta0.bex 9 (PureDelta0.bex 15
        ((PureDelta0.isPair 7 5 0).and (PureDelta0.bex 17 ((PureDelta0.pair_mem 1 0 19).and
          ((PureDelta0.pair_mem 2 0 4).and
            (PureDelta0.ball 3 (PureDelta0.pair_mem 3 21 0).not))))))))))
    have hRaw := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.ball 5 (((PureDelta0.pair_mem 0 7 1).imp oneBit).and
        (oneBit.imp (PureDelta0.pair_mem 0 7 1))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [aleph1In MG, cantorRealsIn MG, ZFSet.omega.{u}, zfNat.{u} 1, GSet, ESet, TSet,
        ZFSet.prod κ ZFSet.omega.{u}, κ, π, zfNat.{u} 0]
      (by simp [hω1MG, cantorRealsIn_mem (M := MG), hWMG, hSubMG h1M, hGSetMG,
        hSubMG hESetM, hSubMG hTSetM, hSubMG hκWM, hSubMG hκM, hSubMG hπM, hSubMG h0M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [iff_iff_implies_and_implies, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hω1MG (cantorRealsIn_mem (M := MG)))
  have heChar : ∀ α ∈ aleph1In MG, ∀ x ∈ cantorRealsIn MG,
      ZFSet.pair α x ∈ e ↔ x = rndReal M hκM hωκ π G α := fun α hα1 x hxC => by
    have hακ : α ∈ κ := h1Sub (h1Eq ▸ hα1)
    have hrC := (rndReal_mem_cantorRealsIn M hκM hωκ hπM hπInj hακ hG).1
    have hxF := ((mem_cantorRealsIn (M := MG)).mp hxC).2
    have hrF := ((mem_cantorRealsIn (M := MG)).mp hrC).2
    constructor
    · intro hMem
      obtain ⟨_, _, _, _, _, hp, hIff⟩ := ZFSet.mem_sep.mp hMem
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have h1Iff : ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair n (zfNat.{u} 1) ∈ x ↔
          ZFSet.pair n (zfNat.{u} 1) ∈ rndReal M hκM hωκ π G α := fun n hn => by
        rw [hIff n hn]; unfold rndReal; rw [ZFSet.mem_sep]
        constructor
        · intro h
          exact ⟨ZFSet.pair_mem_prod.mpr ⟨hn, zfNat_mem_iff.mpr (by omega)⟩, n, hn,
            Or.inl ⟨rfl, ZFSet.mem_sep.mpr ⟨hn, h⟩⟩⟩
        · rintro ⟨_, n', _, ⟨hp', hOne⟩ | ⟨hp', _⟩⟩
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp'; exact (ZFSet.mem_sep.mp hOne).2
          · exact (zfNat_zero_ne_zfNat_one (ZFSet.pair_inj.mp hp').2.symm).elim
      ext pr; constructor <;> intro hpr
      · obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hxF.1 hpr)
        rcases eq_zero_or_one_of_mem_two hb with rfl | rfl
        · obtain ⟨br, hbr⟩ := mem_dom.mp ((dom_eq_of_isFunc hrF).symm ▸ hn)
          rcases eq_zero_or_one_of_mem_two (ZFSet.pair_mem_prod.mp (hrF.1 hbr)).2 with rfl | rfl
          · exact hbr
          · exfalso; exact zfNat_zero_ne_zfNat_one
              ((isFunction_of_isFunc hxF).2 n ∅ (zfNat 1) hpr ((h1Iff n hn).mpr hbr))
        · exact (h1Iff n hn).mp hpr
      · obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hrF.1 hpr)
        rcases eq_zero_or_one_of_mem_two hb with rfl | rfl
        · obtain ⟨bx, hbx⟩ := mem_dom.mp ((dom_eq_of_isFunc hxF).symm ▸ hn)
          rcases eq_zero_or_one_of_mem_two (ZFSet.pair_mem_prod.mp (hxF.1 hbx)).2 with rfl | rfl
          · exact hbx
          · exfalso; exact zfNat_zero_ne_zfNat_one
              ((isFunction_of_isFunc hrF).2 n ∅ (zfNat 1) hpr ((h1Iff n hn).mp hbx))
        · exact (h1Iff n hn).mpr hpr
    · rintro rfl
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, hxC⟩, α, hα1, _, hxC, rfl,
        fun n hn => ?_⟩
      unfold rndReal; rw [ZFSet.mem_sep]
      constructor
      · rintro ⟨_, _, _, ⟨hp', hOne⟩ | ⟨hp', _⟩⟩
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp'; exact (ZFSet.mem_sep.mp hOne).2
        · exact (zfNat_zero_ne_zfNat_one (ZFSet.pair_inj.mp hp').2.symm).elim
      · intro h
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨hn, zfNat_mem_iff.mpr (by omega)⟩, n, hn,
          Or.inl ⟨rfl, ZFSet.mem_sep.mpr ⟨hn, h⟩⟩⟩
  refine ⟨e, heMG, ⟨⟨ZFSet.sep_subset, fun α hα1 => ?_⟩, fun α₁ hα₁ α₂ hα₂ x hx h1 h2 => ?_⟩,
    heChar⟩
  · have hrC := (rndReal_mem_cantorRealsIn M hκM hωκ hπM hπInj (h1Sub (h1Eq ▸ hα1)) hG).1
    exact ⟨rndReal M hκM hωκ π G α, (heChar α hα1 _ hrC).mpr rfl,
      fun x hx => (heChar α hα1 x (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hx)).2).mp hx⟩
  · have hEq1 := (heChar α₁ hα₁ x hx).mp h1
    have hEq2 := (heChar α₂ hα₂ x hx).mp h2
    by_contra hNe
    exact rndReal_injective M hκM hωκ hπM hπInj (h1Sub (h1Eq ▸ hα₁)) (h1Sub (h1Eq ▸ hα₂)) hNe hG
      (hEq1.symm.trans hEq2)

/-- **Random Sierpiński Set Theorem**: for any `κ ∈ M` with `ℵ₁^M ⊆ κ` and a pairing injection
`κ × ω ↪ κ` in `M`, forcing with `randomPoset M κ` satisfies `ExistsSierpinskiSetIn`. -/
theorem randomPoset_existsSierpinskiSetIn (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ) (h1Sub : aleph1In M.carrier ⊆ κ)
    (hProdInj : HasInjectionIn M.carrier (ZFSet.prod κ ZFSet.omega.{u}) κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G) :
    letI := (M.extend (randomPoset M.carrier κ hκM hωκ) hG).model
    ExistsSierpinskiSetIn (M.extend (randomPoset M.carrier κ hκM hωκ) hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let poset := randomPoset M.carrier κ hκM hωκ
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hccc : HasCCC M.carrier poset := randomPoset_hasCCC (M := M.carrier) hκM hωκ
  have hSubMG : M.carrier ⊆ MG := fun x hx => subset_genericExtension poset hG.one_mem hx
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  have hω1MG : aleph1In MG ∈ MG := aleph1In_mem
  have hWMG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  obtain ⟨π, hπM, hπInj⟩ := hProdInj
  obtain ⟨e, heMG, heInj, heChar⟩ :=
    rnd_exists_sierpinski_enum M hκM hωκ h1Sub hπM hπInj hG
  let ESet := TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}
  let S := ran e
  have hSMG : S ∈ MG := ran_mem heMG
  have hSSub : S ⊆ cantorRealsIn MG := fun x hx =>
    let ⟨α, hαx⟩ := mem_ran.mp hx; (ZFSet.pair_mem_prod.mp (heInj.1.1 hαx)).2
  have hSUnc : ¬ IsCountableIn MG S := fun hSCnt =>
    not_hasInjectionIn_cardSuccIn (M := MG) hWMG (hasInjectionIn_trans hω1MG hSMG hWMG
      ⟨e, heMG, ⟨fun pr hpr => let ⟨α, hα, _, _, hE⟩ := ZFSet.mem_prod.mp (heInj.1.1 hpr)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hE ▸ hpr⟩⟩, heInj.1.2⟩,
       fun α₁ hα₁ α₂ hα₂ x hx h1 h2 => heInj.2 α₁ hα₁ α₂ hα₂ x (hSSub hx) h1 h2⟩ hSCnt)
  refine ⟨S, hSMG, hSUnc, hSSub, fun c hcMG hcNull => ?_⟩
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  have hDomM : Dom ∈ M.carrier := TransitiveModel.prod_mem hW hB
  let Rc := ZFSet.sep (fun ks => ∃ k ∈ ZFSet.omega.{u}, ∃ s ∈ rndBinSeqs.{u},
      ks = ZFSet.pair k s ∧ ∃ T ∈ ran c, ZFSet.pair k T ∈ c ∧ s ∈ T) Dom
  change c ∈ MG at hcMG
  have hRcMG : Rc ∈ MG := by
    have hRaw := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and (PureDelta0.mem 1 0)))))
    have hD1 := hRaw.toDefinable1 (M := MG) [ZFSet.omega.{u}, rndBinSeqs.{u}, c]
      (by simp [hWMG, hSubMG hB, hcMG])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (hSubMG hDomM)
  obtain ⟨τ, hτM, hτName, hRcEq⟩ := hRcMG
  obtain ⟨Φ, hΦFuns, _, hΦIff⟩ := ccc_nice_antichain_map M poset hDomM hτM hτName
  have hΦRep : ∀ k ∈ ZFSet.omega.{u}, ∀ s ∈ rndBinSeqs.{u},
      s ∈ apply c k ↔ ∃ u ∈ apply Φ (ZFSet.pair k s), u ∈ G := fun k hk s hs => by
    have hks : ZFSet.pair k s ∈ Dom := ZFSet.pair_mem_prod.mpr ⟨hk, hs⟩
    rw [← hΦIff _ hks G hG, hRcEq, ZFSet.mem_sep]
    have hcFunc := ((TransitiveModel.mem_funsIn hWMG
      (TransitiveModel.powersetIn_mem (hSubMG hB))).mp hcNull.1).2
    have hPairC :=
      pair_apply_mem (isFunction_of_isFunc hcFunc) ((dom_eq_of_isFunc hcFunc).symm ▸ hk)
    constructor
    · intro hsC
      exact ⟨hks, k, hk, s, hs, rfl, apply c k, mem_ran.mpr ⟨k, hPairC⟩, hPairC, hsC⟩
    · rintro ⟨_, _, _, _, _, hp, T, _, hkT, hsT⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact (apply_eq_of_mem (isFunction_of_isFunc hcFunc) hkT) ▸ hsT
  have hDomCntM : IsCountableIn M.carrier Dom :=
    hasInjectionIn_trans (M := M.carrier) hDomM (TransitiveModel.prod_mem hW hW) hW
      (hasInjectionIn_prod_map hW hB hW hW (hasInjectionIn_refl hW) isCountableIn_rndBinSeqs)
      (hasInjectionIn_omega_prod_omega (M := M.carrier))
  obtain ⟨hIM, hICntM⟩ := randomPoset_support_card_le (M := M.carrier) hκM hωκ hDomM hW
    isOrdinal_omega (fun _ h => h) hDomCntM hΦFuns
  let I := ZFSet.sep (fun ξ => ∃ x ∈ Dom, ∃ u ∈ apply Φ x,
      ∃ e_u ∈ ESet, ∃ T_u ∈ TSet, u = ZFSet.pair e_u T_u ∧
        ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i ξ ∈ e_u) κ
  let I' := I ∪ ZFSet.omega.{u}
  have hI'M : I' ∈ M.carrier := TransitiveModel.union_mem hIM hW
  have hI'CntM : IsCountableIn M.carrier I' :=
    isCountableIn_union hIM hW hICntM isCountableIn_omega
  obtain ⟨e_I, he_IF, he_IInj, hRanI⟩ := rnd_exists_enum_of_isCountableIn (M := M.carrier) hκM hI'M
    (fun _ h => ZFSet.mem_union.mpr (Or.inr h))
    (fun x hx => (ZFSet.mem_union.mp hx).elim (fun h => ZFSet.sep_subset h) (fun h => hωκ h))
    hI'CntM
  have he_IM : e_I ∈ M.carrier := ((TransitiveModel.mem_funsIn hW hκM).mp he_IF).1
  obtain ⟨hBadM, hBadCntM⟩ := rnd_bad_coords_inj (M := M.carrier) hκM hπM hπInj
    aleph1In_mem (ran_mem he_IM) hW (hRanI.symm ▸ hI'CntM)
  let Bad := ZFSet.sep (fun α => ∃ n ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u},
      pa = ZFSet.pair α n ∧ ∃ y ∈ ran e_I, ZFSet.pair pa y ∈ π) (aleph1In M.carrier)
  have hBadMG : Bad ∈ MG := hSubMG hBadM
  have hBadCntMG : IsCountableIn MG Bad := by
    obtain ⟨g, hgM, hgInj⟩ := hBadCntM; exact ⟨g, hSubMG hgM, hgInj⟩
  have hΦSupp : ∀ x ∈ Dom, ∀ u ∈ apply Φ x, ∃ e_u T_u, u = ZFSet.pair e_u T_u ∧
    ran e_u ⊆ ran e_I := by
    intro x hx u hu
    have huP := ((mem_antichainsIn poset).mp (apply_mem_codomain
      ((TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns).2 hx)).2.1 hu
    obtain ⟨e_u, he_uF, T_u, hT_uP, rfl, he_uInj, _, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp huP
    refine ⟨e_u, T_u, rfl, fun ξ hξ =>
      hRanI.symm ▸ ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sep.mpr ?_))⟩
    obtain ⟨i, hiξ⟩ := mem_ran.mp hξ
    exact ⟨(ZFSet.pair_mem_prod.mp (he_uInj.1.1 hiξ)).2, x, hx, ZFSet.pair e_u T_u, hu,
      e_u, he_uF, T_u, hT_uP, rfl, i, (ZFSet.pair_mem_prod.mp (he_uInj.1.1 hiξ)).1, hiξ⟩
  have hSepSub : ZFSet.sep (fun x => InNullCode x c) S ⊆ ran (restrict e Bad) := by
    intro x hx
    obtain ⟨hxS, hxNull⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨α, hαx⟩ := mem_ran.mp hxS
    have hα1 : α ∈ aleph1In MG := (ZFSet.pair_mem_prod.mp (heInj.1.1 hαx)).1
    have hxEq : x = rndReal M hκM hωκ π G α := (heChar α hα1 x (hSSub hxS)).mp hαx
    have hαBad : α ∈ Bad := by
      by_contra hNotBad
      have hDisj : ∀ n ∈ ZFSet.omega.{u}, apply π (ZFSet.pair α n) ∉ ran e_I := fun n hn hyI => by
        have hpa := ZFSet.pair_mem_prod.mpr ⟨h1Sub (h1Eq ▸ hα1), hn⟩
        have hπy := pair_apply_mem (isFunction_of_isFunc hπInj.1) ((dom_eq_of_isFunc hπInj.1).symm
          ▸ hpa)
        exact hNotBad (ZFSet.mem_sep.mpr ⟨h1Eq ▸ hα1, n, hn, _, hpa, rfl, _, hyI, hπy⟩)
      exact rndReal_avoids_nullCode M hκM hωκ hπM hπInj (h1Sub (h1Eq ▸ hα1)) he_IF he_IInj
        (hRanI.symm ▸ fun _ h => ZFSet.mem_union.mpr (Or.inr h)) hDisj hΦFuns hΦSupp hG hcNull hΦRep
        (hxEq ▸ hxNull)
    exact mem_ran.mpr ⟨α, mem_restrict.mpr ⟨hαx, α, hαBad, x, rfl⟩⟩
  have hRanCnt : IsCountableIn MG (ran (restrict e Bad)) := isCountableIn_of_hasSurjectionIn
    (ran_mem (restrict_mem heMG hBadMG)) hBadMG ⟨restrict e Bad, restrict_mem heMG hBadMG,
      ⟨fun pr hpr => let ⟨_, α, hαB, _, hE⟩ := mem_restrict.mp hpr
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hαB, mem_ran.mpr ⟨α, hE ▸ hpr⟩⟩,
       fun α hαB => let ⟨x, hαx, hU⟩ := heInj.1.2 α (h1Eq.symm ▸ ZFSet.sep_subset hαB)
          ⟨x, mem_restrict.mpr ⟨hαx, α, hαB, x, rfl⟩, fun x' hx' => hU x' (mem_restrict.mp hx').1⟩⟩,
      fun x hx => by
        obtain ⟨α, hαx⟩ := mem_ran.mp hx
        obtain ⟨_, α', hα'B, _, hp⟩ := mem_restrict.mp hαx
        exact ⟨α, (ZFSet.pair_inj.mp hp).1 ▸ hα'B, hαx⟩⟩ hBadCntMG
  have hcFuncMG := ((TransitiveModel.mem_funsIn hWMG
    (TransitiveModel.powersetIn_mem (hSubMG hB))).mp hcNull.1).2
  exact hasInjectionIn_trans (sep_inNullCode_mem hSMG hcMG hcFuncMG)
    (ran_mem (restrict_mem heMG hBadMG)) hWMG
    (hasInjectionIn_of_subset (sep_inNullCode_mem hSMG hcMG hcFuncMG) hSepSub) hRanCnt

end RandomSierpinski

/-! ### Part 3: Random `non(ℳ) > ℵ₁` and `¬ ExistsLuzinSetIn` -/

section RandomNonMeagre

/-- Predicate inside `M` expressing that a condition `p = (e_I, R) ∈ P` decides all bits of `Φx`
on `dom s` to match some finite binary sequence `y` with `s ∈ xorRothTree π₀ y k`. -/
private def rndXorGoodP (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ : ZFSet.{u}) (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (e_I π₀ Φx k s p : ZFSet.{u}) : Prop :=
  let poset := randomPoset M κ hκM hωκ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  p ∈ poset.P ∧ (∃ R ∈ TSet, p = ZFSet.pair e_I R) ∧
  ∃ y ∈ rndBinSeqs.{u}, (∀ a ∈ dom y, a ∈ dom s) ∧ (∀ a ∈ dom s, a ∈ dom y) ∧
    (∀ a ∈ dom s,
      (ZFSet.pair a (zfNat.{u} 1) ∈ y ∧
        ∃ A ∈ ran Φx, ZFSet.pair a A ∈ Φx ∧ ∃ u ∈ A, poset.Le p u) ∨
      (ZFSet.pair a ∅ ∈ y ∧
        ∀ A ∈ ran Φx, ZFSet.pair a A ∈ Φx → ∀ u ∈ A, ¬ poset.Compat p u)) ∧
    s ∈ xorRothTree π₀ y k

/-- Helper: build inside `M` a function `Ψ : (ω × 2^{<ω}) → antichainsIn M poset` choosing a
maximal antichain inside `{ p ∈ P | rndXorGoodP ... k s p }` for each `(k, s)`. -/
private theorem rnd_xorRoth_build_psi {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ e_I π₀ Φx : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (he_IM : e_I ∈ M) (hπ₀M : π₀ ∈ M) (hΦxM : Φx ∈ M) :
    let poset := randomPoset M κ hκM hωκ
    ∃ Ψ ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
      (antichainsIn M poset),
      ∀ k ∈ ZFSet.omega.{u}, ∀ s ∈ rndBinSeqs.{u},
        let A := apply Ψ (ZFSet.pair k s)
        A ∈ antichainsIn M poset ∧
        (∀ p ∈ A, rndXorGoodP M κ hκM hωκ e_I π₀ Φx k s p) ∧
        ∀ p ∈ poset.P, rndXorGoodP M κ hκM hωκ e_I π₀ Φx k s p →
          ∃ q ∈ A, poset.Compat p q := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let Ant := antichainsIn M poset
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem hW hB
  have hAntM : Ant ∈ M := antichainsIn_mem poset
  let GoodP := rndXorGoodP M κ hκM hωκ e_I π₀ Φx
  let shXor : ℕ → ℕ := fun i => match i with
    | 0 => 3 | 1 => 12 | 2 => 2 | 3 => 13 | 4 => 8 | 5 => 11 | _ => 0
  let pGoodRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ∈ ρ 3 ∧ (∃ R ∈ ρ 4, ρ 0 = ZFSet.pair (ρ 5) R) ∧
      ∃ y ∈ ρ 6, (∀ a ∈ dom y, a ∈ dom (ρ 2)) ∧ (∀ a ∈ dom (ρ 2), a ∈ dom y) ∧
        (∀ a ∈ dom (ρ 2),
          (ZFSet.pair a (ρ 7) ∈ y ∧
            ∃ A ∈ ran (ρ 8), ZFSet.pair a A ∈ ρ 8 ∧ ∃ u ∈ A, ZFSet.pair (ρ 0) u ∈ ρ 9) ∨
          (ZFSet.pair a (ρ 10) ∈ y ∧
            ∀ A ∈ ran (ρ 8), ZFSet.pair a A ∈ ρ 8 → ∀ u ∈ A,
              ¬ ∃ r ∈ ρ 3, ZFSet.pair r (ρ 0) ∈ ρ 9 ∧ ZFSet.pair r u ∈ ρ 9)) ∧
        (∀ m ∈ ρ 11, ρ 1 ⊆ m →
          ∀ m2 ∈ ρ 11, (∃ z ∈ m2, z = insert m m ∧ m2 = insert z z) →
            (∀ j ∈ m2, ∃ a ∈ dom (ρ 2), ZFSet.pair (ZFSet.pair m j) a ∈ ρ 12) →
            ∃ j ∈ m2, ∃ a ∈ dom (ρ 2), ZFSet.pair (ZFSet.pair m j) a ∈ ρ 12 ∧
              ((ZFSet.pair a (ρ 7) ∈ ρ 2 ∧ ZFSet.pair a (ρ 10) ∈ y) ∨
               (ZFSet.pair a (ρ 10) ∈ ρ 2 ∧ ZFSet.pair a (ρ 7) ∈ y)))) :=
    (PureDelta0.mem 0 3).and ((PureDelta0.bex 4 (PureDelta0.isPair 6 0 1)).and
      (PureDelta0.bex 6 ((PureDelta0.ball_dom 0 (PureDelta0.mem_dom 0 4)).and
        ((PureDelta0.ball_dom 3 (PureDelta0.mem_dom 0 1)).and
          ((PureDelta0.ball_dom 3 ((((PureDelta0.pair_mem 0 9 1).and
              (PureDelta0.bex_ran 10 ((PureDelta0.pair_mem 1 0 11).and
                (PureDelta0.bex 0 (PureDelta0.pair_mem 4 0 13)))))).or
            (((PureDelta0.pair_mem 0 12 1).and
              (PureDelta0.ball_ran 10 ((PureDelta0.pair_mem 1 0 11).imp
                (PureDelta0.ball 0 (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 5 14).and
                  (PureDelta0.pair_mem 0 1 14))).not))))))).and
           (pureDelta0_xorRothCore.reindex shXor))))))
  obtain ⟨γ, hγM, hγOrd, eA, heAM, heAFunc, heASurj⟩ := TransitiveModel.choice hAntM
  let IsMaxGood (k s A : ZFSet.{u}) : Prop :=
    A ∈ Ant ∧ (∀ p ∈ A, GoodP k s p) ∧ ∀ p ∈ poset.P, GoodP k s p → ∃ q ∈ A, poset.Compat p q
  have hExMaxGood : ∀ k ∈ ZFSet.omega.{u}, ∀ s ∈ rndBinSeqs.{u}, ∃ A ∈ Ant, IsMaxGood k s A := by
    intro k hk s hs
    let Sks := ZFSet.sep (fun p => GoodP k s p) poset.P
    have hSksM : Sks ∈ M := by
      have hD1 := pGoodRaw.toDefinable1 (M := M)
        [k, s, poset.P, TSet, e_I, rndBinSeqs.{u}, zfNat.{u} 1, Φx, poset.le, ∅,
          ZFSet.omega.{u}, π₀]
        (by simp [TransitiveModel.trans hW hk, TransitiveModel.trans hB hs, poset.P_mem, hTSetM,
          he_IM, hB, h1M, hΦxM, poset.le_mem, h0M, hW, hπ₀M])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [GoodP, rndXorGoodP, poset, TSet, ForcingPoset.Le, ForcingPoset.Compat,
          xorRothTree, ZFSet.mem_sep, hs, true_and, ← xorRothCore_iff,
          envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        poset.P_mem
    obtain ⟨A, hAAnt, hASub, hAMax⟩ := exists_max_antichain_in_subset poset hSksM ZFSet.sep_subset
    exact ⟨A, hAAnt, hAAnt, fun p hp => (ZFSet.mem_sep.mp (hASub hp)).2,
      fun p hpP hpG => hAMax p (ZFSet.mem_sep.mpr ⟨hpP, hpG⟩)⟩
  let Ψ := ZFSet.sep (fun pr => ∃ ks ∈ Dom, ∃ A ∈ Ant, pr = ZFSet.pair ks A ∧
      ∃ k ∈ ZFSet.omega.{u}, ∃ s ∈ rndBinSeqs.{u}, ks = ZFSet.pair k s ∧
        ∃ ξ ∈ γ, ZFSet.pair ξ A ∈ eA ∧ IsMaxGood k s A ∧
          ∀ ξ' ∈ ξ, ∀ A' ∈ Ant, ZFSet.pair ξ' A' ∈ eA → ¬ IsMaxGood k s A')
    (ZFSet.prod Dom Ant)
  have hΨM : Ψ ∈ M := by
    let shP1 : ℕ → ℕ := fun i => match i with | 0 => 0 | n + 1 => n + 2
    let pIsMaxGood := (PureDelta0.mem 0 13).and ((PureDelta0.ball 0 (pGoodRaw.reindex shP1)).and
      (PureDelta0.ball 3 ((pGoodRaw.reindex shP1).imp (PureDelta0.bex 1 (PureDelta0.bex 5
        ((PureDelta0.pair_mem 0 2 12).and (PureDelta0.pair_mem 0 1 12)))))))
    let shM1 : ℕ → ℕ := fun i => match i with
      | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 12 | 4 => 13 | 5 => 14 | 6 => 9 | 7 => 15
      | 8 => 16 | 9 => 17 | 10 => 18 | 11 => 8 | 12 => 19 | _ => 7
    let shM2 : ℕ → ℕ := fun i => match i with
      | 0 => 0 | 1 => 4 | 2 => 3 | 3 => 14 | 4 => 15 | 5 => 16 | 6 => 11 | 7 => 17
      | 8 => 18 | 9 => 19 | 10 => 20 | 11 => 10 | 12 => 21 | _ => 9
    have hRaw := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 3).and
        (PureDelta0.bex 9 ((PureDelta0.pair_mem 0 3 11).and
          ((pIsMaxGood.reindex shM1).and
            (PureDelta0.ball 0 (PureDelta0.ball 8 ((PureDelta0.pair_mem 1 0 13).imp
              (pIsMaxGood.reindex shM2).not)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [Dom, Ant, ZFSet.omega.{u}, rndBinSeqs.{u}, γ, eA, poset.P, TSet, e_I, zfNat.{u} 1,
        Φx, poset.le, ∅, π₀]
      (by simp [hDomM, hAntM, hW, hB, hγM, heAM, poset.P_mem, hTSetM, he_IM, h1M, hΦxM,
        poset.le_mem, h0M, hπ₀M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [IsMaxGood, GoodP, rndXorGoodP, poset, TSet, ForcingPoset.Le, ForcingPoset.Compat,
        xorRothTree, ZFSet.mem_sep, ← xorRothCore_iff, Function.comp_apply, shP1, shM1, shM2,
        envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun ks => and_congr_right fun _ => exists_congr fun A =>
        and_congr_right fun _ => and_congr_right fun _ => exists_congr fun k =>
        and_congr_right fun _ => exists_congr fun s => and_congr_right fun hsB =>
        and_congr_right fun _ => exists_congr fun ξ => and_congr_right fun _ =>
        and_congr_right fun _ => ?_
      simp only [hsB, true_and]) (TransitiveModel.prod_mem hDomM hAntM)
  have hΨFunc : ZFSet.IsFunc Dom Ant Ψ := by
    refine ⟨ZFSet.sep_subset, fun ks hks => ?_⟩
    obtain ⟨k, hk, s, hs, rfl⟩ := ZFSet.mem_prod.mp hks
    let SRk : Set Ordinal.{u} :=
      { rk | ∃ ξ ∈ γ, ZFSet.rank ξ = rk ∧ ∃ A ∈ Ant, ZFSet.pair ξ A ∈ eA ∧ IsMaxGood k s A }
    have hNE : SRk.Nonempty := by
      obtain ⟨A, hAAnt, hMG⟩ := hExMaxGood k hk s hs
      obtain ⟨ξ, hξγ, hξA⟩ := heASurj A hAAnt
      exact ⟨ZFSet.rank ξ, ξ, hξγ, rfl, A, hAAnt, hξA, hMG⟩
    obtain ⟨ξ, hξγ, hξrk, A, hAAnt, hξA, hMG⟩ := WellFounded.min_mem Ordinal.lt_wf SRk hNE
    have hMin : ∀ ξ' ∈ ξ, ∀ A' ∈ Ant, ZFSet.pair ξ' A' ∈ eA → ¬ IsMaxGood k s A' :=
      fun ξ' hξ' A' hA' hξ'A' hMG' =>
        WellFounded.not_lt_min Ordinal.lt_wf SRk
          ⟨ξ', hγOrd.isTransitive ξ hξγ hξ', rfl, A', hA', hξ'A', hMG'⟩
          (hξrk ▸ ZFSet.rank_lt_of_mem hξ')
    refine ⟨A, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hks, hAAnt⟩, _, hks, A, hAAnt, rfl,
      k, hk, s, hs, rfl, ξ, hξγ, hξA, hMG, hMin⟩, fun A' hA' => ?_⟩
    obtain ⟨_, _, _, _, hA'Ant, hp, _, _, _, _, hp2, ξ', hξ'γ, hξ'A', hMG', hMin'⟩ :=
      ZFSet.mem_sep.mp hA'
    obtain ⟨hp1, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hp1.trans hp2)
    rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξγ) with hlt | heq | hgt
    · exact (hMin ξ' hlt A' hA'Ant hξ'A' hMG').elim
    · exact (isFunction_of_isFunc heAFunc).2 ξ A' A (heq ▸ hξ'A') hξA
    · exact (hMin' ξ hgt A hAAnt hξA hMG).elim
  refine ⟨Ψ, (TransitiveModel.mem_funsIn hDomM hAntM).mpr ⟨hΨM, hΨFunc⟩, fun k hk s hs => ?_⟩
  have hks : ZFSet.pair k s ∈ Dom := ZFSet.pair_mem_prod.mpr ⟨hk, hs⟩
  have hPair := pair_apply_mem (isFunction_of_isFunc hΨFunc) ((dom_eq_of_isFunc hΨFunc).symm ▸ hks)
  obtain ⟨_, _, _, _, _, hp, _, _, _, _, hp2, _, _, _, hMG, _⟩ := ZFSet.mem_sep.mp hPair
  obtain ⟨hp1, hA⟩ := ZFSet.pair_inj.mp hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hp1.trans hp2)
  exact hA ▸ hMG

/-- Helper: if `p ∈ G` decides all bits of `Φx` on `dom s` to match `y`, then `y` agrees with `x`
on `dom s` and `s ∈ xorRothTree π₀ y k ↔ s ∈ xorRothTree π₀ x k`. -/
private theorem rnd_xorRoth_dec_agree (M : CTM.{u}) {κ π₀ Φx x k s p y : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hΦxFuns : Φx ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u}
      (antichainsIn M.carrier (randomPoset M.carrier κ hκM hωκ)))
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G)
    (hxF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) x)
    (hΦxRep : ∀ a ∈ ZFSet.omega.{u},
      ZFSet.pair a (zfNat.{u} 1) ∈ x ↔ ∃ u ∈ apply Φx a, u ∈ G)
    (_hsB : s ∈ rndBinSeqs.{u}) (hpG : p ∈ G)
    (hyB : y ∈ rndBinSeqs.{u}) (hDomS : ∀ a ∈ dom s, a ∈ dom y)
    (hBits : ∀ a ∈ dom s,
      (ZFSet.pair a (zfNat.{u} 1) ∈ y ∧
        ∃ A ∈ ran Φx, ZFSet.pair a A ∈ Φx ∧
          ∃ u ∈ A, (randomPoset M.carrier κ hκM hωκ).Le p u) ∨
      (ZFSet.pair a ∅ ∈ y ∧
        ∀ A ∈ ran Φx, ZFSet.pair a A ∈ Φx →
          ∀ u ∈ A, ¬ (randomPoset M.carrier κ hκM hωκ).Compat p u)) :
    s ∈ xorRothTree π₀ y k ↔ s ∈ xorRothTree π₀ x k := by
  have : TransitiveModel M.carrier := M.model
  let poset := randomPoset M.carrier κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  obtain ⟨_, hΦxFunc⟩ := (TransitiveModel.mem_funsIn hW (antichainsIn_mem poset)).mp hΦxFuns
  have hAg : ∀ a ∈ dom s, (ZFSet.pair a (zfNat.{u} 1) ∈ y ↔ ZFSet.pair a (zfNat.{u} 1) ∈ x) ∧
      (ZFSet.pair a ∅ ∈ y ↔ ZFSet.pair a ∅ ∈ x) := by
    intro a haS
    obtain ⟨mW, hmW, hyF⟩ := mem_finSeqs.mp hyB
    have haW : a ∈ ZFSet.omega.{u} := by
      have := hDomS a haS; rw [dom_eq_of_isFunc hyF] at this
      exact isOrdinal_omega.isTransitive _ hmW this
    have hPairΦ := pair_apply_mem (isFunction_of_isFunc hΦxFunc)
      ((dom_eq_of_isFunc hΦxFunc).symm ▸ haW)
    rcases hBits a haS with ⟨h1y, A, _, haA, u, huA, hpu⟩ | ⟨h0y, hInc⟩
    · have hAEq : A = apply Φx a := (apply_eq_of_mem (isFunction_of_isFunc hΦxFunc) haA).symm
      have huP := ((mem_antichainsIn poset).mp (apply_mem_codomain hΦxFunc haW)).2.1 (hAEq ▸ huA)
      have h1x : ZFSet.pair a (zfNat.{u} 1) ∈ x :=
        (hΦxRep a haW).mpr ⟨u, hAEq ▸ huA, hG.toIsFilter.upward hpG huP hpu⟩
      refine ⟨⟨fun _ => h1x, fun _ => h1y⟩, ⟨fun h0y => ?_, fun h0x => ?_⟩⟩
      · exact (zfNat_zero_ne_zfNat_one ((isFunction_of_isFunc hyF).2 a ∅ (zfNat 1) h0y h1y)).elim
      · exact (zfNat_zero_ne_zfNat_one ((isFunction_of_isFunc hxF).2 a ∅ (zfNat 1) h0x h1x)).elim
    · have hNot1x : ZFSet.pair a (zfNat.{u} 1) ∉ x := fun h1x => by
        obtain ⟨u, huΦ, huG⟩ := (hΦxRep a haW).mp h1x
        exact hInc _ (mem_ran.mpr ⟨a, hPairΦ⟩) hPairΦ u huΦ (hG.toIsFilter.compat hpG huG)
      have h0x : ZFSet.pair a ∅ ∈ x := by
        obtain ⟨b, hab⟩ := mem_dom.mp ((dom_eq_of_isFunc hxF).symm ▸ haW)
        rcases eq_zero_or_one_of_mem_two (ZFSet.pair_mem_prod.mp (hxF.1 hab)).2 with rfl | rfl
        · exact hab
        · exact (hNot1x hab).elim
      refine ⟨⟨fun h1y => ?_, fun h1x => (hNot1x h1x).elim⟩, ⟨fun _ => h0x, fun _ => h0y⟩⟩
      exact (zfNat_zero_ne_zfNat_one ((isFunction_of_isFunc hyF).2 a ∅ (zfNat 1) h0y h1y)).elim
  unfold xorRothTree; rw [ZFSet.mem_sep, ZFSet.mem_sep]
  refine and_congr_right fun _ => forall_congr' fun m => imp_congr_right fun _ =>
    imp_congr_right fun _ => imp_congr_right fun _ =>
    exists_congr fun j => and_congr_right fun _ => exists_congr fun a =>
    and_congr_right fun haS => and_congr_right fun _ => ?_
  unfold bitsDifferAt
  rw [(hAg a haS).2, (hAg a haS).1]

/-- Given a nice antichain map `Φx : ω → A(P)` supported on `ran e_I` representing the 1-bits of a
Cantor real `x ∈ cantorRealsIn MG`, construct a nice antichain map `Ψ : (ω × 2^{<ω}) → A(P)`
supported on `ran e_I` representing the null code `c_x(k) = xorRothTree π₀ x k`. -/
private theorem rnd_xorRoth_nice_map (M : CTM.{u}) {κ e_I π₀ Φx x : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (he_IF : e_I ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) (hCovI : ZFSet.omega.{u} ⊆ ran e_I)
    (hπ₀M : π₀ ∈ M.carrier)
    (hΦxFuns : Φx ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u}
      (antichainsIn M.carrier (randomPoset M.carrier κ hκM hωκ)))
    (hΦxSupp : ∀ a ∈ ZFSet.omega.{u}, ∀ u ∈ apply Φx a,
      ∃ e_u T_u, u = ZFSet.pair e_u T_u ∧ ran e_u ⊆ ran e_I)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G)
    (hxF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) x)
    (hΦxRep : ∀ a ∈ ZFSet.omega.{u},
      ZFSet.pair a (zfNat.{u} 1) ∈ x ↔ ∃ u ∈ apply Φx a, u ∈ G) :
    let poset := randomPoset M.carrier κ hκM hωκ
    ∃ Ψ ∈ TransitiveModel.funsIn M.carrier (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
      (antichainsIn M.carrier poset),
      (∀ ks ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}, ∀ u ∈ apply Ψ ks,
        ∃ e_u T_u, u = ZFSet.pair e_u T_u ∧ ran e_u ⊆ ran e_I) ∧
      ∀ k ∈ ZFSet.omega.{u}, ∀ s ∈ rndBinSeqs.{u},
        s ∈ xorRothTree π₀ x k ↔ ∃ u ∈ apply Ψ (ZFSet.pair k s), u ∈ G := by
  have : TransitiveModel M.carrier := M.model
  let poset := randomPoset M.carrier κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have h1M : zfNat.{u} 1 ∈ M.carrier := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have he_IM : e_I ∈ M.carrier := ((TransitiveModel.mem_funsIn hW hκM).mp he_IF).1
  let TSet := TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}
  let Ant := antichainsIn M.carrier poset
  have hTSetM : TSet ∈ M.carrier := TransitiveModel.powersetIn_mem hB
  have hAntM : Ant ∈ M.carrier := antichainsIn_mem poset
  obtain ⟨hΦxM, hΦxFunc⟩ := (TransitiveModel.mem_funsIn hW hAntM).mp hΦxFuns
  obtain ⟨Ψ, hΨFuns, hΨSpec⟩ := rnd_xorRoth_build_psi (M := M.carrier) hκM hωκ he_IM hπ₀M hΦxM
  refine ⟨Ψ, hΨFuns, fun ks hks u hu => ?_, fun k hk s hs => ?_⟩
  · obtain ⟨k, hk, s, hs, rfl⟩ := ZFSet.mem_prod.mp hks
    obtain ⟨_, ⟨R, _, rfl⟩, _⟩ := (hΨSpec k hk s hs).2.1 u hu
    exact ⟨e_I, R, rfl, fun _ h => h⟩
  · have hMax := hΨSpec k hk s hs
    constructor
    · intro hsIn
      -- Build the set `E` of conditions `(e_I, R)` either extending some `u ∈ apply Ψ (k, s)` or
      -- deciding `dom s` to refute `s ∈ xorRothTree π₀ y k`. Show `E` is dense on `e_I`, hence
      -- predense!
      let A0 := apply Ψ (ZFSet.pair k s)
      have hA0M : A0 ∈ M.carrier := ((mem_antichainsIn poset).mp hMax.1).1
      let E := ZFSet.sep (fun p => (∃ R ∈ TSet, p = ZFSet.pair e_I R) ∧
          ((∃ u ∈ A0, poset.Le p u) ∨
           ∃ y ∈ rndBinSeqs.{u}, (∀ a ∈ dom y, a ∈ dom s) ∧ (∀ a ∈ dom s, a ∈ dom y) ∧
             (∀ a ∈ dom s,
               (ZFSet.pair a (zfNat.{u} 1) ∈ y ∧
                 ∃ A ∈ ran Φx, ZFSet.pair a A ∈ Φx ∧ ∃ u ∈ A, poset.Le p u) ∨
               (ZFSet.pair a ∅ ∈ y ∧
                 ∀ A ∈ ran Φx, ZFSet.pair a A ∈ Φx → ∀ u ∈ A, ¬ poset.Compat p u)) ∧
             s ∉ xorRothTree π₀ y k)) poset.P
      have hEM : E ∈ M.carrier := by
        -- Env: `0=p, 1=TSet, 2=e_I, 3=A0, 4=le, 5=B, 6=s, 7=1, 8=Φx, 9=∅, 10=P, 11=ω, 12=k, 13=π₀`
        let shXorE : ℕ → ℕ := fun i => match i with
          | 0 => 7 | 1 => 12 | 2 => 13 | 3 => 14 | 4 => 8 | 5 => 10 | _ => 0
        have hRaw := (PureDelta0.bex 1 (PureDelta0.isPair 3 0 1)).and
          ((PureDelta0.bex 3 (PureDelta0.pair_mem 1 0 5)).or
           (PureDelta0.bex 5 ((PureDelta0.ball_dom 0 (PureDelta0.mem_dom 0 8)).and
             ((PureDelta0.ball_dom 7 (PureDelta0.mem_dom 0 1)).and
               ((PureDelta0.ball_dom 7 (((PureDelta0.pair_mem 0 9 1).and
                   (PureDelta0.bex_ran 10 ((PureDelta0.pair_mem 1 0 11).and
                     (PureDelta0.bex 0 (PureDelta0.pair_mem 4 0 8))))).or
                 ((PureDelta0.pair_mem 0 11 1).and
                   (PureDelta0.ball_ran 10 ((PureDelta0.pair_mem 1 0 11).imp
                     (PureDelta0.ball 0 (PureDelta0.bex 14 ((PureDelta0.pair_mem 0 5 9).and
                       (PureDelta0.pair_mem 0 1 9))).not)))))).and
                (pureDelta0_xorRothCore.reindex shXorE).not)))))
        have hD1 := hRaw.toDefinable1 (M := M.carrier)
          [TSet, e_I, A0, poset.le, rndBinSeqs.{u}, s, zfNat.{u} 1, Φx, ∅, poset.P,
            ZFSet.omega.{u}, k, π₀]
          (by simp [hTSetM, he_IM, hA0M, poset.le_mem, hB, TransitiveModel.trans hB hs, h1M,
            hΦxM, h0M, poset.P_mem, hW, TransitiveModel.trans hW hk, hπ₀M])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [poset, ForcingPoset.Le, ForcingPoset.Compat, xorRothTree, ZFSet.mem_sep,
            hs, true_and, ← xorRothCore_iff, Function.comp_apply, shXorE, envCons_zero,
            envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
      have hEDenseOnI : ∀ R₀ ∈ M.carrier, rndIsPrunedTree R₀ → 0 < rndMeas R₀ →
          ∃ R₁ ∈ M.carrier, rndIsPrunedTree R₁ ∧ R₁ ⊆ R₀ ∧ 0 < rndMeas R₁ ∧
            ZFSet.pair e_I R₁ ∈ E := by
        intro R₀ hR₀M hR₀Pr hR₀Pos
        have hR₀T : R₀ ∈ TSet := (TransitiveModel.mem_powersetIn hB).mpr ⟨hR₀M, hR₀Pr.1.1⟩
        have hR₀P : ZFSet.pair e_I R₀ ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
          ⟨e_I, he_IF, R₀, hR₀T, rfl, he_IInj, hCovI, hR₀Pr, hR₀Pos⟩
        obtain ⟨nW, hnW, hsF⟩ := mem_finSeqs.mp hs
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
        have hDomS : dom s = zfNat.{u} n := dom_eq_of_isFunc hsF
        obtain ⟨R₁, hR₁M, hR₁Pr, hR₁Sub, hR₁Pos, hR₁Dec⟩ := rnd_shrink_decide_fin (M := M.carrier)
          hκM hωκ hW he_IF he_IInj hCovI hΦxFuns hΦxSupp
          (fun i : Fin n => zfNat i.val) (fun i => zfNat_mem_omega i.val)
          R₀ hR₀M hR₀Pr hR₀Pos
        have hR₁T : R₁ ∈ TSet := (TransitiveModel.mem_powersetIn hB).mpr ⟨hR₁M, hR₁Pr.1.1⟩
        have hR₁P : ZFSet.pair e_I R₁ ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
          ⟨e_I, he_IF, R₁, hR₁T, rfl, he_IInj, hCovI, hR₁Pr, hR₁Pos⟩
        -- Build `y = rndOfFinBool vy` recording the bits decided by `(e_I, R₁)`.
        let vy : Fin n → Bool := fun i => open Classical in
          decide (∃ u ∈ apply Φx (zfNat.{u} i.val), poset.Le (ZFSet.pair e_I R₁) u)
        let y := rndOfFinBool.{u} vy
        have hyB : y ∈ rndBinSeqs.{u} := ZFSet.sep_subset (rndOfFinBool_mem_rndLevel vy)
        have hDomY : dom y = zfNat.{u} n := dom_eq_of_isFunc (rndOfFinBool_isFunc vy)
        have hDec1 : ∀ a ∈ dom s,
            (ZFSet.pair a (zfNat.{u} 1) ∈ y ∧
              ∃ A ∈ ran Φx, ZFSet.pair a A ∈ Φx ∧ ∃ u ∈ A, poset.Le (ZFSet.pair e_I R₁) u) ∨
            (ZFSet.pair a ∅ ∈ y ∧
              ∀ A ∈ ran Φx, ZFSet.pair a A ∈ Φx → ∀ u ∈ A,
                ¬ poset.Compat (ZFSet.pair e_I R₁) u) := by
          intro a haS
          obtain ⟨av, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) (hDomS ▸ haS))
          have hav : av < n := zfNat_mem_iff.mp (hDomS ▸ haS)
          have hPairΦ := pair_apply_mem (isFunction_of_isFunc hΦxFunc)
            ((dom_eq_of_isFunc hΦxFunc).symm ▸ zfNat_mem_omega av)
          rcases hR₁Dec ⟨av, hav⟩ with ⟨u, huΦ, huLe⟩ | hInc
          · left
            have hvy : vy ⟨av, hav⟩ = true := by
              classical exact decide_eq_true ⟨u, huΦ, huLe⟩
            refine ⟨(pair_mem_rndOfFinBool_iff vy _ _).mpr ⟨⟨av, hav⟩, rfl, by simp [hvy]⟩,
              apply Φx (zfNat av), mem_ran.mpr ⟨_, hPairΦ⟩, hPairΦ, u, huΦ, huLe⟩
          · right
            have hvy : vy ⟨av, hav⟩ = false := by
              classical
              refine decide_eq_false fun ⟨u, huΦ, huLe⟩ =>
                hInc u huΦ ⟨ZFSet.pair e_I R₁, hR₁P, poset.le_refl _ hR₁P, huLe⟩
            refine ⟨(pair_mem_rndOfFinBool_iff vy _ _).mpr ⟨⟨av, hav⟩, rfl, by simp [hvy]⟩,
              fun A _ haA u huA => ?_⟩
            have hAEq : A = apply Φx (zfNat.{u} av) :=
              (apply_eq_of_mem (isFunction_of_isFunc hΦxFunc) haA).symm
            exact hInc u (hAEq ▸ huA)
        by_cases hyIn : s ∈ xorRothTree π₀ y k
        · have hGood1 : rndXorGoodP M.carrier κ hκM hωκ e_I π₀ Φx k s (ZFSet.pair e_I R₁) :=
            ⟨hR₁P, ⟨R₁, hR₁T, rfl⟩, y, hyB,
              fun a ha => hDomS.symm ▸ hDomY ▸ ha, fun a ha => hDomY.symm ▸ hDomS ▸ ha, hDec1, hyIn⟩
          obtain ⟨u, huA0, hComp⟩ := hMax.2.2 _ hR₁P hGood1
          obtain ⟨huP, ⟨Ru, hRuT, rfl⟩, _⟩ := hMax.2.1 u huA0
          have hRuM : Ru ∈ M.carrier := ((TransitiveModel.mem_powersetIn hB).mp hRuT).1
          have hRuPr : rndIsPrunedTree Ru := by
            obtain ⟨_, _, _, _, hEq, _, _, hPrU, _⟩ := (mem_randomPoset_P hκM hωκ).mp huP
            obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hPrU
          have hPosInter : 0 < rndMeas (R₁ ∩ Ru) := by
            have hC := (randomPoset_compat_iff hκM hωκ hR₁P huP he_IF he_IInj
              (fun _ h => h) (fun _ h => h)).mp hComp
            rwa [rndPullbackTree_self he_IInj hR₁Pr, rndPullbackTree_self he_IInj hRuPr] at hC
          let R₂ := rndPrune (R₁ ∩ Ru)
          have hR₂M : R₂ ∈ M.carrier := rndPrune_mem (TransitiveModel.inter_mem hR₁M hRuM)
          have hR₂Pr : rndIsPrunedTree R₂ :=
            rndPrune_isPrunedTree_of_pos (rndIsTree_inter hR₁Pr.1 hRuPr.1) hPosInter
          have hR₂Pos : 0 < rndMeas R₂ :=
            (rndMeas_rndPrune (rndIsTree_inter hR₁Pr.1 hRuPr.1)).symm ▸ hPosInter
          have hR₂T : R₂ ∈ TSet := (TransitiveModel.mem_powersetIn hB).mpr ⟨hR₂M, hR₂Pr.1.1⟩
          have hR₂P : ZFSet.pair e_I R₂ ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
            ⟨e_I, he_IF, R₂, hR₂T, rfl, he_IInj, hCovI, hR₂Pr, hR₂Pos⟩
          have hR₂Le1 : poset.Le (ZFSet.pair e_I R₂) (ZFSet.pair e_I R₁) :=
            (randomPoset_le_iff hκM hωκ).mpr ⟨hR₂P, hR₁P, fun _ h => h,
              by rw [rndPullbackTree_self he_IInj hR₁Pr]
                 exact fun t ht => (ZFSet.mem_inter.mp (ZFSet.sep_subset ht)).1⟩
          have hR₂LeU : poset.Le (ZFSet.pair e_I R₂) (ZFSet.pair e_I Ru) :=
            (randomPoset_le_iff hκM hωκ).mpr ⟨hR₂P, huP, fun _ h => h,
              by rw [rndPullbackTree_self he_IInj hRuPr]
                 exact fun t ht => (ZFSet.mem_inter.mp (ZFSet.sep_subset ht)).2⟩
          exact ⟨R₂, hR₂M, hR₂Pr, fun t ht => hR₁Sub (ZFSet.mem_inter.mp (ZFSet.sep_subset ht)).1,
            hR₂Pos, ZFSet.mem_sep.mpr ⟨hR₂P, ⟨R₂, hR₂T, rfl⟩,
              Or.inl ⟨ZFSet.pair e_I Ru, huA0, hR₂LeU⟩⟩⟩
        · exact ⟨R₁, hR₁M, hR₁Pr, hR₁Sub, hR₁Pos, ZFSet.mem_sep.mpr ⟨hR₁P, ⟨R₁, hR₁T, rfl⟩,
            Or.inr ⟨y, hyB, fun a ha => hDomS.symm ▸ hDomY ▸ ha,
              fun a ha => hDomY.symm ▸ hDomS ▸ ha, hDec1, hyIn⟩⟩⟩
      -- By `rnd_predense_of_dense_on_eI`, `E` is predense in `poset`, so its downward closure is
      -- dense!
      have hEPred := fun q (hq : q ∈ poset.P) =>
        rnd_predense_of_dense_on_eI (M := M.carrier) hκM hωκ he_IF he_IInj
          hCovI hEM ZFSet.sep_subset (fun p hp => let ⟨R, _, hEq⟩ :=
            (ZFSet.mem_sep.mp hp).2.1; ⟨R, hEq⟩)
          hEDenseOnI hq
      let D := ZFSet.sep (fun q => ∃ p ∈ E, poset.Le q p) poset.P
      have hDM : D ∈ M.carrier := by
        have hRaw := PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
        have hD1 := hRaw.toDefinable1 (M := M.carrier) [E, poset.le] (by simp [hEM, poset.le_mem])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [poset, ForcingPoset.Le, envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
      have hDDense : poset.IsDense D := fun r hr => by
        obtain ⟨p, hpE, q, hqP, hqr, hqp⟩ := hEPred r hr
        exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, p, hpE, hqp⟩, hqr⟩
      obtain ⟨q, hqG, hqD⟩ := hG.meets_dense D hDM hDDense
      obtain ⟨_, p, hpE, hqp⟩ := ZFSet.mem_sep.mp hqD
      have hpG : p ∈ G := hG.toIsFilter.upward hqG (ZFSet.sep_subset hpE) hqp
      rcases (ZFSet.mem_sep.mp hpE).2.2 with ⟨u, huA0, hpu⟩ | ⟨y, hyB, hD1, hD2, hBits, hyOut⟩
      · exact ⟨u, huA0,
          hG.toIsFilter.upward hpG (((mem_antichainsIn poset).mp hMax.1).2.1 huA0) hpu⟩
      · exfalso
        exact hyOut ((rnd_xorRoth_dec_agree M hκM hωκ hΦxFuns hG hxF hΦxRep hs hpG hyB hD2
          hBits).mpr hsIn)
    · rintro ⟨u, huΨ, huG⟩
      obtain ⟨_, _, y, hyB, _, hD2, hBits, hyIn⟩ := hMax.2.1 u huΨ
      exact (rnd_xorRoth_dec_agree M hκM hωκ hΦxFuns hG hxF hΦxRep hs huG hyB hD2 hBits).mp hyIn

/-- Helper: convert an injection `X ↪ A` with `x₀ ∈ X` into a surjection `f : A ↠ X` inside `M`. -/
private theorem rnd_surj_of_inj {M : Set ZFSet.{u}} [TransitiveModel M] {A X x₀ : ZFSet.{u}}
    (hAM : A ∈ M) (hXM : X ∈ M) (hx₀X : x₀ ∈ X) (hInj : HasInjectionIn M X A) :
    ∃ f ∈ M, ZFSet.IsFunc A X f ∧ ∀ x ∈ X, ∃ ξ ∈ A, apply f ξ = x := by
  have hx₀M : x₀ ∈ M := TransitiveModel.trans hXM hx₀X
  obtain ⟨gX, hgXM, hgXInj⟩ := hInj
  let f := ZFSet.sep (fun pr => ∃ ξ ∈ A, ∃ x ∈ X, pr = ZFSet.pair ξ x ∧
      (ZFSet.pair x ξ ∈ gX ∨ (x = x₀ ∧ ∀ y ∈ X, ZFSet.pair y ξ ∉ gX))) (ZFSet.prod A X)
  have hfM : f ∈ M := by
    have hRaw := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      ((PureDelta0.pair_mem 0 1 5).or
        ((PureDelta0.eq 0 6).and (PureDelta0.ball 4 (PureDelta0.pair_mem 0 2 6).not)))))
    have hD1 := hRaw.toDefinable1 (M := M) [A, X, gX, x₀] (by simp [hAM, hXM, hgXM, hx₀M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hAM hXM)
  have hfFunc : ZFSet.IsFunc A X f := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    by_cases hHit : ∃ x ∈ X, ZFSet.pair x ξ ∈ gX
    · obtain ⟨x, hxX, hxg⟩ := hHit
      refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hxX⟩, ξ, hξ, x, hxX, rfl,
        Or.inl hxg⟩, fun x' hx' => ?_⟩
      obtain ⟨_, _, _, _, hx'X, hp, hx'g | ⟨_, hNone⟩⟩ := ZFSet.mem_sep.mp hx'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact hgXInj.2 x' hx'X x hxX ξ hξ hx'g hxg
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp
        exact (hNone x hxX hxg).elim
    · push Not at hHit
      refine ⟨x₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hx₀X⟩, ξ, hξ, x₀, hx₀X, rfl,
        Or.inr ⟨rfl, hHit⟩⟩, fun x' hx' => ?_⟩
      obtain ⟨_, _, _, _, hx'X, hp, hx'g | ⟨rfl, _⟩⟩ := ZFSet.mem_sep.mp hx'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hHit x' hx'X hx'g).elim
      · exact (ZFSet.pair_inj.mp hp).2
  refine ⟨f, hfM, hfFunc, fun x hxX => ?_⟩
  obtain ⟨ξ, hxξ, _⟩ := hgXInj.1.2 x hxX
  have hξA : ξ ∈ A := (ZFSet.pair_mem_prod.mp (hgXInj.1.1 hxξ)).2
  exact ⟨ξ, hξA, apply_eq_of_mem (isFunction_of_isFunc hfFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξA, hxX⟩, ξ, hξA, x, hxX, rfl, Or.inl hxξ⟩)⟩

/-- Helper: if `I ∈ M` injects into `ℵ₁^M`, then `I ∪ ω` also injects into `ℵ₁^M`. -/
private theorem rnd_union_omega_inj_aleph1 {M : Set ZFSet.{u}} [TransitiveModel M] {I : ZFSet.{u}}
    (hIM : I ∈ M) (hIInj : HasInjectionIn M I (aleph1In M)) :
    HasInjectionIn M (I ∪ ZFSet.omega.{u}) (aleph1In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  let J := I ∪ ZFSet.omega.{u}
  have hJM : J ∈ M := TransitiveModel.union_mem hIM hW
  obtain ⟨gI, hgIM, hgIInj⟩ := hIInj
  let injU := ZFSet.sep (fun pr => ∃ c ∈ J,
      (c ∈ I ∧ ∃ η ∈ aleph1In M, pr = ZFSet.pair c (ZFSet.pair η ∅) ∧ ZFSet.pair c η ∈ gI) ∨
      (c ∉ I ∧ c ∈ ZFSet.omega.{u} ∧ pr = ZFSet.pair c (ZFSet.pair c (zfNat.{u} 1))))
    (ZFSet.prod J (ZFSet.prod (aleph1In M) ZFSet.omega.{u}))
  have hInjUM : injU ∈ M := by
    have hRaw := PureDelta0.bex 1 ((((PureDelta0.mem 0 3).and (PureDelta0.bex 4
      (((PureDelta0.bex 6 ((PureDelta0.isPair 1 9 0).and (PureDelta0.isPair 2 0 3))).and
        (PureDelta0.pair_mem 1 0 7))))).or
      (((PureDelta0.mem 0 3).not.and ((PureDelta0.mem 0 8).and
        (PureDelta0.bex 5 ((PureDelta0.isPair 1 10 0).and (PureDelta0.isPair 1 0 2))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [J, I, aleph1In M, ZFSet.prod (aleph1In M) ZFSet.omega.{u},
        gI, ∅, ZFSet.omega.{u}, zfNat.{u} 1]
      (by simp [hJM, hIM, hω1M, TransitiveModel.prod_mem hω1M hW, hgIM, h0M, hW, h1M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun c => and_congr_right fun _ => or_congr
        (and_congr_right fun _ => exists_congr fun η => and_congr_right fun hη =>
          and_congr ?_ Iff.rfl)
        (and_congr_right fun _ => and_congr_right fun hcW => ?_)
      · exact ⟨fun ⟨_, _, h1, h2⟩ => h1 ▸ h2,
          fun h => ⟨ZFSet.pair η ∅, ZFSet.pair_mem_prod.mpr ⟨hη, zfNat_mem_omega 0⟩, rfl, h⟩⟩
      · exact ⟨fun ⟨_, _, h1, h2⟩ => h1 ▸ h2,
          fun h => ⟨ZFSet.pair c (zfNat 1), ZFSet.pair_mem_prod.mpr
            ⟨omega_subset_alephNatIn 1 hcW, zfNat_mem_omega 1⟩, rfl, h⟩⟩)
      (TransitiveModel.prod_mem hJM (TransitiveModel.prod_mem hω1M hW))
  refine hasInjectionIn_trans hJM (TransitiveModel.prod_mem hω1M hW) hω1M
    ⟨injU, hInjUM, ⟨ZFSet.sep_subset, fun c hc => ?_⟩, fun c₁ _ c₂ _ y _ h1 h2 => ?_⟩
    (hasInjectionIn_infinite_ord_prod_omega hω1M isOrdinal_aleph1In (omega_subset_alephNatIn 1))
  · by_cases hcI : c ∈ I
    · obtain ⟨η, hcη, hU⟩ := hgIInj.1.2 c hcI
      have hη1 := (ZFSet.pair_mem_prod.mp (hgIInj.1.1 hcη)).2
      refine ⟨ZFSet.pair η ∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hc, ZFSet.pair_mem_prod.mpr ⟨hη1, zfNat_mem_omega 0⟩⟩, c, hc,
        Or.inl ⟨hcI, η, hη1, rfl, hcη⟩⟩, fun y hy => ?_⟩
      obtain ⟨_, _, _, ⟨_, η', _, hp, hcη'⟩ | ⟨hNo, _, hp⟩⟩ := ZFSet.mem_sep.mp hy
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rw [hU η' hcη']
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp; exact (hNo hcI).elim
    · have hcW : c ∈ ZFSet.omega.{u} := (ZFSet.mem_union.mp hc).resolve_left hcI
      refine ⟨ZFSet.pair c (zfNat 1), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hc, ZFSet.pair_mem_prod.mpr ⟨omega_subset_alephNatIn 1 hcW, zfNat_mem_omega 1⟩⟩,
        c, hc, Or.inr ⟨hcI, hcW, rfl⟩⟩, fun y hy => ?_⟩
      obtain ⟨_, _, _, ⟨hIn, _, _, hp, _⟩ | ⟨_, _, hp⟩⟩ := ZFSet.mem_sep.mp hy
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp; exact (hcI hIn).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
  · obtain ⟨_, _, _, ⟨hc1I, η1, hη1, hp1, hc1η⟩ | ⟨_, _, hp1⟩⟩ := ZFSet.mem_sep.mp h1 <;>
    obtain ⟨_, _, _, ⟨hc2I, η2, hη2, hp2, hc2η⟩ | ⟨_, _, hp2⟩⟩ := ZFSet.mem_sep.mp h2
    · obtain ⟨rfl, hy1⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, hy2⟩ := ZFSet.pair_inj.mp hp2
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (hy1.symm.trans hy2)
      exact hgIInj.2 _ hc1I _ hc2I η1 hη1 hc1η hc2η
    · obtain ⟨rfl, hy1⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, hy2⟩ := ZFSet.pair_inj.mp hp2
      exact (zfNat_zero_ne_zfNat_one (ZFSet.pair_inj.mp (hy1.symm.trans hy2)).2).elim
    · obtain ⟨rfl, hy1⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, hy2⟩ := ZFSet.pair_inj.mp hp2
      exact (zfNat_zero_ne_zfNat_one (ZFSet.pair_inj.mp (hy1.symm.trans hy2)).2.symm).elim
    · obtain ⟨rfl, hy1⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, hy2⟩ := ZFSet.pair_inj.mp hp2
      exact (ZFSet.pair_inj.mp (hy1.symm.trans hy2)).1

/-- **Random `non(ℳ) > ℵ₁` Theorem**: for any `κ ∈ M` with `ℵ₂^M ⊆ κ` and a pairing injection
`κ × ω ↪ κ` in `M`, forcing with `randomPoset M κ` satisfies `¬ MeagreUniformityEqAleph1In`. -/
theorem randomPoset_not_meagreUniformityEqAleph1In (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ) (h2Sub : aleph2In M.carrier ⊆ κ)
    (hProdInj : HasInjectionIn M.carrier (ZFSet.prod κ ZFSet.omega.{u}) κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G) :
    letI := (M.extend (randomPoset M.carrier κ hκM hωκ) hG).model
    ¬ MeagreUniformityEqAleph1In (M.extend (randomPoset M.carrier κ hκM hωκ) hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let poset := randomPoset M.carrier κ hκM hωκ
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hccc : HasCCC M.carrier poset := randomPoset_hasCCC (M := M.carrier) hκM hωκ
  have hSubMG : M.carrier ⊆ MG := fun x hx => subset_genericExtension poset hG.one_mem hx
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hWMG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h1M : zfNat.{u} 1 ∈ M.carrier := TransitiveModel.trans hW (zfNat_mem_omega 1)
  obtain ⟨π, hπM, hπInj⟩ := hProdInj
  obtain ⟨π₀, hπ₀M, hπ₀Inj⟩ := hasInjectionIn_omega_prod_omega (M := M.carrier)
  rintro ⟨X, hXMG, hXInj, hXSub, hXNonMeag⟩
  change X ∈ MG at hXMG
  by_cases hXEmp : X = ∅
  · obtain ⟨x, hx, _⟩ := hXNonMeag ∅ (TransitiveModel.empty_mem MG)
      (hasInjectionIn_of_subset (M := MG) (TransitiveModel.empty_mem MG) fun _ h =>
        (ZFSet.notMem_empty _ h).elim)
      (fun _ h => (ZFSet.notMem_empty _ h).elim)
    exact ZFSet.notMem_empty x (hXEmp ▸ hx)
  have hXNE : ∃ x₀, x₀ ∈ X := by
    by_contra hNo; push Not at hNo; exact hXEmp (ZFSet.ext fun z => by simp [hNo z])
  obtain ⟨x₀, hx₀X⟩ := hXNE
  obtain ⟨f, hfMG, hfFunc, hfSurj⟩ :=
    rnd_surj_of_inj (M := MG) (hSubMG hω1M) hXMG hx₀X (h1Eq ▸ hXInj)
  let DomX := ZFSet.prod (aleph1In M.carrier) ZFSet.omega.{u}
  have hDomXM : DomX ∈ M.carrier := TransitiveModel.prod_mem hω1M hW
  let RX := ZFSet.sep (fun pr => ∃ ξ ∈ aleph1In M.carrier, ∃ a ∈ ZFSet.omega.{u},
      pr = ZFSet.pair ξ a ∧ ∃ x ∈ X, ZFSet.pair ξ x ∈ f ∧ ZFSet.pair a (zfNat.{u} 1) ∈ x) DomX
  have hRXMG : RX ∈ MG := by
    have hRaw := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 1 8 0)))))
    have hD1 := hRaw.toDefinable1 (M := MG) [aleph1In M.carrier, ZFSet.omega.{u}, X, f, zfNat.{u} 1]
      (by simp [hSubMG hω1M, hWMG, hXMG, hfMG, hSubMG h1M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (hSubMG hDomXM)
  obtain ⟨τ, hτM, hτName, hRXEq⟩ := hRXMG
  obtain ⟨ΦX, hΦXFuns, _, hΦXIff⟩ := ccc_nice_antichain_map M poset hDomXM hτM hτName
  obtain ⟨hΦXM, hΦXFunc⟩ := (TransitiveModel.mem_funsIn hDomXM (antichainsIn_mem poset)).mp hΦXFuns
  have hDomXInj1 : HasInjectionIn M.carrier DomX (aleph1In M.carrier) :=
    hasInjectionIn_infinite_ord_prod_omega hω1M isOrdinal_aleph1In (omega_subset_alephNatIn 1)
  obtain ⟨hIallM, hIallInj⟩ := randomPoset_support_card_le (M := M.carrier) hκM hωκ hDomXM hω1M
    isOrdinal_aleph1In (omega_subset_alephNatIn 1) hDomXInj1 hΦXFuns
  let ESet := TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}
  let Iall := ZFSet.sep (fun c => ∃ pr ∈ DomX, ∃ u ∈ apply ΦX pr,
      ∃ e_u ∈ ESet, ∃ T_u ∈ TSet, u = ZFSet.pair e_u T_u ∧
        ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i c ∈ e_u) κ
  let Jall := Iall ∪ ZFSet.omega.{u}
  have hJallM : Jall ∈ M.carrier := TransitiveModel.union_mem hIallM hW
  have hJallInj1 : HasInjectionIn M.carrier Jall (aleph1In M.carrier) :=
    rnd_union_omega_inj_aleph1 hIallM hIallInj
  obtain ⟨_, hBadInj1⟩ := rnd_bad_coords_inj (M := M.carrier) hκM hπM hπInj
    aleph2In_mem hJallM hω1M hJallInj1
  let Bad := ZFSet.sep (fun α => ∃ n ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u},
      pa = ZFSet.pair α n ∧ ∃ y ∈ Jall, ZFSet.pair pa y ∈ π) (aleph2In M.carrier)
  have hExFresh : ∃ α₀ ∈ aleph2In M.carrier, α₀ ∉ Bad := by
    by_contra hAll; push Not at hAll
    have hEq : aleph2In M.carrier = Bad :=
      ZFSet.ext fun z => ⟨fun hz => hAll z hz, fun hz => ZFSet.sep_subset hz⟩
    exact not_hasInjectionIn_aleph2In_aleph1In (M := M.carrier) (hEq.symm ▸ hBadInj1)
  obtain ⟨α₀, hα₀2, hα₀NotBad⟩ := hExFresh
  have hα₀κ : α₀ ∈ κ := h2Sub hα₀2
  have hDisjAll : ∀ n ∈ ZFSet.omega.{u}, apply π (ZFSet.pair α₀ n) ∉ Jall := fun n hn hyJ => by
    have hpa := ZFSet.pair_mem_prod.mpr ⟨hα₀κ, hn⟩
    have hπy := pair_apply_mem (isFunction_of_isFunc hπInj.1) ((dom_eq_of_isFunc hπInj.1).symm ▸
      hpa)
    exact hα₀NotBad (ZFSet.mem_sep.mpr ⟨hα₀2, n, hn, _, hpa, rfl, _, hyJ, hπy⟩)
  -- Take `r = rndReal α₀` and the countable nowhere-dense family `ℱ = { xorRothTree π₀ r k | k ∈
  -- ω }`.
  let r := rndReal M hκM hωκ π G α₀
  have hrC : r ∈ cantorRealsIn MG := (rndReal_mem_cantorRealsIn M hκM hωκ hπM hπInj hα₀κ hG).1
  obtain ⟨hrMG, hrF⟩ := (mem_cantorRealsIn (M := MG)).mp hrC
  obtain ⟨cr, hcrMG, hcrFunc, _, hcrApp⟩ := exists_xorRothCode (M :=
    MG) (hSubMG hπ₀M) hπ₀Inj hrMG hrF
  let ℱ := ran cr
  have hℱMG : ℱ ∈ MG := ran_mem hcrMG
  have hℱCnt : IsCountableIn MG ℱ := isCountableIn_of_hasSurjectionIn hℱMG hWMG
    ⟨cr, hcrMG, ⟨fun pr hpr => let ⟨k, hk, _, _, hE⟩ := ZFSet.mem_prod.mp (hcrFunc.1 hpr)
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hk, mem_ran.mpr ⟨k, hE ▸ hpr⟩⟩, hcrFunc.2⟩,
     fun T hT => let ⟨k, hkT⟩ := mem_ran.mp hT
        ⟨k, (ZFSet.pair_mem_prod.mp (hcrFunc.1 hkT)).1, hkT⟩⟩ isCountableIn_omega
  have hℱNwd : ∀ T ∈ ℱ, IsNowhereDenseTree T := fun T hT => by
    obtain ⟨kW, hkT⟩ := mem_ran.mp hT
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hcrFunc.1 hkT)).1
    have hTEq : T = xorRothTree π₀ r (zfNat.{u} k) :=
      (apply_eq_of_mem (isFunction_of_isFunc hcrFunc) hkT).symm.trans (hcrApp k)
    exact hTEq ▸ xorRothTree_isNowhereDense hπ₀Inj hrF (zfNat_mem_omega k)
  -- By `hXNonMeag`, pick `x ∈ X` missing every `T ∈ ℱ`, then derive a contradiction!
  obtain ⟨x, hxX, hxMiss⟩ := hXNonMeag ℱ hℱMG hℱCnt hℱNwd
  obtain ⟨ξ, hξ1, hfξ⟩ := hfSurj x hxX
  have hξM : ξ ∈ M.carrier := TransitiveModel.trans hω1M hξ1
  obtain ⟨hxMG, hxF⟩ := (mem_cantorRealsIn (M := MG)).mp (hXSub hxX)
  -- Slice `Φξ : ω → A(P)` from `ΦX` at `ξ`, supported on a countable subset `Iξ ⊆ Iall`.
  let Ant := antichainsIn M.carrier poset
  have hAntM : Ant ∈ M.carrier := antichainsIn_mem poset
  let Φξ := ZFSet.sep (fun pr => ∃ a ∈ ZFSet.omega.{u}, ∃ A ∈ Ant, pr = ZFSet.pair a A ∧
      ∃ xa ∈ DomX, xa = ZFSet.pair ξ a ∧ ZFSet.pair xa A ∈ ΦX) (ZFSet.prod ZFSet.omega.{u} Ant)
  have hΦξM : Φξ ∈ M.carrier := by
    have hRaw := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 5 ((PureDelta0.isPair 7 2 0).and (PureDelta0.pair_mem 0 1 8)))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [ZFSet.omega.{u}, Ant, DomX, ξ, ΦX]
      (by simp [hW, hAntM, hDomXM, hξM, hΦXM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hW hAntM)
  have hΦξFunc : ZFSet.IsFunc ZFSet.omega.{u} Ant Φξ := by
    refine ⟨ZFSet.sep_subset, fun a ha => ?_⟩
    have hxa : ZFSet.pair ξ a ∈ DomX := ZFSet.pair_mem_prod.mpr ⟨hξ1, ha⟩
    have hPair :=
      pair_apply_mem (isFunction_of_isFunc hΦXFunc) ((dom_eq_of_isFunc hΦXFunc).symm ▸ hxa)
    have hAAnt := apply_mem_codomain hΦXFunc hxa
    refine ⟨apply ΦX (ZFSet.pair ξ a), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hAAnt⟩,
      a, ha, _, hAAnt, rfl, _, hxa, rfl, hPair⟩, fun A' hA' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, _, _, rfl, hPair'⟩ := ZFSet.mem_sep.mp hA'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact (isFunction_of_isFunc hΦXFunc).2 _ _ _ hPair' hPair
  have hΦξApp : ∀ a ∈ ZFSet.omega.{u}, apply Φξ a = apply ΦX (ZFSet.pair ξ a) := fun a ha => by
    have hxa : ZFSet.pair ξ a ∈ DomX := ZFSet.pair_mem_prod.mpr ⟨hξ1, ha⟩
    have hPair :=
      pair_apply_mem (isFunction_of_isFunc hΦXFunc) ((dom_eq_of_isFunc hΦXFunc).symm ▸ hxa)
    exact apply_eq_of_mem (isFunction_of_isFunc hΦξFunc) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ha, apply_mem_codomain hΦXFunc hxa⟩, a, ha, _,
        apply_mem_codomain hΦXFunc hxa, rfl, _, hxa, rfl, hPair⟩)
  have hΦξFuns : Φξ ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} Ant :=
    (TransitiveModel.mem_funsIn hW hAntM).mpr ⟨hΦξM, hΦξFunc⟩
  obtain ⟨hIξM, hIξCnt⟩ := randomPoset_support_card_le (M := M.carrier) hκM hωκ hW hW
    isOrdinal_omega (fun _ h => h) isCountableIn_omega hΦξFuns
  let Iξ := ZFSet.sep (fun c => ∃ a ∈ ZFSet.omega.{u}, ∃ u ∈ apply Φξ a,
      ∃ e_u ∈ ESet, ∃ T_u ∈ TSet, u = ZFSet.pair e_u T_u ∧
        ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i c ∈ e_u) κ
  let Iξ' := Iξ ∪ ZFSet.omega.{u}
  have hIξ'Sub : Iξ' ⊆ Jall := fun c hc => by
    rcases ZFSet.mem_union.mp hc with h1 | h2
    · obtain ⟨hcκ, a, ha, u, hu, eu, heu, Tu, hTu, rfl, i, hi, hic⟩ := ZFSet.mem_sep.mp h1
      exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sep.mpr
        ⟨hcκ, ZFSet.pair ξ a, ZFSet.pair_mem_prod.mpr ⟨hξ1, ha⟩, _,
          hΦξApp a ha ▸ hu, eu, heu, Tu, hTu, rfl, i, hi, hic⟩))
    · exact ZFSet.mem_union.mpr (Or.inr h2)
  obtain ⟨e_I, he_IF, he_IInj, hRanI⟩ := rnd_exists_enum_of_isCountableIn (M := M.carrier) hκM
    (TransitiveModel.union_mem hIξM hW)
    (fun _ h => ZFSet.mem_union.mpr (Or.inr h))
    (fun c hc => (ZFSet.mem_union.mp hc).elim (fun h => ZFSet.sep_subset h) (fun h => hωκ h))
    (isCountableIn_union hIξM hW hIξCnt isCountableIn_omega)
  have hΦξSupp : ∀ a ∈ ZFSet.omega.{u}, ∀ u ∈ apply Φξ a,
      ∃ e_u T_u, u = ZFSet.pair e_u T_u ∧ ran e_u ⊆ ran e_I := fun a ha u hu => by
    have huP := ((mem_antichainsIn poset).mp (apply_mem_codomain hΦξFunc ha)).2.1 hu
    obtain ⟨eu, heuF, Tu, hTuP, rfl, heuInj, _, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp huP
    refine ⟨eu, Tu, rfl, fun c hc =>
      hRanI.symm ▸ ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sep.mpr ?_))⟩
    obtain ⟨i, hic⟩ := mem_ran.mp hc
    exact ⟨(ZFSet.pair_mem_prod.mp (heuInj.1.1 hic)).2, a, ha, _, hu, eu, heuF, Tu, hTuP, rfl,
      i, (ZFSet.pair_mem_prod.mp (heuInj.1.1 hic)).1, hic⟩
  have hΦξRep : ∀ a ∈ ZFSet.omega.{u},
      ZFSet.pair a (zfNat.{u} 1) ∈ x ↔ ∃ u ∈ apply Φξ a, u ∈ G := fun a ha => by
    rw [hΦξApp a ha, ← hΦXIff _ (ZFSet.pair_mem_prod.mpr ⟨hξ1, ha⟩) G hG, hRXEq, ZFSet.mem_sep]
    have hPairF := hfξ ▸ pair_apply_mem (isFunction_of_isFunc hfFunc)
      ((dom_eq_of_isFunc hfFunc).symm ▸ hξ1)
    constructor
    · intro h1x
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, ha⟩, ξ, hξ1, a, ha, rfl, x, hxX, hPairF, h1x⟩
    · rintro ⟨_, _, _, _, _, hp, x', _, hξx', h1x'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ((isFunction_of_isFunc hfFunc).2 ξ x' x hξx' hPairF) ▸ h1x'
  -- Build nice antichain map `Ψ` for `c_x(k) = xorRothTree π₀ x k` supported on `ran e_I`!
  obtain ⟨Ψ, hΨFuns, hΨSupp, hΨRep⟩ := rnd_xorRoth_nice_map M hκM hωκ he_IF he_IInj
    (hRanI.symm ▸ fun _ h => ZFSet.mem_union.mpr (Or.inr h)) hπ₀M hΦξFuns hΦξSupp hG hxF hΦξRep
  obtain ⟨cx, _, _, hcxNull, hcxApp⟩ := exists_xorRothCode (M := MG) (hSubMG hπ₀M) hπ₀Inj hxMG hxF
  have hNotNull : ¬ InNullCode r cx := rndReal_avoids_nullCode M hκM hωκ hπM hπInj hα₀κ
    he_IF he_IInj (hRanI.symm ▸ fun _ h => ZFSet.mem_union.mpr (Or.inr h))
    (fun n hn hmem => hDisjAll n hn (hIξ'Sub (by
      change apply π (ZFSet.pair α₀ n) ∈ Iξ ∪ ZFSet.omega.{u}; rwa [← hRanI])))
    hΨFuns hΨSupp hG hcxNull (fun k hk s hs => by
      obtain ⟨kv, rfl⟩ := mem_omega_iff.mp hk
      rw [hcxApp kv]; exact hΨRep (zfNat kv) (zfNat_mem_omega kv) s hs)
  have hExK : ∃ k : ℕ, InTreeBody r (apply cx (zfNat.{u} k)) := by
    by_contra hAll; push Not at hAll; exact hNotNull hAll
  obtain ⟨k, hkBody⟩ := hExK
  rw [hcxApp k] at hkBody
  have hxBody : InTreeBody x (xorRothTree π₀ r (zfNat.{u} k)) :=
    xorRothTree_inTreeBody_symm hrF hxF hkBody
  have hMemℱ : xorRothTree π₀ r (zfNat.{u} k) ∈ ℱ := by
    rw [← hcrApp k]
    exact mem_ran.mpr ⟨zfNat k, pair_apply_mem (isFunction_of_isFunc hcrFunc)
      ((dom_eq_of_isFunc hcrFunc).symm ▸ zfNat_mem_omega k)⟩
  exact hxMiss _ hMemℱ hxBody

/-- **Random `¬ ExistsLuzinSetIn` Theorem**: forcing with `randomPoset M κ` for `ℵ₂^M ⊆ κ`
satisfies `¬ ExistsLuzinSetIn`. -/
theorem randomPoset_not_existsLuzinSetIn (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ) (h2Sub : aleph2In M.carrier ⊆ κ)
    (hProdInj : HasInjectionIn M.carrier (ZFSet.prod κ ZFSet.omega.{u}) κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G) :
    letI := (M.extend (randomPoset M.carrier κ hκM hωκ) hG).model
    ¬ ExistsLuzinSetIn (M.extend (randomPoset M.carrier κ hκM hωκ) hG).carrier := by
  have : TransitiveModel (M.extend (randomPoset M.carrier κ hκM hωκ) hG).carrier :=
    (M.extend (randomPoset M.carrier κ hκM hωκ) hG).model
  exact fun hLuz => randomPoset_not_meagreUniformityEqAleph1In M hκM hωκ h2Sub hProdInj hG
    (existsLuzinSetIn_implies_meagreUniformityEqAleph1In hLuz)

end RandomNonMeagre

/-! ### Part 4: Bundled Four-Universe Cichoń / Luzin / Sierpiński Separation -/

section FourUniverses

/-- **Model 1 (`L`) Extended Cichoń Profile**: in Gödel's `L`, `CH` and `♢` hold, so all five
Cichoń/Luzin/Sierpiński principles and a binary Souslin tree hold simultaneously. -/
theorem exists_ctm_model1_L_cichon_profile :
    ∃ M : CTM.{u},
      CHIn M.carrier ∧
      DiamondIn M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      DominatingNumberEqAleph1In M.carrier ∧
      MeagreCoveringEqAleph1In M.carrier ∧
      MeagreUniformityEqAleph1In M.carrier ∧
      ExistsLuzinSetIn M.carrier ∧
      ExistsSierpinskiSetIn M.carrier := by
  obtain ⟨M, _, hGCH, _, hD⟩ := exists_ctm_constructible.{u}
  have hCH : CHIn M.carrier := gchIn_implies_chIn hGCH
  have hD1 : DominatingNumberEqAleph1In M.carrier := chIn_implies_dominatingNumberEqAleph1In hCH
  exact ⟨M, hCH, hD, diamondIn_implies_existsBinarySouslinTreeIn hD,
    chIn_implies_boundingNumberEqAleph1In hCH, hD1,
    dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hD1,
    existsLuzinSetIn_implies_meagreUniformityEqAleph1In (chIn_implies_existsLuzinSetIn hCH),
    chIn_implies_existsLuzinSetIn hCH, chIn_implies_existsSierpinskiSetIn hCH⟩

/-- **Model 2 (`L[Add(ω, ω₂)]`) Extended Cichoń Profile**: Cohen forcing over `L` yields `¬ CH`,
`𝔠 = ℵ₂`, a binary Souslin tree, `𝔟 = non(ℳ) = ℵ₁`, a Luzin set, and `𝔡 > ℵ₁`, `cov(ℳ) > ℵ₁`,
no Sierpiński set. -/
theorem exists_ctm_model2_cohen_cichon_profile :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      ¬ DominatingNumberEqAleph1In M.carrier ∧
      ¬ MeagreCoveringEqAleph1In M.carrier ∧
      MeagreUniformityEqAleph1In M.carrier ∧
      ExistsLuzinSetIn M.carrier ∧
      ¬ ExistsSierpinskiSetIn M.carrier := by
  obtain ⟨M₀, _, hGCH, _, hD⟩ := exists_ctm_constructible.{u}
  let κ := aleph2In M₀.carrier
  let poset := cohenPoset M₀.carrier κ aleph2In_mem
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨S₀, hS₀M, hS₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  obtain ⟨hC2, hP1, hNotCH, _⟩ := cohenPoset_aleph2_cardinal_axioms M₀ hGCH hG
  have hPInj : HasInjectionIn M₀.carrier poset.P (aleph2In M₀.carrier) :=
    hasInjectionIn_cohenPoset_card aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
  obtain ⟨_, _, hNotPowGe⟩ := ccc_aleph2_poset_cardinal_bounds M₀ poset
    (cohenPoset_hasCCC aleph2In_mem) hPInj hGCH hG
  have h1Sub : aleph1In M₀.carrier ⊆ κ := fun _ hx =>
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hx
  exact ⟨M₀.extend poset hG, hNotCH, hC2, hP1, hNotPowGe,
    cohenPoset_preserves_splitting_aleph1 M₀ hCH₀ aleph2In_mem hG,
    ⟨S₀, subset_genericExtension poset hG.one_mem hS₀M,
      cohenPoset_preserves_binarySouslinTree M₀ aleph2In_mem hG hS₀M hS₀⟩,
    cohenPoset_preserves_boundingNumberEqAleph1 M₀ hCH₀ aleph2In_mem hG,
    cohenPoset_aleph2_not_dominatingNumberEqAleph1In M₀ hG,
    cohenPoset_not_meagreCoveringEqAleph1In M₀ aleph2In_mem
      (not_hasInjectionIn_aleph2In_aleph1In (M := M₀.carrier)) hG,
    cohenPoset_meagreUniformityEqAleph1In M₀ aleph2In_mem h1Sub hG,
    cohenPoset_existsLuzinSetIn M₀ aleph2In_mem h1Sub hG,
    cohenPoset_not_existsSierpinskiSetIn M₀ aleph2In_mem
      (not_hasInjectionIn_aleph2In_aleph1In (M := M₀.carrier)) hG⟩

/-- **Model 9 (`L[Random(ω₂)]`) Extended Cichoń Profile**: Random forcing over `L` yields `¬ CH`,
`𝔠 = ℵ₂`, a binary Souslin tree, `𝔟 = 𝔡 = cov(ℳ) = ℵ₁`, a Sierpiński set, and `non(ℳ) > ℵ₁`,
no Luzin set. -/
theorem exists_ctm_model9_random_cichon_profile :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      DominatingNumberEqAleph1In M.carrier ∧
      MeagreCoveringEqAleph1In M.carrier ∧
      ¬ MeagreUniformityEqAleph1In M.carrier ∧
      ¬ ExistsLuzinSetIn M.carrier ∧
      ExistsSierpinskiSetIn M.carrier := by
  obtain ⟨M₀, _, hGCH, _, hD⟩ := exists_ctm_constructible.{u}
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  have hD1₀ : DominatingNumberEqAleph1In M₀.carrier := chIn_implies_dominatingNumberEqAleph1In hCH₀
  obtain ⟨S₀, hS₀M, hS₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  let κ := aleph2In M₀.carrier
  have hκM : κ ∈ M₀.carrier := aleph2In_mem
  have hωκ : ZFSet.omega.{u} ⊆ κ := omega_subset_alephNatIn 2
  have h1Sub : aleph1In M₀.carrier ⊆ κ := fun _ hx =>
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hx
  let poset := randomPoset M₀.carrier κ hκM hωκ
  have hccc : HasCCC M₀.carrier poset := randomPoset_hasCCC (M := M₀.carrier) hκM hωκ
  have hPInj : HasInjectionIn M₀.carrier poset.P (aleph2In M₀.carrier) :=
    randomPoset_P_inj_aleph2_of_gch (M := M₀.carrier) hGCH
  have hProdInj : HasInjectionIn M₀.carrier (ZFSet.prod κ ZFSet.omega.{u}) κ :=
    hasInjectionIn_infinite_ord_prod_omega hκM isOrdinal_aleph2In hωκ
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  let MG := (M₀.extend poset hG).carrier
  have h2Eq : aleph2In MG = aleph2In M₀.carrier := ccc_aleph2In_eq M₀ poset hccc hG
  have hRealsGe : HasInjectionIn MG (aleph2In MG) (TransitiveModel.powersetIn MG ZFSet.omega.{u}) :=
    h2Eq.symm ▸ randomPoset_adds_kappa_reals M₀ hκM hωκ hProdInj hG
  obtain ⟨hRealsLe, hPow1Le, hNotPowGe⟩ :=
    ccc_aleph2_poset_cardinal_bounds M₀ poset hccc hPInj hGCH hG
  have hP1 : PowerAleph1EqContinuumIn MG :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1Le hRealsGe
  have hC2 : ContinuumEqAleph2In MG := ⟨hRealsGe, hRealsLe⟩
  have hD1 : DominatingNumberEqAleph1In MG :=
    randomPoset_preserves_dominatingNumberEqAleph1 M₀ hκM hωκ hG hD1₀
  exact ⟨M₀.extend poset hG, continuumEqAleph2In_implies_not_chIn hC2, hC2, hP1, hNotPowGe,
    dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hD1,
    ⟨S₀, subset_genericExtension poset hG.one_mem hS₀M,
      randomPoset_preserves_binarySouslinTree M₀ hκM hωκ hG hS₀M hS₀⟩,
    dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hD1, hD1,
    dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hD1,
    randomPoset_not_meagreUniformityEqAleph1In M₀ hκM hωκ (fun _ h => h) hProdInj hG,
    randomPoset_not_existsLuzinSetIn M₀ hκM hωκ (fun _ h => h) hProdInj hG,
    randomPoset_existsSierpinskiSetIn M₀ hκM hωκ h1Sub hProdInj hG⟩

/-- **Model 4 (`MA(ℵ₁)`) Extended Cichoń Profile**: under `MA(ℵ₁)` (and hence also under `PFA`),
`¬ CH`, `𝔠 = ℵ₂`, and all six `ℵ₁`-combinatorial principles (`ST`, `𝔟 = ℵ₁`, `𝔡 = ℵ₁`,
`cov(ℳ) = ℵ₁`, `non(ℳ) = ℵ₁`, Luzin, Sierpiński) fail simultaneously. -/
theorem exists_ctm_model4_ma_aleph1_cichon_profile :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      MartinAxiomAleph1In M.carrier ∧
      ¬ ExistsBinarySouslinTreeIn M.carrier ∧
      ¬ BoundingNumberEqAleph1In M.carrier ∧
      ¬ DominatingNumberEqAleph1In M.carrier ∧
      ¬ MeagreCoveringEqAleph1In M.carrier ∧
      ¬ MeagreUniformityEqAleph1In M.carrier ∧
      ¬ ExistsLuzinSetIn M.carrier ∧
      ¬ ExistsSierpinskiSetIn M.carrier := by
  obtain ⟨M, hNotCH, hC2, _, _, _, _, hNotB1, _, _, _, hNotST, _, hMA⟩ :=
    exists_ctm_model4_ma_aleph1_profile.{u}
  have hNotCov : ¬ MeagreCoveringEqAleph1In M.carrier :=
    martinAxiomAleph1In_implies_not_meagreCoveringEqAleph1In hMA
  have hNotNon : ¬ MeagreUniformityEqAleph1In M.carrier := fun h =>
    hNotB1 (meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In h)
  exact ⟨M, hNotCH, hC2, hMA, hNotST, hNotB1,
    martinAxiomAleph1In_implies_not_dominatingNumberEqAleph1In hMA, hNotCov, hNotNon,
    fun h => hNotNon (existsLuzinSetIn_implies_meagreUniformityEqAleph1In h),
    fun h => hNotCov (existsSierpinskiSetIn_implies_meagreCoveringEqAleph1In h)⟩

/-- **Four-Universe Cichoń Separation Theorem**: the four canonical universes `L`, Cohen
`L[Add(ω, ω₂)]`, Random `L[Random(ω₂)]`, and `MA(ℵ₁)` realize all four Boolean combinations of
`(cov(ℳ) = ℵ₁, non(ℳ) = ℵ₁)` and `(ExistsSierpinskiSet, ExistsLuzinSet)` inside ZFC:
* `L`: `(true, true)`
* Cohen: `(false, true)`
* Random: `(true, false)`
* `MA(ℵ₁)`: `(false, false)`. -/
theorem four_universes_cichon_separation :
    (∃ M : CTM.{u}, MeagreCoveringEqAleph1In M.carrier ∧ MeagreUniformityEqAleph1In M.carrier ∧
      ExistsSierpinskiSetIn M.carrier ∧ ExistsLuzinSetIn M.carrier) ∧
    (∃ M : CTM.{u}, ¬ MeagreCoveringEqAleph1In M.carrier ∧ MeagreUniformityEqAleph1In M.carrier ∧
      ¬ ExistsSierpinskiSetIn M.carrier ∧ ExistsLuzinSetIn M.carrier) ∧
    (∃ M : CTM.{u}, MeagreCoveringEqAleph1In M.carrier ∧ ¬ MeagreUniformityEqAleph1In M.carrier ∧
      ExistsSierpinskiSetIn M.carrier ∧ ¬ ExistsLuzinSetIn M.carrier) ∧
    (∃ M : CTM.{u}, ¬ MeagreCoveringEqAleph1In M.carrier ∧ ¬ MeagreUniformityEqAleph1In M.carrier ∧
      ¬ ExistsSierpinskiSetIn M.carrier ∧ ¬ ExistsLuzinSetIn M.carrier) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · obtain ⟨M, _, _, _, _, _, hCov, hNon, hLuz, hSier⟩ := exists_ctm_model1_L_cichon_profile.{u}
    exact ⟨M, hCov, hNon, hSier, hLuz⟩
  · obtain ⟨M, _, _, _, _, _, _, _, _, hNotCov, hNon, hLuz, hNotSier⟩ :=
      exists_ctm_model2_cohen_cichon_profile.{u}
    exact ⟨M, hNotCov, hNon, hNotSier, hLuz⟩
  · obtain ⟨M, _, _, _, _, _, _, _, _, hCov, hNotNon, hNotLuz, hSier⟩ :=
      exists_ctm_model9_random_cichon_profile.{u}
    exact ⟨M, hCov, hNotNon, hSier, hNotLuz⟩
  · obtain ⟨M, _, _, _, _, _, _, hNotCov, hNotNon, hNotLuz, hNotSier⟩ :=
      exists_ctm_model4_ma_aleph1_cichon_profile.{u}
    exact ⟨M, hNotCov, hNotNon, hNotSier, hNotLuz⟩

end FourUniverses

end TopologyByExample.Forcing
