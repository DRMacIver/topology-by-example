/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SelectionRegularClosed
public import TopologyByExample.Theorems.CompactBoundedProducts
public import TopologyByExample.Theorems.PracompactnessProducts
public import TopologyByExample.Theorems.TinyBundle044
public import TopologyByExample.Theorems.ClosureCoverImages
import Mathlib.Tactic.TypeStar

/-!
# Sequence compactness of uniform-height cones

An upper part of the cone has regular closed closure projecting
continuously onto the base. The forward direction uses cylinder collapse.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace UniformCone

variable {X : Type*} [TopologicalSpace X]

/-- A regular closed subspace of the cone maps continuously onto the base. -/
theorem upper_projection (X : Type*) [TopologicalSpace X] :
    ∃ U : Set (UniformCone X), IsOpen U ∧ ∃ f : closure U → X,
      Continuous f ∧ Function.Surjective f := by
  let U : Set (UniformCone X) := {z | (1 : ℝ) / 2 < height z}
  have hu : IsOpen U := isOpen_lt continuous_const continuous_height
  have hs : closure U ⊆ {z | (1 : ℝ) / 2 ≤ height z} :=
    closure_minimal (fun z hz ↦ (show (1 : ℝ) / 2 < height z from hz).le)
      (isClosed_le continuous_const continuous_height)
  have hh (z : closure U) : ∃ p : X × ConeHeight, of p = z.val := by
    have hz : (1 : ℝ) / 2 ≤ height z.val := hs z.property
    rcases z with ⟨_ | p, _⟩
    · change (1 : ℝ) / 2 ≤ 0 at hz
      norm_num at hz
    exact ⟨p, rfl⟩
  choose p hp using hh
  have hc : Continuous p := by
    apply isOpenEmbedding_of.isEmbedding.isInducing.continuous_iff.mpr
    rw [show of ∘ p = Subtype.val from funext hp]
    exact continuous_subtypeVal
  refine ⟨U, hu, Prod.fst ∘ p, continuous_fst.comp hc, fun x ↦ ?_⟩
  have hx : base x ∈ U := by
    change (1 : ℝ) / 2 < 1
    norm_num
  let z : closure U := ⟨base x, subset_closure hx⟩
  exact ⟨z, congrArg Prod.fst (of_injective (show of (p z) = of
    (x, ⟨1, by norm_num, le_rfl⟩) from hp z))⟩

private theorem compact_empty [IsEmpty X] : CompactSpace (UniformCone X) := by
  have : Subsingleton (UniformCone X) := by unfold UniformCone; infer_instance
  infer_instance

private theorem seqCompact_empty [IsEmpty X] : SeqCompactSpace (UniformCone X) := by
  have : Subsingleton (UniformCone X) := by unfold UniformCone; infer_instance
  exact ⟨fun _ _ ↦ ⟨apex, trivial, id, strictMono_id,
    tendsto_const_nhds.congr fun _ ↦ Subsingleton.elim _ _⟩⟩

/-- Total countable compactness passes both ways between a cone and its base. -/
theorem totallyCountablyCompact_iff :
    TotallyCountablyCompactSpace (UniformCone X) ↔ TotallyCountablyCompactSpace X := by
  constructor
  · exact fun h ↦ h.preimage isClosedEmbedding_base.isProperMap
  intro h
  rcases isEmpty_or_nonempty X with he | hn
  · have := seqCompact_empty (X := X)
    exact .of_seqCompact
  have hi : TotallyCountablyCompactSpace unitInterval := .of_seqCompact
  exact (h.prod hi).image continuous_collapse surjective_collapse

/-- Countable pracompactness passes both ways between a cone and its base. -/
theorem countablyPracompact_iff :
    CountablyPracompactSpace (UniformCone X) ↔ CountablyPracompactSpace X := by
  constructor
  · intro h
    obtain ⟨U, ho, f, hf, hs⟩ := upper_projection X
    exact (h.closure_open ho).dense_image hf hs.denseRange
  intro h
  rcases isEmpty_or_nonempty X with he | hn
  · have := compact_empty (X := X)
    exact .of_countablyCompact
  have hi : TotallyCountablyCompactSpace unitInterval := .of_seqCompact
  exact (h.prod_totally hi).dense_image continuous_collapse surjective_collapse.denseRange

/-- Selective pseudocompactness passes both ways between a cone and its base. -/
theorem selectivelyPseudocompact_iff :
    SelectivelyPseudocompactSpace (UniformCone X) ↔ SelectivelyPseudocompactSpace X := by
  constructor
  · intro h
    obtain ⟨U, ho, f, hf, hs⟩ := upper_projection X
    exact (h.closure_open ho).dense_image hf hs.denseRange
  intro h
  rcases isEmpty_or_nonempty X with he | hn
  · have := seqCompact_empty (X := X)
    exact SelectivelySequentiallyPseudocompactSpace.of_seqCompact.selectivelyPseudocompact
  have hi : TotallyCountablyCompactSpace unitInterval := .of_seqCompact
  exact (h.prod_totally hi).dense_image continuous_collapse surjective_collapse.denseRange

/-- Sequential pseudocompactness passes both ways between a cone and its base. -/
theorem sequentiallyPseudocompact_iff :
    SequentiallyPseudocompactSpace (UniformCone X) ↔ SequentiallyPseudocompactSpace X := by
  constructor
  · intro h
    obtain ⟨U, ho, f, hf, hs⟩ := upper_projection X
    exact (h.closure_open ho).dense_image hf hs.denseRange
  intro h
  rcases isEmpty_or_nonempty X with he | hn
  · have := seqCompact_empty (X := X)
    exact SelectivelySequentiallyPseudocompactSpace.of_seqCompact.sequentiallyPseudocompact
  have hi : SelectivelySequentiallyPseudocompactSpace unitInterval := .of_seqCompact
  exact (h.prod hi.sequentiallyPseudocompact).dense_image continuous_collapse
    surjective_collapse.denseRange

/-- Selective sequential pseudocompactness passes both ways for a cone. -/
theorem selectivelySequentiallyPseudocompact_iff :
    SelectivelySequentiallyPseudocompactSpace (UniformCone X) ↔
      SelectivelySequentiallyPseudocompactSpace X := by
  constructor
  · intro h
    obtain ⟨U, ho, f, hf, hs⟩ := upper_projection X
    exact (h.closure_open ho).dense_image hf hs.denseRange
  intro h
  rcases isEmpty_or_nonempty X with he | hn
  · have := seqCompact_empty (X := X)
    exact .of_seqCompact
  have hi : SelectivelySequentiallyPseudocompactSpace unitInterval := .of_seqCompact
  exact (h.prod hi).dense_image continuous_collapse surjective_collapse.denseRange

/-- Feeble compactness passes both ways between a cone and its base. -/
theorem feeblyCompact_iff :
    FeeblyCompactSpace (UniformCone X) ↔ FeeblyCompactSpace X := by
  constructor
  · intro h
    obtain ⟨U, ho, f, hf, hs⟩ := upper_projection X
    exact (h.closure_open ho).dense_image hf hs.denseRange
  intro h
  rcases isEmpty_or_nonempty X with he | hn
  · have := seqCompact_empty (X := X)
    exact (SelectivelySequentiallyPseudocompactSpace.of_seqCompact
      (X := UniformCone X)).sequentiallyPseudocompact.feeblyCompact
  have hi : QuasiHClosedSpace unitInterval := .of_compact
  exact (h.prod_quasiHClosed hi).dense_image continuous_collapse surjective_collapse.denseRange

/-- Compact-boundedness passes both ways between a cone and its base. -/
theorem compactBounded_iff :
    CompactBoundedSpace (UniformCone X) ↔ CompactBoundedSpace X := by
  constructor
  · intro h
    obtain ⟨U, ho, f, hf, hs⟩ := upper_projection X
    exact (h.closure_open ho).dense_image hf hs.denseRange
  intro h
  rcases isEmpty_or_nonempty X with he | hn
  · have := compact_empty (X := X)
    exact .of_compact_dense isCompact_univ dense_univ
  have hi : CompactBoundedSpace unitInterval := .of_compact_dense isCompact_univ dense_univ
  exact (h.prod hi).dense_image continuous_collapse surjective_collapse.denseRange

/-- Weak compact-boundedness passes both ways between a cone and its base. -/
theorem weaklyCompactBounded_iff :
    WeaklyCompactBoundedSpace (UniformCone X) ↔ WeaklyCompactBoundedSpace X := by
  constructor
  · intro h
    obtain ⟨U, ho, f, hf, hs⟩ := upper_projection X
    exact (h.closure_open ho).dense_image hf hs.denseRange
  intro h
  rcases isEmpty_or_nonempty X with he | hn
  · have := compact_empty (X := X)
    exact (CompactBoundedSpace.of_compact_dense isCompact_univ dense_univ).weakly
  have hi : CompactBoundedSpace unitInterval := .of_compact_dense isCompact_univ dense_univ
  exact (h.prod hi.weakly).dense_image continuous_collapse surjective_collapse.denseRange

end UniformCone

end TopologyByExample
