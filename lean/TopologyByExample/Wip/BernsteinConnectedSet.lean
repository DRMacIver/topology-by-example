/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.BernsteinPlane

/-!
# Properties of Bernstein's connected set

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
namespace TopologyByExample.BernsteinPlane

instance : Nonempty carrier := isConnected_carrier.nonempty.to_subtype

instance : PreconnectedSpace carrier :=
  Subtype.preconnectedSpace isPreconnected_carrier

/-- The chosen subset and its complement are both dense in the plane. -/
theorem dense_both : Dense carrier ∧ Dense carrierᶜ :=
  ⟨dense_carrier, dense_compl_carrier⟩

end TopologyByExample.BernsteinPlane
