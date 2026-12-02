/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosAttachment

/-!
# Choosing the next Nyikos attachment from a valid history

The coherent earlier topology and its fixed separation records provide all
hypotheses of the simultaneous compact-piece selection. At a nonzero block,
this constructs the actual new `Z`, `W` and compact pieces from the fixed ladder
system and delayed enumeration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.NyikosDowker.StageDatum

open OrdinalCombinatorics

variable {a : OmegaOne} (h : ∀ b, b < a → StageDatum b)
variable (hg : ∀ b (hb : b < a), (h b hb).Good (fun c hc ↦ h c (hc.trans hb)))

/-- The earlier topology written explicitly on the physical initial-strip type. -/
@[instance_reducible]
def earlierTopology : TopologicalSpace (InitialStrip (blockCoordinate a 0)) :=
  inferInstanceAs (TopologicalSpace (Earlier h hg))

/-- The earlier fixed records in the exact interface required by the compact-piece selector. -/
def earlierSeparations :
    letI := earlierTopology h hg
    Iio a × BookIndex → SeparationSet (blockCoordinate a 0) := by
  letI := earlierTopology h hg
  intro i
  exact ((h i.1.val i.1.property).record i.2).toSeparationSet
    (earlier_record_bound h hg i.1 i.2) (earlier_record_valid h hg i.1 i.2)

/-- The scheduled countable set as a subset of the actual earlier physical strip. -/
def earlierScheduled (E : StripEnumeration) (ha : 0 < a.toOrd.val) :
    Set (InitialStrip (blockCoordinate a 0)) :=
  Record.physicalPoint ⁻¹' scheduled E a ha

/-- The actual attachment chosen from the previous stages at a nonzero block. -/
def chooseAttachment (E : StripEnumeration) (G : GuessingLadderSystem)
    (ha : 0 < a.toOrd.val) :
    letI := earlierTopology h hg
    Attachment (G.ladder ⟨blockCoordinate a 0, isSuccLimit_blockStart a ha⟩)
      (earlierScheduled E ha) (earlierSeparations h hg) := by
  letI := earlierTopology h hg
  let : T2Space (InitialStrip (blockCoordinate a 0)) := inferInstanceAs (T2Space (Earlier h hg))
  let : LocallyCompactSpace (InitialStrip (blockCoordinate a 0)) :=
    inferInstanceAs (LocallyCompactSpace (Earlier h hg))
  let : ZeroDimensionalSpace (InitialStrip (blockCoordinate a 0)) :=
    inferInstanceAs (ZeroDimensionalSpace (Earlier h hg))
  apply Classical.choice
  obtain ⟨b, hb, hE⟩ := E.bounded ⟨blockCoordinate a 0, isSuccLimit_blockStart a ha⟩
  have hrect : ∀ b k, IsOpen {x : InitialStrip (blockCoordinate a 0) |
      x.val.1 < b ∧ x.val.2 < k} := earlier_rectangles h hg
  apply exists_attachment hrect
    (G.ladder ⟨blockCoordinate a 0, isSuccLimit_blockStart a ha⟩)
    (earlierScheduled E ha) (earlierSeparations h hg) b hb
  intro x hx
  apply hE
  simpa only [earlierScheduled, scheduled, mem_preimage, Record.physicalPoint,
    physicalEquiv.apply_symm_apply] using hx

end TopologyByExample.NyikosDowker.StageDatum
