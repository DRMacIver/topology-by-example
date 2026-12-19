/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.MarkedAttachment
public import TopologyByExample.Spaces.SineTree
import TopologyByExample.Spaces.PseudoTreeLabels
import TopologyByExample.Operators.TreeDispersion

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
  compact := SineTree.compact
  nontrivial := SineTree.nontrivial
  connected := SineTree.connected
  tpd := SineTree.tpd
  rigid := SineTree.rigid
  dimension := SineTree.dimAtMostOne
  finite := SineTree.finite_puncture
  roots := SineTree.exists_roots.choose
  inj := SineTree.exists_roots.choose_spec.1
  puncture := SineTree.exists_roots.choose_spec.2

/-- Attach a rigid tree of frames at each term of a repeated dense sequence. -/
abbrev FrameAttachment (X : Type u) [TopologicalSpace X] : Type u := frameModel.attach X

namespace FrameAttachment

open ArclessAttachment AttachmentModel

variable {X : Type u} [TopologicalSpace X] [PolishSpace X]

/-- The leaf dispersion sets can be added to one on the core. -/
theorem dispersion_iff (hn : ¬Subsingleton X) :
    HasCountableDispersionSet (FrameAttachment X) ↔ HasCountableDispersionSet X := by
  let : HasCountableDispersionSet frameModel.carrier := SineTree.dispersion
  let : PolishSpace frameModel.carrier := frameModel.polish
  refine frameModel.transfer
    (fun Y ↦ HasCountableDispersionSet Y ↔ HasCountableDispersionSet X) hn fun d _ ↦ ?_
  exact ⟨countableDispersion_of_continuous_injective
    (continuous_core (repeatSeq d) frameModel.roots) (isClosedEmbedding_core _ _).injective,
    fun _ ↦ countableDispersion _ _⟩

/-- The first leaf is a retract without the fixed-point property. -/
theorem not_fixed (hn : ¬Subsingleton X) : ¬FixedPointProperty (FrameAttachment X) := by
  refine frameModel.transfer (fun Y ↦ ¬FixedPointProperty Y) hn fun d _ h ↦ ?_
  have hn' : ¬FixedPointProperty frameModel.carrier := SineTree.not_fixed
  apply hn'
  refine ⟨fun f hf ↦ ?_⟩
  let e := leaf (repeatSeq d) frameModel.roots 0
  have he : Continuous e := continuous_leaf _ _ _
  obtain ⟨z, hz⟩ := h.out (fun z ↦ e (f (z.val.2 0)))
    (he.comp (hf.comp ((continuous_apply 0).comp continuous_subtypeVal.snd)))
  exact ⟨z.val.2 0, (leaf_self (repeatSeq d) frameModel.roots 0 _).symm.trans
    (congrArg (fun x ↦ x.val.2 0) hz)⟩

end FrameAttachment
end TopologyByExample
