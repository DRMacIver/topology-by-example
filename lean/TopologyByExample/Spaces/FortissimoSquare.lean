/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChoquetWinningStrategies
public import TopologyByExample.Theorems.SparseTwin046
public import TopologyByExample.Spaces.FortissimoSquareObstruction
public import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Operators.CoreProductTransfers
import all TopologyByExample.Theorems.ChoquetWinningStrategies
import all TopologyByExample.Theorems.CoverGames

/-!
# Winning the Rothberger game on a product

Covering the pair of distinguished points leaves at most countably many
rows and columns. On each such slice, covering its own distinguished point
leaves at most countably many points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

namespace CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem winnable_countable_cover {S : Set X} {C : Set (Set X)}
    (hc : C.Countable) (hw : ∀ T ∈ C, Winnable .one T) (hs : S ⊆ ⋃₀ C) :
    Winnable .one S := by
  rcases C.eq_empty_or_nonempty with rfl | h
  · rw [sUnion_empty, subset_empty_iff] at hs
    rw [hs]
    exact winnable_empty
  obtain ⟨f, rfl⟩ := hc.exists_eq_range h
  rw [sUnion_range] at hs
  exact winnable_union (C := f) (fun i ↦ hw _ (mem_range_self i)) fun x hx ↦
    mem_iUnion.mp (hs hx)

private theorem winnable_countable {S : Set X} (hs : S.Countable) : Winnable .one S := by
  refine winnable_countable_cover (hs.image fun x ↦ {x}) ?_
    (fun x hx ↦ mem_sUnion.mpr ⟨{x}, mem_image_of_mem _ hx, rfl⟩)
  rintro _ ⟨x, -, rfl⟩
  refine winnable_step fun U hu ↦ ?_
  obtain ⟨u, hu, hx⟩ := pick x U hu
  refine ⟨{u}, singleton_subset_iff.mpr hu, ⟨_, rfl⟩, ?_⟩
  rw [sUnion_singleton, sdiff_eq_empty.mpr (singleton_subset_iff.mpr hx)]
  exact winnable_empty

private theorem winnable_slice (p : X) (hp : ∀ u : Set X, IsOpen u → p ∈ u → uᶜ.Countable)
    {f : X → Y} (hf : Continuous f) : Winnable .one (range f) := by
  refine winnable_step fun U hu ↦ ?_
  obtain ⟨u, hv, hx⟩ := pick (f p) U hu
  refine ⟨{u}, singleton_subset_iff.mpr hv, ⟨_, rfl⟩, winnable_countable ?_⟩
  rw [sUnion_singleton]
  apply ((hp _ ((hu.2.1 _ hv).preimage hf) hx).image f).mono
  rintro _ ⟨⟨x, rfl⟩, hn⟩
  exact ⟨x, hn, rfl⟩

/-- TWO wins Rothberger on the product if each factor has a point
with cocountable neighbourhoods. -/
theorem strategic_prod_of_cocountable (p : X) (q : Y)
    (hp : ∀ u : Set X, IsOpen u → p ∈ u → uᶜ.Countable)
    (hq : ∀ v : Set Y, IsOpen v → q ∈ v → vᶜ.Countable) :
    Wins .point .one .history (X × Y) := by
  suffices h : Winnable .one (univ : Set (X × Y)) by
    obtain ⟨F, hf, hwin⟩ := h
    refine ⟨F, hf, fun V hv ↦ ⟨(hwin V hv).1, ?_⟩⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := (hwin V hv).2 x trivial
    obtain ⟨u, hum, hxu⟩ := mem_sUnion.mp hn
    exact ⟨u, mem_iUnion.mpr ⟨n, hum⟩, singleton_subset_iff.mpr hxu⟩
  refine winnable_step fun U hu ↦ ?_
  obtain ⟨u, hv, hx⟩ := pick (p, q) U hu
  obtain ⟨A, B, ha, hb, hpA, hqB, hsub⟩ := isOpen_prod_iff.mp (hu.2.1 _ hv) p q hx
  refine ⟨{u}, singleton_subset_iff.mpr hv, ⟨_, rfl⟩, ?_⟩
  let row (x : X) := range fun y : Y ↦ (x, y)
  let col (y : Y) := range fun x : X ↦ (x, y)
  refine winnable_countable_cover (((hp A ha hpA).image row).union
    ((hq B hb hqB).image col)) ?_ ?_
  · rintro _ (⟨x, -, rfl⟩ | ⟨y, -, rfl⟩)
    · exact winnable_slice q hq (continuous_const.prodMk continuous_id)
    · exact winnable_slice p hp (continuous_id.prodMk continuous_const)
  rw [sUnion_singleton]
  rintro ⟨x, y⟩ ⟨-, hn⟩
  by_cases ha : x ∈ A
  · have hb : y ∈ Bᶜ := fun hy ↦ hn (hsub ⟨ha, hy⟩)
    exact mem_sUnion.mpr ⟨col y, Or.inr (mem_image_of_mem col hb), x, rfl⟩
  exact mem_sUnion.mpr ⟨row x, Or.inl ⟨x, ha, rfl⟩, y, rfl⟩

end CoverGames

namespace FortissimoSquare

open CoverGames

private theorem countable_compl {X : Type*} (u : Set (Fortissimo X)) (hu : IsOpen u)
    (hp : Fortissimo.point ∈ u) : uᶜ.Countable := by
  rw [← Fortissimo.image_some_preimage_some (s := uᶜ) (not_not.mpr hp)]
  exact (Fortissimo.isOpen_iff.mp hu hp).image _

/-- TWO has a winning Rothberger strategy on the square. -/
theorem strategic : Wins .point .one .history (Fortissimo OmegaOne × Fortissimo OmegaOne) :=
  strategic_prod_of_cocountable Fortissimo.point Fortissimo.point countable_compl countable_compl

/-- TWO also wins the compact-cover Rothberger game on the square. -/
theorem strategicK : Wins .compact .one .history (Fortissimo OmegaOne × Fortissimo OmegaOne) := by
  let : AnticompactSpace (Fortissimo OmegaOne × Fortissimo OmegaOne) :=
    CoreProductTransfers.anticompactSpace_prod
  exact strategicK_of_anticompact strategic

/-- The square separates each of four full-history games from 2-Markov Menger. -/
theorem separation :
    let S := Fortissimo OmegaOne × Fortissimo OmegaOne
    Wins .point .one .history S ∧ Wins .point .fin .history S ∧
    Wins .compact .one .history S ∧ Wins .compact .fin .history S ∧
    ¬ Wins .point .fin .two S :=
  ⟨strategic, strategic.finite, strategicK, strategicK.finite, not_twoMarkov⟩

end FortissimoSquare

end TopologyByExample
