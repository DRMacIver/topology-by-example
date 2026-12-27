/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.LimitStep
import TopologyByExample.Forcing.NSVTower.Amalgamation
import TopologyByExample.Forcing.NSVTower.ChainCondition
import TopologyByExample.Forcing.NSVTower.CohenTower
import TopologyByExample.Forcing.NSVTower.Conditions
import TopologyByExample.Forcing.NSVTower.Model
import TopologyByExample.Forcing.NSVTower.Product
import TopologyByExample.Forcing.NSVTower.Stabilise
import TopologyByExample.Forcing.Preservation.CCCClubs
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# The diamond principle at the stages of an iteration

If the subsets of `ω₁` in an extension have names of size `ℵ₁`, and all closed unbounded sets of the
extension contain closed unbounded sets of the ground model, then the diamond principle passes from
the ground model to the extension. This applies to the stages before `ω₂` of a finite support
iteration of ccc posets of size `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Book CccPrecaliber
open TopologyByExample.Forcing (mem_aleph1In_trans)

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N'] {P g : ZFSet.{u}}

/-- The diamond principle passes to extensions with small names and ground model clubs. -/
theorem diamondIn_up (hN : N ⊆ N') (h1 : aleph1In N' = aleph1In N) (hP : P ∈ N)
    (hPi : HasInjectionIn N P (aleph1In N)) (hg : g ∈ N') (hgP : g ⊆ P)
    (htable : ∀ C ∈ N', ∃ Y ∈ N, ∀ η ∈ aleph1In N, η ∈ C ↔ ∃ p ∈ g, ZFSet.pair p η ∈ Y)
    (hclub : ∀ C ∈ N', IsClubIn N' C → ∃ C₀ ∈ N, IsClubIn N C₀ ∧ C₀ ⊆ C) (hdia : DiamondIn N) :
    DiamondIn N' := by
  obtain ⟨D, hD, hDf, -, hDs⟩ := hdia
  have hO := aleph1In_mem (M := N)
  have hO' := hN hO
  have hP' := hN hP
  obtain ⟨b, hb, hbf, hbi⟩ := hasInjectionIn_prod_of_bounds hO isCardinalIn_aleph1In
    omega_subset_aleph1In hP hO hPi (hasInjectionIn_refl hO)
  have hPw := powersetIn_mem hO
  have hPw' := hN hPw
  have hPO := prod_mem hP hO
  have hb' := hN hb
  have hD' := hN hD
  have hDF := isFunction_of_isFunc hDf
  have hDp {δ B : ZFSet.{u}} (hδ : δ ∈ aleph1In N) : ZFSet.pair δ B ∈ D ↔ B = apply D δ :=
    ⟨fun h ↦ (apply_eq_of_mem hDF h).symm, fun h ↦ h ▸ pair_apply_mem hDF
      ((dom_eq_of_isFunc hDf).symm ▸ hδ)⟩
  -- the guess at `δ`
  let Q (δ η : ZFSet.{u}) := ∃ p ∈ g, ∃ ξ ∈ δ, ZFSet.pair (ZFSet.pair p η) ξ ∈ b ∧
    ∃ B ∈ powersetIn N (aleph1In N), ZFSet.pair δ B ∈ D ∧ ξ ∈ B
  have hQ : Definable2 N' Q := by tvdef
  have hQw := powersetIn_mem hO'
  obtain ⟨E, hE, hEf, hEs⟩ := exists_selector_of_definable (M := N') (I := aleph1In N)
    (B := powersetIn N' (aleph1In N)) (P := fun δ X ↦ X ⊆ δ ∧ ∀ η ∈ δ, η ∈ X ↔ Q δ η) hO' hQw
      (by tvdef [hQ]) fun δ hδ ↦ by
        have hδ' := trans hO' hδ
        refine ⟨ZFSet.sep (Q δ) δ, (mem_powersetIn hO').mpr
          ⟨sep_mem_of_definable (by tvdef [hQ]) hδ', fun x hx ↦
            mem_aleph1_trans (ZFSet.mem_sep.mp hx).1 hδ⟩, ZFSet.sep_subset, fun η hη ↦
              ZFSet.mem_sep.trans (and_iff_right hη)⟩
  refine ⟨E, hE, h1.symm ▸ hEf, fun δ hδ ↦ (hEs δ (h1 ▸ hδ)).1, fun X hX ↦ ⟨ZFSet.sep_subset,
    fun C hC hCc ↦ ?_⟩⟩
  obtain ⟨hXN, hXO⟩ := (mem_powersetIn (M := N') (h1.symm ▸ hO')).mp hX
  rw [h1] at hXO
  obtain ⟨Y, hY, hYm⟩ := htable X hXN
  have hY' := hN hY
  let Z := ZFSet.sep (fun ξ ↦ ∃ z ∈ ZFSet.prod P (aleph1In N), ZFSet.pair z ξ ∈ b ∧ z ∈ Y)
    (aleph1In N)
  have hZ : Z ∈ N := sep_mem_of_definable (by tvdef) hO
  obtain ⟨E', hE', hEc, hEm⟩ := exists_club_closed (M := N') (R := fun η β ↦ η ∈ X →
    ∃ p ∈ g, ZFSet.pair p η ∈ Y ∧ ZFSet.pair (ZFSet.pair p η) β ∈ b) (by tvdef) fun η hη ↦ by
      rw [h1] at hη ⊢
      by_cases h : η ∈ X
      · obtain ⟨p, hp, h2⟩ := (hYm η hη).mp h
        obtain ⟨ξ, h3, -⟩ := hbf.2 _ (ZFSet.pair_mem_prod.mpr ⟨hgP hp, hη⟩)
        exact ⟨ξ, (ZFSet.pair_mem_prod.mp (hbf.1 h3)).2, fun _ ↦ ⟨p, hp, h2, h3⟩⟩
      · exact ⟨∅, zero_mem_aleph1, fun h' ↦ (h h').elim⟩
  obtain ⟨C₀, hC₀, hC₀c, hC₀s⟩ := hclub _ (inter_mem hC hE') (isClubIn_inter hC hE' hCc hEc)
  obtain ⟨δ, h2, h3⟩ := (hDs Z ((mem_powersetIn hO).mpr ⟨hZ, ZFSet.sep_subset⟩)).2 C₀ hC₀ hC₀c
  obtain ⟨hδ, h2⟩ := ZFSet.mem_sep.mp h2
  obtain ⟨h4, h5⟩ := ZFSet.mem_inter.mp (hC₀s h3)
  refine ⟨δ, ZFSet.mem_sep.mpr ⟨h1.symm ▸ hδ, ZFSet.ext fun η ↦ ?_⟩, h4⟩
  obtain ⟨h6, h7⟩ := hEs δ hδ
  suffices ∀ η ∈ δ, Q δ η ↔ η ∈ X from
    ⟨fun h ↦ ZFSet.mem_inter.mpr ⟨(this η (h6 h)).mp ((h7 η (h6 h)).mp h), h6 h⟩, fun h ↦
      let ⟨h8, h9⟩ := ZFSet.mem_inter.mp h; (h7 η h9).mpr ((this η h9).mpr h8)⟩
  intro η hη
  have hηO := mem_aleph1_trans hη hδ
  constructor
  · rintro ⟨p, hp, ξ, hξ, h8, B, -, h9, h10⟩
    obtain rfl := (hDp hδ).mp h9
    rw [h2] at h10
    obtain ⟨hξO, z, hz, h11, h12⟩ := ZFSet.mem_sep.mp (ZFSet.mem_inter.mp h10).1
    obtain rfl := hbi z hz _ (ZFSet.pair_mem_prod.mpr ⟨hgP hp, hηO⟩) ξ hξO h11 h8
    exact (hYm η hηO).mpr ⟨p, hp, h12⟩
  · intro h8
    obtain ⟨β, hβ, -, ξ, hξ, h9⟩ := (hEm δ h5).2 η hη
    obtain ⟨p, hp, h10, h11⟩ := h9 h8
    have hξδ := mem_aleph1In_trans hδ hξ hβ
    refine ⟨p, hp, ξ, hξδ, h11, _, apply_mem_codomain hDf hδ, (hDp hδ).mpr rfl, ?_⟩
    rw [h2]
    exact ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr ⟨mem_aleph1_trans hξδ hδ, _,
      ZFSet.pair_mem_prod.mpr ⟨hgP hp, hηO⟩, h11, h10⟩, hξδ⟩

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {α : ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

/-- Closed unbounded sets of a stage contain closed unbounded sets of the ground model. -/
theorem exists_ground_club (hα : B.Index α) {C : ZFSet.{u}} (hC : C ∈ St hG hα)
    (hCc : IsClubIn (St hG hα) C) : ∃ C₀ ∈ M.carrier, IsClubIn M.carrier C₀ ∧ C₀ ⊆ C :=
  ccc_club_contains_ground_club M _ (fsIter_hasCCC M B.mem B.func α hα) (res_gen hG hα) hC hCc

/-- The diamond principle holds at all stages before the last one. -/
theorem diamondIn_stage (hα : α ∈ aleph2In M.carrier) (hdia : DiamondIn M.carrier) :
    DiamondIn (St hG (B.index_lt hα)) := by
  have hi := B.index_lt hα
  refine diamondIn_up (ground_subset hG hi) (aleph1_st hG hi) (fsDomain_mem (B.index_mem hi))
    (hasInjectionIn_fsDomain_aleph1 hα) (gs_mem hG hi) (fun p hp ↦ ((mem_gs hG hi).mp hp).2)
      (fun C hC ↦ ?_) (fun C hC hCc ↦ exists_ground_club hG hi hC hCc) hdia
  obtain ⟨E, hE, h⟩ := exists_ground_table hG hi hC
  refine ⟨E, hE, fun η hη ↦ ((h ∅).mem_iff η hη).trans (exists_congr fun p ↦ and_congr_left
    fun _ ↦ ?_)⟩
  exact (mem_gs hG hi).symm

end TopologyByExample.IndependentSplitting
