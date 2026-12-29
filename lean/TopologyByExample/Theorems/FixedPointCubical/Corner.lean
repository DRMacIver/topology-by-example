/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Geometric

/-!
# The corners of a geometric square

All vertices of a marked face are one step apart in the sheet.
The two varying coordinates are at their respective endpoints.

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

theorem corner_axis (g : Grid π T h) (hf : g.mesh.Fits s) (hv : g.mesh.Room v)
    (he : s.onFace w (i, v)) : g.mesh.corner v w ∧ π v.val i = π w.val i := by
  have ht := cyclic i
  have hn := hf.forward hv (nextAxis i)
  have hp := hf.forward hv (prevAxis i)
  rcases he with rfl | rfl | rfl | rfl
  · exact ⟨g.mesh.corner_self _, rfl⟩
  · exact ⟨hn.corner, (g.axis hn).2 _ ht.ij⟩
  · exact ⟨hp.corner, (g.axis hp).2 _ ht.ik⟩
  have hh := (hf.pair hv ht.jk).2.1
  have hr : g.mesh.edge v (s (nextAxis i) (s (prevAxis i) v)) :=
    g.mesh.local_edge (g.mesh.symm hp.1) hh.1 (by
      rw [hh.2, hp.2]
      exact Mesh.two_near _ ht.jk.symm)
  exact ⟨⟨hr, le_trans hp.corner.2 hh.corner.2⟩,
    ((g.axis hp).2 _ ht.ik).trans ((g.axis hh).2 _ ht.ij)⟩

theorem endpoint (g : Grid π T h) (he : g.mesh.corner v w) (j : Axis) :
    π w.val j = π v.val j ∨ π w.val j = π v.val j + h := by
  have ht := he.coord j
  rw [g.pos_coord w, g.pos_coord v]
  rcases (show g.mesh.pos w j = g.mesh.pos v j ∨ g.mesh.pos w j = g.mesh.pos v j + 1
    from by omega) with hh | hh
  · exact .inl (by rw [hh])
  exact .inr (by rw [hh, Int.cast_add, Int.cast_one, add_mul, one_mul])

theorem midpoint_dist (g : Grid π T h) (hf : g.mesh.Fits s) (hv : g.mesh.Room v)
    (he : s.onFace w (i, v)) : dist (π w.val) (probe (π v.val) (plane i) (h / 2)) < h := by
  obtain ⟨hw, hi⟩ := g.corner_axis hf hv he
  apply (dist_pi_lt_iff g.pos).mpr
  intro j
  by_cases hj : j = i
  · subst j
    rw [← hi]
    change dist _ (probe _ (quad i plus) _ i) < _
    simp only [probe, quad_self, dist_self, g.pos]
  simp only [probe, plane, quad_other hj, plus, Real.dist_eq, abs_lt]
  rcases g.endpoint hw j with ht | ht <;> constructor <;> linarith [g.pos]

theorem Carried.midpoint (c : Carried π T h S) (hf : c.grid.mesh.Fits s)
    (hm : Layout.marks (figures π T h S) i v) :
    ∃ x ∈ S, ∀ w, s.onFace w (i, v) → dist w.val x < h := by
  let a := probe (π v.val) (plane i) (h / 2)
  have ha : dist a (π v.val) < h :=
    (probe_bound _ _ (half_pos c.grid.pos)).trans_lt (half_lt_self c.grid.pos)
  have hv := c.grid.chart v.property.1
  have hb : a ∈ ball (π v.val) (4 * h) := mem_ball.mpr (by linarith [c.grid.pos])
  obtain ⟨hx, hxd⟩ := hv.pick_spec hb
  have hr : c.grid.mesh.Room v := c.room (c.wall.here hm)
  refine ⟨pick π v.val a, ?_, fun w he ↦ ?_⟩
  · rw [← c.eval ((dist_comm ..).trans_lt (hxd.trans_lt ha) : dist v.val (pick π v.val a) < h),
      hx, show dir (π v.val) a = plane i from probe_dir _ _ (half_pos c.grid.pos)]
    exact hm
  have he' : dist v.val w.val ≤ h := (c.grid.corner_axis hf hr he).1.1
  rw [← hv.metric (c.grid.near_chart ((dist_comm ..).trans_le he')) (hv.pick_mem hb), hx]
  exact c.grid.midpoint_dist hf hr he

end TopologyByExample.FixedPointIndex.Cubical.Grid
