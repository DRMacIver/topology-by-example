/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SubOstaszewski.Catalogue
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Forcing.OstaszewskiPreservation.Consistent
import TopologyByExample.OpenProblems.Resolved.UniverseRules

/-!
# The property `K` is independent of `𝔱 > ℵ₁` without Souslin trees and without Martin's axiom

It is consistent with ZFC that some hereditarily separable compact Hausdorff space is not perfectly
normal and all perfectly normal countably compact spaces are compact, while `𝔱 > ℵ₁`, there are no
Souslin trees and `MA(ℵ₁)` fails.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.SubOstaszewski

open Forcing FrontierMined

/-- TBE-OP-4997 follows from the hypothesis whose consistency is certified by
`denseSystemLargeTowerNumberConsistent`. -/
theorem op4997_of_denseSystem (h : ExistsDenseSystem) :
    CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable :=
  op4997_of_exists h.existsSubOstaszewskiSpace

/-- The hypothesis whose consistency is certified by `denseSystemLargeTowerNumberConsistent` refutes
the property `K` and gives the property `N`. -/
theorem not_K_and_N (h : ExistsDenseSystem ∧
    ¬ towerNumber = Cardinal.aleph 1 ∧ ¬ SuslinLine.ExistsBinarySouslinTree ∧
      ¬ SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ UniverseProperty.K ∧ UniverseProperty.N :=
  ⟨fun hK ↦ by
    obtain ⟨X, _, _, _, hn, _⟩ := op4997_of_denseSystem h.1
    exact hn (hK X),
    UniverseProperty.N_iff_catalogue.mpr (UniverseRules.not_op4864_of_lt_towerNumber
      (aleph_one_le_towerNumber.lt_of_ne fun he ↦ h.2.1 he.symm))⟩

end TopologyByExample.OpenProblems.SubOstaszewski
