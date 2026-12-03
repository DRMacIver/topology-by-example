/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldLocal
public import TopologyByExample.Spaces.GoodManifoldRecursion

/-!
# Passing completed-stage controls to the next old stage

The coherent earlier topologies determine the old-stage topology. Its native
strip is open and dense, its blowdown continuous, and its origins closed.
Lower-rank neighborhoods give closed forbidden origin sets, which the active
fibre heads avoid when their envelopes are chosen.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- The old origins present strictly before a new stage. -/
abbrev OldOriginIndex (a : Index) := {b : PositiveIndex // b.val < a}

instance (a : Index) : Countable (OldOriginIndex a) := by
  let f : OldOriginIndex a → Iio a := fun b ↦ ⟨b.val.val, b.property⟩
  have hf : Function.Injective f := fun _ _ h ↦ Subtype.ext (Subtype.ext
    (congrArg (fun b : Iio a ↦ b.val) h))
  exact hf.countable

/-- Literal old origins in a constructed old topology. -/
def EarlierStages.oldOrigin {a : Index} (D : EarlierStages a) (b : OldOriginIndex a) : (D).Old :=
  ⟨origin b.val, b.property⟩

/-- Distinct old labels give distinct literal origin points. -/
theorem EarlierStages.injective_oldOrigin {a : Index} (D : EarlierStages a) :
    Function.Injective D.oldOrigin := by
  intro b c h
  exact Subtype.ext (congrArg Prod.fst (Sum.inr.inj
    (congrArg (fun p : D.Old ↦ p.val) h)))

/-- Local controls and coherent inclusions supply all inputs to the old-stage construction. -/
def earlierStages (G : ClubGuessingStarSequence) (S : StationaryLevels) (a : Index)
    (t : ∀ b, b < a → TopologicalSpace (stage b))
    (ht : ∀ b (hb : b < a), LocalControl G S b (t b hb)) (hc : CoherentBefore a t) :
    EarlierStages a where
  topology b := t b.val b.property
  chart b := Classical.choice (ht b.val b.property).plane
  openEmbedding b c h := hc b.val c.val b.property c.property h
  stripEmbedding b := (ht b.val b.property).stripEmbedding
  longitudeContinuous b := by
    let := t b.val b.property
    exact (ht b.val b.property).blowdownContinuous.fst

namespace LocalControl

variable (G : ClubGuessingStarSequence) (S : StationaryLevels) (a : Index)
  (t : ∀ b, b < a → TopologicalSpace (stage b))
  (ht : ∀ b (hb : b < a), LocalControl G S b (t b hb)) (hc : CoherentBefore a t)

local notation "D" => earlierStages G S a t ht hc

/-- The controlled earlier blowdowns give a continuous blowdown on the actual old part. -/
theorem continuous_old_blowdown : Continuous (fun p : (D).Old ↦ blowdown p.val) :=
  (D).continuous_blowdown fun b ↦ (ht b.val b.property).blowdownContinuous

/-- The native strip remains dense in the actual old topology. -/
theorem denseRange_old_strip : DenseRange ((D).piece none) :=
  (D).denseRange_strip fun b ↦ (ht b.val b.property).stripDense

/-- The old origins are precisely the literal origin set in the old carrier. -/
theorem range_oldOrigin : range (D).oldOrigin =
    {p : (D).Old | ∃ b : PositiveIndex, p.val = origin b} := by
  ext p
  constructor
  · rintro ⟨b, rfl⟩
    exact ⟨b.val, rfl⟩
  · rintro ⟨b, hb⟩
    have hba : b.val < a := by
      have hp := p.property
      rw [hb] at hp
      exact hp
    exact ⟨⟨b, hba⟩, Subtype.ext hb.symm⟩

/-- The entire old origin set is closed in the constructed old topology. -/
theorem isClosed_old_origins : IsClosed (range (D).oldOrigin) := by
  rw [range_oldOrigin]
  exact (D).isClosed_originSet fun b ↦ (ht b.val b.property).originsClosed

/-- With its actual induced topology the countable old origin set embeds closedly. -/
theorem isClosedEmbedding_oldOrigin :
    @IsClosedEmbedding (OldOriginIndex a) (D).Old
      (TopologicalSpace.induced (D).oldOrigin inferInstance) inferInstance (D).oldOrigin := by
  let : TopologicalSpace (OldOriginIndex a) :=
    TopologicalSpace.induced (D).oldOrigin inferInstance
  exact ⟨⟨.induced _, (D).injective_oldOrigin⟩, isClosed_old_origins G S a t ht hc⟩

/-- Earlier lower-rank neighborhoods remain lower-rank neighborhoods in the old part. -/
theorem old_lower_neighbourhood (b : OldOriginIndex a) :
    ∃ U : Set (D).Old, IsOpen U ∧ (D).oldOrigin b ∈ U ∧
      ∀ c : OldOriginIndex a, (D).oldOrigin c ∈ U →
        c = b ∨ S.level c.val.val < S.level b.val.val := by
  let i : Iio a := ⟨b.val.val, b.property⟩
  obtain ⟨V, hV, hbV, hlow⟩ := (ht b.val.val b.property).lowerOriginNeighbourhood b.val le_rfl
  refine ⟨(D).piece (some i) '' V, ((D).isOpenEmbedding_piece (some i)).isOpenMap V hV,
    ⟨stageOriginPoint b.val.val b.val le_rfl, hbV, rfl⟩, ?_⟩
  intro c hcU
  obtain ⟨p, hp, he⟩ := hcU
  have hep : p.val = origin c.val := congrArg (fun p : (D).Old ↦ p.val) he
  have hcb : c.val.val ≤ b.val.val := by
    have hs := p.property
    rw [hep] at hs
    exact hs
  have hcp : stageOriginPoint b.val.val c.val hcb = p := Subtype.ext hep.symm
  have hcV : stageOriginPoint b.val.val c.val hcb ∈ V := by rwa [hcp]
  rcases hlow c.val hcb hcV with h | h
  · exact Or.inl (Subtype.ext h)
  · exact Or.inr h

/-- Origins at or above a prescribed rank form a closed forbidden set in the old stage. -/
theorem isClosed_old_upper_rank (n : ℕ) :
    IsClosed ((D).oldOrigin '' {b : OldOriginIndex a | n ≤ S.level b.val.val}) :=
  isClosed_upper_origin_rank (D).oldOrigin (fun b ↦ S.level b.val.val)
    (isClosed_old_origins G S a t ht hc) (old_lower_neighbourhood G S a t ht hc) n

/-- Every point of a lower-rank fibre avoids the forbidden upper-rank origins. -/
theorem old_fibre_avoids_upper_rank (n : ℕ) (b : OldOriginIndex a)
    (hb : S.level b.val.val < n) (r : Fibre) :
    (⟨fibrePoint b.val r, b.property⟩ : (D).Old) ∉
      (D).oldOrigin '' {c : OldOriginIndex a | n ≤ S.level c.val.val} := by
  rintro ⟨c, hc, he⟩
  have heq : c.val = b.val :=
    congrArg Prod.fst (Sum.inr.inj (congrArg (fun p : (D).Old ↦ p.val) he))
  exact (not_le_of_gt hb) (heq ▸ hc)

/-- The standard retained fibre chart transports openly into the old topology. -/
theorem old_fibre_chart (b : OldOriginIndex a) :
    ∃ j : PrueferAttachment.Attached PrueferAttachment.planeSlit → (D).Old,
      IsOpenEmbedding j ∧ ∀ r : Fibre,
        j (PrueferAttachment.fibre PrueferAttachment.planeSlit r) =
          (⟨fibrePoint b.val r, b.property⟩ : (D).Old) := by
  let i : Iio a := ⟨b.val.val, b.property⟩
  obtain ⟨j, hj, hf⟩ := (ht b.val.val b.property).fibreCharts b.val le_rfl
  refine ⟨(D).piece (some i) ∘ j, ((D).isOpenEmbedding_piece (some i)).comp hj, ?_⟩
  intro r
  exact congrArg ((D).piece (some i)) (hf r)

end LocalControl

end TopologyByExample.GoodManifold
