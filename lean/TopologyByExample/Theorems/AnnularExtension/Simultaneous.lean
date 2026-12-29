/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnnularExtension.Rescale
import TopologyByExample.Theorems.AnnularExtension.PatchImage
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Linarith

/-!
# Simultaneous filling of separated holes

A sufficiently small displacement on the complement of separated balls
extends, after changing the map within surrounding collars, to a global
homeomorphism with a bound on displacement proportional to the radii.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric

namespace TopologyByExample.FixedPointIndex

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]

/-- Simultaneously fill an arbitrary family of separated holes. -/
theorem fill_annuli (C : Set E) {r : ℝ} (hr : 0 < r)
    (hC : C.Pairwise fun c d ↦ 20 * r ≤ dist c d)
    (h : OpenPartialHomeomorph E E)
    (hh : ∀ x, (∀ c ∈ C, r < dist x c) → x ∈ h.source ∧ dist (h x) x < r / 10) :
    ∃ H : E ≃ₜ E, (∀ c ∈ C, H c = c) ∧
      (∀ x, (∀ c ∈ C, 6 * r ≤ dist x c) → H x = h x) ∧
      ∀ x, dist (H x) x < 15 * r := by
  have hd (c : C) (x : E) (hl : r < dist x c) (hu : dist x c < 10 * r) :
      x ∈ h.source ∧ dist (h x) x < r / 10 := by
    apply hh
    intro d hd
    by_cases he : c.val = d
    · exact he ▸ hl
    · linarith [hC c.property hd he, dist_triangle_left c.val d x]
  choose chart hchart using fun c : C ↦ fill_annulus_at c.val hr h (hd c)
  let p : CollarFill.Patches C r h :=
    { pos := hr
      sep := fun c d hne ↦ hC c.property d.property (fun he ↦ hne (Subtype.ext he))
      small := fun x hx ↦ hh x (fun c hc ↦ hx ⟨c, hc⟩)
      chart := chart
      source := fun c ↦ (hchart c).1
      fixed := fun c ↦ (hchart c).2.1
      collar := fun c ↦ (hchart c).2.2.1
      into := fun c ↦ (hchart c).2.2.2.1 }
  obtain ⟨H, hz, he, hb⟩ := p.exists_homeomorph
  exact ⟨H, fun c hc ↦ hz ⟨c, hc⟩, fun x hx ↦ he x (fun c ↦ hx c c.property), hb⟩

assert_standard_axioms fill_annuli

end TopologyByExample.FixedPointIndex
