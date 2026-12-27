/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Topology.Constructions
import Mathlib.Tactic.Linarith

/-!
# Bounded turning in metric subspaces

A set has bounded turning when any two points can be joined
inside it by a connected subset with diameter at most a fixed
multiple of their distance. We use the pairwise bound to avoid
any conventions about the diameter of unbounded sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Metric Topology Set Filter

namespace TopologyByExample

variable {X Y : Type*} [MetricSpace X] [MetricSpace Y] {S : Set X} {C : ℝ}

/-- Each pair of points lies in a connected subset whose diameter
is controlled by the distance between those points. -/
def IsBoundedTurning (S : Set X) : Prop :=
  ∃ C : ℝ, 1 ≤ C ∧ ∀ x ∈ S, ∀ y ∈ S,
    ∃ T ⊆ S, IsConnected T ∧ x ∈ T ∧ y ∈ T ∧
      ∀ u ∈ T, ∀ v ∈ T, dist u v ≤ C * dist y x

/-- A bound measured from one endpoint suffices, with a factor of two. -/
theorem isBoundedTurning_of_pointed (hc : 1 ≤ C)
    (h : ∀ x ∈ S, ∀ y ∈ S, ∃ T ⊆ S, IsPreconnected T ∧ x ∈ T ∧ y ∈ T ∧
      ∀ u ∈ T, dist u x ≤ C * dist y x) : IsBoundedTurning S := by
  refine ⟨C + C, by linarith, ?_⟩
  intro x hx y hy
  obtain ⟨T, ht, hp, hx', hy', h⟩ := h x hx y hy
  refine ⟨T, ht, ⟨⟨x, hx'⟩, hp⟩, hx', hy', ?_⟩
  intro u hu v hv
  rw [add_mul]
  exact (dist_triangle u x v).trans (add_le_add (h u hu) ((dist_comm x v).trans_le (h v hv)))

/-- Bounded turning implies preconnectedness. -/
theorem IsBoundedTurning.isPreconnected (h : IsBoundedTurning S) : IsPreconnected S := by
  obtain ⟨_, -, hc⟩ := h
  apply isPreconnected_of_forall_pair
  intro x hx y hy
  obtain ⟨T, ht, hp, hx', hy', -⟩ := hc x hx y hy
  exact ⟨T, ht, hx', hy', hp.isPreconnected⟩

/-- In a bounded turning space, the component of a metric ball
about its centre contains a smaller ball of proportional radius. -/
theorem IsBoundedTurning.locallyConnectedSpace (h : IsBoundedTurning S) :
    LocallyConnectedSpace S := by
  obtain ⟨C, hc, h⟩ := h
  have hc' : 0 < C := zero_lt_one.trans_le hc
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun x U hu ↦ ?_
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp hu
  refine ⟨connectedComponentIn (ball x r) x, ?_, isPreconnected_connectedComponentIn,
    (connectedComponentIn_subset _ _).trans hs⟩
  apply mem_of_superset (ball_mem_nhds x (div_pos hr hc'))
  intro y hy
  have hl : C * dist y.val x.val < r := by
    rw [mul_comm]
    exact (lt_div_iff₀ hc').mp (mem_ball.mp hy)
  obtain ⟨T, ht, hp, hx, hy', hd⟩ := h _ x.property _ y.property
  have ht' : IsPreconnected ((Subtype.val : S → X) ⁻¹' T) := by
    rw [← IsInducing.subtypeVal.isPreconnected_image, Subtype.image_preimage_coe,
      inter_eq_right.mpr ht]
    exact hp.isPreconnected
  exact ht'.subset_connectedComponentIn (show x ∈ Subtype.val ⁻¹' T from hx)
    (fun z hz ↦ mem_ball.mpr ((hd z.val hz x.val hx).trans_lt hl)) hy'

/-- Continuous maps controlling relative distances preserve bounded
turning. The bound may depend on the source distance ratio. -/
theorem IsBoundedTurning.image (h : IsBoundedTurning S) {f : X → Y} (hf : ContinuousOn f S)
    (hrel : ∀ C : ℝ, 1 ≤ C → ∃ D : ℝ, 1 ≤ D ∧
      ∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ S, dist z x ≤ C * dist y x →
        dist (f z) (f x) ≤ D * dist (f y) (f x)) : IsBoundedTurning (f '' S) := by
  obtain ⟨C, hc, h⟩ := h
  obtain ⟨D, hd, hD⟩ := hrel C hc
  apply isBoundedTurning_of_pointed hd
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  obtain ⟨T, ht, hp, hx', hy', hm⟩ := h x hx y hy
  refine ⟨f '' T, image_mono ht, hp.isPreconnected.image f (hf.mono ht),
    mem_image_of_mem _ hx', mem_image_of_mem _ hy', ?_⟩
  rintro _ ⟨z, hz, rfl⟩
  exact hD x hx y hy z (ht hz) (hm z hz x hx')

end TopologyByExample
