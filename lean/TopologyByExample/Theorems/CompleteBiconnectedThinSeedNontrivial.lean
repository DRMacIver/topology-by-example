/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedGeneric

/-!
# Nonport points in the thin seed

The generic fibers supply seed points outside the entire boundary-port set,
even after deleting finitely many ambient points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.Conj5ThinSeed.StripData

variable (d : StripData)

/-- A generic coordinate cannot be a boundary-port coordinate. -/
theorem not_boundaryCoordinates_of_generic {F : Set Ambient} {c : Horizontal}
    (hc : c ∈ d.genericCoordinates F) : c ∉ d.boundaryCoordinates := by
  rintro ⟨k, hk⟩
  exact hc (Or.inl ⟨(0, k), hk⟩)

/-- Finite deletion leaves a point outside the boundary-port set. -/
theorem exists_nonport_avoiding {F : Set Ambient} (hF : F.Finite) :
    ∃ x : d.Space, x ∉ range d.boundaryPort ∧ x.val ∉ F := by
  let : Nonempty Horizontal := ⟨d.coordinate (0, 0)⟩
  obtain ⟨c, hc⟩ := (d.dense_genericCoordinates hF.countable).nonempty
  obtain ⟨t, ht, htF⟩ := d.exists_thin_fiber_avoiding
    (d.not_boundaryCoordinates_of_generic hc) hF
  refine ⟨⟨(c, t), ht⟩, ?_, htF⟩
  rintro ⟨k, hk⟩
  have he : d.coordinate (0, k) = c := congrArg (fun x : d.Space ↦ d.projection x) hk
  exact hc (Or.inl ⟨(0, k), he⟩)

/-- Every actual thin seed has a point outside its boundary ports. -/
theorem exists_nonport : ∃ x : d.Space, x ∉ range d.boundaryPort := by
  obtain ⟨x, hx, _⟩ := d.exists_nonport_avoiding (F := ∅) finite_empty
  exact ⟨x, hx⟩

end TopologyByExample.Conj5ThinSeed.StripData
