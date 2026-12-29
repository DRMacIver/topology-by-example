/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Orthogonal
public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Analysis.Normed.Module.Convex

/-!
# Radial segments in orthogonal sets

The signs along an open radius are constant. Each point of the
set therefore has a neighbourhood inside its component, even if
the set includes several different kinds of corners.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

theorem dir_segment (hc : c ∈ segment ℝ a b) : c = a ∨ dir a c = dir a b := by
  obtain ⟨s, t, _, ht, he, rfl⟩ := hc
  rcases ht.eq_or_lt with h | h
  · subst t
    rw [add_zero] at he
    rw [he, one_smul, zero_smul, add_zero]
    exact .inl rfl
  right
  have hs : s = 1 - t := by linarith
  funext i
  simp only [dir, Pi.add_apply, Pi.smul_apply, smul_eq_mul, hs]
  rcases lt_trichotomy (a i) (b i) with hl | hl | hl
  · rw [side_pos.mpr hl, side_pos.mpr (show a i < (1 - t) * a i + t * b i by nlinarith)]
  · rw [hl, side_zero.mpr (rfl : b i = b i),
      side_zero.mpr (show b i = (1 - t) * b i + t * b i by nlinarith)]
  rw [side_neg.mpr hl, side_neg.mpr (show (1 - t) * a i + t * b i < a i by nlinarith)]

theorem Model.component (hp : Sheet π) (hx : x ∈ S) {u : Dir → Prop}
    (hm : Model π S x u) :
    ∀ᶠ y in 𝓝 x, y ∈ S → y ∈ connectedComponentIn S x := by
  obtain ⟨r, hr⟩ := hp x
  obtain ⟨t, ht, he⟩ := Metric.eventually_nhds_iff.mp hm
  let a := min r t
  have ha : 0 < a := lt_min hr.pos ht
  have hc := hr.shrink ha (min_le_left ..)
  filter_upwards [ball_mem_nhds x ha] with y hy hy'
  let K := segment ℝ (π x) (π y)
  have hs : K ⊆ ball (π x) a := (convex_ball _ _).segment_subset
    (mem_ball_self ha) (by rwa [mem_ball, hc.dist_eq hy])
  have hg : IsPreconnected (pick π x '' K) :=
    (convex_segment (π x) (π y)).isPreconnected.image _ (hc.pick_continuousOn.mono hs)
  have sub : pick π x '' K ⊆ S := by
    rintro _ ⟨z, hz, rfl⟩
    have hp' := hc.pick_mem (hs hz)
    have ht' := he (lt_of_lt_of_le (mem_ball.mp hp') (min_le_right _ _))
    rw [ht', (hc.pick_spec (hs hz)).1]
    rcases dir_segment hz with rfl | h'
    · rw [dir_self]
      exact hm.here.mp hx
    rw [h']
    exact (he (lt_of_lt_of_le (mem_ball.mp hy) (min_le_right _ _))).mp hy'
  exact hg.subset_connectedComponentIn
    ⟨π x, left_mem_segment .., hc.pick_apply (mem_ball_self ha)⟩ sub
    ⟨π y, right_mem_segment .., hc.pick_apply hy⟩

end TopologyByExample.FixedPointIndex.Cubical
