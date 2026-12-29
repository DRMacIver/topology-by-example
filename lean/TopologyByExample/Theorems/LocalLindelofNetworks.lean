/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountability

/-!
# Networks on Lindelöf neighbourhoods

Both kinds of network restrict to arbitrary subspaces. In particular a
Lindelöf neighbourhood need not be open to make each layer countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [h : LocallyLindelofSpace X]

/-- A σ-locally finite network gives countable networks on Lindelöf neighbourhoods. -/
theorem SigmaLocallyFiniteNetwork.locallyCountable [SigmaLocallyFiniteNetwork X] :
    LocallyCountableNetwork X := by
  refine h.mono fun S hs ↦ ?_
  have : LindelofSpace S := isLindelof_iff_lindelofSpace.mp hs
  have : SigmaLocallyFiniteNetwork S := SigmaLocallyFiniteNetwork.of_isInducing
    IsInducing.subtypeVal
  exact SigmaLocallyFiniteNetwork.countable_of_lindelof

/-- A σ-locally finite k-network gives countable k-networks on Lindelöf neighbourhoods. -/
theorem SigmaLocallyFiniteKNetwork.locallyCountable [SigmaLocallyFiniteKNetwork X] :
    LocallyCountableKNetwork X := by
  refine h.mono fun S hs ↦ ?_
  have : LindelofSpace S := isLindelof_iff_lindelofSpace.mp hs
  have : SigmaLocallyFiniteKNetwork S := SigmaLocallyFiniteKNetwork.of_isInducing
    IsInducing.subtypeVal
  exact SigmaLocallyFiniteKNetwork.countable_of_lindelof

end TopologyByExample
