/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.Resolved.GutevDenseCompactValues
import TopologyByExample.Theorems.Banach.Selection.Continuous

/-!
# TBE-OP-3085 and TBE-OP-3849. Continuity at noncompact values

Lower hemicontinuity and upper hemicontinuity at each noncompact
value suffice. The assertion with dense compact values follows in
particular.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample.Banach

namespace TopologyByExample.OpenProblems.Resolved.GutevSelections

/-- TBE-OP-3085. Upper hemicontinuity at noncompact values. -/
theorem op3085 : QagtPartQ2.GutevCwnBanachLscContinuousOffCompactValuesSelection := by
  intro X E _ _ _ _ hc _ F hl hv hu
  have : CollectionwiseNormalSpace X := by
    constructor
    intro S hS hd
    obtain ⟨U, hU, hp⟩ := hc S (fun s ↦ s.val) (fun s ↦ hS _ s.property) hd
    exact ⟨U, fun s ↦ (hU s).1, fun s ↦ (hU s).2, hp⟩
  refine exists_selection_of_upper_at_noncompact
    (lowerHemicontinuous_iff_isOpen_inter_nonempty.mpr hl) ?_
    (fun x ↦ (hv x).1) (fun x ↦ (hv x).2.1) ?_
  · intro z x hx y hy a b ha hb hab
    have h := (hv z).2.2 x hx y hy a ha ((le_add_of_nonneg_right hb).trans_eq hab)
    rwa [show 1 - a = b from sub_eq_iff_eq_add'.mpr hab.symm] at h
  · intro x hx
    refine upperHemicontinuousAt_iff_forall_isOpen.mpr ?_
    intro U hU hsub
    obtain ⟨V, ho, hV, hmem⟩ := hu x hx U hU hsub
    exact Filter.eventually_of_mem (ho.mem_nhds hV) hmem

/-- TBE-OP-3849. In particular the assertion holds when the points
with compact values are dense. -/
theorem op3849 : QagtPartQ2.GutevCwnBanachLscContinuousOffDenseCompactValuesSelection :=
  GutevDenseCompactValues.dense_iff.mpr op3085

end TopologyByExample.OpenProblems.Resolved.GutevSelections
