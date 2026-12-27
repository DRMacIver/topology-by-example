/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
import Mathlib.Tactic.Linarith

/-!
# Short steps along tracks of a fixed-point-free map

A hypothetical fixed-point-free map preserving path components supplies an
arc from every point to its image. Only the individual arcs have to be continuous.
Short initial portions of them have small diameter compared with the separation of
each point from its image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.TreeDeformation

open scoped unitInterval

/-- A fixed-point-free map with tracks and a uniform displacement bound. -/
structure Motion (X : Type*) [MetricSpace X] where
  /-- The self-map. -/
  f : X → X
  /-- The map is continuous. -/
  cont : Continuous f
  /-- Displacement scale. -/
  δ : ℝ
  /-- The scale is positive. -/
  pos : 0 < δ
  /-- Each point is displaced by more than twenty times the scale. -/
  apart : ∀ x, 20 * δ < dist x (f x)
  /-- An individual track from a point to its image. -/
  γ : X → I → X
  /-- Continuity along each track. -/
  continuous : ∀ x, Continuous (γ x)
  /-- The tracks are injective. -/
  injective : ∀ x, Injective (γ x)
  /-- Initial point of a track. -/
  start : ∀ x, γ x 0 = x
  /-- Endpoint of a track. -/
  finish : ∀ x, γ x 1 = f x

namespace Motion

variable {X : Type*} [MetricSpace X] (M : Motion X)

/-- The arc from a point to its image. -/
def arc (x : X) := range (M.γ x)

/-- Initial part of a track. -/
def before (x : X) (t : I) := M.γ x '' Iic t

/-- Final part of a track. -/
def after (x : X) (t : I) := M.γ x '' Ici t

/-- A track may advance up to its first departure from a prescribed ball. -/
def Short (x : X) (t : I) : Prop :=
  ∀ y ∈ M.before x t, dist y x ≤ 5 * M.δ

/-- Nonempty closed sets closed under every short step. -/
def Stable (s : Set X) : Prop :=
  IsClosed s ∧ s.Nonempty ∧ ∀ x ∈ s, ∀ t, M.Short x t → M.before x t ⊆ s

lemma start_mem (x : X) : x ∈ M.arc x := ⟨0, M.start x⟩

lemma end_mem (x : X) : M.f x ∈ M.arc x := ⟨1, M.finish x⟩

lemma arc_closed (x : X) : IsClosed (M.arc x) := (isCompact_range (M.continuous x)).isClosed

lemma arc_preconnected (x : X) : IsPreconnected (M.arc x) :=
  isPreconnected_range (M.continuous x)

lemma start_before (x : X) (t : I) : x ∈ M.before x t :=
  ⟨0, t.property.1, M.start x⟩

lemma end_after (x : X) (t : I) : M.f x ∈ M.after x t :=
  ⟨1, t.property.2, M.finish x⟩

lemma mem_before (x : X) (t : I) : M.γ x t ∈ M.before x t := ⟨t, le_rfl, rfl⟩

lemma mem_after (x : X) (t : I) : M.γ x t ∈ M.after x t := ⟨t, le_rfl, rfl⟩

lemma before_compact (x : X) (t : I) : IsCompact (M.before x t) :=
  isClosed_Iic.isCompact.image (M.continuous x)

lemma after_compact (x : X) (t : I) : IsCompact (M.after x t) :=
  isClosed_Ici.isCompact.image (M.continuous x)

lemma before_preconnected (x : X) (t : I) : IsPreconnected (M.before x t) :=
  isPreconnected_Iic.image _ (M.continuous x).continuousOn

lemma after_preconnected (x : X) (t : I) : IsPreconnected (M.after x t) :=
  isPreconnected_Ici.image _ (M.continuous x).continuousOn

lemma before_mono (x : X) {s t : I} (h : s ≤ t) : M.before x s ⊆ M.before x t :=
  image_mono (Iic_subset_Iic.mpr h)

lemma Short.mono {M : Motion X} {x : X} {s t : I} (h : M.Short x t) (hst : s ≤ t) :
    M.Short x s :=
  fun y hy => h y (M.before_mono _ hst hy)

lemma Short.dist_le {M : Motion X} {x : X} {t : I} (h : M.Short x t)
    {p q : X} (hp : p ∈ M.before x t) (hq : q ∈ M.before x t) :
    dist p q ≤ 10 * M.δ := by
  linarith [dist_triangle_right p q x, h p hp, h q hq]

/-- The first visit to the prescribed sphere gives a step of full size. -/
lemma full_step (x : X) : ∃ t, M.Short x t ∧ dist (M.γ x t) x = 5 * M.δ := by
  let d := fun t => dist (M.γ x t) x
  have hd : Continuous d := (M.continuous x).dist continuous_const
  have h0 : d 0 ≤ 5 * M.δ := by
    rw [show d 0 = dist (M.γ x 0) x from rfl, M.start, dist_self]
    linarith [M.pos]
  have h1 : 5 * M.δ ≤ d 1 := by
    rw [show d 1 = dist (M.γ x 1) x from rfl, M.finish, dist_comm]
    linarith [M.pos, M.apart x]
  let s := {t | d t = 5 * M.δ}
  have hs : IsCompact s := (isClosed_eq hd continuous_const).isCompact
  obtain ⟨t, -, ht⟩ := intermediate_value_Icc (show (0 : I) ≤ 1 from zero_le_one)
    hd.continuousOn ⟨h0, h1⟩
  obtain ⟨u, hu, hmin⟩ := hs.exists_isLeast ⟨t, ht⟩
  refine ⟨u, ?_, hu⟩
  rintro _ ⟨v, hv, rfl⟩
  change d v ≤ _
  by_contra! h
  obtain ⟨w, hw, he⟩ := intermediate_value_Icc (show (0 : I) ≤ v from v.property.1)
    hd.continuousOn ⟨h0, h.le⟩
  have ev : u = v := le_antisymm ((hmin (show w ∈ s from he)).trans hw.2) hv
  exact h.ne ((show d u = 5 * M.δ from hu).symm.trans (congrArg d ev))

end Motion

end TopologyByExample.TreeDeformation
