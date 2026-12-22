/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
import TopologyByExample.Theorems.Separation

/-!
# Hereditarily separable homogeneous compacta under MA(ℵ₁)

The perfect normality theorem for hereditarily separable compacta does not need
homogeneity. Countable compactness then turns perfect normality into first countability.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.HomogeneousSeparableMA

/-- MA(ℵ₁) gives perfect normality in TBE-OP-1795. -/
public theorem op1795 (h : SetTheory.MartinsAxiomKappa ℵ₁) :
    RecentProgress3Part1.HomogeneousCompactHereditarilySeparablePerfectlyNormal := by
  intro X t hc ht _ hs
  exact CompactHausdorff.maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal h

/-- MA(ℵ₁) gives first countability in TBE-OP-0794. -/
public theorem op0794 (h : SetTheory.MartinsAxiomKappa ℵ₁) :
    RecentProgress3Part1.HomogeneousCompactHereditarilySeparableFirstCountable := by
  intro X t hc ht hh hs
  have := op1795 h X hc ht hh hs
  exact firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

end TopologyByExample.OpenProblems.Resolved.HomogeneousSeparableMA
