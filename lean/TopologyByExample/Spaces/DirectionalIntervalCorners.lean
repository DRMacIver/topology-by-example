/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalPaths
import Mathlib.Tactic.LinearCombination
import Mathlib.Order.Interval.Set.Infinite

/-!
# Choosing the two corners of a projected path

Each auxiliary coordinate admits infinitely many choices at each
end. After the first three choices only two forbidden values remain
for the fourth. The resulting three segments meet their neighbours
only at the prescribed corners.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Function

/-- The straight segment in a pair of real coordinates. -/
def line (x y : ℝ × ℝ) (t : I) := (Path.segment x.1 y.1 t, Path.segment x.2 y.2 t)

/-- Separation of the first coordinates makes this segment injective. -/
theorem line_injective {x y : ℝ × ℝ} (h : x.1 ≠ y.1) : Injective (line x y) :=
  fun _ _ e ↦ Path.segment_injective_of_ne h (congrArg Prod.fst e)

/-- Non-collinearity at a corner of a projected path. -/
def Turn (x a b : ℝ × ℝ) : Prop :=
  (x.1 - a.1) * (b.2 - a.2) ≠ (x.2 - a.2) * (b.1 - a.1)

variable {x a b y : ℝ × ℝ}

/-- Two segments making a turn can meet only at the corner. -/
theorem Turn.meet (h : Turn x a b) {s t : I} (e : line x a s = line a b t) :
    s = 1 ∧ t = 0 := by
  obtain ⟨e₁, e₂⟩ := Prod.mk.inj e
  rw [segment_value, segment_value] at e₁ e₂
  let D := (x.1 - a.1) * (b.2 - a.2) - (x.2 - a.2) * (b.1 - a.1)
  have hd : D ≠ 0 := sub_ne_zero.mpr h
  have hs : (1 - (s : ℝ)) * D = 0 := by
    dsimp only [D]
    linear_combination (b.2 - a.2) * e₁ - (b.1 - a.1) * e₂
  have ht : (t : ℝ) * D = 0 := by
    dsimp only [D]
    linear_combination (x.2 - a.2) * e₁ - (x.1 - a.1) * e₂
  exact ⟨Subtype.ext (sub_eq_zero.mp
    ((mul_eq_zero.mp hs).resolve_right hd)).symm,
    Subtype.ext ((mul_eq_zero.mp ht).resolve_right hd)⟩

private theorem turn_last (h : Turn y a b) : Turn a b y := by
  intro he
  apply h
  linear_combination he

private def forbidden (x a : ℝ × ℝ) (t : ℝ) :=
  a.2 + (x.2 - a.2) * (t - a.1) / (x.1 - a.1)

private theorem avoids_line {s t : ℝ} (h : x.1 ≠ a.1) (ht : t ≠ forbidden x a s) :
    Turn x a (s, t) := by
  intro he
  apply ht
  rw [forbidden, ← sub_eq_iff_eq_add', eq_div_iff (sub_ne_zero.mpr h), mul_comm]
  exact he

/-- The ordinary points accessible from a given point fill an open set of coordinates. -/
def accessible (B : Block) (p : Point) : Set ℝ := Ioo B.a B.b ∩ approach p

/-- There are infinitely many choices for a departure from any point of a block. -/
theorem infinite_accessible {B : Block} {p : Point} (hp : p ∈ B.carrier) :
    (accessible B p).Infinite := by
  obtain ⟨x, hx⟩ := B.accessible hp
  obtain ⟨c, d, hx', hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    ((isOpen_Ioo.inter (isOpen_approach p)).mem_nhds hx)
  exact (Ioo_infinite (hx'.1.trans hx'.2)).mono hsub

/-- Choose two accessible corners so that the adjacent segments always
make a turn, even when the two prescribed endpoints have the same projection. -/
theorem choose_corners (x y : ℝ × ℝ) {U V W T : Set ℝ}
    (hu : U.Infinite) (hv : V.Infinite) (hw : W.Infinite) (ht : T.Infinite) :
    ∃ a b : ℝ × ℝ, (a.1 ∈ U ∧ a.2 ∈ V) ∧ (b.1 ∈ W ∧ b.2 ∈ T) ∧
      x.1 ≠ a.1 ∧ a.1 ≠ b.1 ∧ b.1 ≠ y.1 ∧ Turn x a b ∧ Turn a b y := by
  obtain ⟨a₁, ha₁, hn⟩ := hu.exists_notMem_finite ({x.1, y.1} : Set ℝ).toFinite
  obtain ⟨a₂, ha₂⟩ := hv.nonempty
  let a := (a₁, a₂)
  have hxa : x.1 ≠ a.1 := fun e ↦ hn (Or.inl e.symm)
  have hya : y.1 ≠ a.1 := fun e ↦ hn (Or.inr e.symm)
  obtain ⟨b₁, hb₁, hm⟩ := hw.exists_notMem_finite ({a.1, y.1} : Set ℝ).toFinite
  obtain ⟨b₂, hb₂, hl⟩ := ht.exists_notMem_finite
    ({forbidden x a b₁, forbidden y a b₁} : Set ℝ).toFinite
  exact ⟨a, (b₁, b₂), ⟨ha₁, ha₂⟩, ⟨hb₁, hb₂⟩, hxa,
    fun e ↦ hm (Or.inl e.symm), fun e ↦ hm (Or.inr e),
    avoids_line hxa (fun e ↦ hl (Or.inl e)),
    turn_last (avoids_line hya (fun e ↦ hl (Or.inr e)))⟩

end TopologyByExample.DirectionalInterval
