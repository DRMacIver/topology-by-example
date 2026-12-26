/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Chain
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Rules
public import TopologyByExample.Forcing.Capture.Iteration.Basic.DensePull

/-!
# Passing a successor event to the forcing of regions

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

/-- The event on the forcing of marked regions, over a fixed prefix generic. -/
abbrev pull (hG : IsGeneric I.prev.poset G) (T E : ZFSet.{u}) :=
  (B.dense hG).pull T E

/-- The pullback is open. -/
theorem pull_code (hG : IsGeneric I.prev.poset G) (hT : T ∈ M.carrier) (hE : E ∈ M.carrier) :
    Code (B.system hG).poset T (B.pull hG T E) :=
  (B.dense hG).pull_code (subset_genericExtension _ hG.one_mem hT)
    (subset_genericExtension _ hG.one_mem hE)

/-- Interpretation of the pulled event is interpretation at the assembled generic. -/
theorem happens_pull (hG : IsGeneric I.prev.poset G) (hK : IsGeneric (B.system hG).poset K)
    (ht : t ∈ T) :
    Happens (B.pull hG T E) K t ↔ Happens E (B.assemble hG K) t :=
  (B.dense hG).happens_pull hK ht

end Link

end TopologyByExample.Forcing.CaptureBranch
