/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Space
public import TopologyByExample.Theorems.CountableSpread
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Covering properties of the space with bridges

The closed set of centres and the two circles account for every point.
This lets us read several covering properties directly from the centre space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

open Circles

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

theorem separable_part [HereditarilySeparableSpace X] {f : X → Y} (hf : Continuous f)
    (S : Set Y) : IsSeparable (((↑) : S → Y) ⁻¹' range f) := by
  have := HereditarilySeparableSpace.out (f ⁻¹' S)
  let g : (f ⁻¹' S) → S := fun a ↦ ⟨f a.val, a.property⟩
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  refine (isSeparable_range hg).mono ?_
  rintro y ⟨x, hx⟩
  exact ⟨⟨x, show f x ∈ S from hx.symm ▸ y.property⟩, Subtype.ext hx⟩

theorem countable_part [CountableSpread X] {f : X → Y} (hf : IsEmbedding f)
    {S : Set Y} (h : IsDiscrete S) : (S ∩ range f).Countable := by
  have hs := CountableSpread.out _ (h.preimage hf.continuous.continuousOn hf.injective)
  refine (hs.image f).mono ?_
  rintro _ ⟨hy, x, rfl⟩
  exact ⟨x, hy, rfl⟩

theorem circle_hereditary : HereditarilySeparableSpace Loop := by
  have := Circles.second_countable
  exact ⟨fun _ ↦ inferInstance⟩

variable (T : Layout X) [Countable T.leaf]

omit [TopologicalSpace X] in
theorem cases_cover (y : Space T) :
    y ∈ range (embed T) ∨ y ∈ range (blocks T) ∨ y ∈ range (bridges T) := by
  by_cases h : y ∈ range (embed T)
  · exact Or.inl h
  exact Or.inr ((complement T).subset h)

theorem hereditary (h : Realizes T) [HereditarilySeparableSpace X] :
    HereditarilySeparableSpace (Space T) := by
  have := circle_hereditary
  constructor
  intro S
  rw [← isSeparable_univ_iff]
  exact ((separable_part (embedding T h).continuous S).union
    ((separable_part (open_blocks T).continuous S).union
      (separable_part (open_bridges T).continuous S))).mono fun y _ ↦ cases_cover T y.val

theorem countable_spread (h : Realizes T) [CountableSpread X] : CountableSpread (Space T) := by
  have := circle_hereditary
  have : CountableSpread Loop := countableSpread_of_hereditarilySeparable
  constructor
  intro S hd
  refine ((countable_part (embedding T h).isEmbedding hd).union
    ((countable_part (open_blocks T).isEmbedding hd).union
    (countable_part (open_bridges T).isEmbedding hd))).mono ?_
  intro y hy
  rcases cases_cover T y with h | h | h
  · exact Or.inl ⟨hy, h⟩
  · exact Or.inr (.inl ⟨hy, h⟩)
  exact Or.inr (.inr ⟨hy, h⟩)

theorem compact_iff (h : Realizes T) : CompactSpace (Space T) ↔ CompactSpace X := by
  refine ⟨fun _ ↦ (embedding T h).compactSpace, fun _ ↦ ?_⟩
  rw [← isCompact_univ_iff, ← union_compl_self (range (embed T))]
  exact (isCompact_range (embedding T h).continuous).union (compact_complement T)

theorem countably_compact_iff (h : Realizes T) :
    CountablyCompactSpace (Space T) ↔ CountablyCompactSpace X := by
  rw [← isCountablyCompact_univ_iff, ← isCountablyCompact_univ_iff,
    (embedding T h).isEmbedding.isCountablyCompact_iff, image_univ]
  refine ⟨fun hc ↦ ?_, fun hc ↦ ?_⟩
  · have := isCountablyCompact_univ_iff.mp hc
    exact (closed_centres T).isCountablyCompact
  rw [← union_compl_self (range (embed T))]
  exact hc.union (compact_complement T).isCountablyCompact

theorem lindelof_iff (h : Realizes T) : LindelofSpace (Space T) ↔ LindelofSpace X := by
  refine ⟨fun _ ↦ (embedding T h).LindelofSpace, fun _ ↦ ?_⟩
  rw [← isLindelof_univ_iff, ← union_compl_self (range (embed T))]
  exact (isLindelof_range (embedding T h).continuous).union (compact_complement T).isLindelof

end TopologyByExample.HalfLineBridges
