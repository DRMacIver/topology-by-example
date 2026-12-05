/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedParametrizationTools

/-!
# Indexed ports and the trace interface

The horizontal boundary coordinates label the closed discrete port set.
Neighborhood conclusions from the crossing argument imply the abstract
boundary trace restrictions used in the parametrization obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Conj5ThinSeed

/-- The neighborhood conclusions of the thin-seed crossing argument. -/
structure TraceLaws (d : StripData) : Prop where
  /-- Nonport coordinates have a neighborhood of monochromatic boundary ports. -/
  nonport : ∀ (f : d.Space → Bool), Continuous f → ∀ c ∉ d.boundaryCoordinates,
    ∃ U : Set Horizontal, IsOpen U ∧ c ∈ U ∧
      ∃ v : Bool, ∀ k, d.coordinate (0, k) ∈ U → f (d.boundaryPort k) = v
  /-- Boundary ports have their own color on all sufficiently close ports to the left. -/
  port : ∀ (f : d.Space → Bool), Continuous f → ∀ k,
    ∃ U : Set Horizontal, IsOpen U ∧ d.coordinate (0, k) ∈ U ∧
      ∀ l, d.coordinate (0, l) ∈ U → d.coordinate (0, l) < d.coordinate (0, k) →
        f (d.boundaryPort l) = f (d.boundaryPort k)

namespace StripData

variable (d : StripData)

/-- The unique boundary port over a horizontal boundary coordinate. -/
def portAt (c : d.boundaryCoordinates) : d.Space :=
  d.boundaryPort c.property.choose

/-- The port chosen by its coordinate has exactly that coordinate. -/
theorem projection_portAt (c : d.boundaryCoordinates) :
    d.projection (d.portAt c) = c.val := c.property.choose_spec

/-- Coordinate indexing recovers the original enumerated port. -/
theorem portAt_coordinate (k : ℕ) :
    d.portAt ⟨d.coordinate (0, k), ⟨k, rfl⟩⟩ = d.boundaryPort k :=
  (d.projection_eq_iff _ k).mp (d.projection_portAt _)

/-- A point over a boundary coordinate is its coordinate-indexed port. -/
theorem eq_portAt_of_projection_eq (x : d.Space) (c : d.boundaryCoordinates)
    (h : d.projection x = c.val) : x = d.portAt c := by
  apply (d.projection_eq_iff x c.property.choose).mp
  exact h.trans c.property.choose_spec.symm

/-- Horizontal coordinate indexing is injective on the ports. -/
theorem portAt_injective : Function.Injective d.portAt := by
  intro x y h
  apply Subtype.ext
  rw [← d.projection_portAt x, ← d.projection_portAt y, h]

/-- Coordinate-indexed and enumerated ports have the same range. -/
theorem range_portAt : range d.portAt = range d.boundaryPort := by
  ext p
  constructor
  · rintro ⟨c, rfl⟩
    exact ⟨c.property.choose, rfl⟩
  · rintro ⟨k, rfl⟩
    exact ⟨⟨d.coordinate (0, k), ⟨k, rfl⟩⟩, d.portAt_coordinate k⟩

/-- The coordinate-indexed port set is closed. -/
theorem isClosed_range_portAt : IsClosed (range d.portAt) :=
  d.range_portAt ▸ d.isClosed_boundaryPorts

/-- The coordinate-indexed port set is discrete. -/
theorem isDiscrete_range_portAt : IsDiscrete (range d.portAt) :=
  d.range_portAt ▸ d.isDiscrete_boundaryPorts

/-- The horizontal boundary coordinates form a countable dense set. -/
theorem countable_boundaryCoordinates : d.boundaryCoordinates.Countable := countable_range _

/-- The horizontal boundary coordinates are dense. -/
theorem dense_boundaryCoordinates : Dense d.boundaryCoordinates := d.dense_coordinate 0

/-- A total horizontal trace, with an immaterial value away from the boundary coordinates. -/
def portTrace (f : d.Space → Bool) (c : Horizontal) : Bool := by
  classical
  exact if hc : c ∈ d.boundaryCoordinates then f (d.portAt ⟨c, hc⟩) else false

/-- The horizontal trace evaluates to the original color at an enumerated port. -/
theorem portTrace_coordinate (f : d.Space → Bool) (k : ℕ) :
    d.portTrace f (d.coordinate (0, k)) = f (d.boundaryPort k) := by
  simp only [portTrace,
    dite_eq_left (show d.coordinate (0, k) ∈ d.boundaryCoordinates from ⟨k, rfl⟩)]
  rw [d.portAt_coordinate]

/-- Neighborhood trace laws imply the filter formulation of trace regularity. -/
theorem traceRegular_portTrace (h : TraceLaws d) {f : d.Space → Bool} (hf : Continuous f) :
    TraceRegular d.boundaryCoordinates (d.portTrace f) := by
  constructor
  · intro c hc
    obtain ⟨U, hU, hcU, v, hv⟩ := h.nonport f hf c hc
    refine ⟨v, (show ∀ᶠ y in 𝓝 c, y ∈ U from hU.mem_nhds hcU).mono ?_⟩
    rintro y hy ⟨k, rfl⟩
    exact (d.portTrace_coordinate f k).trans (hv k hy)
  · rintro c ⟨k, rfl⟩
    obtain ⟨U, hU, hcU, hv⟩ := h.port f hf k
    filter_upwards [mem_nhdsWithin_of_mem_nhds (hU.mem_nhds hcU), self_mem_nhdsWithin] with y hy hyl
    rintro ⟨l, rfl⟩
    rw [d.portTrace_coordinate, d.portTrace_coordinate]
    exact hv l hy hyl

end StripData

end TopologyByExample.Conj5ThinSeed
