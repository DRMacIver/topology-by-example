/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Pull
public import TopologyByExample.Forcing.Capture.Iteration.Basic.ReflectQuotient

/-!
# Reflecting tree events to prefix conditions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureIteration CaptureIteration.Plan CapturePatterns

variable {M : CTM.{u}} {C : Plan M.carrier true} {G H K : Set ZFSet.{u}}
variable {i j k f g p q r e e' n ξ η Z d m y U X a b c x t s T E F Y S L D : ZFSet.{u}}

namespace Link

variable {I : C.Iter f (insert j j)} (B : Link I U X)

open CaptureEvents

/-- A last region forces the pulled event exactly when its tag forces the
original event over some member of the prefix filter. -/
theorem forces_pull (hG : IsGeneric I.prev.poset G) (he : e ∈ entries M.carrier true)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code I.poset T E) :
    CaptureEvents.Forces (B.system hG).poset (B.pull hG T E) (val G (apply X e)) t ↔
      ∃ u ∈ G, CaptureEvents.Forces I.poset E (push j u e) t :=
  I.forces_push hG (B.dense hG) he
    (fun _ hu ↦ last_push (I.prev.mem_iff.mp (hG.subset hu)) I.last_mem he) hT ht hE

end Link

end TopologyByExample.Forcing.CaptureBranch
