/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.DensePull
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Successor

/-!
# Passing an event at a successor to the forcing of trees at the last coordinate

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

/-- The event on the final fan forcing, over a fixed prefix generic. -/
abbrev pull (hG : IsGeneric I.prev.poset G) (T E : ZFSet.{u}) :=
  (L.dense hG).pull T E

/-- The pullback is open. -/
theorem pull_code (hG : IsGeneric I.prev.poset G) (hT : T ∈ M.carrier) (hE : E ∈ M.carrier) :
    Code (L.system hG).poset T (L.pull hG T E) :=
  (L.dense hG).pull_code (subset_genericExtension _ hG.one_mem hT)
    (subset_genericExtension _ hG.one_mem hE)

/-- Interpretation of the pulled event is interpretation at the assembled generic. -/
theorem happens_pull (hG : IsGeneric I.prev.poset G) (hK : IsGeneric (L.system hG).poset K)
    (ht : t ∈ T) :
    Happens (L.pull hG T E) K t ↔ Happens E (L.assemble hG K) t :=
  (L.dense hG).happens_pull hK ht

end Link

end Plan

end TopologyByExample.Forcing.CaptureIteration
