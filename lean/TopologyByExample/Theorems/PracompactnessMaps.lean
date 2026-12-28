/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PseudocompactSelectionsProducts
public import TopologyByExample.Theorems.PracompactnessProducts
import Mathlib.Tactic.TypeStar

/-!
# Selections under projections and inducing surjections

The section of a surjection inducing the topology is continuous with dense
range. This gives transfer in both directions for the Kolmogorov quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem dense_section {f : X → Y} (hi : IsInducing f) (hs : Function.Surjective f) :
    ∃ g : Y → X, Continuous g ∧ DenseRange g := by
  obtain ⟨g, hg⟩ := hs.hasRightInverse
  refine ⟨g, hi.continuous_iff.mpr ?_, ?_⟩
  · rw [show f ∘ g = id from funext hg]
    exact continuous_id
  · change Dense (range g)
    refine dense_iff_inter_open.mpr fun U ho hn ↦ ?_
    obtain ⟨V, -, rfl⟩ := hi.isOpen_iff.mp ho
    obtain ⟨x, hx⟩ := hn
    exact ⟨g (f x), show f (g (f x)) ∈ V from (hg (f x)).symm ▸ hx, mem_range_self _⟩

/-- Inducing surjections preserve and reflect total countable compactness. -/
theorem TotallyCountablyCompactSpace.induced_iff {f : X → Y} (hi : IsInducing f)
    (hs : Function.Surjective f) :
    TotallyCountablyCompactSpace X ↔ TotallyCountablyCompactSpace Y := by
  refine ⟨fun h ↦ h.image hi.continuous hs, fun h u ↦ ?_⟩
  obtain ⟨K, hk, hm⟩ := h (f ∘ u)
  refine ⟨f ⁻¹' K, hi.isCompact_iff.mpr ?_, hm⟩
  rwa [image_preimage_eq _ hs]

/-- Total countable compactness of the Kolmogorov quotient. -/
theorem TotallyCountablyCompactSpace.quotient_iff :
    TotallyCountablyCompactSpace (SeparationQuotient X) ↔ TotallyCountablyCompactSpace X :=
  (induced_iff SeparationQuotient.isInducing_mk SeparationQuotient.surjective_mk).symm

namespace CountablyPracompactSpace

/-- Countable pracompactness descends along either projection of a nonempty product. -/
theorem factors [Nonempty X] [Nonempty Y] :
    (CountablyPracompactSpace (X × Y) → CountablyPracompactSpace X) ∧
    (CountablyPracompactSpace (X × Y) → CountablyPracompactSpace Y) :=
  ⟨fun h ↦ h.dense_image continuous_fst Prod.fst_surjective.denseRange,
    fun h ↦ h.dense_image continuous_snd Prod.snd_surjective.denseRange⟩

/-- Evaluation reflects countable pracompactness from a countable power. -/
theorem of_power (h : CountablyPracompactSpace (ℕ → X)) : CountablyPracompactSpace X :=
  h.dense_image (continuous_apply 0) (Function.Surjective.denseRange fun x ↦ ⟨fun _ ↦ x, rfl⟩)

/-- Countable pracompactness is invariant under inducing surjections. -/
theorem induced_iff {f : X → Y} (hi : IsInducing f) (hs : Function.Surjective f) :
    CountablyPracompactSpace X ↔ CountablyPracompactSpace Y := by
  obtain ⟨g, hg, hd⟩ := dense_section hi hs
  exact ⟨fun h ↦ h.dense_image hi.continuous hs.denseRange, fun h ↦ h.dense_image hg hd⟩

/-- Countable pracompactness of the Kolmogorov quotient. -/
theorem quotient_iff :
    CountablyPracompactSpace (SeparationQuotient X) ↔ CountablyPracompactSpace X :=
  (induced_iff SeparationQuotient.isInducing_mk SeparationQuotient.surjective_mk).symm

end CountablyPracompactSpace

namespace SelectivelyPseudocompactSpace

/-- Selective pseudocompactness descends along either projection. -/
theorem factors [Nonempty X] [Nonempty Y] :
    (SelectivelyPseudocompactSpace (X × Y) → SelectivelyPseudocompactSpace X) ∧
    (SelectivelyPseudocompactSpace (X × Y) → SelectivelyPseudocompactSpace Y) :=
  ⟨fun h ↦ h.dense_image continuous_fst Prod.fst_surjective.denseRange,
    fun h ↦ h.dense_image continuous_snd Prod.snd_surjective.denseRange⟩

/-- Evaluation reflects selective pseudocompactness from a countable power. -/
theorem of_power (h : SelectivelyPseudocompactSpace (ℕ → X)) : SelectivelyPseudocompactSpace X :=
  h.dense_image (continuous_apply 0) (Function.Surjective.denseRange fun x ↦ ⟨fun _ ↦ x, rfl⟩)

/-- Selective pseudocompactness is invariant under inducing surjections. -/
theorem induced_iff {f : X → Y} (hi : IsInducing f) (hs : Function.Surjective f) :
    SelectivelyPseudocompactSpace X ↔ SelectivelyPseudocompactSpace Y := by
  obtain ⟨g, hg, hd⟩ := dense_section hi hs
  exact ⟨fun h ↦ h.dense_image hi.continuous hs.denseRange, fun h ↦ h.dense_image hg hd⟩

/-- Selective pseudocompactness of the Kolmogorov quotient. -/
theorem quotient_iff :
    SelectivelyPseudocompactSpace (SeparationQuotient X) ↔ SelectivelyPseudocompactSpace X :=
  (induced_iff SeparationQuotient.isInducing_mk SeparationQuotient.surjective_mk).symm

end SelectivelyPseudocompactSpace

namespace SequentiallyPseudocompactSpace

/-- Sequential pseudocompactness of a nonempty product. -/
theorem prod_iff [Nonempty X] [Nonempty Y] : SequentiallyPseudocompactSpace (X × Y) ↔
    SequentiallyPseudocompactSpace X ∧ SequentiallyPseudocompactSpace Y :=
  ⟨fun h ↦ ⟨h.dense_image continuous_fst Prod.fst_surjective.denseRange,
    h.dense_image continuous_snd Prod.snd_surjective.denseRange⟩, fun ⟨hx, hy⟩ ↦ hx.prod hy⟩

/-- Sequential pseudocompactness of a countable power. -/
theorem power_iff : SequentiallyPseudocompactSpace (ℕ → X) ↔ SequentiallyPseudocompactSpace X :=
  ⟨fun h ↦ h.dense_image (continuous_apply 0)
    (Function.Surjective.denseRange fun x ↦ ⟨fun _ ↦ x, rfl⟩), fun h ↦ pi fun _ ↦ h⟩

/-- Sequential pseudocompactness is invariant under inducing surjections. -/
theorem induced_iff {f : X → Y} (hi : IsInducing f) (hs : Function.Surjective f) :
    SequentiallyPseudocompactSpace X ↔ SequentiallyPseudocompactSpace Y := by
  obtain ⟨g, hg, hd⟩ := dense_section hi hs
  exact ⟨fun h ↦ h.dense_image hi.continuous hs.denseRange, fun h ↦ h.dense_image hg hd⟩

/-- Sequential pseudocompactness of the Kolmogorov quotient. -/
theorem quotient_iff :
    SequentiallyPseudocompactSpace (SeparationQuotient X) ↔ SequentiallyPseudocompactSpace X :=
  (induced_iff SeparationQuotient.isInducing_mk SeparationQuotient.surjective_mk).symm

end SequentiallyPseudocompactSpace

namespace SelectivelySequentiallyPseudocompactSpace

/-- Selective sequential pseudocompactness of a nonempty product. -/
theorem prod_iff [Nonempty X] [Nonempty Y] : SelectivelySequentiallyPseudocompactSpace (X × Y) ↔
    SelectivelySequentiallyPseudocompactSpace X ∧ SelectivelySequentiallyPseudocompactSpace Y :=
  ⟨fun h ↦ ⟨h.dense_image continuous_fst Prod.fst_surjective.denseRange,
    h.dense_image continuous_snd Prod.snd_surjective.denseRange⟩, fun ⟨hx, hy⟩ ↦ hx.prod hy⟩

/-- Selective sequential pseudocompactness of a countable power. -/
theorem power_iff : SelectivelySequentiallyPseudocompactSpace (ℕ → X) ↔
    SelectivelySequentiallyPseudocompactSpace X :=
  ⟨fun h ↦ h.dense_image (continuous_apply 0)
    (Function.Surjective.denseRange fun x ↦ ⟨fun _ ↦ x, rfl⟩), fun h ↦ pi fun _ ↦ h⟩

/-- Selective sequential pseudocompactness is invariant under inducing surjections. -/
theorem induced_iff {f : X → Y} (hi : IsInducing f) (hs : Function.Surjective f) :
    SelectivelySequentiallyPseudocompactSpace X ↔ SelectivelySequentiallyPseudocompactSpace Y := by
  obtain ⟨g, hg, hd⟩ := dense_section hi hs
  exact ⟨fun h ↦ h.dense_image hi.continuous hs.denseRange, fun h ↦ h.dense_image hg hd⟩

/-- Selective sequential pseudocompactness of the Kolmogorov quotient. -/
theorem quotient_iff : SelectivelySequentiallyPseudocompactSpace (SeparationQuotient X) ↔
    SelectivelySequentiallyPseudocompactSpace X :=
  (induced_iff SeparationQuotient.isInducing_mk SeparationQuotient.surjective_mk).symm

end SelectivelySequentiallyPseudocompactSpace

end TopologyByExample
