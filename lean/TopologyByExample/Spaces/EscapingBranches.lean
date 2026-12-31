/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapeExtensionStars
public import TopologyByExample.Spaces.PsiBranchMap
public import TopologyByExample.Cardinals.OpenAlgebras
public import Mathlib.Topology.Compactness.CountablyCompact
import TopologyByExample.Spaces.PsiDiscreteCovers

/-!
# Trees over escaping sequences in the binary branch space

The Ψ-space of all binary branches admits a continuous injection into
a compact metrizable space. In the extension by trees the compact open
neighbourhood of each branch remains clopen, while the shared point
makes the extension strongly star-compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.EscapingBranches

open PsiPartitions EscapeExtension

/-- The family of all branches of the binary tree. -/
abbrev family := branches (univ : Set Bits)

/-- The original Ψ-space. -/
abbrev Ground := family.Space

/-- The extension of the binary branch space by trees over escaping sequences. -/
abbrev Space := EscapeExtension Ground

/-- The isolated natural points and the shared point are dense. -/
theorem denseIsolated : DenseIsolatedPoints Space :=
  EscapeExtension.denseIsolated (family.dense.mono family.isolated)

/-- The extension is separable. -/
theorem separable : SeparableSpace Space := by
  have : SeparableSpace Ground := family.separableSpace
  infer_instance

/-- Each point has a countable neighbourhood. -/
theorem locallyCountable : LocallyCountableSpace Space := by
  have : LocallyCountableSpace Ground := family.locallyCountableSpace
  infer_instance

/-- The discrete layers of the original space and the layers of the added trees suffice. -/
theorem sigmaDiscrete : SigmaDiscreteSpace Space := by
  have : SigmaClosedDiscreteSpace Ground := PsiSpace.sigmaClosedDiscrete
  have : SigmaDiscreteSpace Ground := SigmaClosedDiscreteSpace.sigmaDiscrete
  infer_instance

/-- A compact open base for the extension. -/
theorem compactOpenBasis : PrespectralSpace Space := by
  have : PrespectralSpace Ground := family.compactOpenBasis
  infer_instance

/-- The closed subsets lying entirely in the original space are compact. -/
theorem isCompact_of_closed (F : Set Space) (hc : IsClosed F) (hs : F ⊆ range old) :
    IsCompact F := by
  have : T2Space Ground := family.t2Space
  have : PrespectralSpace Ground := family.compactOpenBasis
  obtain ⟨f, hf, hi⟩ := branches.continuous_injection univ
  exact isCompact_of_closed_old hf
    (fun _ ↦ (subsingleton_singleton.preimage hi).finite.isCompact) hc hs

/-- The compact sets of the original space are exactly its subsets closed in the extension. -/
theorem isClosed_iff_compact (K : Set Ground) : IsClosed (old '' K) ↔ IsCompact K := by
  have : T2Space Ground := family.t2Space
  exact ⟨fun h ↦ isOpenEmbedding_old.toIsEmbedding.isCompact_iff.mpr
    (isCompact_of_closed _ h (image_subset_range _ _)), isClosed_image_old⟩

/-- No countable closed set contains an added point. -/
theorem countable_closed {F : Set Space} (hc : F.Countable) (hf : IsClosed F) :
    F ⊆ range old :=
  subset_old_of_countable_closed hc hf

/-- The complement of the star of the shared point is compact. -/
theorem stronglyStarCompact : StarCover.StronglyStarCompact Space :=
  EscapeExtension.stronglyStarCompact isCompact_of_closed

/-- Every infinite set has an accumulation point. -/
theorem limitPointCompact : ∀ F : Set Space, F.Infinite → ∃ x, AccPt x (𝓟 F) :=
  EscapeExtension.limitPointCompact isCompact_of_closed

/-- Bounding the word length gives a countable open cover without a finite subcover. -/
theorem not_countablyCompact : ¬CountablyCompactSpace Space := by
  intro h
  let U (n : ℕ) : Set Space := {z | match z with
    | vertex _ w => w.length ≤ n
    | _ => True}
  have ho (n : ℕ) : IsOpen (U n) := by
    refine ⟨isOpen_univ, fun E w hw ↦ ⟨0, ?_⟩⟩
    rintro (x | _ | ⟨D, v⟩) hx
    · exact trivial
    · exact trivial
    exact hx.2.length_le.trans hw
  have hm : Monotone U := by
    rintro m n h (x | _ | ⟨E, w⟩) hx
    · exact trivial
    · exact trivial
    exact le_trans hx h
  have hc : univ ⊆ ⋃ n, U n := by
    rintro (x | _ | ⟨E, w⟩) _
    · exact mem_iUnion.mpr ⟨0, trivial⟩
    · exact mem_iUnion.mpr ⟨0, trivial⟩
    exact mem_iUnion.mpr ⟨w.length, le_refl w.length⟩
  obtain ⟨n, hn⟩ := h.isCountablyCompact_univ.elim_directed_cover U ho hc hm.directed_le
  have he : (List.replicate (n + 1) (0 : ℝ)).length ≤ n :=
    hn (mem_univ (vertex default (List.replicate (n + 1) 0)))
  simp at he

/-- Countable closed sets can be enclosed in compact clopen neighbourhoods. -/
theorem pseudonormal : PseudonormalSpace Space := by
  have : T2Space Ground := family.t2Space
  have : PrespectralSpace Ground := family.compactOpenBasis
  exact EscapeExtension.pseudonormal isCompact_of_closed

/-- Distinct branch tips give distinct compact clopen subsets. -/
theorem not_countablyManyClopenSets : ¬CountablyManyClopenSets Space := by
  have : T2Space Ground := family.t2Space
  have : Uncountable (univ : Set Bits) := Data.uncountable_of_continuum cardinality_fullTree
  let label (i : (univ : Set Bits)) : range family.trace := ⟨_, mem_range_self i⟩
  let U (i : (univ : Set Bits)) : {s : Set Space | IsClopen s} :=
    ⟨old '' PsiSpace.basic (label i) ∅,
      isClosed_image_old (PsiSpace.isCompact_basic _ _),
      isOpenEmbedding_old.isOpenMap _ (PsiSpace.isOpen_basic _ _)⟩
  have hi : Injective U := by
    intro i j he
    have hm : old (PsiSpace.point (label i)) ∈ (U j).val := by
      rw [← he]
      exact mem_image_of_mem _ (PsiSpace.mem_basic _ _)
    obtain ⟨x, hx, hx'⟩ := hm
    obtain rfl := old.inj hx'
    exact family.injective (congrArg Subtype.val (PsiSpace.inr_mem_basic_iff.mp hx))
  intro hc
  exact not_countable (α := (univ : Set Bits)) hi.countable

end TopologyByExample.EscapingBranches
