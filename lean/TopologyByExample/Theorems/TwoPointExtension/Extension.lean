/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwoPointExtension.Split
public import TopologyByExample.Theorems.TwoPointExtension.Separation
public import TopologyByExample.Theorems.PolishSpacesExclusionsV3

/-!
# Vaughan's two-point extension lemma

The two-point compact extension always exists. Density requires that
neither prescribed set almost exhaust the original space in the sense
of containing the complement of a compact subset.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwoPointExtension

open Set Filter Topology TopologicalSpace
open scoped _root_.OnePoint

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- The extension properties, with both added points named. -/
structure Adjoins (H K : Set X) (f : X → Y) (p q : Y) : Prop where
  compact : CompactSpace Y
  hausdorff : T2Space Y
  base : HasBase Y
  openEmbedding : IsOpenEmbedding f
  distinct : p ≠ q
  image : range f = ({p, q} : Set Y)ᶜ
  first : IsClosed (insert p (f '' H))
  second : IsClosed (insert q (f '' K))

variable {H K : Set X} {p q : Y} {f : X → Y}

theorem necessary [T2Space Y] (hf : Continuous f) (hd : DenseRange f)
    (hc : IsClosed (insert p (f '' H))) (hq : q ∉ range f) (he : q ≠ p) : Escapes Hᶜ := by
  intro C hC
  by_contra hn
  have hs : range f ⊆ insert p (f '' H) ∪ f '' C := by
    rintro _ ⟨x, rfl⟩
    by_cases hx : x ∈ H
    · exact Or.inl (mem_insert_of_mem _ (mem_image_of_mem f hx))
    exact Or.inr (mem_image_of_mem f (by_contra fun h ↦ hn ⟨x, hx, h⟩))
  have hm := closure_minimal hs (hc.union (hC.image hf).isClosed) (hd q)
  rcases hm with (h | h) | h
  · exact he h
  · exact hq (image_subset_range _ _ h)
  exact hq (image_subset_range _ _ h)

theorem Adjoins.escapes (h : Adjoins H K f p q) (hd : DenseRange f) :
    Escapes Hᶜ ∧ Escapes Kᶜ := by
  have := h.hausdorff
  exact ⟨necessary h.openEmbedding.continuous hd h.first (by simp [h.image]) h.distinct.symm,
    necessary h.openEmbedding.continuous hd h.second (by simp [h.image]) h.distinct⟩

theorem side_second [T2Space X] (base : HasBase X) {U : Set X} (hu : IsClopen U) :
    SecondCountableTopology (OnePoint U) := by
  have := base.second
  have := base.localCompact
  have := hu.isClosed.weaklyLocallyCompactSpace
  exact PolishSpaces.secondCountableTopology_onePoint_of_locallyCompact

theorem split_extension [T2Space X] (base : HasBase X) (hh : IsClosed H) (hk : IsClosed K)
    {U : Set X} (hu : IsClopen U) (hs : H ⊆ U) (ht : K ⊆ Uᶜ) :
    Adjoins H K (embed hu) (Sum.inl ∞) (Sum.inr ∞) := by
  have := base.zero
  have := base.localCompact
  have := hu.isClosed.weaklyLocallyCompactSpace
  have := hu.compl.isClosed.weaklyLocallyCompactSpace
  have := side_second base hu
  have := side_second base hu.compl
  exact ⟨inferInstance, inferInstance, hasBase _, embed_open hu, by simp, embed_range hu,
    left_closed hu hh hs, right_closed hu hk ht⟩

/-- Every prescribed pair has a compact extension, with no density assumption. -/
theorem exists_extension [T2Space X] (base : HasBase X)
    (hh : IsClosed H) (hk : IsClosed K) (hd : Disjoint H K) :
    ∃ (Z : Type u) (_ : TopologicalSpace Z) (g : X → Z) (a b : Z), Adjoins H K g a b := by
  obtain ⟨U, hu, hs, ht⟩ := base.separate.out H K hh hk hd
  exact ⟨_, _, _, _, _, split_extension base hh hk hu hs ht⟩

/-- The added points can both be limit points of the original space
precisely when each closed set has complement escaping every compact set. -/
theorem compactification_iff [T2Space X] (base : HasBase X)
    (hh : IsClosed H) (hk : IsClosed K) (hd : Disjoint H K) :
    (∃ (Z : Type u) (_ : TopologicalSpace Z) (g : X → Z) (a b : Z),
      Adjoins H K g a b ∧ DenseRange g) ↔ Escapes Hᶜ ∧ Escapes Kᶜ := by
  constructor
  · rintro ⟨_, _, _, _, _, he, hf⟩
    exact he.escapes hf
  rintro ⟨eh, ek⟩
  obtain ⟨U, hu, hs, ht, eu, ev⟩ := partition base hh hk hd eh ek
  have := eu.noncompact
  have := ev.noncompact
  exact ⟨_, _, _, _, _, split_extension base hh hk hu hs ht, embed_dense hu⟩

end TopologyByExample.TwoPointExtension
