/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarHausdorff
public import TopologyByExample.Theorems.StarCoverBasics
public import TopologyByExample.Theorems.StarCoverFeeble
public import TopologyByExample.Theorems.CompactnessVariants
import Mathlib.Tactic.TypeStar

/-!
# Star selections at closed isolated marks

An expansion by disjoint open sets tests finite point stars. A section
of isolated closed points tests both family stars without separation
assumptions on the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarCover

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Disjoint expansions turn strong star-compactness into limit point compactness. -/
theorem StronglyStarCompact.limitPointCompact [CollectionwiseHausdorffSpace X]
    (h : StronglyStarCompact X) : ∀ D : Set X, D.Infinite → ∃ x, AccPt x (𝓟 D) := by
  intro D hi
  by_contra hn
  obtain ⟨hc, hd⟩ := isClosed_and_isDiscrete_iff_forall_not_accPt.mpr (not_exists.mp hn)
  obtain ⟨U, ho, hm, hp⟩ := CollectionwiseHausdorffSpace.expand D hc hd
  obtain ⟨A, ha, hh⟩ := PointStar.hit_discrete h hc hd (f := (Subtype.val : D → X))
    Subtype.val_injective (fun d ↦ d.property) U ho hm
  choose f hf he using hh
  have hin : Function.Injective f := by
    intro d e hde
    by_contra hne
    exact disjoint_left.mp (hp hne) (he d) (hde.symm ▸ he e)
  have hf' : A.Finite := ha
  have := hi.to_subtype
  exact infinite_univ ((hf'.preimage hin.injOn).subset fun i _ ↦ hf i)

/-- A locally finite set lifts to a closed set of marks. -/
theorem marks_closed {p : Y → X} {s : X → Y} (hp : Continuous p)
    (hs : Function.LeftInverse p s) (ho : ∀ x, IsClopen ({s x} : Set Y))
    {A : Set X} (ha : ∀ x, ∃ U ∈ 𝓝 x, (U ∩ A).Finite) : IsClosed (s '' A) := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_)
  obtain ⟨U, hu, hf⟩ := ha (p y)
  have hc : IsClosed (s '' (U ∩ A)) := by
    rw [← biUnion_of_singleton (s '' (U ∩ A))]
    exact (hf.image s).isClosed_biUnion (by rintro _ ⟨x, _, rfl⟩; exact (ho x).isClosed)
  have hn : y ∉ s '' (U ∩ A) := fun h ↦ hy (image_mono inter_subset_right h)
  refine mem_of_superset (inter_mem (hp.continuousAt hu)
    (hc.isOpen_compl.mem_nhds hn)) ?_
  rintro _ ⟨h, hn'⟩ ⟨x, hx, rfl⟩
  exact hn' ⟨x, ⟨hs x ▸ mem_preimage.mp h, hx⟩, rfl⟩

/-- A star-Lindelöf space has no uncountable closed set of isolated points. -/
theorem StarLindelof.countable_isolated (h : StarLindelof X) {A : Set X}
    (hc : IsClosed A) (ho : ∀ x ∈ A, IsOpen ({x} : Set X)) : A.Countable := by
  let 𝒰 := insert Aᶜ ((fun x ↦ ({x} : Set X)) '' A)
  have hu : ∀ U ∈ 𝒰, IsOpen U := by
    rintro _ (rfl | ⟨x, hx, rfl⟩)
    · exact hc.isOpen_compl
    exact ho _ hx
  have cover : ⋃₀ 𝒰 = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ A
    · exact mem_sUnion.mpr ⟨_, Or.inr ⟨x, hx, rfl⟩, rfl⟩
    exact mem_sUnion.mpr ⟨_, Or.inl rfl, hx⟩
  obtain ⟨V, hv, hf, he⟩ := h 𝒰 hu cover
  have hv' : V.Countable := hf
  refine (hv'.preimage (f := fun x : X ↦ ({x} : Set X)) singleton_injective).mono fun x hx ↦ ?_
  have hm : x ∈ star (⋃₀ V) 𝒰 := by rw [he]; trivial
  obtain ⟨U, hu', hx', W, hw, y, hy, hy'⟩ := mem_family_star.mp hm
  rcases hu' with rfl | ⟨a, _, rfl⟩
  · exact (hx' hx).elim
  obtain rfl : x = a := hx'
  obtain rfl : x = y := (show y = x from hy).symm
  rcases hv hw with rfl | ⟨b, _, rfl⟩
  · exact (hy' hx).elim
  obtain rfl : x = b := hy'
  exact hw

/-- A section of clopen singleton marks tests countable extent via star-Lindelöfness. -/
theorem StarLindelof.countableExtent_of_marks {p : Y → X} {s : X → Y} (hp : Continuous p)
    (hs : Function.LeftInverse p s) (ho : ∀ x, IsClopen ({s x} : Set Y)) (h : StarLindelof Y) :
    ∀ D : Set X, ¬ D.Countable → ∃ x, AccPt x (𝓟 D) := by
  refine countableExtent_iff.mpr fun D hc hd ↦ ?_
  have hf (x : X) : ∃ U ∈ 𝓝 x, (U ∩ D).Finite := by
    by_cases hx : x ∈ D
    · obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
      exact ⟨_, hu.mem_nhds (show x ∈ U ∩ D by rw [he]; rfl).1, he ▸ finite_singleton x⟩
    exact ⟨Dᶜ, hc.isOpen_compl.mem_nhds hx, by simp⟩
  refine countable_of_injective_of_countable_image hs.injective.injOn
    (h.countable_isolated (marks_closed hp hs ho hf) ?_)
  rintro _ ⟨x, _, rfl⟩
  exact (ho x).isOpen


/-- Pseudocompactness detects countable compactness in the presence of clopen marks. -/
theorem countablyCompact_of_marks {p : Y → X} {s : X → Y} (hp : Continuous p)
    (hs : Function.LeftInverse p s) (ho : ∀ x, IsClopen ({s x} : Set Y))
    (h : PseudocompactSpace Y) : CountablyCompactSpace X := by
  refine isCountablyCompact_univ_iff.mp (IsCountablyCompact.of_seq_clusterPt fun u _ ↦ ?_)
  by_contra hn
  have he (x : X) : ∃ U ∈ 𝓝 x, ∀ᶠ n in atTop, u n ∉ U := by
    have hx : ¬MapClusterPt x atTop u := fun hh ↦ hn ⟨x, trivial, hh⟩
    rw [mapClusterPt_iff_frequently] at hx
    push Not at hx
    exact hx
  have hi : (range u).Infinite := by
    intro hf
    have hev : ∀ᶠ n in atTop, ∀ x ∈ range u, u n ≠ x := by
      refine hf.eventually_all.mpr fun x _ ↦ ?_
      obtain ⟨U, hm, he'⟩ := he x
      exact he'.mono fun n hn' hne ↦ hn' (hne.symm ▸ mem_of_mem_nhds hm)
    obtain ⟨n, hn'⟩ := hev.exists
    exact hn' _ (mem_range_self _) rfl
  have hf (x : X) : ∃ U ∈ 𝓝 x, (U ∩ range u).Finite := by
    obtain ⟨U, hu, hU⟩ := he x
    obtain ⟨n, hN⟩ := eventually_atTop.mp hU
    refine ⟨U, hu, ((finite_Iio n).image u).subset ?_⟩
    rintro _ ⟨hv, i, rfl⟩
    exact ⟨i, lt_of_not_ge fun hn' ↦ hN i hn' hv, rfl⟩
  refine not_pseudocompactSpace_of_isClosed_of_isOpen_singleton
    (hi.image hs.injective.injOn) (marks_closed hp hs ho hf) ?_ h
  rintro _ ⟨x, _, rfl⟩
  exact (ho x).isOpen

/-- Proper maps with clopen marks give an exact star-compactness test. -/
theorem starCompact_of_proper_marks {p : Y → X} {s : X → Y} (hp : IsProperMap p)
    (hs : Function.LeftInverse p s) (ho : ∀ x, IsClopen ({s x} : Set Y)) :
    StarCompact Y ↔ CountablyCompactSpace X := by
  refine ⟨fun h ↦ countablyCompact_of_marks hp.continuous hs ho h.pseudocompact, fun h ↦ ?_⟩
  have : CountablyCompactSpace Y := by
    refine isCountablyCompact_univ_iff.mp (IsCountablyCompact.of_seq_clusterPt fun u _ ↦ ?_)
    obtain ⟨x, _, hx⟩ := (isCountablyCompact_univ_iff.mpr h).seq_clusterPt (p ∘ u)
      (Eventually.of_forall fun _ ↦ trivial)
    have h' : MapClusterPt x (map u atTop) p := by
      rw [MapClusterPt, map_map]
      exact hx
    obtain ⟨y, _, hy⟩ := hp.clusterPt_of_mapClusterPt h'
    exact ⟨y, trivial, hy⟩
  exact StronglyStarCompact.starCompact StronglyStarCompact.of_countablyCompact

end TopologyByExample.StarCover
