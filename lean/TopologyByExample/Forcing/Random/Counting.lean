/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Data.Finset.Max
public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Cardinals.DominatingSentence
public import TopologyByExample.Forcing.Cohen.Dominating
public import TopologyByExample.Forcing.Random.Definable
public import TopologyByExample.Forcing.Random.Levels
public import TopologyByExample.Forcing.Random.TreeMeasure
public import TopologyByExample.Forcing.Sequence.BinaryAll
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.TypeStar

/-!
# Counting nodes inside a model

Inequalities between proportions of nodes on the levels of a tree are expressed by bounded
formulas about injections.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section RandomForcingTrees

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Counting on the levels of a tree -/

/-- The finite set of length-`L'` binary strings whose length-`L` prefix belongs to `A`
but which themselves do not belong to `A`. -/
def rndExtDiffSet (A : ZFSet.{u}) (L L' : ℕ) : Finset (Fin L' → Bool) :=
  open Classical in
  Finset.univ.filter fun v =>
    restrict (rndOfFinBool.{u} v) (zfNat.{u} L) ∈ A ∧ rndOfFinBool.{u} v ∉ A

/-- For a tree `A` and `L ≤ L'`,
`(rndExtDiffSet A L L').card / 2^L' = rndDensity A L - rndDensity A L'`. -/
theorem rndExtDiffSet_density {A : ZFSet.{u}} (hA : rndIsTree A) {L L' : ℕ}
    (hLL' : L ≤ L') :
    ((rndExtDiffSet A L L').card : ℝ) / (2 : ℝ) ^ L' = rndDensity A L - rndDensity A L' := by
  let Ext : Finset (Fin L' → Bool) := open Classical in
    Finset.univ.filter fun v => restrict (rndOfFinBool.{u} v) (zfNat.{u} L) ∈ A
  have hSub : rndLevelSet A L' ⊆ Ext := by
    intro v hv
    open Classical in
    refine Finset.mem_filter.mpr ⟨Finset.mem_univ v, ?_⟩
    have hvA : rndOfFinBool.{u} v ∈ A := mem_rndLevelSet.mp hv
    refine hA.2 _ hvA (zfNat L) (zfNat_mem_omega L) ?_
    rw [dom_eq_of_isFunc (rndOfFinBool_isFunc v)]
    intro z hz
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega L) hz)
    exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) hLL')
  have hDiffEq : rndExtDiffSet A L L' = Ext \ rndLevelSet A L' := by
    ext v; unfold rndExtDiffSet Ext; open Classical in
    simp only [Finset.mem_filter, Finset.mem_sdiff, Finset.mem_univ, true_and, mem_rndLevelSet]
  let split : (Fin L' → Bool) → (Fin L → Bool) × (Fin (L' - L) → Bool) := fun v =>
    (fun i => v ⟨i.val, lt_of_lt_of_le i.isLt hLL'⟩,
     fun j => v ⟨L + j.val, by have := j.isLt; omega⟩)
  have hSplitInj : Function.Injective split := fun v₁ v₂ hEq => by
    funext k
    by_cases hk : k.val < L
    · exact congrFun (Prod.mk.inj hEq).1 ⟨k.val, hk⟩
    · have hEqIdx : (⟨L + (k.val - L), by have := k.isLt; omega⟩ : Fin L') = k :=
        Fin.ext (by dsimp only; omega)
      have := congrFun (Prod.mk.inj hEq).2 ⟨k.val - L, by have := k.isLt; omega⟩
      simpa only [split, hEqIdx] using this
  have hImgEq : Ext.image split =
      rndLevelSet A L ×ˢ (Finset.univ : Finset (Fin (L' - L) → Bool)) := by
    ext ⟨u, tail⟩
    simp only [Finset.mem_image, Finset.mem_product, Finset.mem_univ, and_true, mem_rndLevelSet]
    constructor
    · rintro ⟨v, hvE, hEq⟩
      have hvR : restrict (rndOfFinBool.{u} v) (zfNat.{u} L) ∈ A := by
        open Classical in exact (Finset.mem_filter.mp hvE).2
      rw [rndOfFinBool_restrict hLL' v] at hvR
      have huEq : (fun i : Fin L => v ⟨i.val, lt_of_lt_of_le i.isLt hLL'⟩) = u :=
        (Prod.mk.inj hEq).1
      exact huEq ▸ hvR
    · intro huA
      let v : Fin L' → Bool := fun k =>
        if hk : k.val < L then u ⟨k.val, hk⟩ else tail ⟨k.val - L, by omega⟩
      have hvSplit : split v = (u, tail) := by
        ext i
        · simp only [split, v, i.isLt, ↓reduceDIte]
        · have hge : ¬ (L + i.val < L) := by omega
          simp only [split, v, hge, ↓reduceDIte]
          congr 1; exact Fin.ext (by dsimp only; omega)
      refine ⟨v, ?_, hvSplit⟩
      open Classical in
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ v, ?_⟩
      rw [rndOfFinBool_restrict hLL' v]
      have hFunEq : (fun i : Fin L => v ⟨i.val, lt_of_lt_of_le i.isLt hLL'⟩) = u := by
        funext i; simp only [v, i.isLt, ↓reduceDIte]
      exact hFunEq ▸ huA
  have hExtCard : Ext.card = (rndLevelSet A L).card * 2 ^ (L' - L) := by
    calc Ext.card
        = (Ext.image split).card := (Finset.card_image_of_injective _ hSplitInj).symm
      _ = (rndLevelSet A L ×ˢ (Finset.univ : Finset (Fin (L' - L) → Bool))).card := by rw [hImgEq]
      _ = (rndLevelSet A L).card * 2 ^ (L' - L) := by simp only [Finset.card_product,
          Finset.card_univ, Fintype.card_pi, Fintype.card_bool, Finset.prod_const, Fintype.card_fin]
  have hSumNat : (rndExtDiffSet A L L').card + (rndLevelSet A L').card =
      (rndLevelSet A L).card * 2 ^ (L' - L) := by
    rw [hDiffEq, Finset.card_sdiff_add_card_eq_card hSub, hExtCard]
  have hSumR : ((rndExtDiffSet A L L').card : ℝ) + ((rndLevelSet A L').card : ℝ) =
      ((rndLevelSet A L).card : ℝ) * (2 : ℝ) ^ (L' - L) := by exact_mod_cast hSumNat
  have hPow : (2 : ℝ) ^ L' = (2 : ℝ) ^ L * (2 : ℝ) ^ (L' - L) := by
    rw [← pow_add]; congr 1; omega
  unfold rndDensity
  have h2L : (2 : ℝ) ^ L ≠ 0 := by positivity
  have h2L' : (2 : ℝ) ^ L' ≠ 0 := by positivity
  have h2D : (2 : ℝ) ^ (L' - L) ≠ 0 := by positivity
  rw [hPow]
  have hEq1 : ((rndExtDiffSet A L L').card : ℝ) =
      ((rndLevelSet A L).card : ℝ) * (2 : ℝ) ^ (L' - L) - ((rndLevelSet A L').card : ℝ) := by
    linarith
  rw [hEq1]
  field_simp

/-- Finite-level cardinality bridge inside `M`: for a subset `D ⊆ rndLevel (zfNat L')` in `M`
corresponding to a finset `DS : Finset (Fin L' → Bool)`,
`HasInjectionIn M (ZFSet.prod (ZFSet.prod (zfNat c) (rndLevel (zfNat j))) D) (rndLevel (zfNat L'))`
holds iff `c * 2^j * DS.card ≤ 2^L'`. -/
theorem rnd_mul_level_inj_iff {L' : ℕ} {D : ZFSet.{u}} {DS : Finset (Fin L' → Bool)}
    (hDM : D ∈ M) (hDSub : D ⊆ rndLevel (zfNat.{u} L'))
    (hDChar : ∀ v : Fin L' → Bool, v ∈ DS ↔ rndOfFinBool.{u} v ∈ D)
    (c j : ℕ) :
    HasInjectionIn M
      (ZFSet.prod (ZFSet.prod (zfNat.{u} c) (rndLevel (zfNat.{u} j))) D)
      (rndLevel (zfNat.{u} L')) ↔
    c * 2 ^ j * DS.card ≤ 2 ^ L' := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hcM : zfNat.{u} c ∈ M := TransitiveModel.trans hW (zfNat_mem_omega c)
  have hLjM : rndLevel (zfNat.{u} j) ∈ M := rndLevel_mem (zfNat_mem_omega j)
  have hLL'M : rndLevel (zfNat.{u} L') ∈ M := rndLevel_mem (zfNat_mem_omega L')
  let α := (Fin c × (Fin j → Bool)) × { v : Fin L' → Bool // v ∈ DS }
  let eα := (Fintype.equivFin α).symm
  let eL' := (Fintype.equivFin (Fin L' → Bool)).symm
  have hCardA : Fintype.card α = c * 2 ^ j * DS.card := by simp only [Fintype.card_prod,
      Fintype.card_fin, Fintype.card_pi, Fintype.card_bool, Finset.prod_const, Finset.card_univ,
      Fintype.card_coe, α]
  have hCardB : Fintype.card (Fin L' → Bool) = 2 ^ L' := by simp only [Fintype.card_pi,
      Fintype.card_bool, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
  rw [← hCardA, ← hCardB]
  refine rnd_hasInjectionIn_of_fin_card
    (TransitiveModel.prod_mem (TransitiveModel.prod_mem hcM hLjM) hDM) hLL'M
    (fun idx => let p := eα idx
      ZFSet.pair (ZFSet.pair (zfNat.{u} p.1.1.val) (rndOfFinBool.{u} p.1.2))
        (rndOfFinBool.{u} p.2.val))
    (fun i₁ i₂ hEq => eα.injective (by
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨h11, h12⟩ := ZFSet.pair_inj.mp h1
      exact Prod.ext (Prod.ext (Fin.ext (zfNat_injective h11)) (rndOfFinBool_injective h12))
        (Subtype.ext (rndOfFinBool_injective h2))))
    (fun x => ⟨fun hx => by
      obtain ⟨p1, hp1, d, hdD, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨a, ha, s, hsLj, rfl⟩ := ZFSet.mem_prod.mp hp1
      obtain ⟨av, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega c) ha)
      have hav : av < c := zfNat_mem_iff.mp ha
      obtain ⟨u, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega j)).mp hsLj)
      obtain ⟨v, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega L')).mp (hDSub hdD))
      refine ⟨eα.symm ((⟨av, hav⟩, u), ⟨v, (hDChar v).mpr hdD⟩), ?_⟩
      simp only [Equiv.apply_symm_apply],
      fun ⟨idx, hEq⟩ => hEq ▸ ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (eα idx).1.1.isLt,
          rndOfFinBool_mem_rndLevel (eα idx).1.2⟩,
          (hDChar (eα idx).2.val).mp (eα idx).2.property⟩⟩)
    (fun idx => rndOfFinBool.{u} (eL' idx))
    (fun i₁ i₂ hEq => eL'.injective (rndOfFinBool_injective hEq))
    (fun y => ⟨fun hy => by
      obtain ⟨v, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega L')).mp hy)
      exact ⟨eL'.symm v, by simp only [Equiv.apply_symm_apply]⟩,
      fun ⟨idx, hEq⟩ => hEq ▸ rndOfFinBool_mem_rndLevel _⟩)

/-- `PureDelta0` predicate for `HasInjectionIn M ((c × L_j) × D) L_{L'}` where `D ⊆ L_{L'}` is
defined by a `PureDelta0` predicate `hD`. Parameters in `σ`:
`0 = L'`, `1 = j`, `2 = c`, `3 = rndBinSeqs`, `4 = CProd (= c × rndBinSeqs)`,
`5 = ZProd (= CProd × rndBinSeqs)`, `6 = FInjSet (= 𝒫^M(ZProd × rndBinSeqs))`, plus any extra
parameters at indices `≥ 7`. -/
theorem rnd_pureDelta0_inj_bound {D : (ℕ → ZFSet.{u}) → Prop}
    (hD : PureDelta0 D) :
    PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∃ f ∈ σ 6,
        (∀ pr ∈ f, ∃ z ∈ σ 5, ∃ w ∈ σ 3, pr = ZFSet.pair z w ∧ dom w = σ 0 ∧
          ∃ a ∈ σ 2, ∃ u ∈ σ 3, ∃ q ∈ σ 4, ∃ v ∈ σ 3,
            q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = σ 1 ∧ dom v = σ 0 ∧
            D (envCons v σ)) ∧
        (∀ a ∈ σ 2, ∀ u ∈ σ 3, dom u = σ 1 → ∀ q ∈ σ 4, q = ZFSet.pair a u →
          ∀ v ∈ σ 3, dom v = σ 0 → D (envCons v σ) →
          ∃ z ∈ σ 5, z = ZFSet.pair q v ∧ ∃ w ∈ σ 3, ZFSet.pair z w ∈ f) ∧
        (∀ z ∈ σ 5, ∀ w₁ ∈ σ 3, ∀ w₂ ∈ σ 3,
          ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
        (∀ z₁ ∈ σ 5, ∀ z₂ ∈ σ 5, ∀ w ∈ σ 3,
          ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) := by
  -- Inside `∃ f ∈ σ 6`: 0=f, 1=L', 2=j, 3=c, 4=B, 5=CProd, 6=ZProd, 7=FInjSet, ...
  -- C1: under ∀ pr∈f, ∃ z∈ZProd, ∃ w∈B, ∃ a∈c, ∃ u∈B, ∃ q∈CProd, ∃ v∈B (7 binders -> shift +8):
  -- 0=v, 1=q, 2=u, 3=a, 4=w, 5=z, 6=pr, 7=f, 8=L', 9=j, ...
  let sh1 : ℕ → ℕ := fun i => match i with | 0 => 0 | n + 1 => n + 8
  have hD1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => D (envCons (ρ 0) (fun n => ρ (n + 8)))) :=
    (hD.reindex sh1).of_iff fun _ => iff_of_eq (congrArg D (by funext i; cases i <;> rfl))
  have hC1 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      ∀ pr ∈ τ 0, ∃ z ∈ τ 6, ∃ w ∈ τ 4, pr = ZFSet.pair z w ∧ dom w = τ 1 ∧
        ∃ a ∈ τ 3, ∃ u ∈ τ 4, ∃ q ∈ τ 5, ∃ v ∈ τ 4,
          q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = τ 2 ∧ dom v = τ 1 ∧
          D (envCons v (fun n => τ (n + 1)))) :=
    PureDelta0.ball 0 (PureDelta0.bex 7 (PureDelta0.bex 6
      ((PureDelta0.isPair 1 0 2).and ((rnd_pureDelta0_domEq 0 4).and
        (PureDelta0.bex 6 (PureDelta0.bex 8 (PureDelta0.bex 10 (PureDelta0.bex 10
          ((PureDelta0.isPair 3 2 1).and ((PureDelta0.isPair 1 0 5).and
            ((rnd_pureDelta0_domEq 2 9).and ((rnd_pureDelta0_domEq 0 8).and hD1))))))))))))
  -- C2: under ∀ a∈c, ∀ u∈B, ∀ q∈CProd, ∀ v∈B (4 binders -> shift +5):
  -- 0=v, 1=q, 2=u, 3=a, 4=f, 5=L', 6=j, 7=c, 8=B, 9=CProd, 10=ZProd
  let sh2 : ℕ → ℕ := fun i => match i with | 0 => 0 | n + 1 => n + 5
  have hD2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => D (envCons (ρ 0) (fun n => ρ (n + 5)))) :=
    (hD.reindex sh2).of_iff fun _ => iff_of_eq (congrArg D (by funext i; cases i <;> rfl))
  have hC2 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      ∀ a ∈ τ 3, ∀ u ∈ τ 4, dom u = τ 2 → ∀ q ∈ τ 5, q = ZFSet.pair a u →
        ∀ v ∈ τ 4, dom v = τ 1 → D (envCons v (fun n => τ (n + 1))) →
        ∃ z ∈ τ 6, z = ZFSet.pair q v ∧ ∃ w ∈ τ 4, ZFSet.pair z w ∈ τ 0) :=
    PureDelta0.ball 3 (PureDelta0.ball 5 ((rnd_pureDelta0_domEq 0 4).imp
      (PureDelta0.ball 7 ((PureDelta0.isPair 2 1 0).imp
        (PureDelta0.ball 7 ((rnd_pureDelta0_domEq 0 5).imp
          (hD2.imp
            (PureDelta0.bex 10 ((PureDelta0.isPair 2 1 0).and
              (PureDelta0.bex 9 (PureDelta0.pair_mem 1 0 6)))))))))))
  have hC3 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      ∀ z ∈ τ 6, ∀ w₁ ∈ τ 4, ∀ w₂ ∈ τ 4,
        ZFSet.pair z w₁ ∈ τ 0 → ZFSet.pair z w₂ ∈ τ 0 → w₁ = w₂) :=
    PureDelta0.ball 6 (PureDelta0.ball 5 (PureDelta0.ball 6
      ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.eq 1 0)))))
  have hC4 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      ∀ z₁ ∈ τ 6, ∀ z₂ ∈ τ 6, ∀ w ∈ τ 4,
        ZFSet.pair z₁ w ∈ τ 0 → ZFSet.pair z₂ w ∈ τ 0 → z₁ = z₂) :=
    PureDelta0.ball 6 (PureDelta0.ball 7 (PureDelta0.ball 6
      ((PureDelta0.pair_mem 2 0 3).imp ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.eq 2 1)))))
  exact PureDelta0.bex 6 (hC1.and (hC2.and (hC3.and hC4)))

/-- Equivalence between `HasInjectionIn M ((c × L_j) × D) L_{L'}` and the bounded
`PureDelta0` formula of `rnd_pureDelta0_inj_bound`. -/
theorem rnd_inj_bound_iff {L' : ℕ} {DSet : ZFSet.{u}} {DPred : ZFSet.{u} → Prop}
    (hDSetSub : DSet ⊆ rndLevel (zfNat.{u} L'))
    (hDChar : ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} L' → (v ∈ DSet ↔ DPred v))
    (c j : ℕ) :
    let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
    let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
    let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
    HasInjectionIn M
      (ZFSet.prod (ZFSet.prod (zfNat.{u} c) (rndLevel (zfNat.{u} j))) DSet)
      (rndLevel (zfNat.{u} L')) ↔
    ∃ f ∈ FInjSet,
      (∀ pr ∈ f, ∃ z ∈ ZProd, ∃ w ∈ rndBinSeqs.{u}, pr = ZFSet.pair z w ∧ dom w = zfNat.{u} L' ∧
        ∃ a ∈ zfNat.{u} c, ∃ u ∈ rndBinSeqs.{u}, ∃ q ∈ CProd, ∃ v ∈ rndBinSeqs.{u},
          q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = zfNat.{u} j ∧ dom v = zfNat.{u} L' ∧
          DPred v) ∧
      (∀ a ∈ zfNat.{u} c, ∀ u ∈ rndBinSeqs.{u}, dom u = zfNat.{u} j →
        ∀ q ∈ CProd, q = ZFSet.pair a u →
        ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} L' → DPred v →
        ∃ z ∈ ZProd, z = ZFSet.pair q v ∧ ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair z w ∈ f) ∧
      (∀ z ∈ ZProd, ∀ w₁ ∈ rndBinSeqs.{u}, ∀ w₂ ∈ rndBinSeqs.{u},
        ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
      (∀ z₁ ∈ ZProd, ∀ z₂ ∈ ZProd, ∀ w ∈ rndBinSeqs.{u},
        ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hcM : zfNat.{u} c ∈ M := TransitiveModel.trans hW (zfNat_mem_omega c)
  let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
  let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
  have hZProdM : ZProd ∈ M := TransitiveModel.prod_mem (TransitiveModel.prod_mem hcM hB) hB
  have hFProdM : ZFSet.prod ZProd rndBinSeqs.{u} ∈ M := TransitiveModel.prod_mem hZProdM hB
  constructor
  · rintro ⟨f, hfM, hfInj⟩
    have hfSub : f ⊆ ZFSet.prod ZProd rndBinSeqs.{u} := fun pr hpr => by
      obtain ⟨z, hz, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
      obtain ⟨q, hq, v, hvD, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨a, ha, u, huL, rfl⟩ := ZFSet.mem_prod.mp hq
      exact ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.mem_sep.mp huL).1⟩,
          (ZFSet.mem_sep.mp (hDSetSub hvD)).1⟩, (ZFSet.mem_sep.mp hw).1⟩
    refine ⟨f, (TransitiveModel.mem_powersetIn hFProdM).mpr ⟨hfM, hfSub⟩, ?_, ?_, ?_, ?_⟩
    · intro pr hpr
      obtain ⟨z, hz, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
      obtain ⟨q, hq, v, hvD, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨a, ha, u, huL, rfl⟩ := ZFSet.mem_prod.mp hq
      have huB := (ZFSet.mem_sep.mp huL).1
      have hvL := hDSetSub hvD
      have hvB := (ZFSet.mem_sep.mp hvL).1
      have hvDom := (ZFSet.mem_sep.mp hvL).2
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, huB⟩, hvB⟩,
        w, (ZFSet.mem_sep.mp hw).1, rfl, (ZFSet.mem_sep.mp hw).2,
        a, ha, u, huB, ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, huB⟩, v, hvB,
        rfl, rfl, (ZFSet.mem_sep.mp huL).2, hvDom, (hDChar v hvB hvDom).mp hvD⟩
    · intro a ha u huB huDom q _ rfl v hvB hvDom hvP
      have hvD : v ∈ DSet := (hDChar v hvB hvDom).mpr hvP
      have hzDom : ZFSet.pair (ZFSet.pair a u) v ∈
          ZFSet.prod (ZFSet.prod (zfNat.{u} c) (rndLevel (zfNat.{u} j))) DSet :=
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_sep.mpr ⟨huB, huDom⟩⟩, hvD⟩
      obtain ⟨w, hzw, _⟩ := hfInj.1.2 _ hzDom
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, huB⟩, hvB⟩, rfl,
        w, (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (hfInj.1.1 hzw)).2).1, hzw⟩
    · intro z _ w₁ _ w₂ _ h1 h2
      have hzL := (ZFSet.pair_mem_prod.mp (hfInj.1.1 h1)).1
      obtain ⟨w, _, hwu⟩ := hfInj.1.2 z hzL
      exact (hwu w₁ h1).trans (hwu w₂ h2).symm
    · intro z₁ _ z₂ _ w _ h1 h2
      have h1P := ZFSet.pair_mem_prod.mp (hfInj.1.1 h1)
      have h2P := ZFSet.pair_mem_prod.mp (hfInj.1.1 h2)
      exact hfInj.2 z₁ h1P.1 z₂ h2P.1 w h1P.2 h1 h2
  · rintro ⟨f, hfPow, hC1, hC2, hC3, hC4⟩
    obtain ⟨hfM, _⟩ := (TransitiveModel.mem_powersetIn hFProdM).mp hfPow
    refine ⟨f, hfM, ⟨fun pr hpr => ?_, fun z hz => ?_⟩, fun z₁ _ z₂ _ w _ h1 h2 => ?_⟩
    · obtain ⟨z, _, w, hwB, rfl, hwDom, a, ha, u, huB, q, _, v, hvB, rfl, rfl, huDom, hvDom, hvP⟩ :=
        hC1 pr hpr
      exact ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_sep.mpr ⟨huB, huDom⟩⟩,
          (hDChar v hvB hvDom).mpr hvP⟩, ZFSet.mem_sep.mpr ⟨hwB, hwDom⟩⟩
    · obtain ⟨q, hq, v, hvD, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨a, ha, u, huL, rfl⟩ := ZFSet.mem_prod.mp hq
      have huB := (ZFSet.mem_sep.mp huL).1
      have hvL := hDSetSub hvD
      have hvB := (ZFSet.mem_sep.mp hvL).1
      have hvDom := (ZFSet.mem_sep.mp hvL).2
      obtain ⟨z', hz'Z, hz'Eq, w, hwB, hzw⟩ := hC2 a ha u huB (ZFSet.mem_sep.mp huL).2
        (ZFSet.pair a u) (ZFSet.pair_mem_prod.mpr ⟨ha, huB⟩) rfl v hvB hvDom
        ((hDChar v hvB hvDom).mp hvD)
      subst hz'Eq
      refine ⟨w, hzw, fun w' hw' => ?_⟩
      obtain ⟨_, _, w'', hw''B, hp, _⟩ := hC1 _ hw'
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
      exact hC3 _ hz'Z w' hw''B w hwB hw' hzw
    · obtain ⟨z₁', hz₁'Z, w', hw'B, hp1, _⟩ := hC1 _ h1
      obtain ⟨z₂', hz₂'Z, _, _, hp2, _⟩ := hC1 _ h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp2
      exact hC4 z₁ hz₁'Z z₂ hz₂'Z w hw'B h1 h2

/-- Elementary geometric series tail bound: `∑ j ∈ Finset.range m, 1 / (2 : ℝ) ^ j < 2`. -/
theorem rnd_geom_sum_lt_two (m : ℕ) :
    ∑ j ∈ Finset.range m, (1 : ℝ) / (2 : ℝ) ^ j < 2 := by
  induction m with
  | zero => simp only [Finset.range_zero, one_div, Finset.sum_empty, Nat.ofNat_pos]
  | succ k ih =>
    have hExact : ∑ j ∈ Finset.range k, (1 : ℝ) / (2 : ℝ) ^ j = 2 - 2 / (2 : ℝ) ^ k := by
      clear ih
      induction k with
      | zero => simp only [Finset.range_zero, one_div, Finset.sum_empty, pow_zero, div_one,
          sub_self]
      | succ r ihr =>
        rw [Finset.sum_range_succ, ihr, pow_succ]
        have h2r : (2 : ℝ) ^ r ≠ 0 := by positivity
        field_simp; ring
    rw [Finset.sum_range_succ, hExact]
    have hEq : 2 - 2 / (2 : ℝ) ^ k + 1 / (2 : ℝ) ^ k = 2 - 1 / (2 : ℝ) ^ k := by ring
    have hPos : (0 : ℝ) < 1 / (2 : ℝ) ^ k := by positivity
    linarith

end RandomForcingTrees

end TopologyByExample.Forcing
