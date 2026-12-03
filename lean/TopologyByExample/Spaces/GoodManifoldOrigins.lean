/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldStages
public import TopologyByExample.Spaces.GoodManifoldOriginObstructions

/-!
# The closed origin subspace in the coherent surface

If the bounded origin copies have their constructed topology as closed subspaces
of the plane stages, they assemble into a closed copy of the positive ordinal
space in the coherent union. This transports both ordinal obstructions. Actual
stage charts and origin embeddings are construction inputs, not asserted
existence results.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

variable {G : ClubGuessingStarSequence} {S : StationaryLevels}
variable (D : StageData) (P : OriginProfile G S)

/-- The positive origins present in a bounded stage. -/
abbrev PositiveInitial (a : Index) := {b : P.PositiveSpace // (b.val : Index) ≤ a}

/-- The bounded positive initial segment is open in the positive ordinal topology. -/
theorem isOpenEmbedding_positiveInitial (a : Index) :
    IsOpenEmbedding (Subtype.val : PositiveInitial P a → P.PositiveSpace) :=
  ((P.isClopen_initial a).isOpen.preimage continuous_subtypeVal).isOpenEmbedding_subtypeVal

/-- The bounded origin copy in a completed plane stage. -/
def stageOrigin (a : Index) (b : PositiveInitial P a) : D.Stage a :=
  ⟨origin ⟨b.val.val, b.val.property⟩, b.property⟩

/-- The origin copy in the eventual coherent union. -/
def originMap (a : P.PositiveSpace) : D.Space := origin ⟨a.val, a.property⟩

/-- The origin map is injective already at the level of carriers. -/
theorem injective_originMap : Function.Injective (originMap D P) := by
  intro a b h
  apply Subtype.ext
  exact congrArg (fun p : PositiveIndex × Fibre ↦ p.1.val) (Sum.inr.inj h)

/-- The origin-copy statement retained by the individual attachments. -/
structure OriginStageData : Prop where
  /-- Each bounded origin copy is a closed embedding into its plane stage. -/
  closedEmbedding : ∀ a : Index, IsClosedEmbedding (stageOrigin D P a)

namespace OriginStageData

variable {D P} (O : OriginStageData D P)

include O

/-- Local continuity of the origin copies gives global continuity. -/
theorem continuous_originMap : Continuous (originMap D P) := by
  constructor
  intro U hU
  rw [isOpen_iff_forall_mem_open]
  intro x hx
  let a : Index := x.val
  let W : Set (PositiveInitial P a) :=
    (fun b ↦ D.unionData.inclusion a (stageOrigin D P a b)) ⁻¹' U
  have hW : IsOpen W := hU.preimage
    ((D.unionData.continuous_inclusion a).comp (O.closedEmbedding a).continuous)
  refine ⟨Subtype.val '' W, ?_,
    (isOpenEmbedding_positiveInitial P a).isOpenMap W hW, ?_⟩
  · rintro y ⟨b, hb, rfl⟩
    exact hb
  · exact ⟨⟨x, le_rfl⟩, hx, rfl⟩

omit O in
/-- A stage trace of an origin image is the corresponding bounded origin image. -/
theorem preimage_originMap_image (a : Index) (C : Set P.PositiveSpace) :
    D.unionData.inclusion a ⁻¹' (originMap D P '' C) =
      stageOrigin D P a '' ((Subtype.val : PositiveInitial P a → P.PositiveSpace) ⁻¹' C) := by
  ext y
  constructor
  · rintro ⟨b, hb, he⟩
    have hba : (b.val : Index) ≤ a := by
      change origin ⟨b.val, b.property⟩ ∈ stage a
      rw [show origin ⟨b.val, b.property⟩ = y.val from he]
      exact y.property
    exact ⟨⟨b, hba⟩, hb, Subtype.ext he⟩
  · rintro ⟨b, hb, he⟩
    exact ⟨b.val, hb, congrArg Subtype.val he⟩

/-- Closedness of the bounded copies gives closedness of the entire origin map. -/
theorem isClosedMap_originMap : IsClosedMap (originMap D P) := by
  intro C hC
  rw [← isOpen_compl_iff, D.unionData.isOpen_iff]
  intro a
  rw [preimage_compl, isOpen_compl_iff, preimage_originMap_image (D := D) (P := P)]
  exact (O.closedEmbedding a).isClosedMap _ (hC.preimage continuous_subtypeVal)

/-- The positive ordinal origin space embeds as a closed subspace of the coherent surface. -/
theorem isClosedEmbedding_originMap : IsClosedEmbedding (originMap D P) :=
  .of_continuous_injective_isClosedMap O.continuous_originMap
    (injective_originMap D P) O.isClosedMap_originMap

/-- The coherent surface fails countable metacompactness. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace D.Space := by
  intro h
  let := h
  exact P.positive_not_countablyMetacompactSpace
    O.isClosedEmbedding_originMap.countablyMetacompactSpace

/-- The coherent surface fails complete normality. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace D.Space := by
  intro h
  let := h
  exact P.positive_not_completelyNormalSpace
    O.isClosedEmbedding_originMap.isEmbedding.isInducing.completelyNormalSpace

end OriginStageData

end TopologyByExample.GoodManifold
