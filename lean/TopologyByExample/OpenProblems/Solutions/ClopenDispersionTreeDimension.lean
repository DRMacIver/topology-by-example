/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClopenDispersionTreeDimension
public import TopologyByExample.OpenProblems.FrontierMined.NamedABC

/-!
# Resolutions of TBE-OP-5553 and TBE-OP-5554 (dimension of the clopen dispersion tree)

Applies `TopologyByExample.Theorems.ClopenDispersionTreeDimension` to resolve:
* `TBE-OP-5554` (`PartialMatchClopenDispersionTreeHasFiniteDimensional`): **proved**
* `TBE-OP-5553` (`PartialMatchClopenDispersionTreeHasCountableDimensional`): **proved**

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.ClopenDispersionTreeDimension

/-- The clopen dispersion tree is finite-dimensional (`TBE-OP-5554`). -/
theorem proved_5554 : PartialMatchClopenDispersionTreeHasFiniteDimensional :=
  TopologyByExample.ClopenDispersionTree.instFiniteDimensionalSpace

/-- The clopen dispersion tree is countable-dimensional (`TBE-OP-5553`). -/
theorem proved_5553 : PartialMatchClopenDispersionTreeHasCountableDimensional :=
  TopologyByExample.ClopenDispersionTree.instCountableDimensionalSpace

end TopologyByExample.OpenProblems.Solutions.ClopenDispersionTreeDimension
