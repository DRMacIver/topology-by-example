/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceTopology

/-!
# Analytic motions preserve the refined line

The class of deletions is stable under each motion and its inverse.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem Deleted.pull {E : Set ℝ} (he : Deleted r E) (g : Motion) :
    Deleted r (g.val ⁻¹' E) := by
  induction he with
  | empty => exact .empty
  | image h F hf =>
    have he : g.val ⁻¹' (place r h '' F) = place r (h.thenMove g.reverse) '' F := by
      ext x
      constructor
      · rintro ⟨y, hy, hm⟩
        exact ⟨y, hy, g.val.symm_apply_eq.mpr hm⟩
      rintro ⟨y, hy, hm⟩
      exact ⟨y, hy, g.val.symm_apply_eq.mp hm⟩
    rw [he]
    exact .image _ _ hf
  | union _ _ ha hb => exact ha.union hb

theorem continuous_lift (g : Motion) :
    Continuous (fun x : Space r ↦ (out.symm (g.val (out x)) : Space r)) := by
  refine continuous_def.mpr fun W hw ↦ open_iff.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, hy, E, he, hy', hs⟩ := open_iff.mp hw _ hx
  exact ⟨g.val ⁻¹' U, hu.preimage g.val.continuous, hy, _, he.pull g, hy',
    fun z hz ↦ hs (a := out.symm (g.val (out z))) hz⟩

/-- The action of an analytic diffeomorphism on the refined line. -/
noncomputable def lift (r : X ≃ Branch) (g : Motion) : Space r ≃ₜ Space r where
  toEquiv := (out.trans g.val.toEquiv).trans out.symm
  continuous_toFun := continuous_lift g
  continuous_invFun := continuous_lift g.reverse

end TopologyByExample.RankedTrace
