/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.NoNew
public import TopologyByExample.Forcing.Boolean.Product.Extension

/-!
# Products of generic filters

A product of filters is generic exactly when the first filter is generic
and the second is generic over the first extension. Both descriptions
give the same extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

export Product (joint mem_joint joint_filter joint_generic second_generic joint_extension)

/-- Genericity over an intermediate extension implies genericity over the ground. -/
theorem generic_ground {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {P : ForcingPoset V} {h : V ⊆ W} {G : Set ZFSet.{u}} (hG : IsGeneric (P.lift h) G) :
    IsGeneric P G :=
  hG.of_lift

end TopologyByExample.Forcing.CapturePatterns
