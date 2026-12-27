/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.Theorems.Banach.Selection.Cover.Test

/-!
# The compact and paracompact Repovš–Semenov questions

The test field over the given space has values in a convex Gδ
of a Banach space, so the selection hypothesis applies to this
one field. The leading coordinates of a selection give property C.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open TopologyByExample.Banach

namespace TopologyByExample.OpenProblems.Resolved.GutevSelections

/-- TBE-OP-2621. Direct application of the c₀ selection test. -/
theorem op2621 : RecentProgress3Part2.RepovsSemenovGDeltaSelectionImpliesParacompactCSpace := by
  intro X _ _ _ h
  apply hasHaverPropertyC_of_convex_gdelta_selections
  intro E _ _ hc Y _ hG Φ hl hv
  refine h E Y Φ hc hG (fun x ↦ ⟨(hv x).1, (hv x).2.1, ?_⟩)
    (lowerHemicontinuous_iff_isOpen_inter_nonempty.mp hl)
  intro u hu v hv' t ht hle
  exact (hv x).2.2 hu hv' (sub_nonneg.mpr hle) ht (sub_add_cancel _ _)

/-- TBE-OP-2620. A compact Hausdorff space is paracompact. -/
theorem op2620 : RecentProgress3Part2.RepovsSemenovGDeltaSelectionImpliesCompactCSpace := by
  intro X _ _ h
  exact op2621 X inferInstance h

end TopologyByExample.OpenProblems.Resolved.GutevSelections
