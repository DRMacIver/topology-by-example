/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Maps
public import TopologyByExample.Spaces.MarkedTriangle.VertexTrace
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Ring

/-!
# Nonvanishing of the Lefschetz trace on the first surface

Edges and chambers give multiples of the full label group order.
The contribution from the last cone orbit cannot cancel against
those multiples or against the other vertex orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Marked

open Signature TriangleGroups.Dual

attribute [local instance] act₀ act₁ act₂

theorem label_order_ne : (Nat.card Letters.G : ℤ) ≠ 0 :=
  Int.ofNat_ne_zero.mpr Nat.card_pos.ne'

theorem first_trace (A : Symmetry) :
    ∃ F : SurfaceMap A.aut, surfaceTrace K (push F.vertices) F.edges F.chambers ≠ 0 := by
  obtain ⟨F, hf⟩ := maps A
  obtain ⟨u, hu⟩ := vertex_trace F hf
  have := finite₁ K
  have := finite₁ H
  have := finite₂ K
  have := finite₂ H
  have := edge_free K
  have := edge_free H
  have := chamber_free K
  have := chamber_free H
  obtain ⟨v, hv⟩ := firstCover.free_trace (fun _ _ ↦ rfl) (first_labels A) F.equiv₁
  obtain ⟨w, hw⟩ := firstCover.free_trace (fun _ _ ↦ rfl) (first_labels A) F.equiv₂
  refine ⟨F, fun h ↦ ?_⟩
  change traceOrbit K (push F.vertices) - traceOrbit K F.edges + traceOrbit K F.chambers = 0 at h
  rw [hv, hw] at h
  have hz : (Nat.card Letters.G : ℤ) * (2 + 55 * (u - 2 * v + 2 * w)) = 0 := by
    calc
      _ = (Nat.card Letters.G : ℤ) * (2 + 55 * u) -
          110 * (Nat.card Letters.G * v) + 110 * (Nat.card Letters.G * w) := by ring
      _ = 0 := by rw [← hu, ← mul_sub, ← mul_add, h, mul_zero]
  have := (mul_eq_zero.mp hz).resolve_left label_order_ne
  omega

assert_standard_axioms first_trace

end TopologyByExample.TriangleGroups.Marked
