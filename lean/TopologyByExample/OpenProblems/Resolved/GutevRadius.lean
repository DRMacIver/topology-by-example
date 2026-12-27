/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.Theorems.Banach.Selection.Eta

/-!
# TBE-OP-3487. Selection within a lower semicontinuous radius

The compact-or-full case of the ball refinement theorem gives a
selection on every collectionwise normal domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample.Banach

namespace TopologyByExample.OpenProblems.Resolved.GutevSelections

/-- TBE-OP-3487. A strict approximate selection with a lower
semicontinuous radius admits a selection within the same radius. -/
theorem op3487 : QagtPartQ2.GutevCwnBanachLscLscEtaApproxSelection := by
  intro X E _ _ _ _ hc _ F η g hl hv _ hη hg hnear
  have : CollectionwiseNormalSpace X := by
    constructor
    intro S hS hd
    obtain ⟨U, hU, hp⟩ := hc S (fun s ↦ s.val) (fun s ↦ hS _ s.property) hd
    exact ⟨U, fun s ↦ (hU s).1, fun s ↦ (hU s).2, hp⟩
  refine exists_selection_lsc_radius (lowerHemicontinuous_iff_isOpen_inter_nonempty.mpr hl)
    ?_ (fun x ↦ (hv x).2.2.2) (lowerSemicontinuous_iff_isOpen_preimage.mpr hη) hg hnear
  intro z x hx y hy a b ha hb hab
  have h := (hv z).2.2.1 x hx y hy a ha ((le_add_of_nonneg_right hb).trans_eq hab)
  rwa [show 1 - a = b from sub_eq_iff_eq_add'.mpr hab.symm] at h

end TopologyByExample.OpenProblems.Resolved.GutevSelections
