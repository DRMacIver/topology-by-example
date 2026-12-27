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
public import TopologyByExample.Forcing.Random.Counting
public import TopologyByExample.Forcing.Random.Definable
public import TopologyByExample.Forcing.Random.Levels
public import TopologyByExample.Forcing.Random.TreeMeasure
public import TopologyByExample.Forcing.Sequence.BinaryAll
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.TypeStar

/-!
# Exhausting a tree by an increasing sequence

Let `S₀` be a pruned tree in the model. Let an increasing sequence of trees in the model be given
such that every tree of positive measure in the model inside `S₀` meets some member in a set of
positive measure. Then the measures of the members come arbitrarily close to the measure of `S₀` or
exceed it.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section RandomForcingTrees

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Bounded `M`-internal predicate stating that `j ≤ L` and
`rndDensity (U j) L - rndDensity (U j) L' ≤ 1 / (c * 2^j)` for all `L' ≥ L`. -/
private def rndExhaustionGood (M : Set ZFSet.{u}) [TransitiveModel M]
    (U : ZFSet.{u}) (c : ℕ) (j L : ZFSet.{u}) : Prop :=
  let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
  let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
  let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
  j ⊆ L ∧ ∀ L' ∈ ZFSet.omega.{u}, L ⊆ L' →
    ∃ Uj ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair j Uj ∈ U ∧
      ∃ f ∈ FInjSet,
        (∀ pr ∈ f, ∃ z ∈ ZProd, ∃ w ∈ rndBinSeqs.{u}, pr = ZFSet.pair z w ∧ dom w = L' ∧
          ∃ a ∈ zfNat.{u} c, ∃ u ∈ rndBinSeqs.{u}, ∃ q ∈ CProd, ∃ v ∈ rndBinSeqs.{u},
            q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = j ∧ dom v = L' ∧
            ((∃ s ∈ Uj, dom s = L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj))) ∧
        (∀ a ∈ zfNat.{u} c, ∀ u ∈ rndBinSeqs.{u}, dom u = j →
          ∀ q ∈ CProd, q = ZFSet.pair a u →
          ∀ v ∈ rndBinSeqs.{u}, dom v = L' →
          ((∃ s ∈ Uj, dom s = L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj)) →
          ∃ z ∈ ZProd, z = ZFSet.pair q v ∧ ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair z w ∈ f) ∧
        (∀ z ∈ ZProd, ∀ w₁ ∈ rndBinSeqs.{u}, ∀ w₂ ∈ rndBinSeqs.{u},
          ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
        (∀ z₁ ∈ ZProd, ∀ z₂ ∈ ZProd, ∀ w ∈ rndBinSeqs.{u},
          ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)

private theorem rnd_exhaustion_good_iff {U : ZFSet.{u}}
    (hUFuns : U ∈ TransitiveModel.funsIn M ZFSet.omega.{u}
      (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hUTree : ∀ j : ℕ, rndIsTree (apply U (zfNat.{u} j)))
    {c : ℕ} (hcPos : 0 < c) (j L : ℕ) :
    rndExhaustionGood M U c (zfNat.{u} j) (zfNat.{u} L) ↔
      j ≤ L ∧ ∀ L' : ℕ, L ≤ L' →
        rndDensity (apply U (zfNat.{u} j)) L - rndDensity (apply U (zfNat.{u} j)) L' ≤
          1 / ((c : ℝ) * (2 : ℝ) ^ j) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  obtain ⟨_, hUFunc⟩ := (TransitiveModel.mem_funsIn hW hPowBM).mp hUFuns
  let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
  let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
  let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
  have hUjPow : apply U (zfNat.{u} j) ∈ TransitiveModel.powersetIn M rndBinSeqs.{u} :=
    apply_mem_codomain hUFunc (zfNat_mem_omega j)
  have hUjM : apply U (zfNat.{u} j) ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hUjPow).1
  have hPairUj : ZFSet.pair (zfNat.{u} j) (apply U (zfNat.{u} j)) ∈ U :=
    pair_apply_mem (isFunction_of_isFunc hUFunc)
      ((dom_eq_of_isFunc hUFunc).symm ▸ zfNat_mem_omega j)
  have hSubNat : ∀ a b : ℕ, zfNat.{u} a ⊆ zfNat.{u} b ↔ a ≤ b := fun a b => by
    constructor
    · intro h; by_contra hgt
      exact ZFSet.mem_irrefl (zfNat b) (h (zfNat_mem_iff.mpr (by omega)))
    · intro h z hz
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega a) hz)
      exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) h)
  have hInnerIff : ∀ L' : ℕ, L ≤ L' →
      ((∃ Uj ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair (zfNat.{u} j) Uj ∈ U ∧
          ∃ f ∈ FInjSet,
            (∀ pr ∈ f, ∃ z ∈ ZProd, ∃ w ∈ rndBinSeqs.{u}, pr = ZFSet.pair z w ∧
              dom w = zfNat.{u} L' ∧
              ∃ a ∈ zfNat.{u} c, ∃ u ∈ rndBinSeqs.{u}, ∃ q ∈ CProd, ∃ v ∈ rndBinSeqs.{u},
                q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = zfNat.{u} j ∧
                dom v = zfNat.{u} L' ∧
                ((∃ s ∈ Uj, dom s = zfNat.{u} L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj))) ∧
            (∀ a ∈ zfNat.{u} c, ∀ u ∈ rndBinSeqs.{u}, dom u = zfNat.{u} j →
              ∀ q ∈ CProd, q = ZFSet.pair a u →
              ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} L' →
              ((∃ s ∈ Uj, dom s = zfNat.{u} L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj)) →
              ∃ z ∈ ZProd, z = ZFSet.pair q v ∧ ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair z w ∈ f) ∧
            (∀ z ∈ ZProd, ∀ w₁ ∈ rndBinSeqs.{u}, ∀ w₂ ∈ rndBinSeqs.{u},
              ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
            (∀ z₁ ∈ ZProd, ∀ z₂ ∈ ZProd, ∀ w ∈ rndBinSeqs.{u},
              ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) ↔
        rndDensity (apply U (zfNat.{u} j)) L - rndDensity (apply U (zfNat.{u} j)) L' ≤
          1 / ((c : ℝ) * (2 : ℝ) ^ j)) := by
    intro L' hLL'
    let Uj := apply U (zfNat.{u} j)
    let DSet := ZFSet.sep (fun v => (∃ s ∈ Uj, dom s = zfNat.{u} L ∧ s ⊆ v) ∧ v ∉ Uj)
      (rndLevel (zfNat.{u} L'))
    have hDSetM : DSet ∈ M := by
      have hDRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∃ s ∈ ρ 1, dom s = ρ 2 ∧ s ⊆ ρ 0) ∧ ¬ (ρ 0 ∈ ρ 1)) :=
        (PureDelta0.bex 1 ((rnd_pureDelta0_domEq 0 3).and (PureDelta0.subset 0 1))).and
          (PureDelta0.mem 0 1).not
      have hLM : zfNat.{u} L ∈ M := TransitiveModel.trans hW (zfNat_mem_omega L)
      have hD1 := hDRaw.toDefinable1 (M := M) [Uj, zfNat.{u} L] (by simp [Uj, hUjM, hLM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (rndLevel_mem (zfNat_mem_omega L'))
    have hDChar1 : ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} L' →
        (v ∈ DSet ↔ (∃ s ∈ Uj, dom s = zfNat.{u} L ∧ s ⊆ v) ∧ v ∉ Uj) := fun v hvB hvDom => by
      simp only [DSet, ZFSet.mem_sep, rndLevel, hvB, hvDom, and_self, true_and]
    have hDChar2 : ∀ v : Fin L' → Bool,
        v ∈ rndExtDiffSet Uj L L' ↔ rndOfFinBool.{u} v ∈ DSet := by
      intro v
      have hvL' := rndOfFinBool_mem_rndLevel v
      have hvB := (ZFSet.mem_sep.mp hvL').1
      have hvDom := (ZFSet.mem_sep.mp hvL').2
      rw [hDChar1 _ hvB hvDom]
      unfold rndExtDiffSet
      open Classical in simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      refine and_congr_left fun _ => ⟨fun hR => ⟨restrict (rndOfFinBool.{u} v) (zfNat.{u} L), hR,
        by rw [rndOfFinBool_restrict hLL' v]; exact dom_eq_of_isFunc (rndOfFinBool_isFunc _),
        fun pr hpr => (mem_restrict.mp hpr).1⟩, ?_⟩
      rintro ⟨s, hsUj, hDomS, hsSub⟩
      have hsB : s ∈ rndBinSeqs.{u} := (hUTree j).1 hsUj
      obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp hsB
      have hsFunc : ZFSet.IsFunc (zfNat.{u} L) (zfNat.{u} 2) s :=
        (dom_eq_of_isFunc hsF ▸ hDomS) ▸ hsF
      have hvFunc := rndOfFinBool_isFunc v
      have hEq : restrict (rndOfFinBool.{u} v) (zfNat.{u} L) = s := by
        ext pr; simp only [mem_restrict]; constructor
        · rintro ⟨hprV, x, hxL, y, rfl⟩
          obtain ⟨y', hxy', _⟩ := hsFunc.2 x hxL
          have hyEq : y = y' := by
            obtain ⟨z, _, hzu⟩ := hvFunc.2 x ((hSubNat L L').mpr hLL' hxL)
            exact (hzu y hprV).trans (hzu y' (hsSub hxy')).symm
          exact hyEq ▸ hxy'
        · intro hprS
          obtain ⟨x, hxL, y, _, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hprS)
          exact ⟨hsSub hprS, x, hxL, y, rfl⟩
      exact hEq ▸ hsUj
    have hB1 := (rnd_inj_bound_iff (M := M) ZFSet.sep_subset hDChar1 c j).symm
    have hB2 := rnd_mul_level_inj_iff hDSetM ZFSet.sep_subset hDChar2 c j
    have hUniqUj : ∀ Uj', ZFSet.pair (zfNat.{u} j) Uj' ∈ U ↔ Uj' = Uj := fun Uj' => by
      constructor
      · intro h; exact (apply_eq_of_mem (isFunction_of_isFunc hUFunc) h).symm
      · intro h; exact h ▸ hPairUj
    have hEqEx : (∃ Uj' ∈ TransitiveModel.powersetIn M rndBinSeqs.{u},
        ZFSet.pair (zfNat.{u} j) Uj' ∈ U ∧
          ∃ f ∈ FInjSet,
            (∀ pr ∈ f, ∃ z ∈ ZProd, ∃ w ∈ rndBinSeqs.{u}, pr = ZFSet.pair z w ∧
              dom w = zfNat.{u} L' ∧
              ∃ a ∈ zfNat.{u} c, ∃ u ∈ rndBinSeqs.{u}, ∃ q ∈ CProd, ∃ v ∈ rndBinSeqs.{u},
                q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = zfNat.{u} j ∧
                dom v = zfNat.{u} L' ∧
                ((∃ s ∈ Uj', dom s = zfNat.{u} L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj'))) ∧
            (∀ a ∈ zfNat.{u} c, ∀ u ∈ rndBinSeqs.{u}, dom u = zfNat.{u} j →
              ∀ q ∈ CProd, q = ZFSet.pair a u →
              ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} L' →
              ((∃ s ∈ Uj', dom s = zfNat.{u} L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj')) →
              ∃ z ∈ ZProd, z = ZFSet.pair q v ∧ ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair z w ∈ f) ∧
            (∀ z ∈ ZProd, ∀ w₁ ∈ rndBinSeqs.{u}, ∀ w₂ ∈ rndBinSeqs.{u},
              ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
            (∀ z₁ ∈ ZProd, ∀ z₂ ∈ ZProd, ∀ w ∈ rndBinSeqs.{u},
              ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) ↔
        c * 2 ^ j * (rndExtDiffSet Uj L L').card ≤ 2 ^ L' :=
      Iff.trans ⟨fun ⟨Uj', _, hMem, hRest⟩ => (hUniqUj Uj').mp hMem ▸ hRest,
        fun hRest => ⟨Uj, hUjPow, hPairUj, hRest⟩⟩ (Iff.trans hB1 hB2)
    rw [hEqEx, ← rndExtDiffSet_density (hUTree j) hLL']
    have hcRPos : (0 : ℝ) < (c : ℝ) := by exact_mod_cast hcPos
    rw [div_le_div_iff₀ (by positivity) (by positivity), one_mul]
    have hCast : ((c * 2 ^ j * (rndExtDiffSet Uj L L').card : ℕ) : ℝ) ≤ ((2 ^ L' : ℕ) : ℝ) ↔
        c * 2 ^ j * (rndExtDiffSet Uj L L').card ≤ 2 ^ L' := Nat.cast_le
    rw [← hCast]; push_cast; constructor <;> intro h <;> linarith
  unfold rndExhaustionGood
  constructor
  · rintro ⟨hSub, hAll⟩
    refine ⟨(hSubNat j L).mp hSub, fun L' hLL' => (hInnerIff L' hLL').mp
      (hAll (zfNat L') (zfNat_mem_omega L') ((hSubNat L L').mpr hLL'))⟩
  · rintro ⟨hjL, hAll⟩
    refine ⟨(hSubNat j L).mpr hjL, fun L'W hL'W hSub => ?_⟩
    obtain ⟨L', rfl⟩ := mem_omega_iff.mp hL'W
    exact (hInnerIff L' ((hSubNat L L').mp hSub)).mpr (hAll L' ((hSubNat L L').mp hSub))

/-- For a sequence `U` of trees in `M` and `M₀ > 0` some `L : ω → ω` in `M` satisfies `j ≤ L j` and
`rndDensity (U j) (L j) - rndDensity (U j) L' ≤ 1 / (4 * M₀ * 2^j)` for all `L' ≥ L j`. -/
private theorem rnd_exhaustion_levels {U : ZFSet.{u}}
    (hUFuns : U ∈ TransitiveModel.funsIn M ZFSet.omega.{u}
      (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hUTree : ∀ j : ℕ, rndIsTree (apply U (zfNat.{u} j)))
    (M₀ : ℕ) (hM₀ : 0 < M₀) :
    ∃ LFun ∈ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u},
      ∀ j : ℕ, ∃ Lj : ℕ, apply LFun (zfNat.{u} j) = zfNat.{u} Lj ∧ j ≤ Lj ∧
        ∀ L' : ℕ, Lj ≤ L' →
          rndDensity (apply U (zfNat.{u} j)) Lj - rndDensity (apply U (zfNat.{u} j)) L' ≤
            1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ j) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  obtain ⟨hUM, _⟩ := (TransitiveModel.mem_funsIn hW hPowBM).mp hUFuns
  let c : ℕ := 4 * M₀
  have hcPos : 0 < c := by omega
  have hcM : zfNat.{u} c ∈ M := TransitiveModel.trans hW (zfNat_mem_omega c)
  let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
  let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
  let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
  have hCProdM : CProd ∈ M := TransitiveModel.prod_mem hcM hB
  have hZProdM : ZProd ∈ M := TransitiveModel.prod_mem hCProdM hB
  have hFInjSetM : FInjSet ∈ M :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hZProdM hB)
  have hD : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      (∃ s ∈ τ 9, dom s = τ 8 ∧ s ⊆ τ 0) ∧ ¬ (τ 0 ∈ τ 9)) :=
    (PureDelta0.bex 9 ((rnd_pureDelta0_domEq 0 9).and (PureDelta0.subset 0 1))).and
      (PureDelta0.mem 0 9).not
  have hInjP := rnd_pureDelta0_inj_bound hD
  let sh : ℕ → ℕ := fun i => match i with
    | 0 => 1 | 1 => 3 | 2 => 5 | 3 => 6 | 4 => 7 | 5 => 8 | 6 => 9 | 7 => 2 | _ => 0
  have hGoodRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 1 ⊆ ρ 0 ∧ ∀ L' ∈ ρ 2, ρ 0 ⊆ L' →
        ∃ Uj ∈ ρ 9, ZFSet.pair (ρ 1) Uj ∈ ρ 8 ∧
          ∃ f ∈ ρ 7,
            (∀ pr ∈ f, ∃ z ∈ ρ 6, ∃ w ∈ ρ 4, pr = ZFSet.pair z w ∧ dom w = L' ∧
              ∃ a ∈ ρ 3, ∃ u ∈ ρ 4, ∃ q ∈ ρ 5, ∃ v ∈ ρ 4,
                q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = ρ 1 ∧ dom v = L' ∧
                ((∃ s ∈ Uj, dom s = ρ 0 ∧ s ⊆ v) ∧ ¬ (v ∈ Uj))) ∧
            (∀ a ∈ ρ 3, ∀ u ∈ ρ 4, dom u = ρ 1 → ∀ q ∈ ρ 5, q = ZFSet.pair a u →
              ∀ v ∈ ρ 4, dom v = L' → ((∃ s ∈ Uj, dom s = ρ 0 ∧ s ⊆ v) ∧ ¬ (v ∈ Uj)) →
              ∃ z ∈ ρ 6, z = ZFSet.pair q v ∧ ∃ w ∈ ρ 4, ZFSet.pair z w ∈ f) ∧
            (∀ z ∈ ρ 6, ∀ w₁ ∈ ρ 4, ∀ w₂ ∈ ρ 4,
              ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
            (∀ z₁ ∈ ρ 6, ∀ z₂ ∈ ρ 6, ∀ w ∈ ρ 4,
              ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) :=
    (PureDelta0.subset 1 0).and
      (PureDelta0.ball 2 ((PureDelta0.subset 1 0).imp
        (PureDelta0.bex 10 ((PureDelta0.pair_mem 3 0 10).and (hInjP.reindex sh)))))
  let LFun := ZFSet.sep (fun pr => ∃ j ∈ ZFSet.omega.{u}, ∃ L ∈ ZFSet.omega.{u},
    pr = ZFSet.pair j L ∧ rndExhaustionGood M U c j L ∧
    ∀ L₀ ∈ L, ¬ rndExhaustionGood M U c j L₀) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hLFunM : LFun ∈ M := by
    let shG1 : ℕ → ℕ := fun i => match i with
      | 0 => 0 | 1 => 1 | 2 => 3 | 3 => 4 | 4 => 5 | 5 => 6 | 6 => 7 | 7 => 8 | 8 => 9 | _ => 10
    let shG2 : ℕ → ℕ := fun i => match i with
      | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 7 | 6 => 8 | 7 => 9 | 8 => 10 | _ => 11
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ j ∈ ρ 1, ∃ L ∈ ρ 1, ρ 0 = ZFSet.pair j L ∧
          (j ⊆ L ∧ ∀ L' ∈ ρ 1, L ⊆ L' →
            ∃ Uj ∈ ρ 8, ZFSet.pair j Uj ∈ ρ 7 ∧
              ∃ f ∈ ρ 6,
                (∀ pr ∈ f, ∃ z ∈ ρ 5, ∃ w ∈ ρ 3, pr = ZFSet.pair z w ∧ dom w = L' ∧
                  ∃ a ∈ ρ 2, ∃ u ∈ ρ 3, ∃ q ∈ ρ 4, ∃ v ∈ ρ 3,
                    q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = j ∧ dom v = L' ∧
                    ((∃ s ∈ Uj, dom s = L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj))) ∧
                (∀ a ∈ ρ 2, ∀ u ∈ ρ 3, dom u = j → ∀ q ∈ ρ 4, q = ZFSet.pair a u →
                  ∀ v ∈ ρ 3, dom v = L' → ((∃ s ∈ Uj, dom s = L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj)) →
                  ∃ z ∈ ρ 5, z = ZFSet.pair q v ∧ ∃ w ∈ ρ 3, ZFSet.pair z w ∈ f) ∧
                (∀ z ∈ ρ 5, ∀ w₁ ∈ ρ 3, ∀ w₂ ∈ ρ 3,
                  ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
                (∀ z₁ ∈ ρ 5, ∀ z₂ ∈ ρ 5, ∀ w ∈ ρ 3,
                  ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) ∧
          ∀ L₀ ∈ L, ¬ (j ⊆ L₀ ∧ ∀ L' ∈ ρ 1, L₀ ⊆ L' →
            ∃ Uj ∈ ρ 8, ZFSet.pair j Uj ∈ ρ 7 ∧
              ∃ f ∈ ρ 6,
                (∀ pr ∈ f, ∃ z ∈ ρ 5, ∃ w ∈ ρ 3, pr = ZFSet.pair z w ∧ dom w = L' ∧
                  ∃ a ∈ ρ 2, ∃ u ∈ ρ 3, ∃ q ∈ ρ 4, ∃ v ∈ ρ 3,
                    q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = j ∧ dom v = L' ∧
                    ((∃ s ∈ Uj, dom s = L₀ ∧ s ⊆ v) ∧ ¬ (v ∈ Uj))) ∧
                (∀ a ∈ ρ 2, ∀ u ∈ ρ 3, dom u = j → ∀ q ∈ ρ 4, q = ZFSet.pair a u →
                  ∀ v ∈ ρ 3, dom v = L' → ((∃ s ∈ Uj, dom s = L₀ ∧ s ⊆ v) ∧ ¬ (v ∈ Uj)) →
                  ∃ z ∈ ρ 5, z = ZFSet.pair q v ∧ ∃ w ∈ ρ 3, ZFSet.pair z w ∈ f) ∧
                (∀ z ∈ ρ 5, ∀ w₁ ∈ ρ 3, ∀ w₂ ∈ ρ 3,
                  ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
                (∀ z₁ ∈ ρ 5, ∀ z₂ ∈ ρ 5, ∀ w ∈ ρ 3,
                  ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂))) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        ((hGoodRaw.reindex shG1).and (PureDelta0.ball 0 (hGoodRaw.reindex shG2).not))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, zfNat.{u} c, rndBinSeqs, CProd, ZProd, FInjSet, U,
        TransitiveModel.powersetIn M rndBinSeqs.{u}]
      (by simp [hW, hcM, hB, hCProdM, hZProdM, hFInjSetM, hUM, hPowBM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [rndExhaustionGood, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]; rfl) (TransitiveModel.prod_mem hW hW)
  have hExGood : ∀ j : ℕ, ∃ L : ℕ,
      rndExhaustionGood M U c (zfNat.{u} j) (zfNat.{u} L) := fun j => by
    have hcRPos : (0 : ℝ) < (c : ℝ) := by exact_mod_cast hcPos
    obtain ⟨L₀, hL₀⟩ := exists_rndDensity_lt
      (show rndMeas (apply U (zfNat.{u} j)) <
          rndMeas (apply U (zfNat.{u} j)) + 1 / ((c : ℝ) * (2 : ℝ) ^ j) by
        have : (0 : ℝ) < 1 / ((c : ℝ) * (2 : ℝ) ^ j) := by positivity
        linarith)
    refine ⟨max j L₀, (rnd_exhaustion_good_iff hUFuns hUTree hcPos j (max j L₀)).mpr
      ⟨le_max_left _ _, fun L' _ => ?_⟩⟩
    have h1 := rndDensity_antitone (hUTree j) (le_max_right j L₀)
    have h2 := rndMeas_le_density (apply U (zfNat.{u} j)) L'
    linarith
  have hLFunFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} LFun := by
    refine ⟨ZFSet.sep_subset, fun jW hjW => ?_⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hjW
    let Lmin : ℕ := open Classical in Nat.find (hExGood j)
    have hMinSpec : rndExhaustionGood M U c (zfNat.{u} j) (zfNat.{u} Lmin) :=
      open Classical in Nat.find_spec (hExGood j)
    have hMinLe : ∀ L₀ ∈ zfNat.{u} Lmin,
        ¬ rndExhaustionGood M U c (zfNat.{u} j) L₀ := fun L₀ hL₀ => by
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega Lmin) hL₀)
      open Classical in exact Nat.find_min (hExGood j) (zfNat_mem_iff.mp hL₀)
    refine ⟨zfNat Lmin, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hjW, zfNat_mem_omega Lmin⟩,
      zfNat j, hjW, zfNat Lmin, zfNat_mem_omega Lmin, rfl, hMinSpec, hMinLe⟩, fun L' hL' => ?_⟩
    obtain ⟨_, j', _, L'', hL''W, hp, hG', hNo'⟩ := ZFSet.mem_sep.mp hL'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp hL''W
    rcases lt_trichotomy r Lmin with hlt | rfl | hgt
    · exact (hMinLe (zfNat r) (zfNat_mem_iff.mpr hlt) hG').elim
    · rfl
    · exact (hNo' (zfNat Lmin) (zfNat_mem_iff.mpr hgt) hMinSpec).elim
  refine ⟨LFun, (TransitiveModel.mem_funsIn hW hW).mpr ⟨hLFunM, hLFunFunc⟩, fun j => ?_⟩
  have hMem := pair_apply_mem (isFunction_of_isFunc hLFunFunc)
    ((dom_eq_of_isFunc hLFunFunc).symm ▸ zfNat_mem_omega j)
  obtain ⟨_, j', _, L', hL'W, hp, hGood, _⟩ := ZFSet.mem_sep.mp hMem
  obtain ⟨hjeq, hLeq⟩ := ZFSet.pair_inj.mp hp
  subst hjeq
  obtain ⟨Lj, rfl⟩ := mem_omega_iff.mp hL'W
  obtain ⟨hjL, hDiff⟩ := (rnd_exhaustion_good_iff hUFuns hUTree hcPos j Lj).mp hGood
  refine ⟨Lj, hLeq, hjL, fun L' hLL' => ?_⟩
  simpa only [c, Nat.cast_mul, Nat.cast_ofNat] using hDiff L' hLL'

/-- Complement tree `R₀` constructed from `S₀`, `U`, and `LFun`: retains all `s ∈ S₀` whose
prefixes at every `LFun(j) ≤ dom s` avoid `U(j)`. -/
private def rndExhaustionCompl (M : Set ZFSet.{u}) [TransitiveModel M]
    (S₀ U LFun : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => ∀ j ∈ ZFSet.omega.{u}, ∀ L ∈ ZFSet.omega.{u},
    ZFSet.pair j L ∈ LFun → L ⊆ dom s →
    ∀ Uj ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair j Uj ∈ U →
    ¬ ∃ r ∈ Uj, dom r = L ∧ r ⊆ s) S₀

private theorem rndExhaustionCompl_mem_and_tree {S₀ U LFun : ZFSet.{u}}
    (hS₀M : S₀ ∈ M) (hS₀Tree : rndIsTree S₀) (hUM : U ∈ M) (hLFunM : LFun ∈ M) :
    rndExhaustionCompl M S₀ U LFun ∈ M ∧ rndIsTree (rndExhaustionCompl M S₀ U LFun) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M :=
    TransitiveModel.powersetIn_mem rndBinSeqs_mem
  have hR₀M : rndExhaustionCompl M S₀ U LFun ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ j ∈ ρ 1, ∀ L ∈ ρ 1, ZFSet.pair j L ∈ ρ 2 → (∀ i ∈ L, i ∈ dom (ρ 0)) →
          ∀ Uj ∈ ρ 3, ZFSet.pair j Uj ∈ ρ 4 → ¬ ∃ r ∈ Uj, dom r = L ∧ r ⊆ ρ 0) :=
      PureDelta0.ball 1 (PureDelta0.ball 2
        ((PureDelta0.pair_mem 1 0 4).imp
          ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 3)).imp
            (PureDelta0.ball 5 ((PureDelta0.pair_mem 2 0 7).imp
              (PureDelta0.bex 0 ((rnd_pureDelta0_domEq 0 2).and (PureDelta0.subset 0 4))).not)))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, LFun, TransitiveModel.powersetIn M rndBinSeqs.{u}, U]
      (by simp [hW, hLFunM, hPowBM, hUM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      rfl) hS₀M
  refine ⟨hR₀M, fun s hs => hS₀Tree.1 (ZFSet.mem_sep.mp hs).1, fun s hs m hm hSub => ?_⟩
  obtain ⟨hsS₀, hsCond⟩ := ZFSet.mem_sep.mp hs
  refine ZFSet.mem_sep.mpr ⟨hS₀Tree.2 s hsS₀ m hm hSub,
    fun j hj L hL hjL hLSub Uj hUj hjUj hEx => ?_⟩
  have hDomRes : dom (restrict s m) = m := by
    ext x; simp only [mem_dom, mem_restrict]; constructor
    · rintro ⟨y, _, x', hx', _, hp⟩; exact (ZFSet.pair_inj.mp hp).1 ▸ hx'
    · intro hx; obtain ⟨y, hxy⟩ := mem_dom.mp (hSub hx); exact ⟨y, hxy, x, hx, y, rfl⟩
  obtain ⟨r, hrUj, hrDom, hrSub⟩ := hEx
  exact hsCond j hj L hL hjL (fun x hx => hSub (hDomRes ▸ hLSub hx)) Uj hUj hjUj
    ⟨r, hrUj, hrDom, fun pr hpr => (mem_restrict.mp (hrSub hpr)).1⟩

/-- Density lower bound on `rndExhaustionCompl M S₀ U LFun` under the contradiction hypothesis
`∀ j, rndMeas (U j) ≤ rndMeas S₀ - ε`. -/
private theorem rnd_exhaustion_compl_density {S₀ U LFun : ZFSet.{u}} {M₀ : ℕ} {ε : ℝ}
    (hUFuns : U ∈ TransitiveModel.funsIn M ZFSet.omega.{u}
      (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hUTree : ∀ j : ℕ, rndIsTree (apply U (zfNat.{u} j)))
    (hUMono : ∀ j : ℕ, apply U (zfNat.{u} j) ⊆ apply U (zfNat.{u} (j + 1)))
    (hLFunFuns : LFun ∈ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u})
    (LOf : ℕ → ℕ) (hLApp : ∀ j : ℕ, apply LFun (zfNat.{u} j) = zfNat.{u} (LOf j))
    (hLGe : ∀ j : ℕ, j ≤ LOf j)
    (hLDiff : ∀ j L' : ℕ, LOf j ≤ L' →
      rndDensity (apply U (zfNat.{u} j)) (LOf j) - rndDensity (apply U (zfNat.{u} j)) L' ≤
        1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ j))
    (hM₀Pos : 0 < M₀) (hInvLt : (1 : ℝ) / (M₀ : ℝ) < ε / 2)
    (hNo : ∀ j : ℕ, rndMeas (apply U (zfNat.{u} j)) ≤ rndMeas S₀ - ε) (N : ℕ) :
    ε / 2 ≤ rndDensity (rndExhaustionCompl M S₀ U LFun) N := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M :=
    TransitiveModel.powersetIn_mem rndBinSeqs_mem
  obtain ⟨_, hUFunc⟩ := (TransitiveModel.mem_funsIn hW hPowBM).mp hUFuns
  obtain ⟨_, hLFunFunc⟩ := (TransitiveModel.mem_funsIn hW hW).mp hLFunFuns
  have hUMonoLe : ∀ {a b : ℕ}, a ≤ b → apply U (zfNat.{u} a) ⊆ apply U (zfNat.{u} b) := by
    intro a b hab
    induction b with
    | zero =>
      have ha0 : a = 0 := by omega
      subst ha0; exact fun _ h => h
    | succ k ih =>
      rcases eq_or_lt_of_le hab with rfl | hlt
      · exact fun _ h => h
      · exact fun x hx => hUMono k (ih (by omega) hx)
  let R₀ := rndExhaustionCompl M S₀ U LFun
  let Act : Finset (Fin (N + 1)) := Finset.univ.filter fun j => LOf j.val ≤ N
  by_cases hAct : Act.Nonempty
  · let jMax : Fin (N + 1) := Act.max' hAct
    have hjMaxLe : LOf jMax.val ≤ N := (Finset.mem_filter.mp (Finset.max'_mem Act hAct)).2
    have hComplSub : rndLevelSet S₀ N \ rndLevelSet R₀ N ⊆
        rndLevelSet (apply U (zfNat.{u} jMax.val)) N ∪
        Act.biUnion (fun j => rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N) := by
      intro v hv
      obtain ⟨hvS₀, hvNotR₀⟩ := Finset.mem_sdiff.mp hv
      have hvS₀' := mem_rndLevelSet.mp hvS₀
      have hvNotR₀' : rndOfFinBool.{u} v ∉ R₀ := fun h => hvNotR₀ (mem_rndLevelSet.mpr h)
      have hNotCond : ¬ (∀ j ∈ ZFSet.omega.{u}, ∀ L ∈ ZFSet.omega.{u},
          ZFSet.pair j L ∈ LFun → L ⊆ dom (rndOfFinBool.{u} v) →
          ∀ Uj ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair j Uj ∈ U →
          ¬ ∃ r ∈ Uj, dom r = L ∧ r ⊆ rndOfFinBool.{u} v) :=
        fun h => hvNotR₀' (ZFSet.mem_sep.mpr ⟨hvS₀', h⟩)
      push Not at hNotCond
      obtain ⟨jW, hjW, LW, hLW, hjL, hLSub, Uj, _, hjUj, r, hrUj, hrDom, hrSub⟩ := hNotCond
      obtain ⟨jv, rfl⟩ := mem_omega_iff.mp hjW
      have hLEq : LW = zfNat.{u} (LOf jv) :=
        (apply_eq_of_mem (isFunction_of_isFunc hLFunFunc) hjL).symm.trans (hLApp jv)
      subst hLEq
      have hUjEq : Uj = apply U (zfNat.{u} jv) :=
        (apply_eq_of_mem (isFunction_of_isFunc hUFunc) hjUj).symm
      subst hUjEq
      have hLOfLeN : LOf jv ≤ N := by
        rw [dom_eq_of_isFunc (rndOfFinBool_isFunc v)] at hLSub
        by_contra hgt
        exact ZFSet.mem_irrefl (zfNat N) (hLSub (zfNat_mem_iff.mpr (by omega)))
      have hjvLt : jv < N + 1 := by have := hLGe jv; omega
      let jf : Fin (N + 1) := ⟨jv, hjvLt⟩
      have hjfAct : jf ∈ Act := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hLOfLeN⟩
      have hjfLeMax : jv ≤ jMax.val := Finset.le_max' Act jf hjfAct
      have hResEq : restrict (rndOfFinBool.{u} v) (zfNat.{u} (LOf jv)) = r := by
        obtain ⟨_, _, hrF⟩ := mem_finSeqs.mp ((hUTree jv).1 hrUj)
        have hrFunc : ZFSet.IsFunc (zfNat.{u} (LOf jv)) (zfNat.{u} 2) r :=
          (dom_eq_of_isFunc hrF ▸ hrDom) ▸ hrF
        have hvFunc := rndOfFinBool_isFunc v
        ext pr; simp only [mem_restrict]; constructor
        · rintro ⟨hprV, x, hxL, y, rfl⟩
          obtain ⟨y', hxy', _⟩ := hrFunc.2 x hxL
          have hyEq : y = y' := by
            obtain ⟨z, _, hzu⟩ := hvFunc.2 x (dom_eq_of_isFunc hvFunc ▸ hLSub hxL)
            exact (hzu y hprV).trans (hzu y' (hrSub hxy')).symm
          exact hyEq ▸ hxy'
        · intro hprR
          obtain ⟨x, hxL, y, _, rfl⟩ := ZFSet.mem_prod.mp (hrFunc.1 hprR)
          exact ⟨hrSub hprR, x, hxL, y, rfl⟩
      by_cases hvInU : rndOfFinBool.{u} v ∈ apply U (zfNat.{u} jv)
      · exact Finset.mem_union_left _ (mem_rndLevelSet.mpr (hUMonoLe hjfLeMax hvInU))
      · refine Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨jf, hjfAct, ?_⟩)
        unfold rndExtDiffSet
        open Classical in
        exact Finset.mem_filter.mpr ⟨Finset.mem_univ v, hResEq.symm ▸ hrUj, hvInU⟩
    have hSubR : rndLevelSet R₀ N ⊆ rndLevelSet S₀ N := fun v hv =>
      mem_rndLevelSet.mpr (ZFSet.mem_sep.mp (mem_rndLevelSet.mp hv)).1
    have hCardBound : (rndLevelSet S₀ N).card ≤ (rndLevelSet R₀ N).card +
        (rndLevelSet (apply U (zfNat.{u} jMax.val)) N).card +
        ∑ j ∈ Act, (rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N).card := by
      have h1 := Finset.card_sdiff_add_card_eq_card hSubR
      have h2 := Finset.card_le_card hComplSub
      have h3 := Finset.card_union_le (rndLevelSet (apply U (zfNat.{u} jMax.val)) N)
        (Act.biUnion (fun j => rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N))
      have h4 : (Act.biUnion (fun j =>
          rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N)).card ≤
          ∑ j ∈ Act, (rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N).card :=
        Finset.card_biUnion_le
      omega
    have h2Pos : (0 : ℝ) < (2 : ℝ) ^ N := by positivity
    have hCast : ((rndLevelSet S₀ N).card : ℝ) ≤ ((rndLevelSet R₀ N).card : ℝ) +
        ((rndLevelSet (apply U (zfNat.{u} jMax.val)) N).card : ℝ) +
        ∑ j ∈ Act, ((rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N).card : ℝ) := by
      have hC := (Nat.cast_le (α := ℝ)).mpr hCardBound
      push_cast at hC; exact hC
    have hDiv := div_le_div_of_nonneg_right hCast h2Pos.le
    rw [add_div, add_div, Finset.sum_div] at hDiv
    have hSumDiff : ∑ j ∈ Act,
          ((rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N).card : ℝ) / (2 : ℝ) ^ N ≤
        1 / (2 * (M₀ : ℝ)) := by
      calc ∑ j ∈ Act,
            ((rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N).card : ℝ) / (2 : ℝ) ^ N
          = ∑ j ∈ Act, (rndDensity (apply U (zfNat.{u} j.val)) (LOf j.val) -
              rndDensity (apply U (zfNat.{u} j.val)) N) := by
            refine Finset.sum_congr rfl fun j hj =>
              rndExtDiffSet_density (hUTree j.val) (Finset.mem_filter.mp hj).2
        _ ≤ ∑ j ∈ Act, 1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ j.val) :=
            Finset.sum_le_sum fun j hj => hLDiff j.val N (Finset.mem_filter.mp hj).2
        _ ≤ ∑ j : Fin (N + 1), 1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ j.val) :=
            Finset.sum_le_univ_sum_of_nonneg fun j => by positivity
        _ = (1 / (4 * (M₀ : ℝ))) * ∑ j ∈ Finset.range (N + 1), (1 : ℝ) / (2 : ℝ) ^ j := by
            rw [Fin.sum_univ_eq_sum_range (fun j => 1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ j)),
              Finset.mul_sum]
            refine Finset.sum_congr rfl fun j _ => by ring
        _ ≤ (1 / (4 * (M₀ : ℝ))) * 2 := by
            exact mul_le_mul_of_nonneg_left (rnd_geom_sum_lt_two (N + 1)).le (by positivity)
        _ = 1 / (2 * (M₀ : ℝ)) := by ring
    have hUJM : rndDensity (apply U (zfNat.{u} jMax.val)) N ≤
        rndMeas (apply U (zfNat.{u} jMax.val)) + 1 / (4 * (M₀ : ℝ)) := by
      have hM : rndDensity (apply U (zfNat.{u} jMax.val)) (LOf jMax.val) -
          rndMeas (apply U (zfNat.{u} jMax.val)) ≤
            1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ jMax.val) := by
        have hInf : rndDensity (apply U (zfNat.{u} jMax.val)) (LOf jMax.val) -
            1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ jMax.val) ≤
              rndMeas (apply U (zfNat.{u} jMax.val)) := by
          refine le_rndMeas_iff.mpr fun L' => ?_
          by_cases hle : LOf jMax.val ≤ L'
          · linarith only [hLDiff jMax.val L' hle]
          · have hAnt := rndDensity_antitone (hUTree jMax.val) (show L' ≤ LOf jMax.val by omega)
            have hPos : (0 : ℝ) < 1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ jMax.val) := by positivity
            linarith only [hAnt, hPos]
        linarith only [hInf]
      have hAnt := rndDensity_antitone (hUTree jMax.val) hjMaxLe
      have h2Ge1 : (1 : ℝ) ≤ (2 : ℝ) ^ jMax.val := one_le_pow₀ (by norm_num)
      have hFrac : 1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ jMax.val) ≤ 1 / (4 * (M₀ : ℝ)) := by
        rw [div_le_div_iff₀ (by positivity) (by positivity)]
        nlinarith only [h2Ge1, show (0 : ℝ) < 4 * (M₀ : ℝ) by positivity]
      linarith only [hAnt, hM, hFrac]
    have hS₀Le := rndMeas_le_density S₀ N
    have hNoMax := hNo jMax.val
    have hDensEq : rndDensity S₀ N ≤ rndDensity R₀ N +
        rndDensity (apply U (zfNat.{u} jMax.val)) N + 1 / (2 * (M₀ : ℝ)) := by
      unfold rndDensity
      linarith only [hDiv, hSumDiff]
    have hSumFrac : 1 / (2 * (M₀ : ℝ)) + 1 / (4 * (M₀ : ℝ)) ≤ 1 / (M₀ : ℝ) := by
      have hM₀R : (0 : ℝ) < (M₀ : ℝ) := by exact_mod_cast hM₀Pos
      have hFracEq : 1 / (M₀ : ℝ) - (1 / (2 * (M₀ : ℝ)) + 1 / (4 * (M₀ : ℝ))) =
          1 / (4 * (M₀ : ℝ)) := by
        field_simp; ring
      have hFracPos : (0 : ℝ) < 1 / (4 * (M₀ : ℝ)) := by positivity
      linarith only [hFracEq, hFracPos]
    linarith only [hS₀Le, hNoMax, hDensEq, hUJM, hSumFrac, hInvLt]
  · have hEq : rndLevelSet R₀ N = rndLevelSet S₀ N := by
      ext v; simp only [mem_rndLevelSet]; constructor
      · intro h; exact (ZFSet.mem_sep.mp h).1
      · intro hvS₀
        refine ZFSet.mem_sep.mpr ⟨hvS₀, fun jW hjW LW _ hjL hLSub _ _ _ _ => ?_⟩
        obtain ⟨jv, rfl⟩ := mem_omega_iff.mp hjW
        have hLEq : LW = zfNat.{u} (LOf jv) :=
          (apply_eq_of_mem (isFunction_of_isFunc hLFunFunc) hjL).symm.trans (hLApp jv)
        subst hLEq
        rw [dom_eq_of_isFunc (rndOfFinBool_isFunc v)] at hLSub
        have hLOfLeN : LOf jv ≤ N := by
          by_contra hgt
          exact ZFSet.mem_irrefl (zfNat N) (hLSub (zfNat_mem_iff.mpr (by omega)))
        have hjvLt : jv < N + 1 := by have := hLGe jv; omega
        exact hAct ⟨⟨jv, hjvLt⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hLOfLeN⟩⟩
    have hD : rndDensity R₀ N = rndDensity S₀ N := by unfold rndDensity; rw [hEq]
    have hU0 := rndMeas_nonneg (apply U (zfNat.{u} 0))
    have hNo0 := hNo 0
    have hεPos : 0 < ε := by
      have : (0 : ℝ) < 1 / (M₀ : ℝ) := by positivity
      linarith only [this, hInvLt]
    change ε / 2 ≤ rndDensity R₀ N
    linarith only [rndMeas_le_density S₀ N, hD, hU0, hNo0, hεPos]

/-- Let `U : ω → 𝒫^M(rndBinSeqs)` be an increasing sequence of trees in `M` such that every pruned
tree `R ⊆ S₀` of positive measure in `M` meets some `U j` in positive measure. Then for every
`ε > 0` there is some `j` with `rndMeas S₀ - ε < rndMeas (U j)`. -/
theorem rnd_tree_exhaustion_approx {S₀ U : ZFSet.{u}}
    (hS₀M : S₀ ∈ M) (hS₀Pr : rndIsPrunedTree S₀)
    (hUFuns : U ∈ TransitiveModel.funsIn M ZFSet.omega.{u}
      (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hUTree : ∀ j : ℕ, rndIsTree (apply U (zfNat.{u} j)))
    (hUMono : ∀ j : ℕ, apply U (zfNat.{u} j) ⊆ apply U (zfNat.{u} (j + 1)))
    (hDense : ∀ R ∈ M, rndIsPrunedTree R → R ⊆ S₀ → 0 < rndMeas R →
      ∃ j : ℕ, 0 < rndMeas (R ∩ apply U (zfNat.{u} j)))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ j : ℕ, rndMeas S₀ - ε < rndMeas (apply U (zfNat.{u} j)) := by
  by_contra hNo; push Not at hNo
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  obtain ⟨hUM, hUFunc⟩ := (TransitiveModel.mem_funsIn hW hPowBM).mp hUFuns
  obtain ⟨M₀, hM₀Gt⟩ := exists_nat_gt (2 / ε)
  have hM₀Pos : 0 < M₀ := by
    by_contra h0
    have hM0 : M₀ = 0 := by omega
    rw [hM0] at hM₀Gt
    have : (0 : ℝ) < 2 / ε := by positivity
    linarith
  have hInvLt : (1 : ℝ) / (M₀ : ℝ) < ε / 2 := by
    rw [div_lt_div_iff₀ (by positivity) (by positivity)]
    have h1 := (div_lt_iff₀ hε).mp hM₀Gt
    linarith
  obtain ⟨LFun, hLFunFuns, hLSpec⟩ := rnd_exhaustion_levels hUFuns hUTree M₀ hM₀Pos
  obtain ⟨hLFunM, hLFunFunc⟩ := (TransitiveModel.mem_funsIn hW hW).mp hLFunFuns
  let LOf (j : ℕ) : ℕ := Classical.choose (hLSpec j)
  have hLApp : ∀ j : ℕ, apply LFun (zfNat.{u} j) = zfNat.{u} (LOf j) :=
    fun j => (Classical.choose_spec (hLSpec j)).1
  have hLGe : ∀ j : ℕ, j ≤ LOf j := fun j => (Classical.choose_spec (hLSpec j)).2.1
  have hLDiff : ∀ j L' : ℕ, LOf j ≤ L' →
      rndDensity (apply U (zfNat.{u} j)) (LOf j) - rndDensity (apply U (zfNat.{u} j)) L' ≤
        1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ j) :=
    fun j => (Classical.choose_spec (hLSpec j)).2.2
  let R₀ := rndExhaustionCompl M S₀ U LFun
  obtain ⟨hR₀M, hR₀Tree⟩ := rndExhaustionCompl_mem_and_tree hS₀M hS₀Pr.1 hUM hLFunM
  have hR₀Dens : ∀ N : ℕ, ε / 2 ≤ rndDensity R₀ N :=
    rnd_exhaustion_compl_density hUFuns hUTree hUMono hLFunFuns LOf hLApp hLGe hLDiff
      hM₀Pos hInvLt hNo
  -- Prune `R₀`: get a positive-measure pruned subtree `R ⊆ S₀` in `M`, contradicting `hDense`.
  let R := rndPrune R₀
  have hRM : R ∈ M := rndPrune_mem hR₀M
  have hR₀Pos : 0 < rndMeas R₀ := lt_of_lt_of_le (by linarith) (le_rndMeas_iff.mpr hR₀Dens)
  have hRPr : rndIsPrunedTree R := rndPrune_isPrunedTree_of_pos hR₀Tree hR₀Pos
  have hRSub : R ⊆ S₀ := fun s hs => (ZFSet.mem_sep.mp (ZFSet.sep_subset hs)).1
  have hRPos : 0 < rndMeas R := by rw [rndMeas_rndPrune hR₀Tree]; exact hR₀Pos
  obtain ⟨j, hjPos⟩ := hDense R hRM hRPr hRSub hRPos
  have hEmpty : rndLevelSet (R ∩ apply U (zfNat.{u} j)) (LOf j) = ∅ := by
    rw [Finset.eq_empty_iff_forall_notMem]
    intro v hv
    obtain ⟨hvR, hvUj⟩ := ZFSet.mem_inter.mp (mem_rndLevelSet.mp hv)
    have hvR₀ : rndOfFinBool.{u} v ∈ R₀ := ZFSet.sep_subset hvR
    have hCond := (ZFSet.mem_sep.mp hvR₀).2
    have hjL : ZFSet.pair (zfNat.{u} j) (zfNat.{u} (LOf j)) ∈ LFun :=
      hLApp j ▸ pair_apply_mem (isFunction_of_isFunc hLFunFunc)
        ((dom_eq_of_isFunc hLFunFunc).symm ▸ zfNat_mem_omega j)
    have hUjPow : apply U (zfNat.{u} j) ∈ TransitiveModel.powersetIn M rndBinSeqs.{u} :=
      apply_mem_codomain hUFunc (zfNat_mem_omega j)
    have hjUj : ZFSet.pair (zfNat.{u} j) (apply U (zfNat.{u} j)) ∈ U :=
      pair_apply_mem (isFunction_of_isFunc hUFunc)
        ((dom_eq_of_isFunc hUFunc).symm ▸ zfNat_mem_omega j)
    have hDomV : dom (rndOfFinBool.{u} v) = zfNat.{u} (LOf j) :=
      dom_eq_of_isFunc (rndOfFinBool_isFunc v)
    exact hCond (zfNat j) (zfNat_mem_omega j) (zfNat (LOf j)) (zfNat_mem_omega (LOf j))
      hjL (hDomV ▸ fun _ h => h) (apply U (zfNat.{u} j)) hUjPow hjUj
      ⟨rndOfFinBool.{u} v, hvUj, hDomV, fun _ h => h⟩
  have hZero : rndDensity (R ∩ apply U (zfNat.{u} j)) (LOf j) = 0 := by
    unfold rndDensity; rw [hEmpty]; simp only [Finset.card_empty, Nat.cast_zero, zero_div]
  linarith [rndMeas_le_density (R ∩ apply U (zfNat.{u} j)) (LOf j)]

end RandomForcingTrees

end TopologyByExample.Forcing
