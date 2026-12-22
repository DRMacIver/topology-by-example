/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairMotion
public import TopologyByExample.Theorems.PairLocal
public import TopologyByExample.Theorems.PairTopology
public import TopologyByExample.Theorems.PairContraction
public import TopologyByExample.Theorems.LabelQuotient
import TopologyByExample.Spaces.CWManifoldBase

/-!
# Unordered pairs of distinct points of the Hilbert cube

The ordered configuration space is contractible and covers the unordered
configuration space with two sheets. This gives a homogeneous locally
compact aspherical space with fundamental group of order two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.HilbertPairs

theorem nonempty : Nonempty Space := by
  have := contractible
  exact Nonempty.map project inferInstance

theorem pathConnected : PathConnectedSpace Space := by
  have := contractible
  exact quotient_covering.surjective.pathConnectedSpace quotient_covering.continuous

theorem path_connected : PathPreconnectedSpace Space := ⟨pathConnected.joined⟩

theorem aspherical : AsphericalSpace Space :=
  LabelCover.aspherical_of_cover quotient_covering contractible

/-- Lifting loops distinguishes the two possible orderings of the pair. -/
theorem fundamentalGroup (x : Space) :
    Nonempty (FundamentalGroup Space x ≃* Multiplicative (ZMod 2)) := by
  obtain ⟨e⟩ := LabelCover.group_of_cover quotient_covering contractible x
  exact ⟨e.symm⟩

attribute [local instance] pathConnected

theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace Space :=
  (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.1

theorem abelianFundamentalGroup : AbelianFundamentalGroupSpace Space :=
  (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.1

theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space :=
  (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.2.2.1

theorem not_torsionFreeHomology : ¬TorsionFreeHomologySpace Space :=
  (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.2.2.2.2.1

theorem not_trivialFirstHomology : ¬TrivialFirstHomologySpace Space :=
  (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.2.2.2.1

end TopologyByExample.HilbertPairs
