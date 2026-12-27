/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Wall

/-!
# The two sides of a translated wall

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups

variable {X : Type} [AddCommGroup X] [TopologicalSpace X] [IsTopologicalAddGroup X]
  {f : X → ℝ} {U : Set X} {x : X}

namespace Wall

variable (w : Wall f)
include w

theorem cont_shift (h : X) : Continuous fun x ↦ f (x + h) :=
  w.cont.comp (continuous_id.add continuous_const)

theorem signs_shift (h : X) (hx : f (x + h) = 0) (ho : IsOpen U) (hu : x ∈ U)
    (b : Bool) : ∃ a ∈ U, Sign b (f (a + h)) := by
  obtain ⟨hl, hr⟩ := w.signs _ hx _ (ho.preimage (continuous_id.add (continuous_const (y := h))))
    (show x + h ∈ {a | a + h ∈ U} by simpa [w.cancel])
  obtain ⟨z, hz, hs⟩ : ∃ z, z + h ∈ U ∧ Sign b (f z) := by
    cases b
    · exact hl
    · exact hr
  exact ⟨z + h, hz, by rwa [w.cancel]⟩

theorem off_shift (h : X) (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ b : Bool, ∃ a ∈ U, Sign b (f (a + h)) := by
  obtain ⟨x, hx⟩ := hu
  rcases lt_trichotomy (f (x + h)) 0 with h' | h' | h'
  · exact ⟨false, x, hx, h'⟩
  · exact ⟨true, w.signs_shift h h' ho hx true⟩
  · exact ⟨true, x, hx, h'⟩

theorem joins_shift (h : X) (hx : f (x + h) = 0) (ho : IsOpen U) (hu : x ∈ U) :
    ∃ D : Set X, IsOpen D ∧ x ∈ D ∧ D ⊆ U ∧ ∀ y ∈ D, ∀ z ∈ D, ∀ b : Bool,
      Sign b (f (y + h)) → Sign b (f (z + h)) →
        ∃ A : Set X, IsPreconnected A ∧ y ∈ A ∧ z ∈ A ∧ A ⊆ U ∧
          ∀ a ∈ A, Sign b (f (a + h)) := by
  let e := fun a ↦ a + h
  have he : Continuous e := continuous_id.add continuous_const
  obtain ⟨V, hv, hvx, hsub, hj⟩ := w.joins _ hx (e ⁻¹' U) (ho.preimage he)
    (by change x + h + h ∈ U; rwa [w.cancel])
  refine ⟨e ⁻¹' V, hv.preimage he, hvx, fun z hz ↦ ?_, ?_⟩
  · have : z + h + h ∈ U := hsub hz
    rwa [w.cancel] at this
  intro y hy z hz b sy sz
  obtain ⟨A, ha, hay, haz, haU, hs⟩ := hj _ hy _ hz b sy sz
  refine ⟨e '' A, ha.image _ he.continuousOn, ⟨_, hay, w.cancel y h⟩,
    ⟨_, haz, w.cancel z h⟩, image_subset_iff.mpr haU, ?_⟩
  rintro _ ⟨a, hA, rfl⟩
  change Sign b (f (a + h + h))
  rw [w.cancel]
  exact hs _ hA

end Wall

end TopologyByExample.BooleanLipham
