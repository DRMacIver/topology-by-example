/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderRealizationMap
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Topology.UnitInterval
import Mathlib.Tactic.Linarith

/-!
# Geometric simplices as order realizations

The geometric simplex on n vertices is the order realization
of the corresponding finite ordinal. Faces are realized by
skipping a vertex.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord McCord.Realization

/-- The geometric simplex on n vertices. -/
abbrev Geo (n : ℕ) := Realization (Fin n)

namespace Geo

variable {n : ℕ}

/-- Package nonnegative coordinates of total mass one. -/
def ofArray (x : Fin n → ℝ) (hx : ∀ i, 0 ≤ x i) (he : ∑ i, x i = 1) : Geo n :=
  ⟨x, hx, he, fun i j _ _ ↦ le_total i j⟩

theorem weight_ofArray (x : Fin n → ℝ) (hx he) (i : Fin n) :
    (ofArray x hx he).weight i = x i := rfl

theorem ext {x y : Geo n} (h : ∀ i, x.weight i = y.weight i) : x = y :=
  Subtype.ext (funext h)

theorem continuous {Y : Type*} [TopologicalSpace Y] {f : Y → Geo n}
    (h : ∀ i, Continuous (fun y ↦ (f y).weight i)) : Continuous f :=
  continuous_induced_rng.mpr (continuous_pi h)

theorem le_one (x : Geo n) (i : Fin n) : x.weight i ≤ 1 := by
  rw [← x.sum_weight]
  exact Finset.single_le_sum (fun j _ ↦ x.weight_nonneg j) (Finset.mem_univ i)

/-- A point lies on the boundary if it has a zero coordinate. -/
def Boundary (x : Geo n) : Prop := ∃ i, x.weight i = 0

/-- Ordinal inclusion omitting i. -/
def skip (i : Fin (n + 1)) : Fin n →o Fin (n + 1) :=
  ⟨i.succAbove, (Fin.strictMono_succAbove i).monotone⟩

/-- Inclusion of a geometric face. -/
def face (i : Fin (n + 1)) : C(Geo n, Geo (n + 1)) := map (skip i)

theorem face_zero (i : Fin (n + 1)) (x : Geo n) : (face i x).weight i = 0 := by
  rw [face, map_weight]
  exact Finset.sum_eq_zero fun j _ ↦ ite_eq_right (Fin.succAbove_ne i j)

theorem face_old (i : Fin (n + 1)) (x : Geo n) (j : Fin n) :
    (face i x).weight (i.succAbove j) = x.weight j := by
  classical
  rw [face, map_weight, Finset.sum_eq_single j]
  · exact ite_eq_left rfl
  · intro l _ h
    exact ite_eq_right fun e ↦ h ((Fin.strictMono_succAbove i).injective e)
  · simp

theorem face_weight (i : Fin (n + 1)) (x : Geo n) (j : Fin (n + 1)) :
    (face i x).weight j = i.insertNth (α := fun _ ↦ ℝ) 0 x.weight j := by
  cases j using Fin.succAboveCases i
  · rw [face_zero, Fin.insertNth_apply_same]
  · rw [face_old, Fin.insertNth_apply_succAbove]

end Geo

end TopologyByExample.CellLike
