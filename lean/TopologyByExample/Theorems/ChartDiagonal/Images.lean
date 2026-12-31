/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Detection
public import TopologyByExample.Theorems.Submetrizable
import Mathlib.Topology.MetricSpace.Sequences

/-!
# Separable spaces whose metric images identify points

A continuous map into a metric space has a second countable range if
the source is separable. When countably many projections always have a
common later stage, closure detection makes the map constant on the
fibres of a single projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open TopologicalSpace

universe u

variable {X : Type u} {ι M : Type*} [TopologicalSpace X] [TopologicalSpace M] [Preorder ι]
  {f : ι → X → M}

/-- Every continuous map to a second countable Hausdorff space is
constant on the fibres of some projection. -/
theorem Detects.factor {Y : Type*} [TopologicalSpace Y] [T1Space Y]
    [SecondCountableTopology Y] (h : Detects f)
    (hb : ∀ S : Set ι, S.Countable → BddAbove S) {g : X → Y} (hg : Continuous g) :
    ∃ i, ∀ p q, f i p = f i q → g p = g q := by
  obtain ⟨i, hi⟩ := h.constant hb ((countable_countableBasis Y).image (preimage g))
    (by rintro _ ⟨V, hv, rfl⟩; exact (isOpen_of_mem_countableBasis hv).preimage hg)
  refine ⟨i, fun p q he ↦ ?_⟩
  by_contra hn
  obtain ⟨V, hv, hp, hV⟩ := (isBasis_countableBasis Y).exists_subset_of_mem_open
    (show g p ∈ ({g q} : Set Y)ᶜ from hn) isClosed_singleton.isOpen_compl
  exact hV (hi _ (mem_image_of_mem _ hv) p q he hp) rfl

/-- If the projections all identify points, the space cannot be
submetrizable. -/
theorem Detects.not_submetrizable [SeparableSpace X] (h : Detects f)
    (hb : ∀ S : Set ι, S.Countable → BddAbove S) (hn : ∀ i, ¬Injective (f i)) :
    ¬ SubmetrizableSpace X := by
  have aux {Y : Type u} [TopologicalSpace Y] [MetrizableSpace Y] {g : X → Y}
      (hg : Continuous g) (hs : Surjective g) (hi : Injective g) : False := by
    have : SeparableSpace Y := hs.denseRange.separableSpace hg
    let _ := metrizableSpaceMetric Y
    obtain ⟨i, hh⟩ := h.factor hb hg
    exact hn i fun p q he ↦ hi (hh p q he)
  intro hs
  obtain ⟨t, ht, hm⟩ := hs.exists_metrizable_le
  exact @aux X t hm id (continuous_id_of_le ht) surjective_id injective_id

end TopologyByExample.ChartDiagonal
