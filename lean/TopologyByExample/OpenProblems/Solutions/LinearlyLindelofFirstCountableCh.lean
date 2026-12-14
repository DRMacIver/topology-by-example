/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.Theorems.FirstCountableLinearlyLindelofCh

/-!
# Under CH there is no first-countable linearly Lindelöf non-Lindelöf Tychonoff space

Arhangel'skii and Buzyakova proved that first-countable linearly Lindelöf spaces have at most `𝔠`
points; a linearly Lindelöf space of network weight below `ℵ_ω` is Lindelöf. Under CH this makes
every first-countable linearly Lindelöf Hausdorff space Lindelöf. The main library proves this
directly (`TopologyByExample.LinearlyLindelof.lindelofSpace_of_ch`), which refutes the statement
of TBE-OP-2979 in any model of CH (certified by `TopologyByExample.Forcing.chIndependentOfZFC`).

This is a formalization of a published result and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.LinearlyLindelofFirstCountableCh

/-- TBE-OP-2979: under CH, every first-countable linearly Lindelöf Tychonoff space is Lindelöf, so
the statement fails. -/
theorem not_op2979 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ Opit2Ch18To37.PavlovAlephOmegaLtCImpliesFirstCountableLinearlyLindelof := by
  rintro ⟨X, _, _, _, hLL, hnot⟩
  exact hnot (LinearlyLindelof.lindelofSpace_of_ch hCH hLL)

end TopologyByExample.OpenProblems.Solutions.LinearlyLindelofFirstCountableCh
