/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.DenseMap
public import TopologyByExample.Forcing.Capture.Iteration.Basic.LastProjection
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Link

/-!
# The quotient at a successor is equivalent to forcing with trees

For a common subtree choose one entry naming it and a single condition
of the prefix filter forcing both inclusions. Appending that entry
gives a common refinement in the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
variable {i j k f g p q r e e' n ξ η Z d m y U X : ZFSet.{u}}

variable {G H : Set ZFSet.{u}} {I : C.Iter f (insert j j)} {T : ZFSet.{u}}

namespace Link

/-- A prefix in the filter can carry any entry into the quotient. -/
theorem push_mem (hG : IsGeneric I.prev.poset G) (hp : p ∈ G) (he : e ∈ entries M.carrier wide) :
    push j p e ∈ (remaining I hG).P :=
  I.push_mem hG hp he

variable (L : Link I m U X)
include L

/-- If an entry denotes a subtree of the final condition, it can be attached to
a stronger prefix in the filter to give a refinement. -/
theorem push_refines (hG : IsGeneric I.prev.poset G) (hp : p ∈ (remaining I hG).P)
    (he : e ∈ entries M.carrier wide) (ht : val G (apply X e) ⊆ lastTree G X j p) :
    ∃ u ∈ G, I.poset.Le (push j u e) p :=
  (L.lastMap hG).push_refines hp he ht

/-- Two simultaneous comparisons in the quotient can be realised by the very same entry. -/
theorem push_common (hG : IsGeneric I.prev.poset G) (hp : p ∈ (remaining I hG).P)
    (hq : q ∈ (remaining I hG).P) (he : e ∈ entries M.carrier wide)
    (htp : val G (apply X e) ⊆ lastTree G X j p) (htq : val G (apply X e) ⊆ lastTree G X j q) :
    ∃ u ∈ G, I.poset.Le (push j u e) p ∧ I.poset.Le (push j u e) q :=
  (L.lastMap hG).push_common hp hq he htp htq

/-- Reading the last tree defines a surjective map lifting common lower bounds. -/
theorem dense (hG : IsGeneric I.prev.poset G) :
    DenseMap (remaining I hG) (L.system hG).poset (lastTree G X j) :=
  (L.lastMap hG).dense

end Link

end Plan

end TopologyByExample.Forcing.CaptureIteration
