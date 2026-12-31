/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerCompactSelection
public import TopologyByExample.Theorems.OpenOrbitCompactGames
import all TopologyByExample.Theorems.CompactGameSelections
import all TopologyByExample.Theorems.StarFiniteGame
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.CoverPairs
import TopologyByExample.Theorems.TinyBundle048
import Mathlib.Tactic.TypeStar

/-!
# Relative compactness from eventual compact selections

Selections catching each compact set at all sufficiently late rounds suffice
for the escaping sequence argument at a countable local π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CoverGames.EventualCompactSelection

open SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

/-- Eventual compact selections permit a choice eventually outside each compact set
from any sequence of sets which are not relatively compact. -/
theorem escape (h : EventualCompactSelection X) (B : ℕ → Set X)
    (hb : ∀ n, ¬ WayBelowOpen (B n) univ) :
    ∃ f : ℕ → X, (∀ n, f n ∈ B n) ∧ ∀ K : Set X, IsCompact K → ∀ᶠ n in atTop, f n ∉ K := by
  choose U hu hh using fun n ↦ exists_hard_cover (hb n)
  obtain ⟨V, hv, he⟩ := h _ hu
  choose f hf hn using fun n ↦ not_subset.mp (hh n _ (hv n).1 (hv n).2)
  refine ⟨f, hf, fun K hk ↦ ?_⟩
  filter_upwards [he K hk] with n hn'
  obtain ⟨W, hw, hs⟩ := hn'
  exact fun hh ↦ hn n (mem_sUnion.mpr ⟨W, hw, hs hh⟩)

/-- Any sequence escaping compact sets eventually misses some neighbourhood
of each point in a pseudoradial or compactly coherent space. -/
theorem avoid (ht : CompactlyCoherentSpace X ∨ RadialMore.Pseudo X)
    {f : ℕ → X} (hf : ∀ K : Set X, IsCompact K → ∀ᶠ n in atTop, f n ∉ K) (p : X) :
    ∃ V : Set X, IsOpen V ∧ p ∈ V ∧ ∀ᶠ n in atTop, f n ∉ V := by
  obtain ⟨m, hm⟩ := eventually_atTop.mp (hf _ (IsCompact.saturation (isCompact_singleton (x := p))))
  let D (i : ℕ) := closure ({f (i + m)} : Set X)
  have hc : IsClosed (⋃ i, D i) := by
    apply closed_union_of_finite_trace ht _ (fun _ ↦ isClosed_closure)
    intro K hk
    obtain ⟨b, hb⟩ := eventually_atTop.mp (hf _ (IsCompact.saturation hk))
    exact eventually_atTop.mpr ⟨b, fun i hi x hx hxi ↦
      hb _ (hi.trans (Nat.le_add_right i m)) (mem_saturation_iff.mpr ⟨x, hx, hxi⟩)⟩
  refine ⟨_, hc.isOpen_compl, ?_, ?_⟩
  · intro hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact hm _ (Nat.le_add_left m i) (mem_saturation_iff.mpr ⟨_, rfl, hi⟩)
  filter_upwards [eventually_ge_atTop m] with n hn
  intro hh
  apply hh
  exact mem_iUnion.mpr ⟨n - m, by unfold D; rw [Nat.sub_add_cancel hn]; exact subset_closure rfl⟩

variable [CountablePiCharacter X]

/-- Each nonempty open set contains a nonempty relatively compact open set. -/
theorem open_region (h : EventualCompactSelection X)
    (ht : CompactlyCoherentSpace X ∨ RadialMore.Pseudo X) {O : Set X} (ho : IsOpen O)
    (hO : O.Nonempty) : ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ V ⊆ O ∧ WayBelowOpen V univ := by
  obtain ⟨p, hp⟩ := hO
  obtain ⟨B, hb, hc⟩ := CountablePiCharacter.out p
  let A := {W ∈ B | W ⊆ O}
  obtain ⟨W, hw, hs⟩ := hb.2 O ho hp
  obtain ⟨e, he⟩ := (hc.mono (sep_subset B (fun W ↦ W ⊆ O))).exists_eq_range ⟨W, hw, hs⟩
  have ha (i : ℕ) : e i ∈ A := by rw [show A = range e from he]; exact mem_range_self i
  by_contra hno
  have hn (i) : ¬ WayBelowOpen (e i) univ :=
    fun hi ↦ hno ⟨_, (hb.1 _ (ha i).1).1, (hb.1 _ (ha i).1).2, (ha i).2, hi⟩
  obtain ⟨f, hf, he'⟩ := h.escape (fun n ↦ e n.unpair.1) (fun _ ↦ hn _)
  obtain ⟨U, hu, hpu, hlate⟩ := avoid ht he' p
  obtain ⟨V, hv, hV⟩ := hb.2 _ (ho.inter hu) ⟨hp, hpu⟩
  obtain ⟨j, rfl⟩ : V ∈ range e := he ▸ (show V ∈ A from ⟨hv, hV.trans inter_subset_left⟩)
  obtain ⟨m, hm⟩ := eventually_atTop.mp hlate
  exact hm (Nat.pair j m) (Nat.right_le_pair _ _) (hV (by simpa using hf (Nat.pair j m))).2

private theorem somewhere [CountablyParacompactSpace X] (ht : CompactlyCoherentSpace X ∨
    RadialMore.Pseudo X) (hne : ¬ IsEmpty X) (h : EventualCompactSelection X) :
    ¬ NowhereLocallyCompactSpace X := by
  have : Nonempty X := not_isEmpty_iff.mp hne
  have : LindelofSpace X := menger_lindelof h.kMenger.point_finite
  have : ParacompactSpace X := paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
  obtain ⟨V, ho, hv, -, hw⟩ := h.open_region ht isOpen_univ univ_nonempty
  exact fun hn ↦ (hv.mono (interior_maximal subset_closure ho)).ne_empty
    (hn.out _ hw.isCompact_closure_of_paracompact)

/-- Under the Miller principles a nonempty countably paracompact k₁-space of
countable π-character has a compact neighbourhood somewhere if it is k-Rothberger. -/
theorem somewhere_of_kOne [CountablyParacompactSpace X] [CompactlyCoherentSpace X]
    (hne : ¬ IsEmpty X) (h : Wins .compact .one .sequence X) (hm : MillerPrinciples) :
    ¬ NowhereLocallyCompactSpace X :=
  somewhere (.inl inferInstance) hne (of_miller hm h)

/-- The compact neighbourhood conclusion in the pseudoradial case. -/
theorem somewhere_of_pseudoradial [CountablyParacompactSpace X] [RadialMore.Pseudo X]
    (hne : ¬ IsEmpty X) (h : Wins .compact .one .sequence X) (hm : MillerPrinciples) :
    ¬ NowhereLocallyCompactSpace X :=
  somewhere (.inr inferInstance) hne (of_miller hm h)

variable [OpenOrbitsSpace X]

private theorem sigma (ht : CompactlyCoherentSpace X ∨ RadialMore.Pseudo X)
    (h : EventualCompactSelection X) : SigmaRelative X := by
  have : LindelofSpace X := menger_lindelof h.kMenger.point_finite
  rcases isEmpty_or_nonempty X with he | he
  · exact ⟨fun _ ↦ ∅, eq_univ_of_forall isEmptyElim,
      fun _ _ _ ↦ ⟨∅, empty_subset _, finite_empty, empty_subset _⟩⟩
  have local_relative (x : X) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ WayBelowOpen V univ := by
    obtain ⟨V, ho, ⟨y, hy⟩, hs, hw⟩ := h.open_region ht
      (OpenOrbitsSpace.out x) ⟨x, Homeomorph.refl X, rfl⟩
    obtain ⟨g, hg⟩ := hs hy
    exact ⟨_, g.symm.isOpenMap _ ho, ⟨y, hy, g.symm_apply_eq.mpr hg.symm⟩,
      (hw.image g.symm.continuous).mono Subset.rfl (subset_univ _)⟩
  choose V ho hv hw using local_relative
  obtain ⟨f, hf⟩ := isLindelof_univ.indexed_countable_subcover V ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hv x⟩)
  refine ⟨V ∘ f, univ_subset_iff.mp hf, fun n U hu ↦ (hw (f n)).2 U hu.2.1 ?_⟩
  intro x _
  obtain ⟨u, hU, hx⟩ := hu.2.2.2 {x} ⟨x, rfl⟩
  exact ⟨u, hU, hx rfl⟩

/-- Open orbits allow countably many relatively compact pieces in the k₁ case. -/
theorem sigma_of_kOne [CompactlyCoherentSpace X] (h : Wins .compact .one .sequence X)
    (hm : MillerPrinciples) : SigmaRelative X :=
  sigma (.inl inferInstance) (of_miller hm h)

/-- Open orbits allow countably many relatively compact pieces in the pseudoradial case. -/
theorem sigma_of_pseudoradial [RadialMore.Pseudo X] (h : Wins .compact .one .sequence X)
    (hm : MillerPrinciples) : SigmaRelative X :=
  sigma (.inr inferInstance) (of_miller hm h)

end TopologyByExample.CoverGames.EventualCompactSelection
