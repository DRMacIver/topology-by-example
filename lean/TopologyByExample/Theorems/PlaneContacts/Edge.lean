/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneContacts.Position
public import TopologyByExample.Theorems.PlaneContacts.Affine
public import TopologyByExample.Theorems.FixedPointCancellation.Edge
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The edge step from displacement of a plane remainder

First arrange finite affine selections, then perform the two localized
translations. This supplies the crossing hypothesis of the cylinder
comparison in dimension three.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
open Cancellation

/-- It suffices to move a compact part of an axis off a homeomorphic image
of a compact planar set with empty relative interior by a small homeomorphism
given by a finite family of affine formulas. -/
theorem DustAvoidance.position (h : DustAvoidance) : EdgePosition 2 := by
  intro H K O a b ε hH hk hne hs ho hko hε
  obtain ⟨L, hl, hdl, hr⟩ := h.rules hH hk hne hs ho hko (half_pos hε)
  obtain ⟨M, hm, hdm, ha⟩ :=
    affine_contacts (hH.trans hl.global) hk hs ho (hl.maps.comp hko) hr (half_pos hε)
  refine ⟨L.trans M, hl.trans hm, fun y ↦ ?_, ha⟩
  exact (dist_triangle (M (L y)) (L y) y).trans_lt (by linarith [hdm (L y), hdl y])

assert_standard_axioms DustAvoidance.position

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
