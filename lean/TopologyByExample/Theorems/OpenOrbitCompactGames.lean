/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.CompactGameSelections
public import TopologyByExample.Theorems.ParacompactRelative
import all TopologyByExample.Theorems.CompactGameBounds
import TopologyByExample.Theorems.CoverPairs
import all TopologyByExample.Theorems.StarFiniteGame
import TopologyByExample.Theorems.TinyBundle048
import Mathlib.Tactic.TypeStar

/-!
# Open orbits and compact selections

Countable π-character gives a nonempty relatively compact open subset
inside each open orbit. Transport across the orbit to obtain a relative
neighbourhood of each point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X] [CountablePiCharacter X]

/-- Each nonempty open set contains a relatively compact nonempty open set. -/
theorem exists_open_relative_of_pi (ht : CompactlyCoherentSpace X ∨ RadialMore.Pseudo X)
    (h : Wins .compact .fin .history X) {U : Set X} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ V ⊆ U ∧ WayBelowOpen V univ := by
  obtain ⟨p, hp⟩ := hu
  obtain ⟨B, hb, hc⟩ := CountablePiCharacter.out p
  let A := {V ∈ B | V ⊆ U}
  obtain ⟨V, hv, hs⟩ := hb.2 U ho hp
  obtain ⟨e, he⟩ := (hc.mono (sep_subset B (fun V ↦ V ⊆ U))).exists_eq_range ⟨V, hv, hs⟩
  have ha (i) : e i ∈ A := by rw [show A = range e from he]; exact mem_range_self i
  by_contra hn
  have hm (i) : ¬ WayBelowOpen (e i) univ :=
    fun hw ↦ hn ⟨_, (hb.1 _ (ha i).1).1, (hb.1 _ (ha i).1).2, (ha i).2, hw⟩
  obtain ⟨f, hf, hesc⟩ := escaping_selection h (fun n ↦ e n.unpair.1) fun _ ↦ hm _
  obtain ⟨m, hm'⟩ :=
    eventually_atTop.mp (hesc _ (IsCompact.saturation (isCompact_singleton (x := p))))
  let D := ⋃ i, closure ({f (i + m)} : Set X)
  have hd : IsClosed D := by
    refine closed_union_of_finite_trace ht _ (fun _ ↦ isClosed_closure) fun K hk ↦ ?_
    obtain ⟨b, hb'⟩ := eventually_atTop.mp (hesc _ (IsCompact.saturation hk))
    exact eventually_atTop.mpr ⟨b, fun i hi x hx hxi ↦
      hb' _ (hi.trans (Nat.le_add_right i m)) (mem_saturation_iff.mpr ⟨x, hx, hxi⟩)⟩
  have hp' : p ∉ D := by
    intro hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact hm' _ (Nat.le_add_left m i) (mem_saturation_iff.mpr ⟨_, rfl, hi⟩)
  obtain ⟨W, hw, hw'⟩ := hb.2 _ (ho.inter hd.isOpen_compl) ⟨hp, hp'⟩
  obtain ⟨j, rfl⟩ : W ∈ range e := he ▸ (show W ∈ A from ⟨hw, hw'.trans inter_subset_left⟩)
  have hmem : f (Nat.pair j m) ∈ e j := by simpa using hf (Nat.pair j m)
  apply (hw' hmem).2
  exact mem_iUnion.mpr ⟨Nat.pair j m - m, by
    rw [Nat.sub_add_cancel (Nat.right_le_pair j m)]
    exact subset_closure rfl⟩

variable [OpenOrbitsSpace X]

/-- A relatively compact open neighbourhood at each point, using the open orbit. -/
theorem relative_of_pi_openOrbits (ht : CompactlyCoherentSpace X ∨ RadialMore.Pseudo X)
    (h : Wins .compact .fin .history X) (x : X) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ WayBelowOpen V univ := by
  obtain ⟨V, ho, ⟨y, hy⟩, hs, hw⟩ := exists_open_relative_of_pi ht h
    (OpenOrbitsSpace.out x) ⟨x, Homeomorph.refl X, rfl⟩
  obtain ⟨g, hg⟩ := hs hy
  exact ⟨_, g.symm.isOpenMap _ ho, ⟨y, hy, g.symm_apply_eq.mpr hg.symm⟩,
    (hw.image g.symm.continuous).mono Subset.rfl (subset_univ _)⟩

private theorem sigmaRelative_pi (ht : CompactlyCoherentSpace X ∨ RadialMore.Pseudo X)
    (h : Wins .compact .fin .history X) : SigmaRelative X := by
  have : LindelofSpace X := menger_lindelof h.selection.point_finite
  rcases isEmpty_or_nonempty X with he | he
  · exact ⟨fun _ ↦ ∅, eq_univ_of_forall isEmptyElim,
      fun _ _ _ ↦ ⟨∅, empty_subset _, finite_empty, empty_subset _⟩⟩
  choose V ho hv hw using relative_of_pi_openOrbits ht h
  obtain ⟨f, hf⟩ := isLindelof_univ.indexed_countable_subcover V ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hv x⟩)
  refine ⟨V ∘ f, univ_subset_iff.mp hf, fun n U hu ↦ (hw (f n)).2 U hu.2.1 ?_⟩
  intro x _
  obtain ⟨u, hU, hx⟩ := hu.2.2.2 {x} ⟨x, rfl⟩
  exact ⟨u, hU, hx rfl⟩

private theorem locallyRelative_pi [CountablyParacompactSpace X]
    (ht : CompactlyCoherentSpace X ∨ RadialMore.Pseudo X)
    (h : Wins .compact .fin .history X) : LocallyRelativelyCompactSpace X := by
  have : LindelofSpace X := menger_lindelof h.selection.point_finite
  have : ParacompactSpace X := paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
  constructor
  intro x
  obtain ⟨V, ho, hx, hw⟩ := relative_of_pi_openOrbits ht h x
  exact ⟨V, ho, hx, hw.isCompact_closure_of_paracompact⟩

private theorem weaklyLocallyCompact_pi (ht : CompactlyCoherentSpace X ∨ RadialMore.Pseudo X)
    (h : Wins .compact .fin .history X) (hb : CompactBounds X) : WeaklyLocallyCompactSpace X := by
  constructor
  intro x
  obtain ⟨V, ho, hx, hw⟩ := relative_of_pi_openOrbits ht h x
  obtain ⟨K, hk, hs⟩ := hb V hw
  exact ⟨K, hk, mem_of_superset (ho.mem_nhds hx) hs⟩

section

variable [CompactlyCoherentSpace X]

/-- Lindelöfness gives countably many relatively compact sets in the k₁ case. -/
theorem sigmaRelative_pi_kOne (h : Wins .compact .fin .history X) : SigmaRelative X :=
  sigmaRelative_pi (.inl inferInstance) h

/-- Countable paracompactness gives compact closures in the k₁ case. -/
theorem locallyRelative_pi_kOne [CountablyParacompactSpace X]
    (h : Wins .compact .fin .history X) : LocallyRelativelyCompactSpace X :=
  locallyRelative_pi (.inl inferInstance) h

/-- The k-Rothberger property gives compact neighbourhoods in the k₁ case. -/
theorem weaklyLocallyCompact_pi_kOne (h : Wins .compact .fin .history X)
    (hr : Wins .compact .one .sequence X) : WeaklyLocallyCompactSpace X :=
  weaklyLocallyCompact_pi (.inl inferInstance) h (CompactBounds.of_kOne h hr)

end

variable [RadialMore.Pseudo X]

/-- Lindelöfness gives countably many relatively compact sets in the pseudoradial case. -/
theorem sigmaRelative_pi_pseudoradial (h : Wins .compact .fin .history X) : SigmaRelative X :=
  sigmaRelative_pi (.inr inferInstance) h

/-- Countable paracompactness gives compact closures in the pseudoradial case. -/
theorem locallyRelative_pi_pseudoradial [CountablyParacompactSpace X]
    (h : Wins .compact .fin .history X) : LocallyRelativelyCompactSpace X :=
  locallyRelative_pi (.inr inferInstance) h

/-- The k-Rothberger property gives compact neighbourhoods in the pseudoradial case. -/
theorem weaklyLocallyCompact_pi_pseudoradial (h : Wins .compact .fin .history X)
    (hr : Wins .compact .one .sequence X) : WeaklyLocallyCompactSpace X :=
  weaklyLocallyCompact_pi (.inr inferInstance) h (CompactBounds.of_pseudoradial h hr)

end TopologyByExample.CoverGames
