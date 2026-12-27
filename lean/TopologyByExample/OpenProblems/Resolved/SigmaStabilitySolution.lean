/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Theorems.SigmaStabilityProduct
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import Mathlib.Topology.Algebra.IsUniformGroup.Basic
import Mathlib.Topology.UniformSpace.Uniformizable

/-!
# The product of a Lindelöf Σ-group and a Lindelöf P-group is ω-stable

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions

open ArhangelskiiTkachenkoGroups1

/-- TBE-OP-2793. Only the Tychonoff property of the groups is needed. -/
theorem sigmaStability2793 : At562ProductLindelofSigmaAndLindelofPGroupOmegaStable := by
  intro G H _ _ _ _ _ _ hG _ _ _ hp
  obtain ⟨_, K, M, _, _, F, g, _, _, _, _, hc, hg, hs⟩ := hG
  let := TopologicalSpace.metrizableSpaceMetric M
  have : SecondCountableTopology M := UniformSpace.secondCountable_of_separable M
  have hu := SigmaStability.of_closed_product hc hg hs
  have : PSpace H := by
    constructor
    intro s h
    obtain ⟨U, ho, rfl⟩ := h.eq_iInter_nat
    exact hp U ho
  let := IsTopologicalGroup.rightUniformSpace H
  refine ⟨inferInstance, ?_⟩
  intro Y Z _ _ f i _ _ hf hsur hi hbij hw
  have hne : {κ : Cardinal | ∃ B : Set (Set Z), IsTopologicalBasis B ∧ #B = κ}.Nonempty :=
    ⟨_, {U | IsOpen U}, isTopologicalBasis_opens, rfl⟩
  obtain ⟨B, hb, he⟩ := csInf_mem hne
  have : SecondCountableTopology Z :=
    hb.secondCountableTopology (le_aleph0_iff_set_countable.mp (he.trans_le hw))
  have h := hu.product_countable hf hsur hi hbij.1
  obtain ⟨N, hn, hN⟩ := h.out
  exact (csInf_le (OrderBot.bddBelow _) (show #N ∈ {κ : Cardinal |
    ∃ D : Set (Set Y), IsNetwork D ∧ #D = κ} from
      ⟨N, fun U ho x ↦ hN x U ho, rfl⟩)).trans hn.le_aleph0

end TopologyByExample.OpenProblems.Solutions
