/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FillingAxiom.Axiom
public import TopologyByExample.Forcing.FillingAxiom.Consistent
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
import TopologyByExample.OpenProblems.Resolved.UniverseRules
import TopologyByExample.Theorems.SubOstaszewski.FillingSpaces

/-!
# Perfect normality without Souslin trees and without Martin's axiom

It is consistent with ZFC that perfectly normal compact Hausdorff spaces are separable, perfectly
normal countably compact spaces are compact, and hereditarily separable compact Hausdorff spaces
are perfectly normal, while `𝔱 > ℵ₁`, there are no Souslin trees and `MA(ℵ₁)` fails.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.SubOstaszewski

open Forcing

/-- Martin's axiom for filling posets gives the property `L`. -/
theorem L_of_fillingMartinAxiom (h : FillingAxiom.FillingMartinAxiom) : UniverseProperty.L :=
  fun _ _ _ _ _ ↦ h.separableSpace

/-- Martin's axiom for filling posets gives the property `K`. -/
theorem K_of_fillingMartinAxiom (h : FillingAxiom.FillingMartinAxiom) : UniverseProperty.K :=
  fun _ _ _ _ _ ↦ h.perfectlyNormalSpace

/-- The hypothesis whose consistency is certified by `fillingMartinAxiomConsistent` gives the
properties `L`, `N` and `K`. -/
theorem L_and_N_and_K (h : FillingAxiom.FillingMartinAxiom ∧ ¬ towerNumber = Cardinal.aleph 1 ∧
    ¬ SuslinLine.ExistsBinarySouslinTree ∧ ¬ SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    UniverseProperty.L ∧ UniverseProperty.N ∧ UniverseProperty.K :=
  ⟨L_of_fillingMartinAxiom h.1, UniverseProperty.N_iff_catalogue.mpr
    (UniverseRules.not_op4864_of_lt_towerNumber
      (aleph_one_le_towerNumber.lt_of_ne fun he ↦ h.2.1 he.symm)), K_of_fillingMartinAxiom h.1⟩

end TopologyByExample.OpenProblems.SubOstaszewski
