/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Loops.Line

/-!
# Pivot paths and directed edges

Choose paths from the all-positive point through the cube spanned by
the four pivots. An edge in the quotient can be lifted from any corner
of the prescribed colour.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Path.Homotopic.Quotient

namespace TopologyByExample.PolygonCover

theorem pivot_clique : Clique pivots := by unfold Clique; decide +kernel

theorem single_clique (i : V) : Clique {i} := by
  intro u hu v hv h
  exact (h ((Finset.mem_singleton.mp hu).trans (Finset.mem_singleton.mp hv).symm)).elim

theorem pair_clique {i j : V} (h : graph i j) : Clique {i, j} := by
  intro u hu v hv e
  simp only [Finset.mem_insert, Finset.mem_singleton] at hu hv
  rcases hu with rfl | rfl <;> rcases hv with rfl | rfl
  · contradiction
  · exact h
  · exact graph_symm h
  · contradiction

/-- The corner labelled by a particular total colour. -/
def corner (x : Corner) : Space := project (vertex (piv x))

theorem change_pivots (x : Corner) : Changes pivots origin (vertex (piv x)) := by
  rw [← vertex_zero]
  exact changes_vertex fun i hi ↦ (pivot_off i hi x).symm

/-- A representative of a frame path. -/
def spoke (x : Corner) : Arc origin (vertex (piv x)) :=
  (Inside.exists_arc pivot_clique (change_pivots x)).choose

theorem spoke_inside (x : Corner) : Inside pivots (spoke x) :=
  (Inside.exists_arc pivot_clique (change_pivots x)).choose_spec

/-- The frame paths in the quotient. -/
def frame (x : Corner) : Arc base (corner x) := (spoke x).map project

theorem frame_sent (x : Corner) : Sent project (spoke x) (frame x) :=
  Sent.direct _ _

theorem change_edge (u : Bits) (i : V) : Changes {i} (vertex u) (vertex (u + bit i)) := by
  apply changes_vertex
  intro j hj
  simp only [Finset.mem_singleton] at hj
  simp [bit, Ne.symm hj]

/-- Lift of an edge, starting at a prescribed sign vector. -/
def run (u : Bits) (i : V) : Arc (vertex u) (vertex (u + bit i)) :=
  (Inside.exists_arc (single_clique i) (change_edge u i)).choose

theorem run_inside (u : Bits) (i : V) : Inside {i} (run u i) :=
  (Inside.exists_arc (single_clique i) (change_edge u i)).choose_spec

theorem finish (x : Corner) (i : V) :
    corner (x + label i) = project (vertex (piv x + bit i)) :=
  vertex_eq _ _ (by rw [colour_piv, colour_add, colour_piv, colour_bit])

/-- The directed edge between two quotient corners. -/
def ray (x : Corner) (i : V) : Arc (corner x) (corner (x + label i)) :=
  ((run (piv x) i).map project).cast rfl (finish x i)

theorem ray_pivot (x : Corner) (i : V) : Sent project (run (piv x) i) (ray x i) := by
  refine ⟨rfl, (finish x i).symm, ?_⟩
  exact ((Path.Homotopic.Quotient.cast_cast _ _ _ _ _).trans
    (cast_rfl_rfl _)).symm

theorem Inside.send {a b c d : Full} {x y : Space} {s : Finset V}
    {p : Arc a b} {q : Arc c d} {r : Arc x y} (hp : Inside s p) (hq : Inside s q)
    (hs : Clique s) (ha : a = c) (hb : b = d) (h : Sent project p r) :
    Sent project q r := by
  subst c d
  rw [← hp.unique hs hq]
  exact h

theorem ray_sent (x : Corner) (i : V) {u : Bits} (h : colour u = x) :
    Sent project (run u i) (ray x i) := by
  have k : colour (u + piv x) = 0 := by rw [colour_add, h, colour_piv, pair_same]
  let g : group := ⟨flips (u + piv x), flips_mem _ k⟩
  have h₀ := (ray_pivot x i).pre (shift g) (project_shift g)
  refine ((run_inside (piv x) i).shift_map g).send (run_inside u i) (single_clique i)
    ?_ ?_ h₀
  · change flips (u + piv x) • vertex (piv x) = vertex u
    rw [← vertex_add, add_assoc, show piv x + piv x = 0 from funext fun _ ↦ add_same _, add_zero]
  · change flips (u + piv x) • vertex (piv x + bit i) = vertex (u + bit i)
    rw [← vertex_add, ← add_assoc, add_assoc u (piv x) (piv x),
      show piv x + piv x = 0 from funext fun _ ↦ add_same _, add_zero]

end TopologyByExample.PolygonCover
