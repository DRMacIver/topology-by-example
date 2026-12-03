/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldLocal
public import TopologyByExample.Spaces.GoodManifoldInducedOriginEmbedding
public import TopologyByExample.Spaces.GoodManifoldNormal

/-!
# Global controls from the constructed local stages

A coherent family satisfying the retained local predicate yields the actual
surface controls on its open union. The ordinal profile is the topology induced
on its literal origins, with zero adjoined as an isolated point. No family
existence is asserted until the positive attachment construction supplies it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- The standard inclusion of a bounded strip into the original long strip. -/
def boundedStripInStrip (a : Index) (p : BoundedStrip a) : Strip :=
  (⟨p.1.val, p.1.property.1⟩, p.2)

/-- Standard bounded strips are open subspaces of the original strip. -/
theorem isOpenEmbedding_boundedStripInStrip (a : Index) :
    IsOpenEmbedding (boundedStripInStrip a) := by
  have hs : Ioo (⊥ : LongRay) (cut (next a)) ⊆ Ioi (⊥ : LongRay) := fun _ hp ↦ hp.1
  exact (IsOpenEmbedding.inclusion hs (isOpen_Ioo.preimage continuous_subtypeVal)).prodMap
    IsOpenEmbedding.id

/-- Every original strip point belongs to a standard bounded strip. -/
theorem exists_boundedStrip (p : Strip) :
    ∃ a, ∃ q : BoundedStrip a, boundedStripInStrip a q = p := by
  obtain ⟨a, ha⟩ := mem_iUnion.1 (cover_stage.symm ▸ mem_univ (stripPoint p))
  exact ⟨a, (⟨p.1.val, p.1.property, ha⟩, p.2), rfl⟩

/-- The actual global stage data supplied by a coherent controlled topology family. -/
def controlledStageData (G : ClubGuessingStarSequence) (S : StationaryLevels)
    (t : ∀ a : Index, TopologicalSpace (stage a)) (ht : ∀ a, LocalControl G S a (t a))
    (hc : ∀ a b (hab : a ≤ b), @IsOpenEmbedding (stage a) (stage b) (t a) (t b)
      (fun p ↦ ⟨p.val, monotone_stage hab p.property⟩)) : StageData where
  topology := t
  chart a := Classical.choice (ht a).plane
  openEmbedding := hc

namespace LocalControl

variable (G : ClubGuessingStarSequence) (S : StationaryLevels)
  (t : ∀ a : Index, TopologicalSpace (stage a)) (ht : ∀ a, LocalControl G S a (t a))
  (hc : ∀ a b (hab : a ≤ b), @IsOpenEmbedding (stage a) (stage b) (t a) (t b)
    (fun p ↦ ⟨p.val, monotone_stage hab p.property⟩))

local notation "D" => controlledStageData G S t ht hc

/-- The literal original-strip map into the actual coherent surface. -/
def globalStrip (p : Strip) : (D).Space := stripPoint p

/-- The bounded strip maps are open embeddings into the actual global surface. -/
theorem global_bounded_strip (a : Index) :
    IsOpenEmbedding (globalStrip G S t ht hc ∘ boundedStripInStrip a) :=
  ((D).unionData.isOpenEmbedding_inclusion a).comp (ht a).stripEmbedding

/-- The full original strip maps continuously into the coherent surface. -/
theorem continuous_globalStrip : Continuous (globalStrip G S t ht hc) := by
  rw [continuous_iff_continuousAt]
  intro p
  obtain ⟨a, q, rfl⟩ := exists_boundedStrip p
  exact (isOpenEmbedding_boundedStripInStrip a).continuousAt_iff.1
    (global_bounded_strip G S t ht hc a).continuous.continuousAt

/-- The full original strip remains open in the coherent surface. -/
theorem isOpenMap_globalStrip : IsOpenMap (globalStrip G S t ht hc) := by
  intro U hU
  rw [isOpen_iff_forall_mem_open]
  rintro _ ⟨p, hp, rfl⟩
  obtain ⟨a, q, rfl⟩ := exists_boundedStrip p
  let V : Set (BoundedStrip a) := boundedStripInStrip a ⁻¹' U
  refine ⟨(globalStrip G S t ht hc ∘ boundedStripInStrip a) '' V, ?_,
    (global_bounded_strip G S t ht hc a).isOpenMap V
      (hU.preimage (isOpenEmbedding_boundedStripInStrip a).continuous), ?_⟩
  · rintro _ ⟨r, hr, rfl⟩
    exact ⟨boundedStripInStrip a r, hr, rfl⟩
  · exact ⟨q, hp, rfl⟩

/-- The original strip is an open subspace with exactly its original topology. -/
theorem isOpenEmbedding_globalStrip : IsOpenEmbedding (globalStrip G S t ht hc) :=
  .of_continuous_injective_isOpenMap (continuous_globalStrip G S t ht hc)
    (fun _ _ h ↦ Sum.inl.inj h) (isOpenMap_globalStrip G S t ht hc)

/-- All local blowdowns glue to the continuous literal global blowdown. -/
theorem continuous_global_blowdown :
    Continuous (fun p : (D).Space ↦ blowdown p) := by
  constructor
  intro U hU
  rw [(D).unionData.isOpen_iff]
  exact fun a ↦ hU.preimage (ht a).blowdownContinuous

/-- All literal origins form a closed subspace of the coherent surface. -/
theorem isClosed_global_origins : IsClosed (range (D).literalOrigin) := by
  apply (D).isClosed_originRange_of_stages
  intro a
  have he : (D).unionData.inclusion a ⁻¹' range (D).literalOrigin =
      {p : (D).Stage a | ∃ b : PositiveIndex, p.val = origin b} := by
    ext p
    exact ⟨fun ⟨b, hb⟩ ↦ ⟨b, hb.symm⟩, fun ⟨b, hb⟩ ↦ ⟨b, hb.symm⟩⟩
  rw [he]
  exact (ht a).originsClosed

/-- The local lower-rank neighborhoods remain such neighborhoods globally. -/
theorem global_lower_neighbourhood (b : PositiveIndex) :
    ∃ U : Set (D).Space, IsOpen U ∧ (show (D).Space from origin b) ∈ U ∧
      ∀ c : PositiveIndex, (show (D).Space from origin c) ∈ U →
        c = b ∨ S.level c.val < S.level b.val := by
  obtain ⟨V, hV, hbV, hlow⟩ := (ht b.val).lowerOriginNeighbourhood b le_rfl
  refine ⟨(D).unionData.inclusion b.val '' V,
    ((D).unionData.isOpenEmbedding_inclusion b.val).isOpenMap V hV,
    ⟨stageOriginPoint b.val b le_rfl, hbV, rfl⟩, ?_⟩
  intro c hcU
  obtain ⟨p, hp, he⟩ := hcU
  have hcb : c.val ≤ b.val := by
    have hs := p.property
    change p.val = origin c at he
    rw [he] at hs
    exact hs
  have hcp : stageOriginPoint b.val c hcb = p := Subtype.ext he.symm
  apply hlow c hcb
  rwa [hcp]

/-- The selected compact fibre tails retain their convergence in the global topology. -/
theorem global_compactTail (b : LimitStage) (K : Set Fibre) (hK : IsCompact K)
    (U : Set (D).Space) (hU : U ∈ 𝓝 (show (D).Space from origin (positiveLimit G b))) :
    ∃ k : ℕ, ∀ n ≥ k, Active G S b n →
      (fun r : Fibre ↦ (fibrePoint (positiveLadder G b n) r : (D).Space)) '' K ⊆ U := by
  have hpre : (D).unionData.inclusion b.val ⁻¹' U ∈
      𝓝 (stageOriginPoint b.val (positiveLimit G b) le_rfl) :=
    ((D).unionData.continuous_inclusion b.val).continuousAt.preimage_mem_nhds hU
  obtain ⟨k, hk⟩ := (ht b.val).compactTail b le_rfl K hK _ hpre
  refine ⟨k, fun n hn ha ↦ ?_⟩
  rintro _ ⟨r, hr, rfl⟩
  exact hk n hn ha ⟨r, hr, rfl⟩

/-- Central vertical convergence is preserved by the open stage inclusion. -/
theorem global_verticalLimit (b : PositiveIndex) :
    Tendsto (fun r : Ioo (0 : ℝ) 1 ↦ (stripPoint (positiveCut b, r) : (D).Space)) atTop
      (@nhds (D).Space inferInstance (origin b)) :=
  ((D).unionData.continuous_inclusion b.val).continuousAt.tendsto.comp
    ((ht b.val).verticalLimit b le_rfl)

/-- The origin profile is recovered from the actual controlled surface. -/
theorem inducedOriginControl : InducedOriginControl (D) G S where
  longitudeContinuous := (continuous_global_blowdown G S t ht hc).fst
  lowerNeighbourhood := global_lower_neighbourhood G S t ht hc
  compactTail := global_compactTail G S t ht hc

/-- Every global normality control follows from the coherent local controls. -/
theorem surfaceControl : SurfaceControl (D) (inducedOriginControl G S t ht hc).profile where
  toOriginStageData := (inducedOriginControl G S t ht hc).originStageData
    (isClosed_global_origins G S t ht hc)
  stripEmbedding := isOpenEmbedding_globalStrip G S t ht hc
  blowdownContinuous := continuous_global_blowdown G S t ht hc
  verticalLimit := global_verticalLimit G S t ht hc
  compactTail := global_compactTail G S t ht hc

end LocalControl

end TopologyByExample.GoodManifold
