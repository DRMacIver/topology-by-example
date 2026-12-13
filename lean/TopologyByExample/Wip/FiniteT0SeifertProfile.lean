/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0SmallOrders.Free80
public import TopologyByExample.Wip.FiniteT0SmallAspherical
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The homotopy profile of the 80-point Seifert space

The homology certificate and the proof of asphericity use the same order.
Combining them here lets the two proofs compile independently.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HomologyCert.Free80

theorem homotopy :
    (⟨false, true, false, false, true, false, false, true, true⟩ :
      HomotopyValues).Agrees SmallOrders.sphere.Space :=
  SmallOrders.Seifert.homotopy (same_order ▸ agrees)

assert_standard_axioms homotopy

end TopologyByExample.FinitePoset.HomologyCert.Free80
