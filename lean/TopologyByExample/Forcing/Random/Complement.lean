/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Random.CantorReals
public import TopologyByExample.Forcing.Random.Cylinders
public import TopologyByExample.Forcing.Random.FiniteExhaustion
public import TopologyByExample.Forcing.Random.MeasureAlgebra
public import TopologyByExample.Forcing.Random.SouslinTrees
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.FieldSimp

/-!
# Trees with small complement

The statement that a tree contains all but a small proportion of the nodes on a level is expressed
by a bounded formula about injections.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver. Codex (OpenAI's AI model) extended the two forcing profiles under
the same direction.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section NullCodeAvoidance

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Complement-density injection predicate inside `M`: asserts
`HasInjectionIn M (Fac × (L_L \ U)) L_L`, witnessed in `𝒫^M((FacBound × rndBinSeqs) × rndBinSeqs)`.
-/
def rndComplInj (M : Set ZFSet.{u}) [TransitiveModel M]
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
theorem rnd_pureDelta0_complInj :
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

/-- For `Fac = zfNat (k + 1)` the predicate `rndComplInj` holds at level `n` iff
`k * 2^n ≤ (k + 1) * |S ∩ L_n|`. -/
theorem rndComplInj_null_iff {FacBound S : ZFSet.{u}} {k n : ℕ}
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

/-- For `Fac = zfNat m × rndLevel n` with `m > 0` the predicate `rndComplInj` holds at level `L` iff
`1 - 1 / (m * 2^n) ≤ rndDensity U L`. -/
theorem rndComplInj_exhaust_iff {U : ZFSet.{u}} {m n L : ℕ}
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

end NullCodeAvoidance

end TopologyByExample.Forcing
