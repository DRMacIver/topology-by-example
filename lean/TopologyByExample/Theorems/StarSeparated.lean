/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarCovering
public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace
public import TopologyByExample.Theorems.CountableSpread
public import Mathlib.Topology.Compactness.CountablyCompact
import Mathlib.Tactic.TypeStar

/-!
# Maximal separated sets for an open cover

A maximal set meeting each member of a cover in at most one point
has full star. The set is discrete and, with T₁ separation, closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarCover

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] {b : ClosureCoverSize}

variable {𝒰 : Set (Set X)} {D : Set X}

omit [TopologicalSpace X] in
/-- A cover admits a set with full star meeting each cover member in at most one point. -/
theorem exists_separated_star (hc : ⋃₀ 𝒰 = univ) :
    ∃ D : Set X, (∀ U ∈ 𝒰, (D ∩ U).Subsingleton) ∧ star D 𝒰 = univ := by
  let G : Set (Set X) := {D | ∀ U ∈ 𝒰, (D ∩ U).Subsingleton}
  have hub (c : Set (Set X)) (hc : c ⊆ G) (ht : IsChain (· ⊆ ·) c) : ⋃₀ c ∈ G := by
    intro U hu x hx y hy
    obtain ⟨A, ha, hxa⟩ := mem_sUnion.mp hx.1
    obtain ⟨B, hb, hyb⟩ := mem_sUnion.mp hy.1
    obtain ⟨C, hC, hac, hbc⟩ := ht.directedOn A ha B hb
    exact hc hC U hu ⟨hac hxa, hx.2⟩ ⟨hbc hyb, hy.2⟩
  obtain ⟨D, hD⟩ := zorn_subset G fun c hc ht ↦
    ⟨⋃₀ c, hub c hc ht, fun _ h ↦ subset_sUnion_of_mem h⟩
  refine ⟨D, hD.prop, eq_univ_of_forall fun x ↦ ?_⟩
  by_contra hn
  have hi : insert x D ∈ G := by
    intro U hu y hy z hz
    rcases hy with ⟨rfl | hy, hy'⟩ <;> rcases hz with ⟨rfl | hz, hz'⟩
    · rfl
    · exact (hn (mem_star.mpr ⟨U, hu, hy', _, hz, hz'⟩)).elim
    · exact (hn (mem_star.mpr ⟨U, hu, hz', _, hy, hy'⟩)).elim
    exact hD.prop U hu ⟨hy, hy'⟩ ⟨hz, hz'⟩
  have hm := hD.2 hi (subset_insert _ _) (mem_insert x D)
  obtain ⟨U, hu, hx⟩ := covered hc x
  exact hn (mem_star.mpr ⟨_, hu, hx, x, hm, hx⟩)

/-- Separation by the cover makes the selected set discrete. -/
theorem separated_isDiscrete (ho : ∀ U ∈ 𝒰, IsOpen U) (hc : ⋃₀ 𝒰 = univ)
    (hd : ∀ U ∈ 𝒰, (D ∩ U).Subsingleton) : IsDiscrete D := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  intro x hx
  obtain ⟨U, hu, hm⟩ := covered hc x
  exact ⟨U, ho _ hu, subset_antisymm (fun _ hy ↦ hd U hu ⟨hy.2, hy.1⟩ ⟨hx, hm⟩)
    (singleton_subset_iff.mpr ⟨hm, hx⟩)⟩

/-- In a T₁ space, a set separated by the cover is also closed. -/
theorem separated_isClosed [T1Space X] (ho : ∀ U ∈ 𝒰, IsOpen U) (hc : ⋃₀ 𝒰 = univ)
    (hd : ∀ U ∈ 𝒰, (D ∩ U).Subsingleton) : IsClosed D := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨U, hu, hm⟩ := covered hc x
  by_cases hi : (D ∩ U).Nonempty
  · obtain ⟨y, hy, hy'⟩ := hi
    have hn : x ∈ ({y}ᶜ : Set X) := fun he ↦ hx ((show x = y from he).symm ▸ hy)
    refine mem_of_superset (inter_mem ((ho _ hu).mem_nhds hm)
      (isClosed_singleton.isOpen_compl.mem_nhds hn)) ?_
    exact fun _ hz hm' ↦ hz.2 (hd U hu ⟨hm', hz.1⟩ ⟨hy, hy'⟩)
  exact mem_of_superset ((ho _ hu).mem_nhds hm) fun _ hy hy' ↦ hi ⟨_, hy', hy⟩

/-- If all discrete subspaces are finite, a separated star selection is finite. -/
theorem StronglyStarCompact.of_noInfiniteDiscreteSubspace [NoInfiniteDiscreteSubspace X] :
    StronglyStarCompact X := by
  intro 𝒰 ho hc
  obtain ⟨D, hd, he⟩ := exists_separated_star hc
  exact ⟨D, NoInfiniteDiscreteSubspace.out _ (separated_isDiscrete ho hc hd), he⟩

/-- Countable spread gives countable point selections without separation assumptions. -/
theorem StronglyStarLindelof.of_countableSpread [CountableSpread X] :
    StronglyStarLindelof X := by
  intro 𝒰 ho hc
  obtain ⟨D, hd, he⟩ := exists_separated_star hc
  exact ⟨D, CountableSpread.out _ (separated_isDiscrete ho hc hd), he⟩

/-- A sequence in a set separated by the cover cannot be both injective and clustering. -/
theorem separated_finite [CountablyCompactSpace X] (ho : ∀ U ∈ 𝒰, IsOpen U)
    (hc : ⋃₀ 𝒰 = univ) (hd : ∀ U ∈ 𝒰, (D ∩ U).Subsingleton) : D.Finite := by
  by_contra hi
  let e := Set.Infinite.natEmbedding D hi
  let u (n : ℕ) := (e n).val
  have hu : Function.Injective u := Subtype.val_injective.comp e.injective
  obtain ⟨x, -, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt u
    (Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨U, hU, hm⟩ := covered hc x
  have hf := mapClusterPt_iff_frequently.mp hx U ((ho _ hU).mem_nhds hm)
  obtain ⟨n, hn⟩ := hf.exists
  obtain ⟨m, hnm, hm'⟩ := frequently_atTop'.mp hf n
  exact hnm.ne (hu (hd _ hU ⟨(e n).property, hn⟩ ⟨(e m).property, hm'⟩))

/-- Countable compactness implies strong star-compactness. -/
theorem StronglyStarCompact.of_countablyCompact [CountablyCompactSpace X] :
    StronglyStarCompact X := by
  intro 𝒰 ho hc
  obtain ⟨D, hd, he⟩ := exists_separated_star hc
  exact ⟨D, separated_finite ho hc hd, he⟩

end TopologyByExample.StarCover
