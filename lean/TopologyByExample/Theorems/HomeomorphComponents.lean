/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Connected components under homeomorphisms

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A homeomorphism takes each connected component onto the component of the image point. -/
theorem Homeomorph.image_connectedComponent_eq (h : X ≃ₜ Y) (x : X) :
    h '' connectedComponent x = connectedComponent (h x) := by
  simpa only [connectedComponentIn_univ, image_univ, EquivLike.range_eq_univ] using
    h.image_connectedComponentIn (mem_univ x)

/-- Restrict a homeomorphism to a component and its image component. -/
@[expose] def Homeomorph.connectedComponentCongr (h : X ≃ₜ Y) (x : X) :
    connectedComponent x ≃ₜ connectedComponent (h x) :=
  h.subtype fun _ ↦ by rw [← h.image_connectedComponent_eq, h.injective.mem_set_image]

/-- Nontriviality of a component is invariant under homeomorphisms. -/
theorem Homeomorph.nontrivial_connectedComponent_iff (h : X ≃ₜ Y) (x : X) :
    (connectedComponent (h x)).Nontrivial ↔ (connectedComponent x).Nontrivial := by
  rw [← h.image_connectedComponent_eq, image_nontrivial h.injective]

/-- Removing a point disconnects its component exactly when removing its image
disconnects the image component. -/
theorem Homeomorph.isPreconnected_punctured_component_iff (h : X ≃ₜ Y) (x : X) :
    IsPreconnected (connectedComponent (h x) \ {h x}) ↔
      IsPreconnected (connectedComponent x \ {x}) := by
  rw [← h.image_connectedComponent_eq, ← image_singleton, ← image_sdiff h.injective,
    h.isPreconnected_image]
