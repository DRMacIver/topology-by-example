/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# Two formulations of Tkachenko's factorization question

Both formulations demand a surjective homomorphism onto the intermediate group.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.NarrowFactors

/-- TBE-OP-3951 is equivalent to TBE-OP-2812 by interchanging the universal quantifiers. -/
public theorem equivalent :
    PearlTopologyProceedings1.PearlL22OmegaNarrowGroupFactorsWeightContinuum ↔
    ArhangelskiiTkachenkoGroups2.OmegaNarrowGroupFactorizableOverWeightAtMostContinuum :=
  ⟨fun h G _ _ hn ht f ↦ h G f hn ht, fun h G _ _ f hn ht ↦ h G hn ht f⟩

end TopologyByExample.OpenProblems.Resolved.NarrowFactors
