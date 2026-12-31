/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.JoinFaces
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Euler bounds for geometric walls

The count on a closed wall is maximal precisely when all closed
edge labels split. A single boundary ray lowers the bound by eight
with the current normalisation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Grid

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t h : ℝ} {S T : Set X} {i j k : Axis} {d e : Dir}
  {v w u : Vertices π T h} {s : Steps (Vertices π T h)}

open Steps

theorem chart_eval (g : Grid π T h) {A : Set X} (ha : AlignedAt π A h x)
    (hv : dist v.val x < h) :
    figure π A v.val (dir (π v.val) (π x)) ↔ x ∈ A := by
  obtain ⟨a, f, hu, hm⟩ := ha
  exact hm.eval g.sheet hu (mem_ball.mpr (by linarith [g.pos] : dist v.val x < 8 * h))
    (mem_ball_self (by linarith [g.pos])) v.property.2 g.pos (g.projected hv)

theorem round_closed (g : Grid π T h) {A : Set X} (ha : AlignedAt π A h x)
    (hc : IsClosed A) (hx : x ∈ A) (hv : dist v.val x < h) : v.val ∈ A := by
  by_contra hn
  have he := (g.chart_eval ha hv).mpr hx
  rw [(Model.absent π hc hn).test g.sheet] at he
  exact he

namespace Carried

local notation "Q" => Layout.marks (figures π T h S)

theorem closed (c : Carried π T h S) (hf : c.grid.mesh.Fits s) (hs : IsConnected S)
    (hb : WithoutBoundary π S) :
    Cubical.value π S ≤ 16 ∧ (Cubical.value π S = 16 ↔ s.Simple Q) := by
  have := c.grid.finite
  let := Fintype.ofFinite (Vertices π T h)
  have := c.nonempty hs.nonempty
  rw [c.value]
  have hl := c.layout hf
  exact hl.closed_euler (hl.closed_of_wall fun v hv ↦ hb _ ((c.wall.model _).here.mpr hv))
    (c.joined hf hs.isPreconnected)

theorem boundary (c : Carried π T h S) (hf : c.grid.mesh.Fits s) (hs : IsConnected S)
    {v : Vertices π T h} {t : Bool}
    (hl : ∃! d, IsQuad d ∧ Part (ray i t) d ∧ figure π S v.val d) :
    Cubical.value π S ≤ 8 ∧ (Cubical.value π S = 8 ↔ s.Simple Q) := by
  have := c.grid.finite
  let := Fintype.ofFinite (Vertices π T h)
  have := c.nonempty hs.nonempty
  rw [c.value]
  have hv := c.layout hf
  exact hv.boundary_euler (hv.lone (x := v) hl) (c.joined hf hs.isPreconnected)

end Carried

assert_standard_axioms Carried.closed
assert_standard_axioms Carried.boundary

end TopologyByExample.FixedPointIndex.Cubical.Grid
