/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartShrinking.Levels
public import TopologyByExample.Spaces.GoodManifoldPart05

/-!
# Countable extent of Good's Dowker manifold

Trace a closed discrete subset first in the open strip, then on the
origins. The club-guessing argument puts all remaining points in a
single plane stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartShrinking

open OrdinalCombinatorics GoodManifold TopologicalSpace

variable {G : ClubGuessingStarSequence} {S : StationaryLevels}
  {P : OriginProfile G S} {D : StageData}

/-- Every controlled surface in Good's construction has countable extent. -/
theorem surface_extent (H : SurfaceControl D P) :
    ∀ A : Set D.Space, ¬ A.Countable → ∃ x, AccPt x (𝓟 A) := by
  refine countableExtent_iff.mpr fun A hc hd ↦ ?_
  let : LocallyCompactSpace (Ioo (0 : ℝ) 1) := isOpen_Ioo.locallyCompactSpace
  have he := H.stripEmbedding
  have hs := countableExtent_iff.mp strip_extent _ (hc.preimage he.continuous)
    (hd.preimage he.continuous.continuousOn he.injective)
  obtain ⟨b, hb⟩ := exists_bound_of_countable
    (countable_indices H.fibreControl (injective_originMap D P) hc hd)
  let : SecondCountableTopology (D.Stage b) :=
    (D.planeChart b).isInducing.secondCountableTopology
  have hi := D.unionData.isOpenEmbedding_inclusion b
  have ht := (hc.preimage hi.continuous).isLindelof.countable_of_isDiscrete
    (hd.preimage hi.continuous.continuousOn hi.injective)
  refine ((hs.image (stripPoint : Strip → D.Space)).union
    (ht.image (D.unionData.inclusion b))).mono ?_
  intro p hp
  cases p with
  | inl p => exact Or.inl ⟨p, hp, rfl⟩
  | inr p =>
    have hpb := hb (show p.1.val ∈ H.fibreControl.fibreIndices A from ⟨p.1.property, p.2, hp⟩)
    have hm : fibrePoint p.1 p.2 ∈ stage b := (show p.1.val < b from hpb).le
    exact Or.inr ⟨⟨_, hm⟩, hp, rfl⟩

/-- Under club guessing with cofinal intersections Good's Dowker
manifold has countable extent. -/
theorem manifold_extent (h : ClubGuessingStar) :
    ∀ A : Set (GoodManifold.Space h), ¬ A.Countable → ∃ x, AccPt x (𝓟 A) :=
  surface_extent (space_control h)

end TopologyByExample.ChartShrinking
