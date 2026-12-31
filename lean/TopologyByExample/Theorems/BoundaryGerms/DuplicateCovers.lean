/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Remainder
public import TopologyByExample.Theorems.BoundaryGerms.Closed
import Mathlib.Tactic.TypeStar

/-!
# Countable metacompactness after duplicating compact open patches

A second-countable Hausdorff base satisfying the countable
compactness and Gδ hypotheses supplies the distinguished
countably compact subset. The common closure condition is
needed only on the added labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Attachment

variable {P M : Type*} [TopologicalSpace P] [TopologicalSpace M] (D : Attachment P M)

theorem t1 [T1Space M] : T1Space D.Space := by
  constructor
  intro x
  rw [← isOpen_compl_iff]
  apply D.is_open.mpr
  intro K
  rw [preimage_compl]
  exact ((finite_singleton x).preimage (D.section_chart K).injective.injOn).isClosed.isOpen_compl

theorem finite_fibre (m : M) : (D.project ⁻¹' {m}).Finite := by
  rw [D.fibre]
  exact (((finite_singleton _).preimage D.injection.injOn).image D.extra).insert _

theorem countably_metacompact [T2Space M] [CountablyCompactSpace M]
    [SecondCountableTopology M] [GDeltaSpace M] (h : UltrafilterRows.CommonClosure D.place) :
    CountablyMetacompactSpace D.Space := by
  have := D.t1
  have hk : IsCountablyCompact (range D.old) := by
    rw [← image_univ]
    exact CountablyCompactSpace.isCountablyCompact_univ.image D.old_open.continuous
  exact Tails.covers D.continuous_project (fun m ↦ (D.finite_fibre m).countable) hk
    D.continuous_extra D.remainder.subset D.injection h

end Attachment

end TopologyByExample.BoundaryGerms
