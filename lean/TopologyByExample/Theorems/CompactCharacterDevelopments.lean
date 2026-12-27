/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactOuterCharacter
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.PseudoProperties
import Mathlib.Tactic.TypeStar

/-!
# Countable character of compact sets in locally developable spaces

A compact set meets only finitely many chosen charts in a finite subcover.
Take all vectors of levels, one level from each chart. Finite subcovers at
these vectors give a countable family furnishing local bases at all points
of the compact set. Its finite unions form an outer base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableTypeSpace

variable {X : Type*} [TopologicalSpace X] {K : Set X}

/-- A countable family giving local bases along a compact set gives an outer base there. -/
theorem countable_character_of_local_bases {ι : Type*} [Countable ι] (hk : IsCompact K)
    (B : ι → Set X) (ho : ∀ i, IsOpen (B i))
    (hb : ∀ x ∈ K, ∀ U, IsOpen U → x ∈ U → ∃ i, x ∈ B i ∧ B i ⊆ U) :
    (𝓝ˢ K).IsCountablyGenerated := by
  classical
  let V (s : Finset ι) : Set X := ⋃ i ∈ s, B i
  have hv : (𝓝ˢ K).HasBasis (fun s ↦ K ⊆ V s) V := by
    refine hasBasis_iff.mpr fun W ↦ ⟨fun hw ↦ ?_, ?_⟩
    · obtain ⟨U, hu, hku, huw⟩ := mem_nhdsSet_iff_exists.mp hw
      let I := {i : ι // B i ⊆ U}
      have hc : K ⊆ ⋃ i : I, B i.val := by
        intro x hx
        obtain ⟨i, hi, hs⟩ := hb x hx U hu (hku hx)
        exact mem_iUnion.mpr ⟨⟨i, hs⟩, hi⟩
      obtain ⟨s, hs⟩ := hk.elim_finite_subcover _ (fun i : I ↦ ho i.val) hc
      refine ⟨s.image Subtype.val, hs.trans ?_, iUnion₂_subset fun i hi ↦ ?_⟩
      · exact iUnion₂_subset fun i h ↦ subset_biUnion_of_mem (Finset.mem_image_of_mem _ h)
      obtain ⟨a, -, rfl⟩ := Finset.mem_image.mp hi
      exact a.property.trans huw
    rintro ⟨s, hs, ht⟩
    have hV : IsOpen (V s) := isOpen_biUnion fun i _ ↦ ho i
    exact mem_of_superset (hV.mem_nhdsSet.mpr hs) ht
  exact hv.isCountablyGenerated

/-- It suffices for a development to refine neighbourhoods along the compact set. -/
theorem countable_character_of_development {ι : Type*} [Countable ι] (hk : IsCompact K)
    (V : ι → K → Set X) (ho : ∀ i y, IsOpen (V i y) ∧ y.val ∈ V i y)
    (hb : ∀ x ∈ K, ∀ U, IsOpen U → x ∈ U → ∃ i, ∀ y, x ∈ V i y → V i y ⊆ U) :
    (𝓝ˢ K).IsCountablyGenerated := by
  classical
  choose S hs using fun i ↦ hk.elim_finite_subcover (V i) (fun y ↦ (ho i y).1)
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, (ho i _).2⟩)
  let B (j : Σ i, S i) := V j.1 j.2.val
  refine countable_character_of_local_bases hk B (fun _ ↦ (ho _ _).1) ?_
  intro x hx U hu hxu
  obtain ⟨i, hi⟩ := hb x hx U hu hxu
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hs i hx)
  exact ⟨⟨i, ⟨y, hy⟩⟩, hxy, hi y hxy⟩

/-- A development on each member of a finite open cover of a compact set suffices. -/
theorem countable_character_of_charts {ι : Type*} [Finite ι] (hk : IsCompact K)
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hd : ∀ i, Develop.Developable (U i))
    (hc : ∀ x : K, ∃ i, x.val ∈ U i) : (𝓝ˢ K).IsCountablyGenerated := by
  classical
  choose j hj using hc
  choose V hv hb using fun i ↦ (hd i).out
  let B (i : ι) (n : ℕ) (x : U i) := Subtype.val '' V i n x
  let g (y : K) : U (j y) := ⟨y.val, hj y⟩
  let A (n : ι → ℕ) (y : K) := B (j y) (n (j y)) (g y)
  have ha (n : ι → ℕ) (y : K) : IsOpen (A n y) ∧ y.val ∈ A n y :=
    ⟨(ho (j y)).isOpenMap_subtypeVal _ (hv _ _ _).1,
      mem_image_of_mem Subtype.val (hv (j y) (n (j y)) (g y)).2⟩
  refine countable_character_of_development hk A ha ?_
  intro x _ W hw hx
  have he (i : ι) : ∃ n, ∀ z, x ∈ B i n z → B i n z ⊆ W := by
    by_cases hi : x ∈ U i
    · obtain ⟨k, hk⟩ := hb i ⟨x, hi⟩ (Subtype.val ⁻¹' W)
        ((hw.preimage continuous_subtypeVal).mem_nhds hx)
      refine ⟨k, fun z hz ↦ ?_⟩
      obtain ⟨w, hw, he⟩ := hz
      have hw' : w = ⟨x, hi⟩ := Subtype.ext he
      exact image_subset_iff.mpr (hk z (hw' ▸ hw))
    exact ⟨0, fun _ ⟨w, _, he⟩ ↦ (hi (he ▸ w.property)).elim⟩
  choose n hn using he
  exact ⟨n, fun y ↦ hn (j y) (g y)⟩

/-- Compact sets in locally developable spaces have countable outer character. -/
theorem countable_character_of_locallyDevelopable (hk : IsCompact K)
    (hd : ∀ x : X, ∃ U ∈ 𝓝 x, Develop.Developable U) : (𝓝ˢ K).IsCountablyGenerated := by
  choose U hu hdev using hd
  obtain ⟨S, hs⟩ := hk.elim_finite_subcover (fun x ↦ interior (U x)) (fun _ ↦ isOpen_interior)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hu x)⟩)
  refine countable_character_of_charts hk (fun i : S ↦ interior (U i.val))
    (fun _ ↦ isOpen_interior) (fun i ↦ ?_) (fun x ↦ ?_)
  · have := hdev i.val
    exact Develop.embedding (IsEmbedding.inclusion interior_subset)
  obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (hs x.property)
  exact ⟨⟨i, hi⟩, hx⟩

/-- Developable spaces are of countable type. -/
theorem of_developable [Develop.Developable X] : CountableTypeSpace X := by
  intro K hk
  exact ⟨K, Subset.rfl, hk, countable_character_of_locallyDevelopable hk fun _ ↦
    ⟨univ, univ_mem, Develop.embedding IsEmbedding.subtypeVal⟩⟩

/-- Locally pseudometrizable spaces are of countable type. -/
theorem of_locallyPseudoMetrizable [LocallyPseudoMetrizableSpace X] : CountableTypeSpace X := by
  intro K hk
  refine ⟨K, Subset.rfl, hk, countable_character_of_locallyDevelopable hk fun x ↦ ?_⟩
  obtain ⟨U, hu, _⟩ := LocallyPseudoMetrizableSpace.out x
  exact ⟨U, hu, Develop.pseudometric⟩

end TopologyByExample.CountableTypeSpace
