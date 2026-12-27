/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.Theorems.BellamyPower.Product

/-!
# Bellamy's finite-power question (TBE-OP-1615)

A compact connected nondegenerate set in the fourth power admits only
constant maps from the pseudo-arc.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Function Topology

namespace TopologyByExample.OpenProblems.Opit2Ch18To37

/-- The pseudo-arc need not embed in a nondegenerate subcontinuum of
a finite power of itself. -/
public theorem not_bellamySubcontinuumFinitePowerPseudoArcContainsPseudoArc :
    ¬ BellamySubcontinuumFinitePowerPseudoArcContainsPseudoArc := by
  intro h
  obtain ⟨K, hk, hn, hnt, ht⟩ := BellamyPower.constant_from_pseudoArc
  obtain ⟨e, he⟩ := h 4 K hk hn hnt
  obtain ⟨a, b, hab⟩ := exists_pair_ne PseudoArcConstruction.Space
  exact hab (he.injective (ht e he.continuous a b))

end TopologyByExample.OpenProblems.Opit2Ch18To37
