/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Order.Field
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.Topology.Algebra.GroupWithZero
import Mathlib.Tactic.Linarith

/-!
# Interval routes and endpoint neighbourhoods

When assembling a chart we know which filters its interior points must induce,
even before we have a topology. We record both one-sided filters at joins.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

/-- The increasing affine map from the unit interval onto a prescribed segment. -/
def stretch {a b : ℝ} (h : a < b) : ℝ ≃o ℝ :=
  (OrderIso.mulLeft₀ (b - a) (sub_pos.mpr h)).trans (OrderIso.addLeft a)

@[simp] theorem stretch_start {a b : ℝ} (h : a < b) : stretch h 0 = a := by
  simp [stretch]

@[simp] theorem stretch_end {a b : ℝ} (h : a < b) : stretch h 1 = b := by
  simp [stretch]

theorem map_nhds (e : ℝ ≃o ℝ) (a : ℝ) : map e (𝓝 a) = 𝓝 (e a) :=
  e.toHomeomorph.map_nhds_eq a

theorem map_right (e : ℝ ≃o ℝ) (a : ℝ) : map e (𝓝[≥] a) = 𝓝[≥] (e a) := by
  rw [(show IsEmbedding e from e.toHomeomorph.isEmbedding).map_nhdsWithin_eq, e.image_Ici]

theorem map_left (e : ℝ ≃o ℝ) (a : ℝ) : map e (𝓝[≤] a) = 𝓝[≤] (e a) := by
  rw [(show IsEmbedding e from e.toHomeomorph.isEmbedding).map_nhdsWithin_eq, e.image_Iic]

theorem flip_right (b a : ℝ) : map (fun t ↦ b - t) (𝓝[≥] a) = 𝓝[≤] (b - a) := by
  have h : (fun t ↦ b - t) '' Ici a = Iic (b - a) := by
    ext u
    exact ⟨by rintro ⟨t, ht, rfl⟩; exact sub_le_sub_left ht b,
      fun hu ↦ ⟨b - u, le_sub_comm.mp hu, sub_sub_cancel b u⟩⟩
  have he : IsEmbedding (fun t ↦ b - t) := (Homeomorph.subLeft b).isEmbedding
  rw [he.map_nhdsWithin_eq, h]

theorem flip_left (b a : ℝ) : map (fun t ↦ b - t) (𝓝[≤] a) = 𝓝[≥] (b - a) := by
  have h : (fun t ↦ b - t) '' Iic a = Ici (b - a) := by
    ext u
    exact ⟨by rintro ⟨t, ht, rfl⟩; exact sub_le_sub_left ht b,
      fun hu ↦ ⟨b - u, sub_le_comm.mpr hu, sub_sub_cancel b u⟩⟩
  have he : IsEmbedding (fun t ↦ b - t) := (Homeomorph.subLeft b).isEmbedding
  rw [he.map_nhdsWithin_eq, h]

/-- A route is injective on the closed unit interval. Values outside it are irrelevant. -/
structure Route (Y : Type*) where
  /-- Parametrization. -/
  run : ℝ → Y
  /-- No point is visited twice. -/
  inj : InjOn run (Icc 0 1)

namespace Route

variable {Y : Type*} (f : Route Y)

/-- Where a route starts. -/
def first : Y := f.run 0

/-- Where a route ends. -/
def last : Y := f.run 1

/-- The full trace of a route. -/
def track : Set Y := f.run '' Icc 0 1

/-- Right neighbourhoods at the start, including the start. -/
def fromFirst : Filter Y := map f.run (𝓝[≥] 0)

/-- Left neighbourhoods at the end, including the end. -/
def toLast : Filter Y := map f.run (𝓝[≤] 1)

/-- The two-sided neighbourhoods at all interior parameters have a prescribed form. -/
def Follows (G : Y → Filter Y) : Prop := ∀ t ∈ Ioo (0 : ℝ) 1, map f.run (𝓝 t) = G (f.run t)

theorem first_mem : f.first ∈ f.track := ⟨0, left_mem_Icc.mpr zero_le_one, rfl⟩
theorem last_mem : f.last ∈ f.track := ⟨1, right_mem_Icc.mpr zero_le_one, rfl⟩
theorem different : f.first ≠ f.last :=
  fun h ↦ zero_ne_one (f.inj (left_mem_Icc.mpr zero_le_one) (right_mem_Icc.mpr zero_le_one) h)

/-- The same route traversed from its other end. -/
def back : Route Y where
  run := fun t ↦ f.run (1 - t)
  inj := by
    intro s hs t ht h
    exact sub_right_inj.mp (f.inj ⟨sub_nonneg.mpr hs.2, sub_le_self _ hs.1⟩
      ⟨sub_nonneg.mpr ht.2, sub_le_self _ ht.1⟩ h)

@[simp] theorem back_first : f.back.first = f.last := by simp [first, last, back]

@[simp] theorem back_last : f.back.last = f.first := by simp [first, last, back]

@[simp] theorem back_track : f.back.track = f.track := by
  ext y
  constructor
  · rintro ⟨t, ht, rfl⟩
    exact ⟨1 - t, ⟨sub_nonneg.mpr ht.2, sub_le_self _ ht.1⟩, rfl⟩
  · rintro ⟨t, ht, rfl⟩
    exact ⟨1 - t, ⟨sub_nonneg.mpr ht.2, sub_le_self _ ht.1⟩, by simp [back]⟩

@[simp] theorem back_fromFirst : f.back.fromFirst = f.toLast := by
  change map (f.run ∘ fun t ↦ 1 - t) _ = _
  rw [← map_map, flip_right, sub_zero]
  rfl

@[simp] theorem back_toLast : f.back.toLast = f.fromFirst := by
  change map (f.run ∘ fun t ↦ 1 - t) _ = _
  rw [← map_map, flip_left, sub_self]
  rfl

theorem Follows.back {g : Route Y} {G : Y → Filter Y} (h : g.Follows G) : g.back.Follows G := by
  intro t ht
  change map (g.run ∘ Homeomorph.subLeft 1) _ = _
  rw [← map_map, Homeomorph.map_nhds_eq]
  exact h (1 - t) ⟨sub_pos.mpr ht.2, sub_lt_self _ ht.1⟩

end Route

end TopologyByExample.HalfLineBridges
