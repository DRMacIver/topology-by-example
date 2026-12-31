/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Descend
public import TopologyByExample.Theorems.FixedPointCubical.Tower

/-!
# Labelled charts for a sheet

A chart labelled by i projects isometrically onto the prescribed
open region. At points common to their projected regions two charts
describe the same sheet precisely when their labels are adjacent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {ι κ : Type*} {U : ι → Set Pt} {A : Nerve ι} {V : ι → Set X} {i j k : ι}

/-- The charts obtained from a nerve on a family of open sets. -/
structure Atlas (π : X → Pt) (U : ι → Set Pt) (A : Nerve ι) (V : ι → Set X) : Prop where
  source (i : ι) : IsOpen (V i)
  target (i : ι) : IsOpen (U i)
  image (i : ι) : π '' V i = U i
  cover (x : X) : ∃ i, x ∈ V i
  metric ⦃i : ι⦄ ⦃x y : X⦄ : x ∈ V i → y ∈ V i → dist (π x) (π y) = dist x y
  overlap ⦃i j : ι⦄ ⦃x : X⦄ : x ∈ V i → (x ∈ V j ↔ A.edge i j ∧ π x ∈ U j)

namespace Atlas

theorem maps (h : Atlas π U A V) (hx : x ∈ V i) : π x ∈ U i :=
  h.image i ▸ mem_image_of_mem π hx

theorem onto (h : Atlas π U A V) (ha : a ∈ U i) : ∃ x ∈ V i, π x = a :=
  show a ∈ π '' V i from (h.image i).symm ▸ ha

theorem inj (h : Atlas π U A V) (i : ι) : InjOn π (V i) := by
  intro x hx y hy he
  rw [← dist_eq_zero, ← h.metric hx hy, he, dist_self]

theorem edge (h : Atlas π U A V) (hx : x ∈ V i) (hy : x ∈ V j) : A.edge i j :=
  ((h.overlap hx).mp hy).1

theorem eq (h : Atlas π U A V) (hx : x ∈ V i) (hy : y ∈ V j)
    (he : π x = π y) : x = y ↔ A.edge i j := by
  refine ⟨fun hh ↦ h.edge hx (hh.symm ▸ hy), fun hh ↦ ?_⟩
  exact h.inj j ((h.overlap hx).mpr ⟨hh, he.symm ▸ h.maps hy⟩) hy he

theorem sheet (h : Atlas π U A V) : Sheet π := by
  intro x
  obtain ⟨i, hx⟩ := h.cover x
  obtain ⟨r, hr, hr'⟩ := Metric.isOpen_iff.mp (h.source i) x hx
  obtain ⟨s, hs, hs'⟩ := Metric.isOpen_iff.mp (h.target i) _ (h.maps hx)
  refine ⟨min r s, lt_min hr hs, fun _ _ hy hz ↦ h.metric
    (hr' (ball_subset_ball (min_le_left ..) hy)) (hr' (ball_subset_ball (min_le_left ..) hz)),
    fun a ha ↦ ?_⟩
  obtain ⟨y, hy, rfl⟩ := h.onto (hs' (ball_subset_ball (min_le_right ..) ha))
  rw [mem_ball, h.metric hy hx] at ha
  exact ⟨_, ha, rfl⟩

end Atlas

end TopologyByExample.FixedPointIndex.Cubical
