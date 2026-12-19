/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.AttachmentLeaves
public import TopologyByExample.Spaces.SineTree

/-!
# Rigid attachments preserving countable dispersion

Use the marked tree of frames. Every leaf admits a countable dispersion set.
A fixed-point-free map on a leaf composed with the projection onto it gives a
fixed-point-free map of the attachment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open TopologicalSpace

namespace TopologyByExample

universe u

/-- The marked tree of frames with distinct noncut roots. -/
def frameModel : AttachmentModel where
  carrier := SineTree.Space
  polish := SineTree.polish
  nontrivial := SineTree.nontrivial
  connected := SineTree.connected
  tpd := SineTree.tpd
  rigid := SineTree.rigid
  dimension := SineTree.dimAtMostOne
  finite := SineTree.finite_puncture
  roots := SineTree.exists_roots.choose
  inj := SineTree.exists_roots.choose_spec.1
  puncture := SineTree.exists_roots.choose_spec.2

instance : CompactSpace frameModel.carrier := SineTree.compact

/-- Attach a rigid tree of frames at each term of a repeated dense sequence. -/
abbrev FrameAttachment (X : Type u) [TopologicalSpace X] : Type u := frameModel.attach X

namespace FrameAttachment

variable {X : Type u} [TopologicalSpace X] [PolishSpace X]

/-- The leaf dispersion sets can be added to one on the core. -/
theorem dispersion_iff (hn : ¬Subsingleton X) :
    HasCountableDispersionSet (FrameAttachment X) ↔ HasCountableDispersionSet X :=
  frameModel.dispersion_iff SineTree.dispersion hn

/-- The first leaf is a retract without the fixed-point property. -/
theorem not_fixed (hn : ¬Subsingleton X) : ¬FixedPointProperty (FrameAttachment X) :=
  frameModel.not_fixed SineTree.not_fixed hn

end FrameAttachment
end TopologyByExample
