/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.Spaces.GatedContinuum

/-!
# Hart and van Mill's question about subcontinua containing βℕ

Every infinite closed subset of the gated continuum contains a copy of βℕ.
A nondegenerate subcontinuum is an infinite closed set, which answers
Question 42 (TBE-OP-2595).

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions

/-- Hart and van Mill, Question 42. -/
theorem hartVanMill42 :
    BetaNatAndUltrafilters.LocallyConnectedContinuumEverySubcontinuumContainsBetaNat :=
  ⟨Gated.Space, inferInstance,
    ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance,
    fun K hc ht hn _ ↦ Gated.closed_beta K hc.isClosed
      (ht.isPreconnected.infinite_of_nontrivial hn)⟩

end TopologyByExample.OpenProblems.Solutions
