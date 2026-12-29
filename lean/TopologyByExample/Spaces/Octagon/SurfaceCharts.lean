/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.SurfaceSquare

/-!
# Local charts for the doubled pair of pants

The fan covers a neighbourhood of one vertex and more than half of
every incident edge. Two involutions exchange the two graphs and the
two vertices. All other points lie in the open annuli.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open Parallel Bridge

namespace Bridge

variable {A X Y : Type} [TopologicalSpace A] [TopologicalSpace X] [TopologicalSpace Y]
  (f : C(A, X)) (g : C(A, Y))

/-- Exchange the ends of a cylinder. -/
def reversal : Bridge f g ≃ₜ Bridge g f where
  toFun := reverse f g
  invFun := reverse g f
  left_inv := reverse_reverse f g
  right_inv := reverse_reverse g f
  continuous_toFun := (reverse f g).continuous
  continuous_invFun := (reverse g f).continuous

theorem inside_chart {a : A} {n : ℕ} (t : Ioo (0 : I) 1) (ha : Chart n a) :
    Chart (1 + n) (mid (f := f) (g := g) t a) :=
  (Chart.product (Chart.interval t) ha).push (inside_open f g)

end Bridge

namespace Surface

theorem vertex_chart (j : Fin 3) (u : I) (hu : u.val < 3 / 4) :
    Chart 2 (left (f := attach) (g := attach) (edge _ j u)) := by
  obtain ⟨i, rfl⟩ := next_left.surjective j
  rw [← patch_left (i, false) u ()]
  exact patches.chart (i, false) 0 u () (by simpa using hu) (Chart.unit _)

theorem graph_chart (x : Theta) : Chart 2 (left (f := attach) (g := attach) x) := by
  obtain ⟨j, u, rfl⟩ := cases_edge _ x
  by_cases hu : u.val < 3 / 4
  · exact vertex_chart j u hu
  have hs : (σ u).val < 3 / 4 := by
    change 1 - u.val < 3 / 4
    linarith
  have h := ((vertex_chart (reflect j) (σ u) hs).map swap).map (reversal attach attach)
  change Chart 2 (left (f := attach) (g := attach) (flip (edge _ (reflect j) (σ u)))) at h
  rwa [flip_edge, reflect_reflect, unitInterval.symm_symm] at h

theorem chart (x : Surface) : Chart 2 x := by
  cases x with
  | left x => exact graph_chart x
  | right x => exact (graph_chart x).map (reversal attach attach)
  | mid t a =>
    rcases a with ⟨i, a⟩
    exact inside_chart attach attach t ((Chart.turn a).push .sigmaMk)

end Surface

end TopologyByExample.CWOctagon
