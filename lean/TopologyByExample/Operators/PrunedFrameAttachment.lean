/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.AttachmentLeaves
public import TopologyByExample.Spaces.PrunedFrame

/-!
# Dense attachments of a pruned tree of frames

These attachments are nowhere locally compact, even when the core is compact.
Countable dispersion and the four dimension bounds transfer just as for the
compact tree of frames.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open TopologicalSpace

namespace TopologyByExample

universe u

/-- The pruned tree of frames, rooted at distinct noncut points. -/
def prunedFrameModel : AttachmentModel where
  carrier := PrunedFrame.Space
  polish := PrunedFrame.polish
  nontrivial := PrunedFrame.nontrivial
  connected := PrunedFrame.connected
  tpd := PrunedFrame.tpd
  rigid := PrunedFrame.rigid
  dimension := PrunedFrame.dimension
  finite := PrunedFrame.finite_puncture
  roots := PrunedFrame.exists_roots.choose
  inj := PrunedFrame.exists_roots.choose_spec.1
  puncture := PrunedFrame.exists_roots.choose_spec.2

/-- Attach a pruned tree of frames at each term of the repeated dense sequence. -/
abbrev PrunedFrameAttachment (X : Type u) [TopologicalSpace X] : Type u :=
  prunedFrameModel.attach X

namespace PrunedFrameAttachment

variable {X : Type u} [TopologicalSpace X] [PolishSpace X]

/-- Countable dispersion passes both ways. -/
theorem dispersion_iff (hn : ¬Subsingleton X) :
    HasCountableDispersionSet (PrunedFrameAttachment X) ↔ HasCountableDispersionSet X :=
  prunedFrameModel.dispersion_iff PrunedFrame.dispersion hn

/-- The first leaf retracts onto a frame with a fixed-point-free rotation. -/
theorem not_fixed (hn : ¬Subsingleton X) : ¬FixedPointProperty (PrunedFrameAttachment X) :=
  prunedFrameModel.not_fixed PrunedFrame.not_fixed hn

/-- The initial frame of a leaf is still a continuum. -/
theorem not_punctiform (hn : ¬Subsingleton X) : ¬PunctiformSpace (PrunedFrameAttachment X) :=
  prunedFrameModel.not_punctiform_of_leaf PrunedFrame.not_punctiform hn

/-- A compact neighbourhood would give one on a leaf. -/
theorem nowhere (hn : ¬Subsingleton X) : NowhereLocallyCompactSpace (PrunedFrameAttachment X) :=
  prunedFrameModel.nowhere PrunedFrame.nowhere hn

end PrunedFrameAttachment
end TopologyByExample
