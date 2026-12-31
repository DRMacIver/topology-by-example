/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Seam

/-!
# The edge label detecting passage through a seam

An edge has label one precisely if it leaves the seam towards the
prescribed side. On the set of roundings of a single point this
is a vertex difference, so each face has zero sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Seam

open Metric Set Filter Grid
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {h : ℝ} {S T C V : Set X} {i j k : Axis}
  {v w u : Vertices π T h} {s : Steps (Vertices π T h)}

open Classical in
/-- One on the prescribed side, zero off it. -/
def bit (V : Set X) (x : X) : Bit := if x ∈ V then 1 else 0

open Classical in
/-- Local potential on the vertices rounding a point. -/
def tag (C V : Set X) (x y : X) : Bit := if y ∈ C then bit V x else 0

open Classical in
/-- The symmetric edge label. -/
def label (C V : Set X) (x y : X) : Bit :=
  if x ∈ C then if y ∈ C then 0 else bit V y else if y ∈ C then bit V x else 0

omit [MetricSpace X] in
theorem zero (hx : x ∈ C) (hy : y ∈ C) (V : Set X) : label C V x y = 0 := by
  simp only [label, hx, hy, ↓reduceIte]

theorem difference (e : Seam π S C V h) (c : Carried π T h S)
    (hx : x ∈ S) (hv : dist v.val x < h) (hw : dist w.val x < h) :
    label C V v.val w.val = tag C V x v.val + tag C V x w.val := by
  have he {a b : Vertices π T h} (ha : dist a.val x < h) (hb : dist b.val x < h)
      (hu : a.val ∈ C) (hn : b.val ∉ C) : bit V x = bit V b.val := by
    have hd : dist b.val a.val < 4 * h := by
      linarith [c.grid.pos, dist_triangle_right b.val a.val x]
    have ht := e.constant c.grid hu (c.vertex hx hb) hn hd hb
    by_cases hh : x ∈ V
    · simp only [bit, hh, ht.mp hh, ↓reduceIte]
    simp only [bit, hh, mt ht.mpr hh, ↓reduceIte]
  by_cases ha : v.val ∈ C <;> by_cases hb : w.val ∈ C <;>
    simp only [tag, label, ha, hb, ↓reduceIte, zero_add, add_zero, bit_double]
  · exact (he hv hw ha hb).symm
  exact (he hw hv hb ha).symm

/-- The edge function on the grid. -/
def cochain (C V : Set X) (s : Steps (Vertices π T h)) :
    VectorBits (Vertices π T h) :=
  fun i v ↦ label C V v.val (s i v).val

theorem curl (e : Seam π S C V h) (c : Carried π T h S) (hf : c.grid.mesh.Fits s)
    (hv : Layout.marks (figures π T h S) i v) : s.curl (cochain C V s) i v = 0 := by
  obtain ⟨x, hx, he⟩ := c.midpoint hf hv
  let p (w : Vertices π T h) := tag C V x w.val
  have hg := (c.layout hf).genuine
  have h₁ (j w) (hw : s.onEdge (j, w) (i, v)) :
      cochain C V s j w = s.grad p j w := by
    let a : Steps.Chosen (Layout.marks (figures π T h S)) := ⟨(i, v), hv⟩
    exact e.difference c hx (he w hw.left) (he _ (hw.right (f := a) hg))
  rw [Steps.curl_local h₁]
  change s.diff (nextAxis i) (s.diff (prevAxis i) p) v +
    s.diff (prevAxis i) (s.diff (nextAxis i) p) v = 0
  rw [s.diff_comm (hg.turn hv), bit_double]

end TopologyByExample.FixedPointIndex.Cubical.Seam
