/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ReflexiveSelections
import TopologyByExample.Theorems.Banach.Selection.Reflexive

/-!
# Choban–Gutev–Nedev selections into reflexive Banach spaces

Use the selection theorem on countably paracompact collectionwise
normal domains in the two formulations of the reflexive-space
question and in its Hilbert and ℓᵖ special cases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample.Banach

namespace TopologyByExample.OpenProblems.Resolved.ReflexiveSelections

/-- TBE-OP-0426. The nested-intersection formulation of reflexivity. -/
theorem op0426 : QagtPartQ2.GutevChobanNedevReflexiveBanachSelection := by
  intro X E _ _ _ _ _ hc hr F hl hs
  have : CollectionwiseNormalSpace X := by
    constructor
    intro S hS hd
    obtain ⟨U, hU, hp⟩ := hc S (fun s ↦ s.val) (fun s ↦ hS _ s.property) hd
    exact ⟨U, fun s ↦ (hU s).1, fun s ↦ (hU s).2, hp⟩
  refine (nested_iff.mp hr).exists_continuous_selection
    (lowerHemicontinuous_iff_isOpen_inter_nonempty.mpr hl)
    (fun x ↦ (hs x).1) ?_ (fun x ↦ (hs x).2.1)
  intro z x hx y hy a b ha hb hab
  have h := (hs z).2.2 x hx y hy a ha ((le_add_of_nonneg_right hb).trans_eq hab)
  rwa [show 1 - a = b from sub_eq_iff_eq_add'.mpr hab.symm] at h

/-- TBE-OP-2618. The bidual formulation of reflexivity. -/
theorem op2618 : RecentProgress3Part2.ChobanGutevNedevReflexiveBanachSelection :=
  op2618_iff_op0426.mpr op0426

/-- TBE-OP-1404. Hilbert space targets. -/
theorem op1404 : RecentProgress2.ChobanGutevNedevCwnCountablyParacompactHilbertSelection :=
  op0426_implies_op1404 op0426

/-- TBE-OP-1057. The spaces ℓᵖ over any index set for `1 < p < ∞`. -/
theorem op1057 : QagtPartQ2.GutevCountablyParacompactCwnLpSelection :=
  op0426_implies_op1057 op0426

end TopologyByExample.OpenProblems.Resolved.ReflexiveSelections
