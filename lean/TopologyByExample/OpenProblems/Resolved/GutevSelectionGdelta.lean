/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.Theorems.Banach.Selection.Gdelta

/-!
# TBE-OP-3087 and TBE-OP-4057. Compact-or-full selections into convex Gδ sets

The ambient closures admit selections by upper hemicontinuity at
noncompact values. Closed-set avoidance brings them into the target
for every collectionwise normal domain, hence also for C-spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample.Banach

namespace TopologyByExample.OpenProblems.Resolved.GutevSelections

private theorem convex_of_catalogue {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {S : Set E} (h : QagtPartQ2.IsRealConvex S) : Convex ℝ S := by
  intro x hx y hy a b ha hb hab
  have ht := h x hx y hy a ha ((le_add_of_nonneg_right hb).trans_eq hab)
  rwa [show 1 - a = b from sub_eq_iff_eq_add'.mpr hab.symm] at ht

/-- TBE-OP-3087. Selection over any collectionwise normal domain. -/
theorem op3087 : QagtPartQ2.GutevCwnConvexGDeltaCompactOrFullSelection := by
  intro X E _ _ _ _ hc _ Y hy hG Φ hl hv
  have : CollectionwiseNormalSpace X := by
    constructor
    intro S hS hd
    obtain ⟨U, hU, hp⟩ := hc S (fun s ↦ s.val) (fun s ↦ hS _ s.property) hd
    exact ⟨U, fun s ↦ (hU s).1, fun s ↦ (hU s).2, hp⟩
  exact exists_selection_convex_gdelta_subtype (convex_of_catalogue hy) hG
    (lowerHemicontinuous_iff_isOpen_inter_nonempty.mpr hl)
    (fun x ↦ convex_of_catalogue (hv x).2.2.1) (fun x ↦ (hv x).1)
    (fun x ↦ (hv x).2.2.2)

/-- TBE-OP-4057. In particular, selection holds on collectionwise normal C-spaces. -/
theorem op4057 : QagtPartQ2.GutevCwnCSpaceConvexGDeltaCompactOrFullSelection :=
  fun X E _ _ _ ht hc _ ↦ op3087 X E ht hc

end TopologyByExample.OpenProblems.Resolved.GutevSelections
