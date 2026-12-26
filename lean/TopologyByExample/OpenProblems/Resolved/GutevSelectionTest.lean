/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.Theorems.Banach.Selection.Cover.Test

/-!
# TBE-OP-0945. The Gδ selection property implies property C

It suffices to use the selection hypothesis on one convex Gδ
in a c₀ space, with one label per basic open set. The sets of
leading coordinates in the selected array give disjoint open
refinements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample.Banach

namespace TopologyByExample.OpenProblems.Resolved.GutevSelections

/-- TBE-OP-0945. The Repovš–Semenov implication. -/
theorem op0945 : QagtPartQ2.GutevRepovsSemenovGDeltaSelectionImpliesCSpace := by
  intro X _ _ _ h
  apply hasHaverPropertyC_of_convex_gdelta_selections
  intro E _ _ hc Y _ hG Φ hl hv
  refine h E hc Y hG Φ (lowerHemicontinuous_iff_isOpen_inter_nonempty.mp hl)
    (fun x ↦ ⟨(hv x).1, (hv x).2.1, ?_⟩)
  intro u hu v hv' t ht hle
  exact (hv x).2.2 hu hv' ht (sub_nonneg.mpr hle) (add_sub_cancel _ _)

end TopologyByExample.OpenProblems.Resolved.GutevSelections
