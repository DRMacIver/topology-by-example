/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosInitialBlock

/-!
# Extending a valid Nyikos history by its next block

The next topology is chosen by the simultaneous attachment construction. It
retains every earlier completed stage openly and preserves every earlier fixed
separation record. These checks establish the history-dependent recursion
invariant for the concrete successor choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.NyikosDowker.StageDatum

open OrdinalCombinatorics

variable {a : OmegaOne} (h : ∀ b, b < a → StageDatum b)
variable (hg : ∀ b (hb : b < a), (h b hb).Good (fun c hc ↦ h c (hc.trans hb)))

/-- An earlier completed stage included in the current physical initial strip. -/
def inclusionEarlier (b : Iio a) : (h b.val b.property).Space → Earlier h hg :=
  (earlierHomeomorph h hg).symm ∘ (history h hg).inclusion b

/-- The inclusion of an earlier completed stage is open with exactly its chosen topology. -/
theorem isOpenEmbedding_inclusionEarlier (b : Iio a) :
    IsOpenEmbedding (inclusionEarlier h hg b) :=
  (earlierHomeomorph h hg).symm.isOpenEmbedding.comp
    ((history h hg).isOpenEmbedding_inclusion b)

/-- The physical inclusion preserves the original point coordinates. -/
@[simp]
theorem inclusionEarlier_val (b : Iio a) (x : (h b.val b.property).Space) :
    (inclusionEarlier h hg b x).val = physicalEquiv x.val := rfl

/-- The actual next block datum chosen from the previous valid stages. -/
def nextDatum (E : StripEnumeration) (G : GuessingLadderSystem) (ha : 0 < a.toOrd.val) :
    StageDatum a :=
  letI := earlierTopology h hg
  (chooseAttachment h hg E G ha).stageDatum

/-- The next block has all required local properties. -/
theorem nextDatum_localGood (E : StripEnumeration) (G : GuessingLadderSystem)
    (ha : 0 < a.toOrd.val) : (nextDatum h hg E G ha).LocalGood := by
  let := earlierTopology h hg
  let : T2Space (InitialStrip (blockCoordinate a 0)) := inferInstanceAs (T2Space (Earlier h hg))
  let : LocallyCompactSpace (InitialStrip (blockCoordinate a 0)) :=
    inferInstanceAs (LocallyCompactSpace (Earlier h hg))
  let : FirstCountableTopology (InitialStrip (blockCoordinate a 0)) :=
    inferInstanceAs (FirstCountableTopology (Earlier h hg))
  let : ZeroDimensionalSpace (InitialStrip (blockCoordinate a 0)) :=
    inferInstanceAs (ZeroDimensionalSpace (Earlier h hg))
  have hrect : ∀ b k, IsOpen {x : InitialStrip (blockCoordinate a 0) |
      x.val.1 < b ∧ x.val.2 < k} := earlier_rectangles h hg
  exact (chooseAttachment h hg E G ha).stageDatum_localGood hrect

/-- The next block keeps all earlier topologies and all earlier actual separation sets. -/
theorem nextDatum_good (E : StripEnumeration) (G : GuessingLadderSystem)
    (ha : 0 < a.toOrd.val) : (nextDatum h hg E G ha).Good h := by
  let := earlierTopology h hg
  let T := chooseAttachment h hg E G ha
  refine {
    toLocalGood := nextDatum_localGood h hg E G ha
    coherent := ?_
    records_preserved := ?_ }
  · intro b hb
    have hcomp := T.pieces.isOpenEmbedding_oldInclusion.comp
      (isOpenEmbedding_inclusionEarlier h hg ⟨b, hb⟩)
    have he : T.pieces.oldInclusion ∘ inclusionEarlier h hg ⟨b, hb⟩ =
        (show (h b hb).Space → T.pieces.Space from throughInclusion hb.le) := by
      funext x
      apply Subtype.ext
      change ((beforeEquiv a).symm
        ((beforeEquiv a) ((history h hg).inclusion ⟨b, hb⟩ x))).val = x.val
      exact congrArg (fun y : Before a ↦ y.val) ((beforeEquiv a).symm_apply_apply
        (show Before a from (history h hg).inclusion ⟨b, hb⟩
          (show (history h hg).Stage ⟨b, hb⟩ from x)))
    rw [he] at hcomp
    exact hcomp
  · intro b hb i
    obtain ⟨m, hm⟩ := T.old_occurs (⟨b, hb⟩, i)
    apply T.pieces.valid_stage_record ((h b hb).record i)
      (earlier_record_bound h hg ⟨b, hb⟩ i) m
    · rw [hm]
      rfl
    · rw [hm]
      rfl

end TopologyByExample.NyikosDowker.StageDatum
