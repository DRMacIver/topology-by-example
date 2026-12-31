/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Regular

/-!
# The marked cells of a regular wall

An aligned model realises the two transport rules of a layout on
the metric mesh. The resulting counts are therefore intrinsic.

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

/-- The local figures restricted to the vertices. -/
def figures (π : X → Pt) (T : Set X) (h : ℝ) (S : Set X) : Figures (Vertices π T h) :=
  fun x ↦ figure π S x.val

/-- A regular wall carried on this finite grid. -/
structure Carried (π : X → Pt) (T : Set X) (h : ℝ) (S : Set X) : Prop where
  grid : Grid π T h
  wall : Regular π S
  pad : Padded T S h
  aligned : ∀ x ∈ T, AlignedAt π S h x

theorem carried (hp : Sheet π) (hs : Regular π S) (ht : IsCompact T) (hsu : S ⊆ interior T) :
    ∀ᶠ h in fine, Carried π T h S := by
  filter_upwards [hp.fine ht, padded_fine hs.compact hsu, hs.toOrthogonal.aligned hp ht]
    with h hg hv ha
  exact ⟨hg, hs, hv, ha⟩

theorem Carried.subset (c : Carried π T h S) : S ⊆ T :=
  fun x hx ↦ c.pad x hx (mem_ball_self (by linarith [c.grid.pos]))

theorem axis (g : Grid π T h) (he : g.mesh.link i v w) :
    π w.val i = π v.val i + h ∧ ∀ j, j ≠ i → π v.val j = π w.val j := by
  constructor
  · rw [g.pos_coord, g.pos_coord, he.2, Pi.add_apply, basis_self, Int.cast_add,
      Int.cast_one, add_mul, one_mul]
  intro j hj
  rw [g.pos_coord, g.pos_coord, he.2, Pi.add_apply, basis_other hj, add_zero]

theorem Carried.room (c : Carried π T h S) (hv : v.val ∈ S) : c.grid.mesh.Room v := by
  apply c.grid.room
  exact (ball_subset_ball (by linarith [c.grid.pos] : 2 * h ≤ 4 * h)).trans (c.pad _ hv)

theorem Carried.layout (c : Carried π T h S) (hf : c.grid.mesh.Fits s) :
    Layout c.grid.mesh s (figures π T h S) := by
  refine ⟨hf, fun x ↦ c.wall.form x.val,
    fun v hv ↦ c.room ((c.wall.model _).here.mpr hv), ?_⟩
  intro i v w d he hd
  obtain ⟨a, f, ha, hm⟩ := c.aligned _ v.property.1
  have hv : dist v.val w.val ≤ h := he.1
  have hc := c.grid.axis he
  exact hm.shift c.grid.sheet ha (mem_ball_self (by linarith [c.grid.pos]))
    (mem_ball.mpr (by linarith [dist_comm v.val w.val, c.grid.pos] :
      dist w.val v.val < 8 * h)) v.property.2 c.grid.pos hc.1 hc.2 hd

theorem Carried.value (c : Carried π T h S) [Fintype (Vertices π T h)] :
    Cubical.value π S = ∑ v, mass (figures π T h S v) := by
  let A := {x | x ∈ T ∧ Lattice h (π x)}
  have hs : Function.support (fun x ↦ mass (figure π S x)) ⊆ A := by
    intro x hx
    have hm (i) := active_mass hx i
    have hv := c.subset (locus_subset c.grid.sheet c.wall.compact.isClosed 0 (hm 0))
    obtain ⟨a, f, ha, hg⟩ := c.aligned _ hv
    refine ⟨hv, fun i ↦ ?_⟩
    have he := hm i
    rw [(hg x (mem_ball_self (by linarith [c.grid.pos]))).test c.grid.sheet] at he
    rw [← dir_eq.mp he.restrict.2]
    exact ha i he.restrict.1
  rw [Cubical.value, sum_on hs, ← finsum_set_coe_eq_finsum_mem,
    finsum_eq_sum_of_fintype]
  rfl

end TopologyByExample.FixedPointIndex.Cubical.Grid
