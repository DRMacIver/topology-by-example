/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalFibres
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Dense sets and homeomorphism orbits

For every nonempty power both the central cube and its complement are dense.
The orbit of a central point therefore has empty interior.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Point

variable {ι : Type*}

/-- Noncentral labels meet every nonempty open set. -/
theorem dense_compl_center : Dense (range center)ᶜ := by
  rw [dense_iff_inter_open]
  intro U hu hn
  have ho := (isOpen_segment zero_lt_one).isOpenEmbedding_subtypeVal.isOpenMap _ hu
  obtain ⟨a, b, hab, hs⟩ := contains_interval ho (hn.image _)
  obtain ⟨t, hat, htb⟩ := exists_between hab
  obtain ⟨p, hp, he⟩ := hs (show left t ∈ coord ⁻¹' Ioo a b from ⟨hat, htb⟩)
  obtain ⟨q, _, hq⟩ := hs (show right t ∈ coord ⁻¹' Ioo a b from ⟨hat, htb⟩)
  refine ⟨p, hp, ?_⟩
  rintro ⟨x, rfl⟩
  have hl : level q = x := by
    apply Eq.trans _ (level_center x)
    exact Subtype.ext (by simp [level, hq, he, coord])
  obtain ⟨u, hu, hv⟩ := (linked_center q).map continuous_subtypeVal
  rw [hl, he] at hv
  rw [hq] at hu
  exact not_linked_opposite t ⟨u, hv, hu⟩

/-- The central cube is dense in the full power. -/
theorem dense_sectionMap : DenseRange (sectionMap (ι := ι)) :=
  DenseRange.piMap (X := fun _ ↦ I) (Y := fun _ ↦ Space)
    (f := fun _ ↦ center) fun _ ↦ dense_center

/-- The complement of the central cube is dense in every nonempty power. -/
theorem dense_compl_sectionMap [Nonempty ι] : Dense (range (sectionMap (ι := ι)))ᶜ := by
  obtain ⟨i⟩ := ‹Nonempty ι›
  rw [dense_iff_inter_open]
  intro U hu hn
  obtain ⟨_, ⟨x, hx, rfl⟩, he⟩ := dense_iff_inter_open.mp dense_compl_center _
    (isOpenMap_eval i _ hu) (hn.image _)
  refine ⟨x, hx, ?_⟩
  rintro ⟨v, rfl⟩
  exact he ⟨v i, rfl⟩

/-- Two distinct limits occur in every nonempty power. -/
theorem not_uniqueSequentialLimits (ι : Type*) [Nonempty ι] :
    ¬UniqueSequentialLimitsSpace (ι → Space) := by
  intro h
  obtain ⟨x, hx⟩ := (dense_compl_sectionMap (ι := ι)).nonempty
  obtain ⟨u, hu, hv⟩ := linked_section x
  exact hx ⟨cube x, (h.eq_of_tendsto hu hv).symm⟩

/-- The orbit of a central point cannot be open. -/
theorem not_openOrbits (ι : Type*) [Nonempty ι] : ¬OpenOrbitsSpace (ι → Space) := by
  intro h
  let u : ι → I := fun _ ↦ 0
  obtain ⟨_, ⟨e, rfl⟩, he⟩ := dense_iff_inter_open.mp dense_compl_sectionMap _
    (h.out (sectionMap u)) ⟨_, Homeomorph.refl _, rfl⟩
  exact he ⟨_, (map_section e u).symm⟩

/-- No separable nonempty power is countable dense homogeneous. -/
theorem not_countableDenseHomogeneous (ι : Type*) [Nonempty ι]
    [SeparableSpace (ι → Space)] : ¬CountableDenseHomogeneousSpace (ι → Space) := by
  intro h
  obtain ⟨u, hu⟩ := exists_dense_seq (ι → Space)
  have hd : DenseRange (sectionMap ∘ cube ∘ u) := dense_sectionMap.comp
    ((Function.Surjective.denseRange (f := cube) (fun x ↦ ⟨_, cube_sectionMap x⟩)).comp
      hu continuous_cube) continuous_sectionMap
  obtain ⟨x, hx⟩ := (dense_compl_sectionMap (ι := ι)).nonempty
  let D := range (sectionMap ∘ cube ∘ u)
  have hc : D.Countable := countable_range _
  obtain ⟨e, he⟩ := h.out D (insert x D) hc hd (hc.insert _) (Dense.mono (subset_insert _ _) hd)
  have hm : x ∈ e '' D := he.symm ▸ mem_insert _ _
  obtain ⟨_, ⟨n, rfl⟩, rfl⟩ := hm
  exact hx ⟨_, (map_section e (cube (u n))).symm⟩

end TopologyByExample.DirectionalInterval
