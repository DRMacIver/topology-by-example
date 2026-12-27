/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.Layer026
import TopologyByExample.Forcing.Sequence.Binary

/-!
# Codes for unions of countably many closed sets

A set `c` of pairs of a number and a finite binary sequence codes a union of countably many closed
subsets of Cantor space, one for each row of `c`. Every such union in a model is coded in
this way. So an uncountable `Q`-set gives an injection of the subsets of `ω₁` into the reals.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The point `x` belongs to the union of the closed sets with trees the rows of `c`. -/
@[expose] def InRows (c x : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, ∀ s ∈ rndBinSeqs, s ⊆ x → ZFSet.pair n s ∈ c

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A union of countably many closed sets has a code. -/
theorem exists_rows {ℱ : ZFSet.{u}} (hℱ : ℱ ∈ M) (hc : IsCountableIn M ℱ) :
    ∃ c ∈ M, c ⊆ ZFSet.prod ZFSet.omega rndBinSeqs ∧
      ∀ x, (∃ T ∈ ℱ, InTreeBody x T) ↔ InRows c x := by
  obtain ⟨j, hj, hji⟩ := hc
  let R (n s : ZFSet.{u}) := ∃ T ∈ ℱ, ZFSet.pair T n ∈ j ∧ s ∈ T
  have hR : Definable2 M R := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
        ∃ T ∈ ρ 2, ZFSet.pair T (ρ 0) ∈ ρ 3 ∧ ρ 1 ∈ T) :=
      PureDelta0.bex 2 ((PureDelta0.pair_mem 0 1 4).and (PureDelta0.mem 2 0))
    exact (h.toDefinable2 (M := M) [ℱ, j] (by simp [hℱ, hj])).of_iff fun _ _ ↦ Iff.rfl
  let c := ZFSet.pairSep R ZFSet.omega rndBinSeqs
  have hcm (n s : ZFSet.{u}) : ZFSet.pair n s ∈ c ↔ n ∈ ZFSet.omega ∧ s ∈ rndBinSeqs ∧ R n s := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨n, ha, s, hb, rfl, h⟩⟩
  refine ⟨c, pairSep_mem hR omega_mem rndBinSeqs_mem, fun z hz ↦ by
    obtain ⟨n, hn, s, hs, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hs⟩, fun x ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨T, hT, hx⟩
    obtain ⟨n, hn, -⟩ := hji.1.2 T hT
    have hnω := (ZFSet.pair_mem_prod.mp (hji.1.1 hn)).2
    exact ⟨n, hnω, fun s hs hsx ↦ (hcm n s).mpr ⟨hnω, hs, T, hT, hn, hx s hs hsx⟩⟩
  · rintro ⟨n, hn, h⟩
    have h0 : (∅ : ZFSet.{u}) ∈ rndBinSeqs.{u} := empty_mem_rndBinSeqs
    obtain ⟨-, -, T, hT, hTn, -⟩ := (hcm n ∅).mp (h ∅ h0 (ZFSet.empty_subset x))
    refine ⟨T, hT, fun s hs hsx ↦ ?_⟩
    obtain ⟨-, -, U, hU, hUn, hsU⟩ := (hcm n s).mp (h s hs hsx)
    exact hji.2 T hT U hU n hn hTn hUn ▸ hsU

/-- An uncountable `Q`-set of reals makes `2^ℵ₁ = 𝔠`. -/
theorem ExistsQSetIn.powerAleph1EqContinuumIn (h : ExistsQSetIn M) :
    PowerAleph1EqContinuumIn M := by
  obtain ⟨X, hX, hXu, hXC, hQ⟩ := h
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hP := powersetIn_mem h1
  have hWB := prod_mem hW (rndBinSeqs_mem (M := M))
  have hPB := powersetIn_mem hWB
  obtain ⟨j, hj, hji⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hX hXu
  have hjf := isFunction_of_isFunc hji.1
  let R (A c : ZFSet.{u}) := ∀ ξ ∈ aleph1In M, ∀ x ∈ X, ZFSet.pair ξ x ∈ j → (ξ ∈ A ↔ InRows c x)
  have hR : Definable2 M R := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ ξ ∈ ρ 2, ∀ x ∈ ρ 3, ZFSet.pair ξ x ∈ ρ 4 →
        (ξ ∈ ρ 0 ↔ ∃ n ∈ ρ 5, ∀ s ∈ ρ 6, s ⊆ x → ZFSet.pair n s ∈ ρ 1)) :=
      PureDelta0.ball 2 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 6).imp
        ((PureDelta0.mem 1 2).iff (PureDelta0.bex 7 (PureDelta0.ball 9
          ((PureDelta0.subset 0 2).imp (PureDelta0.pair_mem 1 0 5)))))))
    exact (h.toDefinable2 (M := M) [aleph1In M, X, j, ZFSet.omega, rndBinSeqs]
      (by simp [h1, hX, hj, hW, rndBinSeqs_mem (M := M)])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨g, hg, hgf, hgs⟩ := Singular.select_rel hP hPB hR fun A hA ↦ by
    have hAm := (mem_powersetIn h1).mp hA
    have hB : ZFSet.sep (fun x ↦ ∃ ξ ∈ A, ZFSet.pair ξ x ∈ j) X ∈ M := by
      have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ ξ ∈ ρ 1, ZFSet.pair ξ (ρ 0) ∈ ρ 2) :=
        PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
      exact sep_mem_of_definable ((h.toDefinable1 (M := M) [A, j]
        (by simp [hAm.1, hj])).of_iff fun _ _ ↦ Iff.rfl) hX
    obtain ⟨ℱ, hℱ, hc, h⟩ := hQ _ hB ZFSet.sep_subset
    obtain ⟨c, hcM, hcs, hrow⟩ := exists_rows hℱ hc
    refine ⟨c, (mem_powersetIn hWB).mpr ⟨hcM, hcs⟩, fun ξ hξ x hx hξx ↦
      Iff.trans ?_ ((h x hx).trans (hrow x))⟩
    rw [ZFSet.mem_sep]
    exact ⟨fun hA ↦ ⟨hx, ξ, hA, hξx⟩, fun ⟨_, η, hη, hηx⟩ ↦
      hji.2 η (hAm.2 hη) ξ hξ x hx hηx hξx ▸ hη⟩
  refine hasInjectionIn_trans hP hPB (powersetIn_mem hW)
    ⟨g, hg, hgf, fun A hA B hB c _ hAc hBc ↦ ?_⟩
    (hasInjectionIn_powersetIn_of_hasInjectionIn hWB hW
      (isCountableIn_prod hW rndBinSeqs_mem isCountableIn_omega isCountableIn_rndBinSeqs))
  have hAs := ((mem_powersetIn h1).mp hA).2
  have hBs := ((mem_powersetIn h1).mp hB).2
  have key (ξ : ZFSet.{u}) (hξ : ξ ∈ aleph1In M) : ξ ∈ A ↔ ξ ∈ B := by
    obtain ⟨x, hx, -⟩ := hji.1.2 ξ hξ
    have hxX := (ZFSet.pair_mem_prod.mp (hji.1.1 hx)).2
    exact (hgs A c hAc ξ hξ x hxX hx).trans (hgs B c hBc ξ hξ x hxX hx).symm
  exact ZFSet.ext fun ξ ↦ ⟨fun h ↦ (key ξ (hAs h)).mp h, fun h ↦ (key ξ (hBs h)).mpr h⟩

end TopologyByExample.Forcing
