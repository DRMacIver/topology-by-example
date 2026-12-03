/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldInducedOriginProfile

/-!
# Closed origin copies for the induced profile

The positive part of the recovered ordinal profile is homeomorphic to the
actual origin subspace. Closedness, checked on the open plane stages, therefore
gives the closed embeddings required to transfer the ordinal obstructions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

namespace StageData

variable (D : StageData)

/-- Closedness of the literal origin set is detected on the open completed stages. -/
theorem isClosed_originRange_of_stages
    (h : ∀ a : Index, IsClosed (D.unionData.inclusion a ⁻¹' range D.literalOrigin)) :
    IsClosed (range D.literalOrigin) := by
  rw [← isOpen_compl_iff, D.unionData.isOpen_iff]
  intro a
  rw [preimage_compl, isOpen_compl_iff]
  exact h a

end StageData

namespace InducedOriginControl

variable {D : StageData} {G : ClubGuessingStarSequence} {S : StationaryLevels}
  (H : InducedOriginControl D G S)

/-- The recovered positive profile has exactly the topology of the actual origins. -/
def positiveHomeomorph : D.PositiveOrigins ≃ₜ H.profile.PositiveSpace := by
  change D.PositiveOrigins ≃ₜ {a : D.OriginOrdinals // zero < (a : Index)}
  exact D.isOpenEmbedding_positiveVal.isEmbedding.toHomeomorph.trans
    (Homeomorph.setCongr D.range_positiveVal)

/-- The identification preserves every ordinal label. -/
@[simp] theorem positiveHomeomorph_apply_val (a : D.PositiveOrigins) :
    ((H.positiveHomeomorph a).val : Index) = a.val := rfl

/-- The inverse identification also preserves every ordinal label. -/
@[simp] theorem positiveHomeomorph_symm_val (a : H.profile.PositiveSpace) :
    (H.positiveHomeomorph.symm a).val = (a.val : Index) := by
  exact congrArg (fun b : H.profile.PositiveSpace ↦ (b.val : Index))
    (H.positiveHomeomorph.apply_symm_apply a)

/-- The profile's origin map is the actual subspace embedding. -/
theorem isEmbedding_originMap : IsEmbedding (originMap D H.profile) := by
  convert D.isEmbedding_literalOrigin.comp H.positiveHomeomorph.symm.isEmbedding using 1
  funext a
  exact congrArg (fun b : PositiveIndex ↦ (origin b : D.Space))
    (Subtype.ext (H.positiveHomeomorph_symm_val a).symm)

/-- The profile map and the literal map have the same ambient range. -/
theorem range_originMap : range (originMap D H.profile) = range D.literalOrigin := by
  ext p
  constructor
  · rintro ⟨a, rfl⟩
    exact ⟨⟨a.val, a.property⟩, rfl⟩
  · rintro ⟨a, rfl⟩
    exact ⟨⟨a.val, a.property⟩, rfl⟩

/-- Closedness of the actual origin set gives a closed embedding of the positive profile. -/
theorem isClosedEmbedding_originMap (hclosed : IsClosed (range D.literalOrigin)) :
    IsClosedEmbedding (originMap D H.profile) :=
  ⟨H.isEmbedding_originMap, H.range_originMap.symm ▸ hclosed⟩

/-- Every bounded origin copy is a closed embedding in its actual plane stage. -/
theorem originStageData (hclosed : IsClosed (range D.literalOrigin)) :
    OriginStageData D H.profile where
  closedEmbedding a := by
    have hi : IsClosedEmbedding
        (Subtype.val : PositiveInitial H.profile a → H.profile.PositiveSpace) :=
      ((H.profile.isClopen_initial a).isClosed.preimage
        continuous_subtypeVal).isClosedEmbedding_subtypeVal
    apply IsClosedEmbedding.of_comp
      (hg := (D.unionData.isOpenEmbedding_inclusion a).isEmbedding)
    exact (H.isClosedEmbedding_originMap hclosed).comp hi

end InducedOriginControl

end TopologyByExample.GoodManifold
