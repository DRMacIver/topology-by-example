/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Consecutive

/-!
# Connectedness of the set of roundings

Change one coordinate at a time between any two possible choices.
The resulting intermediate vertices are also within a single step
of the same reference point.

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

open Function

private theorem splice (g : Grid π T h) (ht : ball x h ⊆ T)
    (hv : dist v.val x < h) (hw : dist w.val x < h) (i : Axis) :
    ∃ u : Vertices π T h, dist u.val x < h ∧ π u.val = update (π v.val) i (π w.val i) := by
  refine g.pick_near ht ?_ ?_
  · intro j
    by_cases hj : j = i
    · subst j
      rw [update_self]
      exact w.property.2 _
    rw [update_of_ne hj]
    exact v.property.2 _
  apply (dist_pi_lt_iff g.pos).mpr
  intro j
  by_cases hj : j = i
  · subst j
    rw [update_self]
    exact (dist_pi_lt_iff g.pos).mp (g.projected hw) _
  rw [update_of_ne hj]
  exact (dist_pi_lt_iff g.pos).mp (g.projected hv) _

theorem rounding {β : Type*} (g : Grid π T h) (ht : ball x h ⊆ T)
    (p : Vertices π T h → β)
    (hp : ∀ ⦃i⦄ ⦃v w : Vertices π T h⦄, dist v.val x < h → dist w.val x < h →
      g.mesh.link i v w → p v = p w)
    (hv : dist v.val x < h) (hw : dist w.val x < h) : p v = p w := by
  have common {v w : Vertices π T h} {i : Axis} (ha : dist v.val x < h) (hb : dist w.val x < h)
      (he : ∀ j, j ≠ i → π v.val j = π w.val j) : p v = p w := by
    rcases g.options ha hb he with rfl | h' | h'
    · rfl
    · exact hp ha hb h'
    exact (hp hb ha h').symm
  obtain ⟨a, ha, ha'⟩ := g.splice ht hv hw 0
  obtain ⟨b, hb, hb'⟩ := g.splice ht ha hw 1
  refine (common (i := 0) hv ha ?_).trans
    ((common (i := 1) ha hb ?_).trans (common (i := 2) hb hw ?_))
  · intro j hj
    rw [ha', update_of_ne hj]
  · intro j hj
    rw [hb', update_of_ne hj]
  intro j hj
  rw [hb', ha']
  rcases (cyclic 0).covers j with rfl | rfl | rfl
  · rfl
  · rfl
  exact (hj rfl).elim

theorem Carried.rounding {β : Type*} (c : Carried π T h S) (hf : c.grid.mesh.Fits s)
    (p : Vertices π T h → β)
    (hp : ∀ i v, s.edges (Layout.marks (figures π T h S)) i v → p v = p (s i v))
    (hx : x ∈ S) (hv : dist v.val x < h) (hw : dist w.val x < h) : p v = p w := by
  refine c.grid.rounding (c.pad_small hx) p ?_ hv hw
  intro i a b ha hb he
  have ht := hp _ _ (c.link hf hx ha hb he)
  rwa [hf he] at ht

end TopologyByExample.FixedPointIndex.Cubical.Grid
