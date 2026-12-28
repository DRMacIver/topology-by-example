/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermCountableOrbit

/-!
# Exchanging orbits with the same stabilizer

For points x and y with equal stabilizers in distinct orbits,
exchange h x with h y for every acting group element h.
This prescription is unambiguous.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data) (H : Subgroup d.Space) {x y : d.I}

theorem orbit_eq (g h : H) (x : d.I) :
    d.act g.val x = d.act h.val x ↔ h⁻¹ * g ∈ d.fixers H x := by
  change _ ↔ (d.act h.val).symm (d.act g.val x) = x
  rw [Equiv.symm_apply_eq]

theorem orbit_free (hn : y ∉ d.orbit H x) (g : H) : d.act g.val y ∉ d.orbit H x := by
  rintro ⟨h, hh⟩
  apply hn
  refine ⟨g⁻¹ * h, ?_⟩
  change (d.act g.val).symm (d.act h.val x) = y
  rw [Equiv.symm_apply_eq]
  exact hh

open Classical in
/-- Exchange two orbits, fixing all points outside them. -/
def exchange (x y z : d.I) : d.I :=
  if hx : z ∈ d.orbit H x then d.act (Classical.choose hx).val y
  else if hy : z ∈ d.orbit H y then d.act (Classical.choose hy).val x
  else z

theorem exchange_left (he : d.fixers H x = d.fixers H y) (g : H) :
    d.exchange H x y (d.act g.val x) = d.act g.val y := by
  have hx : d.act g.val x ∈ d.orbit H x := ⟨g, rfl⟩
  rw [exchange, dite_eq_left hx, d.orbit_eq, ← he, ← d.orbit_eq]
  exact Classical.choose_spec hx

theorem exchange_right (he : d.fixers H x = d.fixers H y) (hn : y ∉ d.orbit H x) (g : H) :
    d.exchange H x y (d.act g.val y) = d.act g.val x := by
  have hy : d.act g.val y ∈ d.orbit H y := ⟨g, rfl⟩
  rw [exchange, dite_eq_right (d.orbit_free H hn g), dite_eq_left hy, d.orbit_eq, he, ← d.orbit_eq]
  exact Classical.choose_spec hy

theorem exchange_fixed {z} (hx : z ∉ d.orbit H x) (hy : z ∉ d.orbit H y) :
    d.exchange H x y z = z := by
  rw [exchange, dite_eq_right hx, dite_eq_right hy]

theorem exchange_involutive (he : d.fixers H x = d.fixers H y) (hn : y ∉ d.orbit H x) :
    Function.Involutive (d.exchange H x y) := by
  intro z
  by_cases hx : z ∈ d.orbit H x
  · obtain ⟨g, rfl⟩ := hx
    rw [d.exchange_left H he, d.exchange_right H he hn]
  by_cases hy : z ∈ d.orbit H y
  · obtain ⟨g, rfl⟩ := hy
    rw [d.exchange_right H he hn, d.exchange_left H he]
  rw [d.exchange_fixed H hx hy, d.exchange_fixed H hx hy]

end Data

end TopologyByExample.PointwisePerm
