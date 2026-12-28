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
public import TopologyByExample.Forcing.Random.Exhaustion
public import TopologyByExample.Forcing.Random.Levels
public import TopologyByExample.Forcing.Random.Poset
public import TopologyByExample.Forcing.Random.Pullback
public import TopologyByExample.Forcing.Random.TreeMeasure
public import TopologyByExample.Forcing.Sequence.BinaryAll
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.TypeStar

/-!
# A tree which bounds a function

We construct a function and a tree of positive measure such that at each `n` the tree is covered by
finitely many conditions which decide the value at `n`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section RandomForcingTrees

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Bounded `M`-internal predicate stating that `∃ N₀ ∈ ω, ∀ N ≥ N₀, rndDensity S₀ N -
rndDensity (UMap(n, j)) N ≤ 1 / (c * 2^n)`. -/
private def rndBoundGood (M : Set ZFSet.{u}) [TransitiveModel M]
    (S₀ UMap : ZFSet.{u}) (c : ℕ) (n j : ZFSet.{u}) : Prop :=
  let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
  let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
  let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
  ∃ N₀ ∈ ZFSet.omega.{u}, ∀ N ∈ ZFSet.omega.{u}, N₀ ⊆ N →
    ∃ Unj ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair (ZFSet.pair n j) Unj ∈ UMap ∧
      ∃ f ∈ FInjSet,
        (∀ pr ∈ f, ∃ z ∈ ZProd, ∃ w ∈ rndBinSeqs.{u}, pr = ZFSet.pair z w ∧ dom w = N ∧
          ∃ a ∈ zfNat.{u} c, ∃ u ∈ rndBinSeqs.{u}, ∃ q ∈ CProd, ∃ v ∈ rndBinSeqs.{u},
            q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = n ∧ dom v = N ∧
            (v ∈ S₀ ∧ ¬ (v ∈ Unj))) ∧
        (∀ a ∈ zfNat.{u} c, ∀ u ∈ rndBinSeqs.{u}, dom u = n →
          ∀ q ∈ CProd, q = ZFSet.pair a u →
          ∀ v ∈ rndBinSeqs.{u}, dom v = N → (v ∈ S₀ ∧ ¬ (v ∈ Unj)) →
          ∃ z ∈ ZProd, z = ZFSet.pair q v ∧ ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair z w ∈ f) ∧
        (∀ z ∈ ZProd, ∀ w₁ ∈ rndBinSeqs.{u}, ∀ w₂ ∈ rndBinSeqs.{u},
          ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
        (∀ z₁ ∈ ZProd, ∀ z₂ ∈ ZProd, ∀ w ∈ rndBinSeqs.{u},
          ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)

private theorem rnd_bound_good_iff {S₀ UMap : ZFSet.{u}}
    (hS₀M : S₀ ∈ M) (hUMapFuns : UMap ∈ TransitiveModel.funsIn M
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hSubS₀ : ∀ n j : ℕ, apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) ⊆ S₀)
    {c : ℕ} (hcPos : 0 < c) (n j : ℕ) :
    rndBoundGood M S₀ UMap c (zfNat.{u} n) (zfNat.{u} j) ↔
      ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
        rndDensity S₀ N - rndDensity (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))) N ≤
          1 / ((c : ℝ) * (2 : ℝ) ^ n) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  obtain ⟨_, hUMapFunc⟩ := (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hW hW) hPowBM).mp
    hUMapFuns
  let Unj := apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))
  have hPairIn : ZFSet.pair (zfNat.{u} n) (zfNat.{u} j) ∈
      ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega j⟩
  have hUnjPow : Unj ∈ TransitiveModel.powersetIn M rndBinSeqs.{u} :=
    apply_mem_codomain hUMapFunc hPairIn
  have hUnjM : Unj ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hUnjPow).1
  have hPairUnj : ZFSet.pair (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) Unj ∈ UMap :=
    pair_apply_mem (isFunction_of_isFunc hUMapFunc) ((dom_eq_of_isFunc hUMapFunc).symm ▸ hPairIn)
  have hSubNat : ∀ a b : ℕ, zfNat.{u} a ⊆ zfNat.{u} b ↔ a ≤ b := fun a b => by
    constructor
    · intro h; by_contra hgt
      exact ZFSet.mem_irrefl (zfNat b) (h (zfNat_mem_iff.mpr (by omega)))
    · intro h z hz
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega a) hz)
      exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) h)
  have hInner : ∀ N : ℕ,
      (∃ Unj' ∈ TransitiveModel.powersetIn M rndBinSeqs.{u},
        ZFSet.pair (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) Unj' ∈ UMap ∧
          let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
          let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
          let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
          ∃ f ∈ FInjSet,
            (∀ pr ∈ f, ∃ z ∈ ZProd, ∃ w ∈ rndBinSeqs.{u}, pr = ZFSet.pair z w ∧
              dom w = zfNat.{u} N ∧
              ∃ a ∈ zfNat.{u} c, ∃ u ∈ rndBinSeqs.{u}, ∃ q ∈ CProd, ∃ v ∈ rndBinSeqs.{u},
                q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = zfNat.{u} n ∧
                dom v = zfNat.{u} N ∧ (v ∈ S₀ ∧ ¬ (v ∈ Unj'))) ∧
            (∀ a ∈ zfNat.{u} c, ∀ u ∈ rndBinSeqs.{u}, dom u = zfNat.{u} n →
              ∀ q ∈ CProd, q = ZFSet.pair a u →
              ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} N → (v ∈ S₀ ∧ ¬ (v ∈ Unj')) →
              ∃ z ∈ ZProd, z = ZFSet.pair q v ∧ ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair z w ∈ f) ∧
            (∀ z ∈ ZProd, ∀ w₁ ∈ rndBinSeqs.{u}, ∀ w₂ ∈ rndBinSeqs.{u},
              ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
            (∀ z₁ ∈ ZProd, ∀ z₂ ∈ ZProd, ∀ w ∈ rndBinSeqs.{u},
              ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) ↔
      rndDensity S₀ N - rndDensity Unj N ≤ 1 / ((c : ℝ) * (2 : ℝ) ^ n) := by
    intro N
    let DSet := ZFSet.sep (fun v => v ∈ S₀ ∧ v ∉ Unj) (rndLevel (zfNat.{u} N))
    have hDSetM : DSet ∈ M := by
      have hDRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 0 ∈ ρ 1 ∧ ¬ (ρ 0 ∈ ρ 2)) :=
        (PureDelta0.mem 0 1).and (PureDelta0.mem 0 2).not
      have hD1 := hDRaw.toDefinable1 (M := M) [S₀, Unj] (by simp [hS₀M, hUnjM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (rndLevel_mem (zfNat_mem_omega N))
    let DS : Finset (Fin N → Bool) := rndLevelSet S₀ N \ rndLevelSet Unj N
    have hDChar1 : ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} N →
        (v ∈ DSet ↔ v ∈ S₀ ∧ v ∉ Unj) := fun v hvB hvDom => by
      simp only [DSet, ZFSet.mem_sep, rndLevel, hvB, hvDom, and_self, true_and]
    have hDChar2 : ∀ v : Fin N → Bool, v ∈ DS ↔ rndOfFinBool.{u} v ∈ DSet := fun v => by
      have hvL := rndOfFinBool_mem_rndLevel v
      rw [hDChar1 _ (ZFSet.mem_sep.mp hvL).1 (ZFSet.mem_sep.mp hvL).2]
      simp only [DS, Finset.mem_sdiff, mem_rndLevelSet]
    have hB1 := (rnd_inj_bound_iff (M := M) ZFSet.sep_subset hDChar1 c n).symm
    have hB2 := rnd_mul_level_inj_iff hDSetM ZFSet.sep_subset hDChar2 c n
    have hUniq : ∀ Unj', ZFSet.pair (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) Unj' ∈ UMap ↔
        Unj' = Unj := fun Unj' =>
      ⟨fun h => (apply_eq_of_mem (isFunction_of_isFunc hUMapFunc) h).symm, fun h => h ▸ hPairUnj⟩
    have hStep : (∃ Unj' ∈ TransitiveModel.powersetIn M rndBinSeqs.{u},
        ZFSet.pair (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) Unj' ∈ UMap ∧
          let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
          let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
          let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
          ∃ f ∈ FInjSet,
            (∀ pr ∈ f, ∃ z ∈ ZProd, ∃ w ∈ rndBinSeqs.{u}, pr = ZFSet.pair z w ∧
              dom w = zfNat.{u} N ∧
              ∃ a ∈ zfNat.{u} c, ∃ u ∈ rndBinSeqs.{u}, ∃ q ∈ CProd, ∃ v ∈ rndBinSeqs.{u},
                q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = zfNat.{u} n ∧
                dom v = zfNat.{u} N ∧ (v ∈ S₀ ∧ ¬ (v ∈ Unj'))) ∧
            (∀ a ∈ zfNat.{u} c, ∀ u ∈ rndBinSeqs.{u}, dom u = zfNat.{u} n →
              ∀ q ∈ CProd, q = ZFSet.pair a u →
              ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} N → (v ∈ S₀ ∧ ¬ (v ∈ Unj')) →
              ∃ z ∈ ZProd, z = ZFSet.pair q v ∧ ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair z w ∈ f) ∧
            (∀ z ∈ ZProd, ∀ w₁ ∈ rndBinSeqs.{u}, ∀ w₂ ∈ rndBinSeqs.{u},
              ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
            (∀ z₁ ∈ ZProd, ∀ z₂ ∈ ZProd, ∀ w ∈ rndBinSeqs.{u},
              ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) ↔
        c * 2 ^ n * DS.card ≤ 2 ^ N :=
      Iff.trans ⟨fun ⟨Unj', _, hMem, hRest⟩ => (hUniq Unj').mp hMem ▸ hRest,
        fun hRest => ⟨Unj, hUnjPow, hPairUnj, hRest⟩⟩ (Iff.trans hB1 hB2)
    rw [hStep]
    have hSubLvl : rndLevelSet Unj N ⊆ rndLevelSet S₀ N := fun v hv =>
      mem_rndLevelSet.mpr (hSubS₀ n j (mem_rndLevelSet.mp hv))
    have hCardSub : DS.card + (rndLevelSet Unj N).card = (rndLevelSet S₀ N).card :=
      Finset.card_sdiff_add_card_eq_card hSubLvl
    have hCardR : (DS.card : ℝ) = ((rndLevelSet S₀ N).card : ℝ) -
        ((rndLevelSet Unj N).card : ℝ) := by
      have hC : (DS.card : ℝ) + ((rndLevelSet Unj N).card : ℝ) =
          ((rndLevelSet S₀ N).card : ℝ) := by exact_mod_cast hCardSub
      linarith
    have hcRPos : (0 : ℝ) < (c : ℝ) := by exact_mod_cast hcPos
    unfold rndDensity
    rw [← sub_div, div_le_div_iff₀ (by positivity) (by positivity), one_mul]
    have hCast : ((c * 2 ^ n * DS.card : ℕ) : ℝ) ≤ ((2 ^ N : ℕ) : ℝ) ↔
        c * 2 ^ n * DS.card ≤ 2 ^ N := Nat.cast_le
    rw [← hCast]; push_cast; rw [hCardR]; constructor <;> intro h <;> linarith
  unfold rndBoundGood
  constructor
  · rintro ⟨N₀W, hN₀W, hAll⟩
    obtain ⟨N₀, rfl⟩ := mem_omega_iff.mp hN₀W
    exact ⟨N₀, fun N hN =>
      (hInner N).mp (hAll (zfNat N) (zfNat_mem_omega N) ((hSubNat N₀ N).mpr hN))⟩
  · rintro ⟨N₀, hAll⟩
    refine ⟨zfNat N₀, zfNat_mem_omega N₀, fun NW hNW hSub => ?_⟩
    obtain ⟨N, rfl⟩ := mem_omega_iff.mp hNW
    exact (hInner N).mpr (hAll N ((hSubNat N₀ N).mp hSub))

/-- Build the canonical dominating function `jFun : ω → ω` in `M` picking the least `j` with
`rndBoundGood M S₀ UMap (4*(K+1)) n j`. -/
private theorem rnd_build_jFun {S₀ UMap : ZFSet.{u}} {K : ℕ}
    (hS₀M : S₀ ∈ M) (hS₀Tree : rndIsTree S₀)
    (hUMapFuns : UMap ∈ TransitiveModel.funsIn M
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hUSub : ∀ n j : ℕ, apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) ⊆ S₀)
    (hApprox : ∀ n : ℕ, ∀ ε : ℝ, 0 < ε →
      ∃ j : ℕ, rndMeas S₀ - ε < rndMeas (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)))) :
    ∃ jFun ∈ omegaFunsIn M, ∀ n : ℕ, ∃ jn : ℕ, apply jFun (zfNat.{u} n) = zfNat.{u} jn ∧
      ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
        rndDensity S₀ N - rndDensity (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} jn))) N ≤
          1 / ((4 * ((K : ℝ) + 1)) * (2 : ℝ) ^ n) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  obtain ⟨hUMapM, _⟩ :=
    (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hW hW) hPowBM).mp hUMapFuns
  let c : ℕ := 4 * (K + 1)
  have hcPos : 0 < c := by omega
  have hcM : zfNat.{u} c ∈ M := TransitiveModel.trans hW (zfNat_mem_omega c)
  let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
  let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
  let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
  let WWProd := ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}
  have hCProdM : CProd ∈ M := TransitiveModel.prod_mem hcM hB
  have hZProdM : ZProd ∈ M := TransitiveModel.prod_mem hCProdM hB
  have hFInjSetM : FInjSet ∈ M :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hZProdM hB)
  have hWWProdM : WWProd ∈ M := TransitiveModel.prod_mem hW hW
  have hD : PureDelta0 (fun τ : ℕ → ZFSet.{u} => τ 0 ∈ τ 8 ∧ ¬ (τ 0 ∈ τ 9)) :=
    (PureDelta0.mem 0 8).and (PureDelta0.mem 0 9).not
  have hInjP := rnd_pureDelta0_inj_bound hD
  let sh : ℕ → ℕ := fun i => match i with
    | 0 => 2 | 1 => 5 | 2 => 7 | 3 => 8 | 4 => 9 | 5 => 10 | 6 => 11 | 7 => 12 | _ => 0
  have hBGoodRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ N₀ ∈ ρ 2, ∀ N ∈ ρ 2, N₀ ⊆ N →
        ∃ p ∈ ρ 11, p = ZFSet.pair (ρ 1) (ρ 0) ∧
        ∃ Unj ∈ ρ 10, ZFSet.pair p Unj ∈ ρ 9 ∧
          ∃ f ∈ ρ 7,
            (∀ pr ∈ f, ∃ z ∈ ρ 6, ∃ w ∈ ρ 4, pr = ZFSet.pair z w ∧ dom w = N ∧
              ∃ a ∈ ρ 3, ∃ u ∈ ρ 4, ∃ q ∈ ρ 5, ∃ v ∈ ρ 4,
                q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = ρ 1 ∧ dom v = N ∧
                (v ∈ ρ 8 ∧ ¬ (v ∈ Unj))) ∧
            (∀ a ∈ ρ 3, ∀ u ∈ ρ 4, dom u = ρ 1 → ∀ q ∈ ρ 5, q = ZFSet.pair a u →
              ∀ v ∈ ρ 4, dom v = N → (v ∈ ρ 8 ∧ ¬ (v ∈ Unj)) →
              ∃ z ∈ ρ 6, z = ZFSet.pair q v ∧ ∃ w ∈ ρ 4, ZFSet.pair z w ∈ f) ∧
            (∀ z ∈ ρ 6, ∀ w₁ ∈ ρ 4, ∀ w₂ ∈ ρ 4,
              ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
            (∀ z₁ ∈ ρ 6, ∀ z₂ ∈ ρ 6, ∀ w ∈ ρ 4,
              ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) :=
    PureDelta0.bex 2 (PureDelta0.ball 3 ((PureDelta0.subset 1 0).imp
      (PureDelta0.bex 13 ((PureDelta0.isPair 4 3 0).and
        (PureDelta0.bex 13 ((PureDelta0.pair_mem 1 0 13).and (hInjP.reindex sh)))))))
  let jFun := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
    pr = ZFSet.pair n j ∧ rndBoundGood M S₀ UMap c n j ∧
    ∀ j₀ ∈ j, ¬ rndBoundGood M S₀ UMap c n j₀) WWProd
  have hjFunM : jFun ∈ M := by
    let sh1 : ℕ → ℕ := fun i => match i with
      | 0 => 0 | 1 => 1 | 2 => 3 | 3 => 4 | 4 => 5 | 5 => 6 | 6 => 7 | 7 => 8
      | 8 => 9 | 9 => 10 | 10 => 11 | _ => 12
    let sh2 : ℕ → ℕ := fun i => match i with
      | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 7 | 6 => 8 | 7 => 9
      | 8 => 10 | 9 => 11 | 10 => 12 | _ => 13
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ j ∈ ρ 1, ρ 0 = ZFSet.pair n j ∧
          (∃ N₀ ∈ ρ 1, ∀ N ∈ ρ 1, N₀ ⊆ N →
            ∃ p ∈ ρ 10, p = ZFSet.pair n j ∧ ∃ Unj ∈ ρ 9, ZFSet.pair p Unj ∈ ρ 8 ∧
              ∃ f ∈ ρ 6,
                (∀ pr ∈ f, ∃ z ∈ ρ 5, ∃ w ∈ ρ 3, pr = ZFSet.pair z w ∧ dom w = N ∧
                  ∃ a ∈ ρ 2, ∃ u ∈ ρ 3, ∃ q ∈ ρ 4, ∃ v ∈ ρ 3,
                    q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = n ∧ dom v = N ∧
                    (v ∈ ρ 7 ∧ ¬ (v ∈ Unj))) ∧
                (∀ a ∈ ρ 2, ∀ u ∈ ρ 3, dom u = n → ∀ q ∈ ρ 4, q = ZFSet.pair a u →
                  ∀ v ∈ ρ 3, dom v = N → (v ∈ ρ 7 ∧ ¬ (v ∈ Unj)) →
                  ∃ z ∈ ρ 5, z = ZFSet.pair q v ∧ ∃ w ∈ ρ 3, ZFSet.pair z w ∈ f) ∧
                (∀ z ∈ ρ 5, ∀ w₁ ∈ ρ 3, ∀ w₂ ∈ ρ 3,
                  ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
                (∀ z₁ ∈ ρ 5, ∀ z₂ ∈ ρ 5, ∀ w ∈ ρ 3,
                  ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) ∧
          ∀ j₀ ∈ j, ¬ (∃ N₀ ∈ ρ 1, ∀ N ∈ ρ 1, N₀ ⊆ N →
            ∃ p ∈ ρ 10, p = ZFSet.pair n j₀ ∧ ∃ Unj ∈ ρ 9, ZFSet.pair p Unj ∈ ρ 8 ∧
              ∃ f ∈ ρ 6,
                (∀ pr ∈ f, ∃ z ∈ ρ 5, ∃ w ∈ ρ 3, pr = ZFSet.pair z w ∧ dom w = N ∧
                  ∃ a ∈ ρ 2, ∃ u ∈ ρ 3, ∃ q ∈ ρ 4, ∃ v ∈ ρ 3,
                    q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = n ∧ dom v = N ∧
                    (v ∈ ρ 7 ∧ ¬ (v ∈ Unj))) ∧
                (∀ a ∈ ρ 2, ∀ u ∈ ρ 3, dom u = n → ∀ q ∈ ρ 4, q = ZFSet.pair a u →
                  ∀ v ∈ ρ 3, dom v = N → (v ∈ ρ 7 ∧ ¬ (v ∈ Unj)) →
                  ∃ z ∈ ρ 5, z = ZFSet.pair q v ∧ ∃ w ∈ ρ 3, ZFSet.pair z w ∈ f) ∧
                (∀ z ∈ ρ 5, ∀ w₁ ∈ ρ 3, ∀ w₂ ∈ ρ 3,
                  ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
                (∀ z₁ ∈ ρ 5, ∀ z₂ ∈ ρ 5, ∀ w ∈ ρ 3,
                  ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂))) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        ((hBGoodRaw.reindex sh1).and (PureDelta0.ball 0 (hBGoodRaw.reindex sh2).not))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, zfNat.{u} c, rndBinSeqs, CProd, ZProd, FInjSet, S₀, UMap,
        TransitiveModel.powersetIn M rndBinSeqs.{u}, WWProd]
      (by simp [hW, hcM, hB, hCProdM, hZProdM, hFInjSetM, hS₀M, hUMapM, hPowBM, hWWProdM])
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) hWWProdM
    simp only [rndBoundGood, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]
    refine exists_congr fun n => and_congr_right fun hn => exists_congr fun j =>
      and_congr_right fun hj => and_congr_right fun _ => and_congr ?_ ?_
    · refine exists_congr fun N₀ => and_congr_right fun _ => forall_congr' fun N =>
        imp_congr_right fun _ => imp_congr_right fun _ => ?_
      exact ⟨fun ⟨p, _, hp, h⟩ => hp ▸ h,
        fun h => ⟨ZFSet.pair n j, ZFSet.pair_mem_prod.mpr ⟨hn, hj⟩, rfl, h⟩⟩
    · refine forall_congr' fun j₀ => imp_congr_right fun hj₀ => not_congr ?_
      have hj₀W := isOrdinal_omega.isTransitive _ hj hj₀
      refine exists_congr fun N₀ => and_congr_right fun _ => forall_congr' fun N =>
        imp_congr_right fun _ => imp_congr_right fun _ => ?_
      exact ⟨fun ⟨p, _, hp, h⟩ => hp ▸ h,
        fun h => ⟨ZFSet.pair n j₀, ZFSet.pair_mem_prod.mpr ⟨hn, hj₀W⟩, rfl, h⟩⟩
  have hExGood : ∀ n : ℕ, ∃ j : ℕ, rndBoundGood M S₀ UMap c (zfNat.{u} n) (zfNat.{u} j) := by
    intro n
    have hεPos : (0 : ℝ) < 1 / (2 * (c : ℝ) * (2 : ℝ) ^ n) := by
      have : (0 : ℝ) < (c : ℝ) := by exact_mod_cast hcPos
      positivity
    obtain ⟨j, hj⟩ := hApprox n (1 / (2 * (c : ℝ) * (2 : ℝ) ^ n)) hεPos
    obtain ⟨N₀, hN₀⟩ := exists_rndDensity_lt
      (show rndMeas S₀ < rndMeas S₀ + 1 / (2 * (c : ℝ) * (2 : ℝ) ^ n) by linarith)
    refine ⟨j, (rnd_bound_good_iff hS₀M hUMapFuns hUSub hcPos n j).mpr ⟨N₀, fun N hN => ?_⟩⟩
    have h1 := rndDensity_antitone hS₀Tree hN
    have h2 := rndMeas_le_density (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))) N
    have hHalf : 1 / (2 * (c : ℝ) * (2 : ℝ) ^ n) + 1 / (2 * (c : ℝ) * (2 : ℝ) ^ n) =
        1 / ((c : ℝ) * (2 : ℝ) ^ n) := by
      have : (0 : ℝ) < (c : ℝ) := by exact_mod_cast hcPos
      field_simp; ring
    linarith
  have hjFunFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} jFun := by
    refine ⟨ZFSet.sep_subset, fun nW hnW => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
    let jMin : ℕ := open Classical in Nat.find (hExGood n)
    have hMinSpec : rndBoundGood M S₀ UMap c (zfNat.{u} n) (zfNat.{u} jMin) :=
      open Classical in Nat.find_spec (hExGood n)
    have hMinLe : ∀ j₀ ∈ zfNat.{u} jMin, ¬ rndBoundGood M S₀ UMap c (zfNat.{u} n) j₀ :=
      fun j₀ hj₀ => by
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega jMin) hj₀)
        open Classical in exact Nat.find_min (hExGood n) (zfNat_mem_iff.mp hj₀)
    refine ⟨zfNat jMin, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega jMin⟩,
      zfNat n, hnW, zfNat jMin, zfNat_mem_omega jMin, rfl, hMinSpec, hMinLe⟩, fun j' hj' => ?_⟩
    obtain ⟨_, n', _, j'', hj''W, hp, hG', hNo'⟩ := ZFSet.mem_sep.mp hj'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp hj''W
    rcases lt_trichotomy r jMin with hlt | rfl | hgt
    · exact (hMinLe (zfNat r) (zfNat_mem_iff.mpr hlt) hG').elim
    · rfl
    · exact (hNo' (zfNat jMin) (zfNat_mem_iff.mpr hgt) hMinSpec).elim
  refine ⟨jFun, (TransitiveModel.mem_funsIn hW hW).mpr ⟨hjFunM, hjFunFunc⟩, fun n => ?_⟩
  have hMem := pair_apply_mem (isFunction_of_isFunc hjFunFunc)
    ((dom_eq_of_isFunc hjFunFunc).symm ▸ zfNat_mem_omega n)
  obtain ⟨_, n', _, j', hj'W, hp, hG, _⟩ := ZFSet.mem_sep.mp hMem
  obtain ⟨hneq, hjeq⟩ := ZFSet.pair_inj.mp hp
  subst hneq
  obtain ⟨jn, rfl⟩ := mem_omega_iff.mp hj'W
  obtain ⟨N₀, hN₀⟩ := (rnd_bound_good_iff hS₀M hUMapFuns hUSub hcPos n jn).mp hG
  refine ⟨jn, hjeq, N₀, fun N hN => ?_⟩
  simpa only [c, Nat.cast_mul, Nat.cast_add, Nat.cast_ofNat, Nat.cast_one] using hN₀ N hN

/-- Let `S₀` have measure at least `1 / (K + 1)`, and for each `n` let the measures of the subtrees
`UMap(n, j)` come arbitrarily close to the measure of `S₀`. Then some `jFun : ω → ω` in `M` and some
tree `Q₀ ⊆ S₀` in `M` of measure at least `1 / (2 * (K + 1))` satisfy `Q₀ ⊆ UMap(n, jFun(n))` for
every `n`. -/
theorem rnd_build_bounding_tree {S₀ UMap : ZFSet.{u}} {K : ℕ}
    (hS₀M : S₀ ∈ M) (hS₀Tree : rndIsTree S₀)
    (hS₀Meas : (1 : ℝ) / ((K : ℝ) + 1) ≤ rndMeas S₀)
    (hUMapFuns : UMap ∈ TransitiveModel.funsIn M
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hUTree : ∀ n j : ℕ, rndIsTree (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))))
    (hUSub : ∀ n j : ℕ, apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) ⊆ S₀)
    (hApprox : ∀ n : ℕ, ∀ ε : ℝ, 0 < ε →
      ∃ j : ℕ, rndMeas S₀ - ε < rndMeas (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)))) :
    ∃ jFun ∈ omegaFunsIn M, ∃ Q₀ ∈ M,
      rndIsTree Q₀ ∧ Q₀ ⊆ S₀ ∧ (1 : ℝ) / (2 * ((K : ℝ) + 1)) ≤ rndMeas Q₀ ∧
      ∀ n : ℕ, Q₀ ⊆ apply UMap (ZFSet.pair (zfNat.{u} n) (apply jFun (zfNat.{u} n))) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  let WWProd := ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}
  have hWWProdM : WWProd ∈ M := TransitiveModel.prod_mem hW hW
  obtain ⟨hUMapM, hUMapFunc⟩ := (TransitiveModel.mem_funsIn hWWProdM hPowBM).mp hUMapFuns
  obtain ⟨jFun, hjFunO, hGoodAt⟩ := rnd_build_jFun hS₀M hS₀Tree hUMapFuns hUSub hApprox
  obtain ⟨hjFunM, hjFunFunc⟩ := (TransitiveModel.mem_funsIn hW hW).mp hjFunO
  let Q₀ := ZFSet.sep (fun s => ∀ n ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
    ZFSet.pair n j ∈ jFun → ∀ p ∈ WWProd, p = ZFSet.pair n j →
    ∀ Unj ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair p Unj ∈ UMap → s ∈ Unj) S₀
  have hQ₀M : Q₀ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ n ∈ ρ 1, ∀ j ∈ ρ 1, ZFSet.pair n j ∈ ρ 2 →
          ∀ p ∈ ρ 3, p = ZFSet.pair n j →
          ∀ Unj ∈ ρ 4, ZFSet.pair p Unj ∈ ρ 5 → ρ 0 ∈ Unj) :=
      PureDelta0.ball 1 (PureDelta0.ball 2
        ((PureDelta0.pair_mem 1 0 4).imp
          (PureDelta0.ball 5 ((PureDelta0.isPair 2 1 0).imp
            (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 9).imp (PureDelta0.mem 4 0)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, jFun, WWProd, TransitiveModel.powersetIn M rndBinSeqs.{u}, UMap]
      (by simp [hW, hjFunM, hWWProdM, hPowBM, hUMapM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hS₀M
  have hQ₀SubU : ∀ n : ℕ,
      Q₀ ⊆ apply UMap (ZFSet.pair (zfNat.{u} n) (apply jFun (zfNat.{u} n))) := by
    intro n s hs
    have hCond := (ZFSet.mem_sep.mp hs).2
    have hjW := apply_mem_codomain hjFunFunc (zfNat_mem_omega n)
    have hnj := pair_apply_mem (isFunction_of_isFunc hjFunFunc)
      ((dom_eq_of_isFunc hjFunFunc).symm ▸ zfNat_mem_omega n)
    have hpIn : ZFSet.pair (zfNat.{u} n) (apply jFun (zfNat.{u} n)) ∈ WWProd :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hjW⟩
    exact hCond (zfNat n) (zfNat_mem_omega n) (apply jFun (zfNat.{u} n)) hjW hnj
      _ hpIn rfl _ (apply_mem_codomain hUMapFunc hpIn)
      (pair_apply_mem (isFunction_of_isFunc hUMapFunc) ((dom_eq_of_isFunc hUMapFunc).symm ▸ hpIn))
  have hQ₀Tree : rndIsTree Q₀ := by
    refine ⟨fun s hs => hS₀Tree.1 (ZFSet.mem_sep.mp hs).1, fun s hs m hm hSub => ?_⟩
    refine ZFSet.mem_sep.mpr ⟨hS₀Tree.2 s (ZFSet.mem_sep.mp hs).1 m hm hSub,
      fun nW hnW jW hjW hnj p _ hp Unj _ hpU => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hjW
    subst hp
    have hUnjEq : Unj = apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) :=
      (apply_eq_of_mem (isFunction_of_isFunc hUMapFunc) hpU).symm
    subst hUnjEq
    have hsUnj : s ∈ apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) :=
      (ZFSet.mem_sep.mp hs).2 (zfNat n) hnW (zfNat j) hjW hnj
        (ZFSet.pair (zfNat n) (zfNat j)) (ZFSet.pair_mem_prod.mpr ⟨hnW, hjW⟩) rfl _
        (apply_mem_codomain hUMapFunc (ZFSet.pair_mem_prod.mpr ⟨hnW, hjW⟩)) hpU
    exact (hUTree n j).2 s hsUnj m hm hSub
  have hQ₀Meas : (1 : ℝ) / (2 * ((K : ℝ) + 1)) ≤ rndMeas Q₀ := by
    refine le_rndMeas_iff.mpr fun N => ?_
    have hBad : ∀ v : Fin N → Bool, rndOfFinBool.{u} v ∈ S₀ → rndOfFinBool.{u} v ∉ Q₀ →
        ∃ n : ℕ, rndOfFinBool.{u} v ∉
          apply UMap (ZFSet.pair (zfNat.{u} n) (apply jFun (zfNat.{u} n))) := by
      intro v hvS₀ hvNotQ₀
      by_contra hAll; push Not at hAll
      refine hvNotQ₀ (ZFSet.mem_sep.mpr ⟨hvS₀, fun nW hnW jW hjW hnj p _ hp Unj _ hpU => ?_⟩)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
      have hjEq : jW = apply jFun (zfNat.{u} n) :=
        (apply_eq_of_mem (isFunction_of_isFunc hjFunFunc) hnj).symm
      subst hjEq; subst hp
      have hUnjEq : Unj = apply UMap (ZFSet.pair (zfNat.{u} n) (apply jFun (zfNat.{u} n))) :=
        (apply_eq_of_mem (isFunction_of_isFunc hUMapFunc) hpU).symm
      exact hUnjEq ▸ hAll n
    let witN (v : Fin N → Bool) : ℕ := open Classical in
      if h : rndOfFinBool.{u} v ∈ S₀ ∧ rndOfFinBool.{u} v ∉ Q₀
      then Classical.choose (hBad v h.1 h.2) + 1 else 0
    let B : ℕ := Finset.univ.sup witN
    let Un (n : ℕ) : ZFSet.{u} := apply UMap (ZFSet.pair (zfNat.{u} n) (apply jFun (zfNat.{u} n)))
    let QFin : ZFSet.{u} := ZFSet.sep (fun s => ∀ n : Fin B, s ∈ Un n.val) S₀
    have hQFinTree : rndIsTree QFin := by
      refine ⟨fun s hs => hS₀Tree.1 (ZFSet.mem_sep.mp hs).1, fun s hs m hm hSub =>
        ZFSet.mem_sep.mpr ⟨hS₀Tree.2 s (ZFSet.mem_sep.mp hs).1 m hm hSub, fun n => ?_⟩⟩
      obtain ⟨jn, hjnEq, _⟩ := hGoodAt n.val
      have hT := hUTree n.val jn
      rw [← hjnEq] at hT
      exact hT.2 s ((ZFSet.mem_sep.mp hs).2 n) m hm hSub
    have hLvlEq : rndLevelSet Q₀ N = rndLevelSet QFin N := by
      ext v; simp only [mem_rndLevelSet]; constructor
      · intro hvQ₀
        exact ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hvQ₀).1, fun n => hQ₀SubU n.val hvQ₀⟩
      · intro hvQF
        obtain ⟨hvS₀, hvAll⟩ := ZFSet.mem_sep.mp hvQF
        by_contra hvNotQ₀
        have hex : rndOfFinBool.{u} v ∈ S₀ ∧ rndOfFinBool.{u} v ∉ Q₀ := ⟨hvS₀, hvNotQ₀⟩
        have hle : witN v ≤ B := Finset.le_sup (Finset.mem_univ v)
        have hEqW : witN v = Classical.choose (hBad v hvS₀ hvNotQ₀) + 1 := by
          dsimp only [witN]; exact dite_eq_left hex
        have hLt : Classical.choose (hBad v hvS₀ hvNotQ₀) < B := by omega
        exact Classical.choose_spec (hBad v hvS₀ hvNotQ₀)
          (hvAll ⟨Classical.choose (hBad v hvS₀ hvNotQ₀), hLt⟩)
    let N0Of (n : Fin B) : ℕ := Classical.choose (Classical.choose_spec (hGoodAt n.val)).2
    let M : ℕ := max N (Finset.univ.sup N0Of)
    have hDensStep : rndDensity Q₀ N ≥ rndDensity QFin M := by
      have h1 : rndDensity Q₀ N = rndDensity QFin N := by unfold rndDensity; rw [hLvlEq]
      rw [h1]; exact rndDensity_antitone hQFinTree (le_max_left _ _)
    have hComplSub : rndLevelSet S₀ M \ rndLevelSet QFin M ⊆
        Finset.univ.biUnion fun n : Fin B => rndLevelSet S₀ M \ rndLevelSet (Un n.val) M := by
      intro v hv
      obtain ⟨hvS₀, hvNotQF⟩ := Finset.mem_sdiff.mp hv
      have hNotAll : ¬ ∀ n : Fin B, rndOfFinBool.{u} v ∈ Un n.val := fun h =>
        hvNotQF (mem_rndLevelSet.mpr (ZFSet.mem_sep.mpr ⟨mem_rndLevelSet.mp hvS₀, h⟩))
      push Not at hNotAll
      obtain ⟨n, hn⟩ := hNotAll
      exact Finset.mem_biUnion.mpr ⟨n, Finset.mem_univ n,
        Finset.mem_sdiff.mpr ⟨hvS₀, fun h => hn (mem_rndLevelSet.mp h)⟩⟩
    have hSubQF : rndLevelSet QFin M ⊆ rndLevelSet S₀ M := fun v hv =>
      mem_rndLevelSet.mpr (ZFSet.mem_sep.mp (mem_rndLevelSet.mp hv)).1
    have hCardB : (rndLevelSet S₀ M).card ≤ (rndLevelSet QFin M).card +
        ∑ n : Fin B, (rndLevelSet S₀ M \ rndLevelSet (Un n.val) M).card := by
      have h1 := Finset.card_sdiff_add_card_eq_card hSubQF
      have h2 := le_trans (Finset.card_le_card hComplSub) Finset.card_biUnion_le
      omega
    have h2Pos : (0 : ℝ) < (2 : ℝ) ^ M := by positivity
    have hCast : ((rndLevelSet S₀ M).card : ℝ) ≤ ((rndLevelSet QFin M).card : ℝ) +
        ∑ n : Fin B, ((rndLevelSet S₀ M \ rndLevelSet (Un n.val) M).card : ℝ) := by
      have hC := (Nat.cast_le (α := ℝ)).mpr hCardB
      push_cast at hC; exact hC
    have hDiv := div_le_div_of_nonneg_right hCast h2Pos.le
    rw [add_div, Finset.sum_div] at hDiv
    have hSumBound : ∑ n : Fin B,
          ((rndLevelSet S₀ M \ rndLevelSet (Un n.val) M).card : ℝ) / (2 : ℝ) ^ M ≤
        1 / (2 * ((K : ℝ) + 1)) := by
      calc ∑ n : Fin B, ((rndLevelSet S₀ M \ rndLevelSet (Un n.val) M).card : ℝ) / (2 : ℝ) ^ M
          = ∑ n : Fin B, (rndDensity S₀ M - rndDensity (Un n.val) M) := by
            refine Finset.sum_congr rfl fun n _ => ?_
            obtain ⟨jn, hjnEq, _⟩ := hGoodAt n.val
            have hSubN : rndLevelSet (Un n.val) M ⊆ rndLevelSet S₀ M := fun v hv => by
              have hvU : rndOfFinBool.{u} v ∈
                  apply UMap (ZFSet.pair (zfNat.{u} n.val) (zfNat.{u} jn)) := by
                have hv0 := mem_rndLevelSet.mp hv
                change rndOfFinBool.{u} v ∈
                  apply UMap (ZFSet.pair (zfNat.{u} n.val) (apply jFun (zfNat.{u} n.val))) at hv0
                rwa [hjnEq] at hv0
              exact mem_rndLevelSet.mpr (hUSub n.val jn hvU)
            have hAdd : ((rndLevelSet S₀ M \ rndLevelSet (Un n.val) M).card : ℝ) +
                ((rndLevelSet (Un n.val) M).card : ℝ) = ((rndLevelSet S₀ M).card : ℝ) := by
              exact_mod_cast Finset.card_sdiff_add_card_eq_card hSubN
            unfold rndDensity; rw [← sub_div]; congr 1; linarith
        _ ≤ ∑ n : Fin B, 1 / ((4 * ((K : ℝ) + 1)) * (2 : ℝ) ^ n.val) := by
            refine Finset.sum_le_sum fun n _ => ?_
            have hSpec := Classical.choose_spec (Classical.choose_spec (hGoodAt n.val)).2
            have hjnEq := (Classical.choose_spec (hGoodAt n.val)).1
            have hGe : N0Of n ≤ M := le_trans (Finset.le_sup (Finset.mem_univ n)) (le_max_right _ _)
            have h1 := hSpec M hGe
            change rndDensity S₀ M -
              rndDensity (apply UMap (ZFSet.pair (zfNat.{u} n.val)
                (apply jFun (zfNat.{u} n.val)))) M ≤ _
            rw [hjnEq]; exact h1
        _ = (1 / (4 * ((K : ℝ) + 1))) * ∑ n ∈ Finset.range B, (1 : ℝ) / (2 : ℝ) ^ n := by
            rw [Fin.sum_univ_eq_sum_range (fun n => 1 / ((4 * ((K : ℝ) + 1)) * (2 : ℝ) ^ n)),
              Finset.mul_sum]
            refine Finset.sum_congr rfl fun n _ => by
              rw [one_div, one_div, one_div, mul_inv]
        _ ≤ (1 / (4 * ((K : ℝ) + 1))) * 2 := by
            have : (0 : ℝ) < 1 / (4 * ((K : ℝ) + 1)) := by positivity
            nlinarith [rnd_geom_sum_lt_two B]
        _ = 1 / (2 * ((K : ℝ) + 1)) := by
            have : (0 : ℝ) < (K : ℝ) + 1 := by positivity
            field_simp; ring
    have hS₀M_ge := le_trans hS₀Meas (rndMeas_le_density S₀ M)
    have hDensQFin : rndDensity S₀ M ≤ rndDensity QFin M + 1 / (2 * ((K : ℝ) + 1)) := by
      unfold rndDensity; linarith
    have hHalfK : (1 : ℝ) / ((K : ℝ) + 1) - 1 / (2 * ((K : ℝ) + 1)) = 1 / (2 * ((K : ℝ) + 1)) := by
      have : (0 : ℝ) < (K : ℝ) + 1 := by positivity
      field_simp; ring
    linarith
  exact ⟨jFun, hjFunO, Q₀, hQ₀M, hQ₀Tree, ZFSet.sep_subset, hQ₀Meas, hQ₀SubU⟩

/-- Some function `UMap : (ω × ω) → 𝒫^M(rndBinSeqs)` in `M` assigns to `(n, j)` the set of the
`s ∈ S₀` which lie in `pullMap(t)` for some `t ∈ F(n, m)` with `m < j` and `g(t) < j`. -/
theorem rnd_build_UMap {κ F S₀ g pullMap : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hFFuns : F ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ)))
    (hS₀M : S₀ ∈ M) (hS₀Sub : S₀ ⊆ rndBinSeqs.{u})
    (hgM : g ∈ M) (hgInj : IsInjection (ZFSet.sUnion (ran F)) ZFSet.omega.{u} g)
    (hPullMapFuns : pullMap ∈ TransitiveModel.funsIn M (ZFSet.sUnion (ran F))
      (TransitiveModel.powersetIn M rndBinSeqs.{u})) :
    ∃ UMap ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (TransitiveModel.powersetIn M rndBinSeqs.{u}),
      ∀ (n j : ℕ) (s : ZFSet.{u}),
        s ∈ apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) ↔
          s ∈ S₀ ∧ ∃ m ∈ zfNat.{u} j, ∃ t ∈ apply F (ZFSet.pair (zfNat.{u} n) m),
            apply g t ∈ zfNat.{u} j ∧ s ∈ apply pullMap t := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  have hWWProdM : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M := TransitiveModel.prod_mem hW hW
  let poset := randomPoset M κ hκM hωκ
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn hWWProdM (antichainsIn_mem poset)).mp hFFuns
  have hRanFM : ran F ∈ M := ran_mem hFM
  have hPAllM : ZFSet.sUnion (ran F) ∈ M := TransitiveModel.sUnion_mem hRanFM
  obtain ⟨hPullMapM, hPullMapFunc⟩ := (TransitiveModel.mem_funsIn hPAllM hPowBM).mp hPullMapFuns
  let USet (n j : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun s => ∃ m ∈ j, ∃ q ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      q = ZFSet.pair n m ∧ ∃ A ∈ ran F, ZFSet.pair q A ∈ F ∧
      ∃ t ∈ A, ∃ k ∈ j, ZFSet.pair t k ∈ g ∧
      ∃ St ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair t St ∈ pullMap ∧ s ∈ St) S₀
  let UMap := ZFSet.sep (fun pr => ∃ p ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
    ∃ S ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, pr = ZFSet.pair p S ∧
    ∃ n ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, p = ZFSet.pair n j ∧
    (∀ s ∈ S, s ∈ S₀ ∧ ∃ m ∈ j, ∃ q ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      q = ZFSet.pair n m ∧ ∃ A ∈ ran F, ZFSet.pair q A ∈ F ∧
      ∃ t ∈ A, ∃ k ∈ j, ZFSet.pair t k ∈ g ∧
      ∃ St ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair t St ∈ pullMap ∧ s ∈ St) ∧
    (∀ s ∈ S₀, (∃ m ∈ j, ∃ q ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      q = ZFSet.pair n m ∧ ∃ A ∈ ran F, ZFSet.pair q A ∈ F ∧
      ∃ t ∈ A, ∃ k ∈ j, ZFSet.pair t k ∈ g ∧
      ∃ St ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair t St ∈ pullMap ∧ s ∈ St) →
      s ∈ S)) (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
        (TransitiveModel.powersetIn M rndBinSeqs.{u}))
  have hInU : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∃ m ∈ σ 1, ∃ q ∈ σ 3, q = ZFSet.pair (σ 2) m ∧ ∃ A ∈ σ 4, ZFSet.pair q A ∈ σ 5 ∧
        ∃ t ∈ A, ∃ k ∈ σ 1, ZFSet.pair t k ∈ σ 6 ∧
        ∃ St ∈ σ 7, ZFSet.pair t St ∈ σ 8 ∧ σ 0 ∈ St) :=
    PureDelta0.bex 1 (PureDelta0.bex 4 ((PureDelta0.isPair 4 1 0).and
      (PureDelta0.bex 6 ((PureDelta0.pair_mem 1 0 8).and
        (PureDelta0.bex 0 (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 11).and
          (PureDelta0.bex 12 ((PureDelta0.pair_mem 2 0 14).and (PureDelta0.mem 6 0))))))))))
  have hUSetM : ∀ n ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, USet n j ∈ M := by
    intro n hn j hj
    have hnM := TransitiveModel.trans hW hn
    have hjM := TransitiveModel.trans hW hj
    have hD1 := hInU.toDefinable1 (M := M)
      [j, n, ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, ran F, F, g,
        TransitiveModel.powersetIn M rndBinSeqs.{u}, pullMap]
      (by simp [hjM, hnM, hWWProdM, hRanFM, hFM, hgM, hPowBM, hPullMapM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hS₀M
  have hUMapM : UMap ∈ M := by
    let shU : ℕ → ℕ := fun i => match i with
      | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 6 | 4 => 10 | 5 => 11 | 6 => 12 | 7 => 7 | _ => 13
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair p S ∧
          ∃ n ∈ ρ 3, ∃ j ∈ ρ 3, p = ZFSet.pair n j ∧
          (∀ s ∈ S, s ∈ ρ 4 ∧ ∃ m ∈ j, ∃ q ∈ ρ 1, q = ZFSet.pair n m ∧
            ∃ A ∈ ρ 5, ZFSet.pair q A ∈ ρ 6 ∧ ∃ t ∈ A, ∃ k ∈ j, ZFSet.pair t k ∈ ρ 7 ∧
            ∃ St ∈ ρ 2, ZFSet.pair t St ∈ ρ 8 ∧ s ∈ St) ∧
          (∀ s ∈ ρ 4, (∃ m ∈ j, ∃ q ∈ ρ 1, q = ZFSet.pair n m ∧
            ∃ A ∈ ρ 5, ZFSet.pair q A ∈ ρ 6 ∧ ∃ t ∈ A, ∃ k ∈ j, ZFSet.pair t k ∈ ρ 7 ∧
            ∃ St ∈ ρ 2, ZFSet.pair t St ∈ ρ 8 ∧ s ∈ St) → s ∈ S)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 6 ((PureDelta0.isPair 1 0 3).and
          ((PureDelta0.ball 2 ((PureDelta0.mem 0 9).and (hInU.reindex shU))).and
            (PureDelta0.ball 8 ((hInU.reindex shU).imp (PureDelta0.mem 0 3)))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, TransitiveModel.powersetIn M rndBinSeqs.{u},
        ZFSet.omega.{u}, S₀, ran F, F, g, pullMap]
      (by simp [hWWProdM, hPowBM, hW, hS₀M, hRanFM, hFM, hgM, hPullMapM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hWWProdM hPowBM)
  have hUMapFunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (TransitiveModel.powersetIn M rndBinSeqs.{u}) UMap := by
    refine ⟨ZFSet.sep_subset, fun p hp => ?_⟩
    obtain ⟨n, hn, j, hj, rfl⟩ := ZFSet.mem_prod.mp hp
    have hUPow : USet n j ∈ TransitiveModel.powersetIn M rndBinSeqs.{u} :=
      (TransitiveModel.mem_powersetIn hB).mpr
        ⟨hUSetM n hn j hj, fun s hs => hS₀Sub (ZFSet.mem_sep.mp hs).1⟩
    refine ⟨USet n j, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hUPow⟩,
      _, hp, USet n j, hUPow, rfl, n, hn, j, hj, rfl,
      fun s hs => ZFSet.mem_sep.mp hs, fun s hsS₀ hSpec => ZFSet.mem_sep.mpr ⟨hsS₀, hSpec⟩⟩,
      fun S' hS' => ?_⟩
    obtain ⟨_, p', _, S'', _, hpr, n', _, j', _, hpEq, h1, h2⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨hEq1, rfl⟩ := ZFSet.pair_inj.mp hpr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEq1.trans hpEq)
    exact ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr (h1 s hs),
      fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩
  refine ⟨UMap, (TransitiveModel.mem_funsIn hWWProdM hPowBM).mpr ⟨hUMapM, hUMapFunc⟩,
    fun n j s => ?_⟩
  have hAppEq : apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) =
      USet (zfNat.{u} n) (zfNat.{u} j) := by
    have hp : ZFSet.pair (zfNat.{u} n) (zfNat.{u} j) ∈
        ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega j⟩
    have hMem := pair_apply_mem (isFunction_of_isFunc hUMapFunc)
      ((dom_eq_of_isFunc hUMapFunc).symm ▸ hp)
    obtain ⟨_, p', _, S, _, hpr, n', _, j', _, hpEq, h1, h2⟩ := ZFSet.mem_sep.mp hMem
    obtain ⟨hEq1, hEq2⟩ := ZFSet.pair_inj.mp hpr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEq1.trans hpEq)
    rw [hEq2]
    exact ZFSet.ext fun x => ⟨fun hx => ZFSet.mem_sep.mpr (h1 x hx),
      fun hx => h2 x (ZFSet.mem_sep.mp hx).1 (ZFSet.mem_sep.mp hx).2⟩
  rw [hAppEq]
  simp only [USet, ZFSet.mem_sep]
  refine and_congr_right fun _ => ⟨?_, ?_⟩
  · rintro ⟨m, hmj, q, _, rfl, A, _, hqA, t, htA, k, hkj, htk, St, _, htSt, hsSt⟩
    have hAEq : A = apply F (ZFSet.pair (zfNat.{u} n) m) :=
      (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hqA).symm
    have hkEq : k = apply g t := (apply_eq_of_mem (isFunction_of_isFunc hgInj.1) htk).symm
    have hStEq : St = apply pullMap t :=
      (apply_eq_of_mem (isFunction_of_isFunc hPullMapFunc) htSt).symm
    exact ⟨m, hmj, t, hAEq ▸ htA, hkEq ▸ hkj, hStEq ▸ hsSt⟩
  · rintro ⟨m, hmj, t, htF, hgtj, hsP⟩
    have hmW := isOrdinal_omega.isTransitive _ (zfNat_mem_omega j) hmj
    have hqIn : ZFSet.pair (zfNat.{u} n) m ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hmW⟩
    have hqF := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hqIn)
    have htAll : t ∈ ZFSet.sUnion (ran F) :=
      ZFSet.mem_sUnion.mpr ⟨apply F (ZFSet.pair (zfNat n) m), mem_ran.mpr ⟨_, hqF⟩, htF⟩
    have htg := pair_apply_mem (isFunction_of_isFunc hgInj.1)
      ((dom_eq_of_isFunc hgInj.1).symm ▸ htAll)
    have htPull := pair_apply_mem (isFunction_of_isFunc hPullMapFunc)
      ((dom_eq_of_isFunc hPullMapFunc).symm ▸ htAll)
    exact ⟨m, hmj, _, hqIn, rfl, _, mem_ran.mpr ⟨_, hqF⟩, hqF, t, htF,
      apply g t, hgtj, htg, _, apply_mem_codomain hPullMapFunc htAll, htPull, hsP⟩

/-- Let `S₀` be the pullback of the tree of `p₀ = (e₀, T₀)`, and let `UMap(n, j)` be the part of
`S₀` covered by the pullbacks of the conditions `t ∈ F(n, m)` with `m < j` and `g(t) < j`. If every
extension of `p₀` is, for each `n`, compatible with a member of some `F(n, m)`, then for each `n`
the measures of the `UMap(n, j)` come arbitrarily close to that of `S₀`. -/
theorem rnd_um_approx {κ F e₀ T₀ e g pullMap UMap : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hp₀ : ZFSet.pair e₀ T₀ ∈ (randomPoset M κ hκM hωκ).P)
    (hCov₀ : ZFSet.omega.{u} ⊆ ran e₀)
    (heFuns : e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (heInj : IsInjection ZFSet.omega.{u} κ e) (hRan0 : ran e₀ ⊆ ran e)
    (hFFuns : F ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ)))
    (hPAllSub : ZFSet.sUnion (ran F) ⊆ (randomPoset M κ hκM hωκ).P)
    (hgInj : IsInjection (ZFSet.sUnion (ran F)) ZFSet.omega.{u} g)
    (hEachRan : ∀ t ∈ ZFSet.sUnion (ran F), ∃ et Tt, t = ZFSet.pair et Tt ∧ ran et ⊆ ran e)
    (hPullMapEq : ∀ et Tt, ZFSet.pair et Tt ∈ ZFSet.sUnion (ran F) →
      apply pullMap (ZFSet.pair et Tt) = rndPullbackTree et e Tt)
    (hS₀M : rndPullbackTree e₀ e T₀ ∈ M)
    (hS₀Pr : rndIsPrunedTree (rndPullbackTree e₀ e T₀))
    (hUMapFuns : UMap ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hUMapChar : ∀ n j : ℕ, ∀ s : ZFSet.{u},
      s ∈ apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) ↔
        s ∈ rndPullbackTree e₀ e T₀ ∧ ∃ m ∈ zfNat.{u} j,
          ∃ t ∈ apply F (ZFSet.pair (zfNat.{u} n) m),
            apply g t ∈ zfNat.{u} j ∧ s ∈ apply pullMap t)
    (hUTree : ∀ n j : ℕ, rndIsTree (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))))
    (hFail : ∀ q ∈ (randomPoset M κ hκM hωκ).P,
      (randomPoset M κ hκM hωκ).Le q (ZFSet.pair e₀ T₀) →
      ∀ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
        ∃ t ∈ apply F (ZFSet.pair n m), (randomPoset M κ hκM hωκ).Compat q t)
    (n : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ j : ℕ, rndMeas (rndPullbackTree e₀ e T₀) - ε <
      rndMeas (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))) := by
  let poset := randomPoset M κ hκM hωκ
  let S₀ := rndPullbackTree e₀ e T₀
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  have hWWProdM : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M := TransitiveModel.prod_mem hW hW
  obtain ⟨_, hFFunc⟩ := (TransitiveModel.mem_funsIn hWWProdM (antichainsIn_mem poset)).mp hFFuns
  obtain ⟨hUMapM, hUMapFunc⟩ := (TransitiveModel.mem_funsIn hWWProdM hPowBM).mp hUMapFuns
  let Un := ZFSet.sep (fun pr => ∃ j ∈ ZFSet.omega.{u},
    ∃ S ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, pr = ZFSet.pair j S ∧
    ∃ p ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      p = ZFSet.pair (zfNat.{u} n) j ∧ ZFSet.pair p S ∈ UMap)
    (ZFSet.prod ZFSet.omega.{u} (TransitiveModel.powersetIn M rndBinSeqs.{u}))
  have hUnM : Un ∈ M := by
    have hnM : zfNat.{u} n ∈ M := TransitiveModel.trans hW (zfNat_mem_omega n)
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ j ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair j S ∧
          ∃ p ∈ ρ 3, p = ZFSet.pair (ρ 4) j ∧ ZFSet.pair p S ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.isPair 7 2 0).and (PureDelta0.pair_mem 0 1 8)))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, TransitiveModel.powersetIn M rndBinSeqs.{u},
        ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, zfNat.{u} n, UMap]
      (by simp [hW, hPowBM, hWWProdM, hnM, hUMapM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hW hPowBM)
  have hUnFunc :
      ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M rndBinSeqs.{u}) Un := by
    refine ⟨ZFSet.sep_subset, fun j hj => ?_⟩
    have hp : ZFSet.pair (zfNat.{u} n) j ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hj⟩
    obtain ⟨S, hpS, hSu⟩ := hUMapFunc.2 _ hp
    have hSP := (ZFSet.pair_mem_prod.mp (hUMapFunc.1 hpS)).2
    refine ⟨S, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hSP⟩, j, hj, S, hSP, rfl,
      _, hp, rfl, hpS⟩, fun S' hS' => ?_⟩
    obtain ⟨_, j', _, S'', _, hpr, p', _, hpEq, hpS'⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr
    exact hSu S' (hpEq ▸ hpS')
  have hUnApp : ∀ j : ℕ, apply Un (zfNat.{u} j) =
      apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) := fun j => by
    have hMem := pair_apply_mem (isFunction_of_isFunc hUnFunc)
      ((dom_eq_of_isFunc hUnFunc).symm ▸ zfNat_mem_omega j)
    obtain ⟨_, j', _, S, _, hpr, p, _, hpEq, hpS⟩ := ZFSet.mem_sep.mp hMem
    obtain ⟨hEq1, hEq2⟩ := ZFSet.pair_inj.mp hpr
    rw [hEq2]
    have hPairEq : p = ZFSet.pair (zfNat.{u} n) (zfNat.{u} j) := by rw [hpEq, ← hEq1]
    exact (apply_eq_of_mem (isFunction_of_isFunc hUMapFunc) (hPairEq ▸ hpS)).symm
  have hUnFuns : Un ∈ TransitiveModel.funsIn M ZFSet.omega.{u}
      (TransitiveModel.powersetIn M rndBinSeqs.{u}) :=
    (TransitiveModel.mem_funsIn hW hPowBM).mpr ⟨hUnM, hUnFunc⟩
  have hUnMono : ∀ j : ℕ, apply Un (zfNat.{u} j) ⊆ apply Un (zfNat.{u} (j + 1)) := by
    intro j s hs
    rw [hUnApp j] at hs; rw [hUnApp (j + 1)]
    obtain ⟨hsS₀, m, hmj, t, htF, hgtj, hsP⟩ := (hUMapChar n j s).mp hs
    exact (hUMapChar n (j + 1) s).mpr ⟨hsS₀, m, ZFSet.mem_insert_of_mem _ hmj, t, htF,
      ZFSet.mem_insert_of_mem _ hgtj, hsP⟩
  have hUnDense : ∀ R ∈ M, rndIsPrunedTree R → R ⊆ S₀ → 0 < rndMeas R →
      ∃ j : ℕ, 0 < rndMeas (R ∩ apply Un (zfNat.{u} j)) := by
    intro R hRM hRPr hRSub hRPos
    have hRP : ZFSet.pair e R ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
      ⟨e, heFuns, R, (TransitiveModel.mem_powersetIn hB).mpr ⟨hRM, hRPr.1.1⟩,
        rfl, heInj, fun x hx => hRan0 (hCov₀ hx), hRPr, hRPos⟩
    have hRLe : poset.Le (ZFSet.pair e R) (ZFSet.pair e₀ T₀) :=
      (randomPoset_le_iff hκM hωκ).mpr ⟨hRP, hp₀, hRan0, hRSub⟩
    obtain ⟨mW, hmW, t, htF, hCompat⟩ :=
      hFail (ZFSet.pair e R) hRP hRLe (zfNat n) (zfNat_mem_omega n)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmW
    have hqIn : ZFSet.pair (zfNat.{u} n) (zfNat.{u} m) ∈
        ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega m⟩
    have hqF := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ hqIn)
    have htAll : t ∈ ZFSet.sUnion (ran F) :=
      ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, hqF⟩, htF⟩
    obtain ⟨et, Tt, rfl, hetRan⟩ := hEachRan t htAll
    have hInterPos : 0 < rndMeas (R ∩ rndPullbackTree et e Tt) := by
      have hC := (randomPoset_compat_iff hκM hωκ hRP (hPAllSub htAll) heFuns heInj
        (fun _ h => h) hetRan).mp hCompat
      rwa [rndPullbackTree_self heInj hRPr] at hC
    obtain ⟨kv, hkv⟩ := mem_omega_iff.mp (apply_mem_codomain hgInj.1 htAll)
    let j := max m kv + 1
    refine ⟨j, lt_of_lt_of_le hInterPos (rndMeas_mono fun s hs => ?_)⟩
    obtain ⟨hsR, hsP⟩ := ZFSet.mem_inter.mp hs
    rw [hUnApp j]
    refine ZFSet.mem_inter.mpr ⟨hsR, (hUMapChar n j s).mpr ⟨hRSub hsR, zfNat m,
      zfNat_mem_iff.mpr (by omega), ZFSet.pair et Tt, htF,
      by rw [hkv]; exact zfNat_mem_iff.mpr (by omega),
      by rw [hPullMapEq et Tt htAll]; exact hsP⟩⟩
  obtain ⟨j, hj⟩ := rnd_tree_exhaustion_approx hS₀M hS₀Pr hUnFuns
    (fun j => hUnApp j ▸ hUTree n j) hUnMono hUnDense hε
  exact ⟨j, hUnApp j ▸ hj⟩

end RandomForcingTrees

end TopologyByExample.Forcing
