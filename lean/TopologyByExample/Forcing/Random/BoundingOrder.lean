/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.GroundBounds
public import TopologyByExample.Forcing.Random.TreeMeasure
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Random.Bounding

/-!
# An order of trees of positive measure adds no unbounded functions

Let the members of a set `W` be labels of all pruned binary trees of positive measure in a model,
ordered by inclusion of the trees. The trees, with the identical enumeration of indices, are dense
in random forcing for the index set `ω`. So this order adds no unbounded functions
(`addsNoUnbounded_of_trees`), because random forcing adds none.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {W R Λ : ZFSet.{u}}

/-- Let the function `Λ` in the model relate the members of `W` to the pruned binary trees of
positive measure, and let `R` be the inclusion of the trees. Then `R` adds no unbounded functions.
-/
theorem addsNoUnbounded_of_trees (hW : W ∈ N) (hRW : R ⊆ ZFSet.prod W W)
    {S : ZFSet.{u} → ZFSet.{u}} (hΛ : Λ ∈ N)
    (hΛS : ∀ ζ T, ZFSet.pair ζ T ∈ Λ ↔ ζ ∈ W ∧ T = S ζ)
    (hS : ∀ ζ ∈ W, S ζ ∈ N ∧ rndIsPrunedTree (S ζ) ∧ 0 < rndMeas (S ζ))
    (hle : ∀ ζ ∈ W, ∀ ζ' ∈ W, ZFSet.pair ζ ζ' ∈ R ↔ S ζ ⊆ S ζ')
    (hsur : ∀ T ∈ N, rndIsPrunedTree T → 0 < rndMeas T → ∃ ζ ∈ W, S ζ = T) :
    AddsNoUnbounded N W R := by
  intro Y hY hYs hYd hYl ζ₀ hζ₀
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hww := prod_mem hw hw
  let P := randomPoset N ZFSet.omega hw fun _ h ↦ h
  let ι := idFunc ZFSet.omega.{u}
  have hιN : ι ∈ N := idFunc_mem hw
  have hι : IsInjection ZFSet.omega ZFSet.omega ι := rnd_idFunc_isInjection fun _ h ↦ h
  have hιr {x : ZFSet.{u}} (hx : x ∈ ZFSet.omega.{u}) : x ∈ ran ι :=
    mem_ran.mpr ⟨x, pair_mem_idFunc.mpr ⟨hx, rfl⟩⟩
  have hl {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ R) := ZFSet.pair_mem_prod.mp (hRW h)
  -- the trees as conditions of random forcing
  have hc {T : ZFSet.{u}} (hT : T ∈ N) (hp : rndIsPrunedTree T) (hm : 0 < rndMeas T) :
      ZFSet.pair ι T ∈ P.P := (mem_randomPoset_P hw _).mpr ⟨ι, (mem_funsIn hw hw).mpr ⟨hιN, hι.1⟩,
    T, (mem_powersetIn rndBinSeqs_mem).mpr ⟨hT, hp.1.1⟩, rfl, hι, fun _ ↦ hιr, hp, hm⟩
  have hcS {ζ : ZFSet.{u}} (hζ : ζ ∈ W) : ZFSet.pair ι (S ζ) ∈ P.P :=
    hc (hS ζ hζ).1 (hS ζ hζ).2.1 (hS ζ hζ).2.2
  have hcl {ζ ζ' : ZFSet.{u}} (hζ : ζ ∈ W) (hζ' : ζ' ∈ W) :
      P.Le (ZFSet.pair ι (S ζ)) (ZFSet.pair ι (S ζ')) ↔ ZFSet.pair ζ ζ' ∈ R := by
    rw [hle ζ hζ ζ' hζ']
    refine (randomPoset_le_iff hw _).trans ?_
    rw [rndPullbackTree_self hι (hS ζ' hζ').2.1]
    exact ⟨fun h ↦ h.2.2.2, fun h ↦ ⟨hcS hζ, hcS hζ', fun _ h ↦ h, h⟩⟩
  have hdense {q : ZFSet.{u}} (hq : q ∈ P.P) : ∃ ζ ∈ W, P.Le (ZFSet.pair ι (S ζ)) q := by
    obtain ⟨e, he, T, hT, rfl, hi, -, hTp, hTm⟩ := (mem_randomPoset_P hw _).mp hq
    have hr : ran e ⊆ ran ι := fun x hx ↦ by
      obtain ⟨i, h⟩ := mem_ran.mp hx
      exact hιr (ZFSet.pair_mem_prod.mp (hi.1.1 h)).2
    have hpr := rndPullbackTree_isPrunedTree hi hι hTp
    have hpos := (rndMeas_rndPullbackTree hi hι hr hTp).symm ▸ hTm
    have hTN := rndPullbackTree_mem ((mem_funsIn hw hw).mp he).1 hιN
      ((mem_powersetIn rndBinSeqs_mem).mp hT).1
    obtain ⟨ζ, hζ, he⟩ := hsur _ hTN hpr hpos
    exact ⟨ζ, hζ, he ▸ (randomPoset_le_iff hw _).mpr ⟨hc hTN hpr hpos, hq, hr, fun _ h ↦ h⟩⟩
  -- maximal antichains of conditions with a given pair
  have hPN := P.P_mem
  have hPl := P.le_mem
  have hAN := antichainsIn_mem P
  let C (i c : ZFSet.{u}) : Prop := ∃ ζ ∈ W, ∃ T ∈ ran Λ, ZFSet.pair ζ T ∈ Λ ∧ c = ZFSet.pair ι T ∧
    ZFSet.pair ζ i ∈ Y
  have hC : Definable2 N C := by zfdef
  have hCm {i c : ZFSet.{u}} : C i c ↔ ∃ ζ ∈ W, c = ZFSet.pair ι (S ζ) ∧ ZFSet.pair ζ i ∈ Y := by
    constructor
    · rintro ⟨ζ, hζ, T, -, h, hc, hY⟩
      exact ⟨ζ, hζ, ((hΛS ζ T).mp h).2 ▸ hc, hY⟩
    · rintro ⟨ζ, hζ, hc, hY⟩
      have := (hΛS ζ _).mpr ⟨hζ, rfl⟩
      exact ⟨ζ, hζ, _, mem_ran.mpr ⟨ζ, this⟩, this, hc, hY⟩
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (M := N)
    (I := ZFSet.prod ZFSet.omega ZFSet.omega) (B := antichainsIn N P)
    (P := fun i A ↦ (∀ c ∈ A, C i c) ∧ ∀ c ∈ P.P, C i c → ∃ d ∈ A, ∃ r ∈ P.P,
      ZFSet.pair r c ∈ P.le ∧ ZFSet.pair r d ∈ P.le) hww hAN (by zfdef) fun i hi ↦ by
      have hiN := trans hww hi
      obtain ⟨A, hA, hAC, hAm⟩ := exists_max_antichain_in_subset P
        (S := ZFSet.sep (C i) P.P) (sep_mem_of_definable (by zfdef) hPN) ZFSet.sep_subset
      exact ⟨A, hA, fun c hc ↦ (ZFSet.mem_sep.mp (hAC hc)).2, fun c hc hcC ↦
        hAm c (ZFSet.mem_sep.mpr ⟨hc, hcC⟩)⟩
  obtain ⟨q, hq, hq0, h⟩ := rnd_omega_omega_bounding_dense hw (fun _ h ↦ h) (hcS hζ₀)
    ((mem_funsIn hww hAN).mpr ⟨hF, hFf⟩)
  obtain ⟨θ, hθ, hθq⟩ := hdense hq
  refine ⟨θ, (hcl hθ hζ₀).mp (P.le_trans hθq hq0), ?_⟩
  rcases h with ⟨f, hf, h⟩ | ⟨n, hn, h⟩
  · refine ⟨f, hf, fun n hn ζ hζθ ↦ ?_⟩
    have hζ := (hl hζθ).1
    obtain ⟨p, hp, hpζ, v, hv, k, -, hnk, hvk, t, ht, hpt⟩ :=
      h n hn _ (hcS hζ) (P.le_trans ((hcl hζ hθ).mpr hζθ) hθq)
    obtain ⟨ζ', hζ', rfl, hY'⟩ := hCm.mp ((hFs _ (ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩)).1 t ht)
    obtain ⟨ρ, hρ, hρp⟩ := hdense hp
    refine ⟨ρ, (hcl hρ hζ).mp (P.le_trans hρp hpζ), v, ?_, hYd _ _ _
      ((hcl hρ hζ').mp (P.le_trans hρp hpt)) hY'⟩
    rwa [apply_eq_of_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp hf).2) hnk]
  · obtain ⟨ζ, hζθ, v, hv, hζY⟩ := hYl θ hθ n hn
    have hζ := (hl hζθ).1
    obtain ⟨d, hd, r, hr, h1, h2⟩ := (hFs _ (ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩)).2 _ (hcS hζ)
      (hCm.mpr ⟨ζ, hζ, rfl, hζY⟩)
    exact (h v hv d hd ⟨r, hr, P.le_trans h1 (P.le_trans ((hcl hζ hθ).mpr hζθ) hθq), h2⟩).elim

end TopologyByExample.Forcing
