/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Order.ProjIcc
public import Mathlib.Topology.ContinuousMap.Basic

/-!
# Fixed sets described by a map through an interval

A path and a scalar coordinate along it describe a local self-map. Its
fixed set corresponds to the scalar meeting the identity in the interior
of the parameter interval. Clipping a real coordinate to the unit interval
can add at most two more fixed points, the ends of the path. Near each
such extra point the resulting map is constant.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

/-- Nearest-point projection onto the unit interval. -/
def clamp : C(ℝ, I) := ⟨projIcc 0 1 zero_le_one, by fun_prop⟩

theorem clamp_val (t : I) : clamp t = t := projIcc_val zero_le_one t

theorem clamp_zero {x : ℝ} (hx : x ≤ 0) : clamp x = 0 :=
  projIcc_eq_zero.mpr hx

theorem clamp_one {x : ℝ} (hx : 1 ≤ x) : clamp x = 1 :=
  projIcc_eq_one.mpr hx

/-- Parameters for a fixed set of index one or minus one. The path need
not be injective. The scalar is the coordinate of the path before clipping. -/
structure IntervalModel (X : Type) [TopologicalSpace X] where
  /-- A path through which the map factors locally. -/
  path : C(I, X)
  /-- A real coordinate of points on the path. -/
  scalar : C(I, ℝ)
  /-- Both endpoints point inwards, or both point outwards. -/
  ends : (0 < scalar 0 ∧ scalar 1 < 1) ∨ (scalar 0 < 0 ∧ 1 < scalar 1)

namespace IntervalModel

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- The fixed set before clipping. -/
def locus (M : IntervalModel X) : Set X := M.path '' {t | M.scalar t = t}

/-- The local contribution to the Lefschetz number. -/
def weight (M : IntervalModel X) : ℤ := if M.scalar 0 < 0 then -1 else 1

/-- A real coordinate agreeing with the prescribed one on the path. -/
def Compatible (M : IntervalModel X) (c : C(X, ℝ)) : Prop :=
  ∀ t, c (M.path t) = M.scalar t

/-- The self-map factoring through the clipped coordinate. -/
def via (M : IntervalModel X) (c : C(X, ℝ)) : C(X, X) :=
  M.path.comp (clamp.comp c)

/-- A map realizes the model on a neighbourhood of its fixed set. -/
def Realized (M : IntervalModel X) (f : C(X, X)) : Prop :=
  ∃ c : C(X, ℝ), M.Compatible c ∧ ∀ x ∈ M.locus, f =ᶠ[𝓝 x] M.via c

/-- Transport the generating path through a continuous map. -/
def map (M : IntervalModel X) (j : C(X, Y)) : IntervalModel Y where
  path := j.comp M.path
  scalar := M.scalar
  ends := M.ends

theorem locus_map (M : IntervalModel X) (j : C(X, Y)) :
    (M.map j).locus = j '' M.locus := (image_image j M.path _).symm

theorem weight_map (M : IntervalModel X) (j : C(X, Y)) : (M.map j).weight = M.weight := rfl

theorem compact_locus (M : IntervalModel X) : IsCompact M.locus :=
  (isClosed_eq M.scalar.continuous continuous_subtypeVal).isCompact.image M.path.continuous

variable {M : IntervalModel X} {c : C(X, ℝ)} {f g : C(X, X)}

theorem Compatible.fixed (h : M.Compatible c) {x : X} (hx : x ∈ M.locus) :
    M.via c x = x := by
  obtain ⟨t, ht, rfl⟩ := hx
  change M.path (clamp (c (M.path t))) = M.path t
  rw [h, show M.scalar t = t from ht, clamp_val]

theorem Compatible.mem (h : M.Compatible c) {x : X} (hx : x ∈ M.locus) :
    c x ∈ Set.Ioo (0 : ℝ) 1 := by
  obtain ⟨t, ht, rfl⟩ := hx
  change M.scalar t = t.val at ht
  rw [h, ht]
  constructor
  · apply lt_of_le_of_ne t.property.1
    intro he
    have : t = 0 := Subtype.ext he.symm
    rw [this] at ht
    exact M.ends.elim (fun h ↦ h.1.ne ht.symm) (fun h ↦ h.1.ne ht)
  · apply lt_of_le_of_ne t.property.2
    intro he
    have : t = 1 := Subtype.ext he
    rw [this] at ht
    exact M.ends.elim (fun h ↦ h.2.ne ht) (fun h ↦ h.2.ne ht.symm)

theorem Compatible.cases (h : M.Compatible c) {x : X} (hx : M.via c x = x) :
    x ∈ M.locus ∨ (x = M.path 0 ∧ M.scalar 0 < 0) ∨ (x = M.path 1 ∧ 1 < M.scalar 1) := by
  change M.path (clamp (c x)) = x at hx
  rcases lt_or_ge (c x) 0 with h₀ | h₀
  · rw [clamp_zero h₀.le] at hx
    exact Or.inr (Or.inl ⟨hx.symm, by rw [← h, hx]; exact h₀⟩)
  rcases lt_or_ge 1 (c x) with h₁ | h₁
  · rw [clamp_one h₁.le] at hx
    exact Or.inr (Or.inr ⟨hx.symm, by rw [← h, hx]; exact h₁⟩)
  let t : I := ⟨c x, h₀, h₁⟩
  have he : M.path t = x := by rw [← clamp_val t]; exact hx
  exact Or.inl ⟨t, by change M.scalar t = c x; rw [← h, he], he⟩

theorem Realized.fixed (h : M.Realized f) {x : X} (hx : x ∈ M.locus) : f x = x := by
  obtain ⟨c, hc, hf⟩ := h
  exact (hf x hx).self_of_nhds.trans (hc.fixed hx)

theorem Realized.congr (h : M.Realized f) (he : ∀ x ∈ M.locus, g =ᶠ[𝓝 x] f) :
    M.Realized g := by
  obtain ⟨c, hc, hf⟩ := h
  exact ⟨c, hc, fun x hx ↦ (he x hx).trans (hf x hx)⟩

end IntervalModel

end TopologyByExample.FixedPointIndex
