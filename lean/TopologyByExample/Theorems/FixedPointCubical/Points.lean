/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Grid

/-!
# Metric adjacency gives the required mesh

Overlapping one-step balls near a vertex lie in a common chart.
The lattice is separated there and hence finite on a compact set.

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

theorem finite (g : Grid π T h) : Finite (Vertices π T h) := by
  have ht : {x ∈ T | Lattice h (π x)}.Finite := by
    refine g.compact.induction_on (p := fun S ↦ {x ∈ S | Lattice h (π x)}.Finite)
      (by simp) ?_ ?_ ?_
    · intro A B hab hb
      exact hb.subset fun _ hx ↦ ⟨hab hx.1, hx.2⟩
    · intro A B ha hb
      exact (ha.union hb).subset fun _ hx ↦ hx.1.elim
        (fun h' ↦ .inl ⟨h', hx.2⟩) (fun h' ↦ .inr ⟨h', hx.2⟩)
    intro x hx
    have he := g.chart hx
    refine ⟨ball x (h / 2), mem_nhdsWithin_of_mem_nhds (ball_mem_nhds _ (half_pos g.pos)),
      Set.Subsingleton.finite ?_⟩
    rintro y ⟨hy, hy'⟩ z ⟨hz, hz'⟩
    have sub : ball x (h / 2) ⊆ ball x (4 * h) := ball_subset_ball (by linarith [g.pos])
    apply he.inj (sub hy) (sub hz)
    apply hy'.equal hz' g.pos
    rw [he.metric (sub hy) (sub hz)]
    rw [mem_ball] at hy hz
    linarith [dist_triangle_right y z x]
  exact ht.to_subtype

theorem near_chart (g : Grid π T h) (he : dist x y ≤ h) : x ∈ ball y (4 * h) :=
  mem_ball.mpr (by linarith [g.pos])

/-- The geometric mesh, with adjacency defined by proximity. -/
def mesh (g : Grid π T h) : Mesh (Vertices π T h) where
  pos v := indices h (π v.val)
  edge v w := dist v.val w.val ≤ h
  refl _ := by rw [dist_self]; exact g.pos.le
  symm he := by rwa [dist_comm]
  close := by
    intro v w he
    apply v.property.2.near w.property.2 g.pos
    rwa [(g.chart w.property.1).dist_eq (g.near_chart he)]
  local_edge := by
    intro v w u hv hw he
    rw [dist_comm] at hv hw
    rw [← (g.chart v.property.1).metric (g.near_chart hv) (g.near_chart hw)]
    exact w.property.2.dist u.property.2 g.pos he
  local_inj := by
    intro v w u hv hw he
    rw [dist_comm] at hv hw
    have ht := congrArg (locate h) he
    rw [locate_indices w.property.2 g.pos, locate_indices u.property.2 g.pos] at ht
    exact Subtype.ext ((g.chart v.property.1).inj (g.near_chart hv) (g.near_chart hw) ht)

theorem pos_coord (g : Grid π T h) (x : Vertices π T h) (i : Axis) :
    π x.val i = g.mesh.pos x i * h := x.property.2 i |>.coord g.pos

theorem room (g : Grid π T h) (hv : ball v.val (2 * h) ⊆ T) : g.mesh.Room v := by
  intro u hu
  have he := hu.locate_dist g.pos
  change dist (locate h (indices h (π v.val))) (locate h u) ≤ h at he
  rw [locate_indices v.property.2 g.pos, dist_comm] at he
  obtain ⟨he', hd⟩ := (g.chart v.property.1).pick_spec (mem_ball.mpr
    (show dist (locate h u) (π v.val) < 4 * h by linarith [g.pos]))
  have hx := hd.trans_le he
  refine ⟨⟨_, hv (mem_ball.mpr (by linarith [g.pos] : dist (pick π v.val (locate h u)) v.val <
    2 * h)), he'.symm ▸ locate_mem h u⟩, ?_, ?_⟩
  · exact (dist_comm ..).trans_le hx
  change indices h (π (pick π v.val (locate h u))) = u
  rw [he', indices_locate g.pos]

end TopologyByExample.FixedPointIndex.Cubical.Grid
