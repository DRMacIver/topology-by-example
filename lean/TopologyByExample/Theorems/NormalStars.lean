/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarDiscreteClosures
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.ProjectiveProperties
public import Mathlib.Topology.LocallyConstant.Basic
import TopologyByExample.Theorems.FunctionallyCountablePSpace
import TopologyByExample.Theorems.ProjectiveClosed
import TopologyByExample.Theorems.ProjectiveThresholds
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.UrysohnsLemma

/-!
# Strong star selections in normal spaces

A set meeting each member of an open cover at most once gives a discrete family
of singleton closures. Sending each closed set to its index defines a locally
constant surjection on their closed union. Normality and Tietze extension let us
bound its range by pseudocompactness or functional countability.

For projective σ-compactness we need a closed Gδ domain. In a perfectly normal
space the union already has this property. Under collectionwise normality,
a zero set between the closed union and a disjoint open expansion still maps
onto the indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

variable {X ι : Type*} [TopologicalSpace X] {F : ι → Set X}

/-- A discrete family of nonempty closed sets gives a locally constant surjection
from a closed subspace onto the indices. -/
theorem IsDiscreteFamily.closed_onto (hd : IsDiscreteFamily F) (hc : ∀ i, IsClosed (F i))
    (hn : ∀ i, (F i).Nonempty) :
    ∃ Z : Set X, IsClosed Z ∧ ∃ f : Z → ι, IsLocallyConstant f ∧ Surjective f := by
  let Z := ⋃ i, F i
  choose f hf using fun x : Z ↦ mem_iUnion.mp x.property
  refine ⟨Z, hd.locallyFinite.isClosed_iUnion hc, f, ?_, fun i ↦ ?_⟩
  · refine (IsLocallyConstant.iff_exists_open _).mpr fun x ↦ ?_
    obtain ⟨U, ho, hx, hu⟩ := hd x
    exact ⟨Subtype.val ⁻¹' U, ho.preimage continuous_subtypeVal, hx, fun y hy ↦
      hu (f y) (f x) ⟨y, hy, hf y⟩ ⟨x, hx, hf x⟩⟩
  obtain ⟨x, hx⟩ := hn i
  let a : Z := ⟨x, mem_iUnion.mpr ⟨i, hx⟩⟩
  exact ⟨a, by_contra fun he ↦ disjoint_left.mp (hd.pairwiseDisjoint he) (hf a) hx⟩

/-- In a collectionwise normal space a discrete family of nonempty closed sets
gives a locally constant surjection from a closed Gδ subspace onto the indices. -/
theorem IsDiscreteFamily.closed_gdelta_onto [CollectionwiseNormalSpace X]
    (hd : IsDiscreteFamily F) (hc : ∀ i, IsClosed (F i)) (hn : ∀ i, (F i).Nonempty) :
    ∃ Z : Set X, IsClosed Z ∧ IsGδ Z ∧ ∃ f : Z → ι, IsLocallyConstant f ∧ Surjective f := by
  obtain ⟨U, ho, hs, hp⟩ := CollectionwiseNormalSpace.disjoint_open_expansion F hc hd
  obtain ⟨g, h0, h1, _⟩ := exists_continuous_zero_one_of_isClosed
    (hd.locallyFinite.isClosed_iUnion hc) (isOpen_iUnion ho).isClosed_compl
    (disjoint_compl_right.mono_left (iUnion_mono hs))
  let Z := g ⁻¹' {0}
  have hz (x : Z) : ∃ i, x.val ∈ U i := by
    apply mem_iUnion.mp
    by_contra hn'
    exact zero_ne_one ((show g x = 0 from x.property).symm.trans (h1 hn'))
  choose f hf using hz
  have he (x : Z) (i : ι) (hi : x.val ∈ U i) : f x = i := by
    by_contra h
    exact disjoint_left.mp (hp h) (hf x) hi
  refine ⟨Z, isClosed_singleton.preimage g.continuous,
    isClosed_singleton.isGδ.preimage g.continuous, f, ?_, fun i ↦ ?_⟩
  · exact (IsLocallyConstant.iff_exists_open _).mpr fun x ↦
      ⟨Subtype.val ⁻¹' U (f x), (ho _).preimage continuous_subtypeVal, hf x,
        fun y hy ↦ he y _ hy⟩
  obtain ⟨x, hx⟩ := hn i
  exact ⟨⟨x, h0 (mem_iUnion.mpr ⟨i, hx⟩)⟩, he _ i (hs i hx)⟩

/-- In a normal pseudocompact space every closed subspace is pseudocompact. -/
theorem PseudocompactSpace.closed [NormalSpace X] [PseudocompactSpace X]
    {Z : Set X} (hc : IsClosed Z) : PseudocompactSpace Z := by
  constructor
  intro f
  obtain ⟨g, hg⟩ := f.exists_restrict_eq hc
  have hs : range f ⊆ range g := by
    rintro _ ⟨x, rfl⟩
    exact ⟨x, congr($hg x)⟩
  obtain ⟨hu, hl⟩ := PseudocompactSpace.bddAbove_and_bddBelow_range g
  exact ⟨hu.mono hs, hl.mono hs⟩

namespace StarCover

/-- A normal pseudocompact space admits a finite star selection. -/
theorem StronglyStarCompact.of_normal_pseudocompact [NormalSpace X] [PseudocompactSpace X] :
    StronglyStarCompact X := by
  intro 𝒰 ho hc
  obtain ⟨D, hd, he⟩ := exists_separated_star hc
  obtain ⟨Z, hz, f, hf, hs⟩ := (discrete_closures_of_separated ho hc hd).closed_onto
    (fun _ ↦ isClosed_closure) fun d ↦ ⟨d, subset_closure (mem_singleton d.val)⟩
  have := PseudocompactSpace.closed hz
  have hfin : (univ : Set D).Finite := hs.range_eq ▸ PseudocompactSpace.finite_range hf
  exact ⟨D, finite_coe_iff.mp (finite_univ_iff.mp hfin), he⟩

/-- A normal functionally countable space admits a countable star selection. -/
theorem StronglyStarLindelof.of_normal_functionallyCountable [NormalSpace X]
    (h : FunctionallyCountable X) : StronglyStarLindelof X := by
  intro 𝒰 ho hc
  obtain ⟨D, hd, he⟩ := exists_separated_star hc
  obtain ⟨Z, hz, f, hf, hs⟩ := (discrete_closures_of_separated ho hc hd).closed_onto
    (fun _ ↦ isClosed_closure) fun d ↦ ⟨d, subset_closure (mem_singleton d.val)⟩
  have := isDiscrete_iff_discreteTopology.mp (separated_isDiscrete ho hc hd)
  exact ⟨D, countable_coe_iff.mp (((h.closed hz).image hf.continuous hs).countable_of_discrete),
    he⟩

/-- Perfect normality makes the closed union a Gδ, so projective σ-compactness passes to it. -/
theorem StronglyStarLindelof.of_perfectlyNormal_projectivelySigmaCompact
    [PerfectlyNormalSpace X] (h : ProjectivelySigmaCompact X) : StronglyStarLindelof X := by
  intro 𝒰 ho hc
  obtain ⟨D, hd, he⟩ := exists_separated_star hc
  obtain ⟨Z, hz, f, hf, hs⟩ := (discrete_closures_of_separated ho hc hd).closed_onto
    (fun _ ↦ isClosed_closure) fun d ↦ ⟨d, subset_closure (mem_singleton d.val)⟩
  have := isDiscrete_iff_discreteTopology.mp (separated_isDiscrete ho hc hd)
  have hp := Projectively.sigmaCompact_closed.closed h hz
  exact ⟨D, countable_coe_iff.mp
    (ProjectivelySigmaCompact.countable_of_discrete (hp.image hf.continuous hs)), he⟩

/-- A collectionwise normal projectively σ-compact space admits a countable star selection. -/
theorem StronglyStarLindelof.of_collectionwiseNormal_projectivelySigmaCompact
    [CollectionwiseNormalSpace X] (h : ProjectivelySigmaCompact X) : StronglyStarLindelof X := by
  intro 𝒰 ho hc
  obtain ⟨D, hd, he⟩ := exists_separated_star hc
  obtain ⟨Z, hz, hg, f, hf, hs⟩ := (discrete_closures_of_separated ho hc hd).closed_gdelta_onto
    (fun _ ↦ isClosed_closure) fun d ↦ ⟨d, subset_closure (mem_singleton d.val)⟩
  have := isDiscrete_iff_discreteTopology.mp (separated_isDiscrete ho hc hd)
  have hp := Projectively.sigmaCompact_closed.closed_gdelta h hz hg
  exact ⟨D, countable_coe_iff.mp
    (ProjectivelySigmaCompact.countable_of_discrete (hp.image hf.continuous hs)), he⟩

end StarCover

end TopologyByExample
