/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountability

/-!
# Local countable networks in anticompact spaces

Compact sets remain finite in each neighbourhood, so the network
conditions agree locally as well as globally.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

/-- Countable networks on neighbourhoods in an anticompact space are k-networks. -/
theorem LocallyCountableKNetwork.of_anticompact {X : Type*} [TopologicalSpace X]
    [AnticompactSpace X] [h : LocallyCountableNetwork X] : LocallyCountableKNetwork X := by
  refine h.mono fun S hs ↦ ?_
  have : AnticompactSpace S := by
    constructor
    intro K hk
    exact (AnticompactSpace.finite_of_isCompact _
      (hk.image continuous_subtypeVal)).of_finite_image Subtype.val_injective.injOn
  exact CountableKNetwork.of_anticompact

end TopologyByExample
