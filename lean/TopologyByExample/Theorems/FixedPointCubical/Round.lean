/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Cells

/-!
# Rounding on a sheet

The vertices within strictly less than one step of a point are
exactly its possible roundings. Every such rounding of a point
of the wall is again on the wall.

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

theorem pick_near (g : Grid π T h) (ht : ball x h ⊆ T) (ha : Lattice h a)
    (he : dist a (π x) < h) : ∃ v : Vertices π T h, dist v.val x < h ∧ π v.val = a := by
  obtain ⟨hc, hd⟩ := (g.chart (ht (mem_ball_self g.pos))).pick_spec
    (mem_ball.mpr (by linarith [g.pos] : dist a (π x) < 4 * h))
  have hx := hd.trans_lt he
  exact ⟨⟨_, ht hx, hc.symm ▸ ha⟩, hx, hc⟩

theorem round (g : Grid π T h) (ht : ball x h ⊆ T) :
    ∃ v : Vertices π T h, dist v.val x < h := by
  have hd : dist (locate h (indices h (π x))) (π x) < h :=
    (dist_pi_lt_iff g.pos).mpr (fun _ ↦ index_close g.pos _)
  obtain ⟨v, hv, -⟩ := g.pick_near ht (locate_mem h _) hd
  exact ⟨v, hv⟩

theorem projected (g : Grid π T h) (hv : dist v.val x < h) : dist (π v.val) (π x) < h := by
  rw [dist_comm] at hv ⊢
  rwa [(g.chart v.property.1).dist_eq (g.near_chart hv.le)]

theorem Carried.eval (c : Carried π T h S) (hv : dist v.val x < h) :
    figure π S v.val (dir (π v.val) (π x)) ↔ x ∈ S := by
  obtain ⟨a, f, ha, hm⟩ := c.aligned _ v.property.1
  have he : x ∈ ball v.val (8 * h) := mem_ball.mpr (by
    rw [dist_comm]; linarith [c.grid.pos])
  exact hm.eval c.grid.sheet ha (mem_ball_self (by linarith [c.grid.pos])) he v.property.2
    c.grid.pos (c.grid.projected hv)

theorem Carried.vertex (c : Carried π T h S) (hx : x ∈ S) (hv : dist v.val x < h) :
    v.val ∈ S := c.wall.here ((c.eval hv).mpr hx)

theorem Carried.pad_small (c : Carried π T h S) (hx : x ∈ S) : ball x h ⊆ T :=
  (ball_subset_ball (by linarith [c.grid.pos] : h ≤ 4 * h)).trans (c.pad _ hx)

theorem Carried.round (c : Carried π T h S) (hx : x ∈ S) :
    ∃ v : Vertices π T h, dist v.val x < h := c.grid.round (c.pad_small hx)

theorem toward (g : Grid π T h) (he : g.mesh.link i v w) (hw : dist w.val x < h) :
    dir (π v.val) (π x) i = some true := by
  have hv := (dist_pi_lt_iff g.pos).mp (g.projected hw) i
  rw [Real.dist_eq, abs_lt, (g.axis he).1] at hv
  exact side_pos.mpr (by linarith)

theorem Carried.link (c : Carried π T h S) (hf : c.grid.mesh.Fits s)
    (hx : x ∈ S) (hv : dist v.val x < h) (hw : dist w.val x < h)
    (he : c.grid.mesh.link i v w) : s.edges (Layout.marks (figures π T h S)) i v := by
  rw [(c.layout hf).edge_iff]
  exact c.wall.part ((c.eval hv).mpr hx) (ray_part.mpr (c.grid.toward he hw))

end TopologyByExample.FixedPointIndex.Cubical.Grid
