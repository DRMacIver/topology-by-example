/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Pull
public import TopologyByExample.Forcing.Capture.Iteration.Basic.ReflectQuotient

/-!
# Reflecting an answer by the last tree to a condition at the successor

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
variable {i j k ℓ f p q r a b u w s t T E F Z d δ n m A X Y W L y z v c U ξ e : ZFSet.{u}}

open CaptureEvents CapturePatterns

variable {G H K : Set ZFSet.{u}} {I : C.Iter f (insert j j)}

namespace Link

variable (L : Link I m U X)

/-- A last tree forces the pulled event exactly when its tag forces the
original event over some member of the prefix filter. -/
theorem forces_pull (hG : IsGeneric I.prev.poset G) (he : e ∈ entries M.carrier wide)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code I.poset T E) :
    CaptureEvents.Forces (L.system hG).poset (L.pull hG T E) (val G (apply X e)) t ↔
      ∃ u ∈ G, CaptureEvents.Forces I.poset E (push j u e) t :=
  I.forces_push hG (L.dense hG) he
    (fun _ hu ↦ lastTree_push (I.prev.mem_iff.mp (hG.subset hu)) I.last_mem he) hT ht hE

end Link

end Plan

end TopologyByExample.Forcing.CaptureIteration
