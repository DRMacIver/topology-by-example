/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.Theorems.Banach.Reflexivity.Hilbert
public import TopologyByExample.Theorems.Banach.Reflexivity.Lp
import TopologyByExample.Theorems.CollectionwiseNormal

/-!
# Selections into reflexive spaces

The selection questions TBE-OP-2618 and TBE-OP-0426 are equivalent by Šmulian's
intersection characterization of reflexivity. Either assertion implies the
Hilbert space version TBE-OP-1404 and the ℓᵖ version TBE-OP-1057.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample.Banach

namespace TopologyByExample.OpenProblems.Resolved.ReflexiveSelections

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

private theorem convex_iff {s : Set E} : QagtPartQ2.IsRealConvex s ↔ Convex ℝ s := by
  constructor
  · intro h x hx y hy a b ha hb hab
    have h' := h x hx y hy a ha ((le_add_of_nonneg_right hb).trans_eq hab)
    rwa [show 1 - a = b from sub_eq_iff_eq_add'.mpr hab.symm] at h'
  · intro h x hx y hy t ht ht'
    exact h hx hy ht (sub_nonneg.mpr ht') (by rw [add_comm, sub_add_cancel])

private theorem convex_iff_swap {s : Set E} :
    QagtPartQ2.IsRealConvex s ↔ RecentProgress3Part2.IsRealConvex s := by
  constructor <;> intro h x hx y hy t ht ht' <;>
    rw [add_comm] <;> exact h y hy x hx t ht ht'

/-- Šmulian's condition in TBE-OP-0426 characterizes reflexivity. -/
theorem nested_iff : QagtPartQ2.IsReflexiveBanach E ↔ IsReflexive E := by
  constructor
  · intro h
    apply HasNestedIntersection.isReflexive
    intro F hF hs
    exact h.2 F hF fun n ↦ ⟨(hs n).1, (hs n).2.1, convex_iff.mpr (hs n).2.2.1,
      isBounded_iff_forall_norm_le.mp (hs n).2.2.2⟩
  · intro h
    refine ⟨h.completeSpace, fun F hF hs ↦ h.hasNestedIntersection F hF fun n ↦ ?_⟩
    exact ⟨(hs n).1, (hs n).2.1, convex_iff.mp (hs n).2.2.1,
      isBounded_iff_forall_norm_le.mpr (hs n).2.2.2⟩

/-- The bidual condition in TBE-OP-2618 characterizes reflexivity. -/
theorem bidual_iff : RecentProgress3Part2.IsReflexiveBanach E ↔ IsReflexive E :=
  ⟨fun h ↦ isReflexive_iff_forall_exists.mpr h.2,
    fun h ↦ ⟨h.completeSpace, isReflexive_iff_forall_exists.mp h⟩⟩

private theorem hausdorff_of_cwn {X : Type*} [TopologicalSpace X] [T1Space X]
    (hc : IsCollectionwiseNormal X) : T2Space X := by
  have : CollectionwiseNormalSpace X := by
    constructor
    intro S hS hd
    obtain ⟨U, hU, hp⟩ := hc S (fun s ↦ s.val) (fun s ↦ hS _ s.property) hd
    exact ⟨U, fun s ↦ (hU s).1, fun s ↦ (hU s).2, hp⟩
  infer_instance

/-- TBE-OP-2618 and TBE-OP-0426 ask the same question about reflexive targets. -/
theorem op2618_iff_op0426 :
    RecentProgress3Part2.ChobanGutevNedevReflexiveBanachSelection ↔
      QagtPartQ2.GutevChobanNedevReflexiveBanachSelection := by
  constructor
  · intro h X E _ _ _ _ hp hc hr F hl hs
    refine h X E F inferInstance hp hc (bidual_iff.mpr (nested_iff.mp hr)) ?_ hl
    exact fun x ↦ ⟨(hs x).1, (hs x).2.1, convex_iff_swap.mp (hs x).2.2⟩
  · intro h X E _ _ _ F _ hp hc hr hs hl
    refine h X E (hausdorff_of_cwn hc) hp hc (nested_iff.mpr (bidual_iff.mp hr)) F hl ?_
    exact fun x ↦ ⟨(hs x).1, (hs x).2.1, convex_iff_swap.mpr (hs x).2.2⟩

/-- TBE-OP-1404 is the Hilbert space case of TBE-OP-0426. -/
theorem op0426_implies_op1404 (h : QagtPartQ2.GutevChobanNedevReflexiveBanachSelection) :
    RecentProgress2.ChobanGutevNedevCwnCountablyParacompactHilbertSelection := by
  intro X H _ _ _ F h₁ hc hp _ hl hs
  exact op2618_iff_op0426.mpr h X H F h₁ hp hc (bidual_iff.mpr (isReflexive_hilbert H)) hs hl

/-- TBE-OP-1057 is the ℓᵖ case of TBE-OP-0426. -/
theorem op0426_implies_op1057 (h : QagtPartQ2.GutevChobanNedevReflexiveBanachSelection) :
    QagtPartQ2.GutevCountablyParacompactCwnLpSelection := by
  intro X A _ p _ h₂ hcp hc hp hp' _
  exact h X _ h₂ hcp hc (nested_iff.mpr (isReflexive_lp A hp hp'))

end TopologyByExample.OpenProblems.Resolved.ReflexiveSelections
