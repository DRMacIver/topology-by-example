/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.MarkedAttachment
public import TopologyByExample.Spaces.PseudoTreeLabels
public import TopologyByExample.Spaces.PseudoTreeDimension
import TopologyByExample.Spaces.PseudoTreeFixed

/-!
# Rigid attachments with the fixed-point property on each leaf

Use the tree of pseudo-arcs as the rigid continuum. It admits no countable
dispersion set and preserves the fixed-point property of the core.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open TopologicalSpace

namespace TopologyByExample

universe u

open RigidPseudoArcTree.Schedule in
/-- The rigid tree of pseudo-arcs with a sequence of distinct noncut roots. -/
def pseudoArcModel : AttachmentModel where
  carrier := Space
  polish := polish
  nontrivial := nontrivial
  connected := { toPreconnectedSpace := connected, toNonempty := nontrivial.to_nonempty }
  tpd := totallyPathDisconnected
  rigid := rigid
  dimension := dimAtMostOne
  finite := finite_puncture
  roots := exists_roots.choose
  inj := exists_roots.choose_spec.1
  puncture := exists_roots.choose_spec.2

instance : CompactSpace pseudoArcModel.carrier := RigidPseudoArcTree.Schedule.compact

/-- Attach a rigid tree of pseudo-arcs at each term of a repeated dense sequence. -/
abbrev ArclessAttachmentOp (X : Type u) [TopologicalSpace X] : Type u :=
  pseudoArcModel.attach X

namespace ArclessAttachmentOp

open ArclessAttachment AttachmentModel RigidPseudoArcTree.Schedule

variable {X : Type u} [TopologicalSpace X] [PolishSpace X]

/-- A countable dispersion set would pull back to one on a leaf. -/
theorem no_dispersion (hn : ¬Subsingleton X) :
    ¬HasCountableDispersionSet (ArclessAttachmentOp X) :=
  pseudoArcModel.transfer (fun Y ↦ ¬HasCountableDispersionSet Y) hn fun d _ h ↦
    no_countableDispersion (countableDispersion_of_continuous_injective
      (continuous_leaf (repeatSeq d) pseudoArcModel.roots 0)
      (isClosedEmbedding_leaf _ _ _).injective h)

/-- Projecting a self-map to the core reduces the remaining case to one leaf. -/
theorem fixed_iff (hn : ¬Subsingleton X) :
    FixedPointProperty (ArclessAttachmentOp X) ↔ FixedPointProperty X := by
  let : FixedPointProperty pseudoArcModel.carrier := fixedPoint
  exact pseudoArcModel.transfer (fun Y ↦ FixedPointProperty Y ↔ FixedPointProperty X) hn
    fun _ _ ↦ fixedPointProperty_iff _ _

end ArclessAttachmentOp
end TopologyByExample
