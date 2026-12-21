/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrderedTags
public import TopologyByExample.Spaces.UpperChain.OrdinalLayers
public import TopologyByExample.Spaces.UpperChain.Local
import TopologyByExample.Theorems.LeafBundle013
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Well-ordered tags on ordinal layers below a Scott chain

The Scott chain consists precisely of points comparable with every other
point. Its complement is rigid. This gives a topological homeomorphism
group for the compact-open topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

namespace UpperChain

variable {K : Type} [TopologicalSpace K]

private theorem lower_iff_incomparable (h : ∀ z : K, ∃ w, ¬(z ⤳ w ∨ w ⤳ z))
    (p : Point K) : p ∈ range Point.lower ↔ ∃ q, ¬(p ⤳ q ∨ q ⤳ p) := by
  cases p with
  | lower x =>
    obtain ⟨y, hy⟩ := h x
    refine iff_of_true (mem_range_self _) ⟨Point.lower y, ?_⟩
    rwa [lowerEmbedding.isInducing.specializes_iff, lowerEmbedding.isInducing.specializes_iff]
  | upper x =>
    exact iff_of_false (by simp) (by rintro ⟨q, hq⟩; exact hq (comparable x q))

/-- A rigid lower space in which no point is comparable with all the others
gives a topological homeomorphism group after adding the upper chain. -/
theorem compactOpen_of_rigid [RigidSpace K] (h : ∀ z : K, ∃ w, ¬(z ⤳ w ∨ w ⤳ z)) :
    CompactOpenHomeoGroup (Point K) := by
  have : CompactOpenHomeoGroup K := HomeoGroups.rigid_compactOpenHomeoGroup
  apply compactOpen_of_invariant
  intro e z
  rw [lower_iff_incomparable h, lower_iff_incomparable h, e.surjective.exists]
  simp only [e.isInducing.specializes_iff]

end UpperChain

namespace TaggedChain

open OrdinalLayerChain (part isOpen_part)

/-- The well-order used to distinguish the tags. -/
abbrev order : LinearOrder part := (exists_ord_eq_type_lt part).choose

attribute [local instance] order

private theorem wf : WellFoundedLT part := (exists_ord_eq_type_lt part).choose_spec.choose

/-- Two discrete layers below the retained ordinal intervals and their original points. -/
abbrev Lower := OrderedTags.Point part order

/-- All three layers below the Scott chain. -/
abbrev Space := UpperChain.Point Lower

private theorem no_top (x : part) : ∃ y : part, ¬x ⤳ y := by
  have : Nontrivial (Ultrafilter ℕ) := Ultrafilter.pure_injective.nontrivial
  let f : Ultrafilter ℕ → part := fun y ↦ ⟨OrdinalLayers.Point.base y, trivial⟩
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.of_comp_iff.mp OrdinalLayers.embedding
  obtain ⟨x, hx⟩ := x
  cases x with
  | base v =>
    obtain ⟨w, hw⟩ := exists_ne v
    exact ⟨f w, fun h ↦ hw (hf.isInducing.specializes_iff.mp (show f v ⤳ f w from h)).eq.symm⟩
  | node i d p =>
    refine ⟨f (pure 0), fun h ↦ ?_⟩
    have hs := IsInducing.subtypeVal.specializes_iff.mpr h
    have he := hs.mem_closed (OrdinalLayers.closed_node i d p) rfl
    cases (show OrdinalLayers.Point.base (pure 0) = OrdinalLayers.Point.node i d p from he)

/-- The original ultrafilters embed in the tagged space and in the chain extension. -/
theorem contains : ContainsBetaNat Space := by
  let f : Ultrafilter ℕ → part := fun y ↦ ⟨OrdinalLayers.Point.base y, trivial⟩
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.of_comp_iff.mp OrdinalLayers.embedding
  exact ⟨_, UpperChain.lowerEmbedding.isEmbedding.comp
    (OrderedTags.oldEmbedding.isEmbedding.comp hf)⟩

/-- The tags and the upper chain do not increase the cardinal bound. -/
theorem size : #Space ≤ 2 ^ continuum :=
  UpperChain.cardinal (OrderedTags.size OrdinalLayerChain.cardinal)

/-- Countable dimension is preserved by both additions. -/
theorem dimension : CountableDimensionalSpace Space := by
  have := OrdinalLayers.countableDimensional
  exact UpperChain.countableDimensional_of_lower (OrderedTags.dimension
    (PolishSpaces.countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal))

/-- Well-ordered nets detect closed sets. -/
theorem pseudo : RadialMore.Pseudo Space :=
  UpperChain.pseudoradial (OrderedTags.pseudo
    (RadialMore.Pseudo.of_openEmbedding isOpen_part.isOpenEmbedding_subtypeVal
      OrdinalLayers.pseudoradial))

/-- Compact Hausdorff tests detect openness. -/
theorem generated : CompactlyGeneratedSpace Space := by
  have := OrdinalLayers.k2
  exact UpperChain.generated_of_lower (OrderedTags.generated
    (CompactTests.generated_open isOpen_part.isOpenEmbedding_subtypeVal))

/-- The points are topologically distinguishable. -/
theorem t0 : T0Space Space := by
  have := OrdinalLayers.t0
  have : T0Space Lower := OrderedTags.t0
  exact UpperChain.t0

/-- The extension has generic points for all nonempty irreducible closed sets. -/
theorem sober : QuasiSober Space := by
  have := OrdinalLayers.sober
  have : QuasiSober Lower := OrderedTags.sober isOpen_part.isOpenEmbedding_subtypeVal.quasiSober
  exact UpperChain.quasiSober

/-- In the compact-open topology the homeomorphisms form a topological group. -/
theorem compactOpen : CompactOpenHomeoGroup Space := by
  have := OrdinalLayers.t0
  have := wf
  have : RigidSpace Lower := OrderedTags.rigid
  exact UpperChain.compactOpen_of_rigid (OrderedTags.incomparable no_top)

end TaggedChain

end TopologyByExample
