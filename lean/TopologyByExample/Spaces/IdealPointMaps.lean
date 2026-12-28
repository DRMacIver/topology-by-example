/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointClosure

/-!
# Katětov maps of ideals and continuous maps at the extra point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.IdealPoint

namespace System

variable {D E : Type} (I : System D) (J : System E) (f : D → E)

/-- Send the extra point to the extra point and otherwise apply the map of labels. -/
def lift : I.Domain → J.Domain := Option.map f

/-- A map of labels extends continuously exactly when it carries the neighbourhood
filter to a filter finer than the target filter. -/
theorem continuous_lift : Continuous (I.lift J f) ↔
    ∀ B, J.Small B → I.Small (f ⁻¹' B) := by
  constructor
  · intro h B hb
    have hm := h.continuousAt (x := I.star) (J.neighbourhood hb)
    obtain ⟨U, hu, ho, hs⟩ := mem_nhds_iff.mp hm
    apply I.mono _ (I.isOpen_iff.mp ho hs)
    intro d hd hx
    exact hu hx (mem_image_of_mem J.point hd)
  intro h
  refine continuous_def.mpr fun U ho ↦ I.isOpen_iff.mpr fun hs ↦ ?_
  exact h _ (J.isOpen_iff.mp ho hs)

/-- The equivalence of smallness tests in both directions corresponds to a
quotient map when the labels map onto the target. -/
theorem quotient_lift (hs : Surjective f) : IsQuotientMap (I.lift J f) ↔
    ∀ B, J.Small B ↔ I.Small (f ⁻¹' B) := by
  constructor
  · intro h B
    refine ⟨I.continuous_lift J f |>.mp h.continuous B, fun hb ↦ ?_⟩
    have ho : IsOpen (I.lift J f ⁻¹' (J.point '' B)ᶜ) := by
      refine I.isOpen_iff.mpr fun _ ↦ I.mono ?_ hb
      intro d hd
      exact J.injective.mem_set_image.mp (not_not.mp hd)
    have hx : J.star ∈ (J.point '' B)ᶜ := by
      rintro ⟨d, _, hd⟩
      exact J.point_ne d hd
    apply J.mono _ (J.isOpen_iff.mp (h.isOpen_preimage.mp ho) hx)
    exact fun d hd h ↦ h (mem_image_of_mem _ hd)
  intro h
  refine ⟨isCoinducing_iff.mpr fun U ↦ ?_, ?_⟩
  · rw [I.isOpen_iff, J.isOpen_iff]
    exact imp_congr_right fun _ ↦ (h {d | J.point d ∉ U}).symm
  · rintro (_ | e)
    · exact ⟨I.star, rfl⟩
    obtain ⟨d, rfl⟩ := hs e
    exact ⟨I.point d, rfl⟩

end System

end TopologyByExample.IdealPoint
