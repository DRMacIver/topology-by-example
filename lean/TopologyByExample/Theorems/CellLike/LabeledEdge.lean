/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Affine
public import TopologyByExample.Theorems.CellLike.TriangleBoundary
import Mathlib.Tactic.FinCases

/-!
# Labeled edges and triangles

The three sides of every labeled triangle agree with
the corresponding straight edge paths, including when
two labels coincide.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord McCord.Realization

namespace Weights

variable {P : Type*} {a b c : P}

open Classical in
/-- A unit of mass at vertex a. -/
def vertex (a : P) : Weights P := fun i ↦ if a = i then 1 else 0

/-- Traverse the edge from a to b. -/
def path (a b : P) (t : I) : Weights P := affine ![a, b] (Geo.edge t)

@[fun_prop]
theorem continuous_path (a b : P) : Continuous (path a b) :=
  (continuous_affine _).comp Geo.continuous_edge

@[simp] theorem path_zero (a b : P) : path a b 0 = vertex a := by
  classical
  funext j
  unfold path affine vertex
  rw [Fin.sum_univ_two, Geo.edge_weight]
  change (if a = j then (1 - 0 : ℝ) else 0) + (if b = j then (0 : ℝ) else 0) = _
  rw [sub_zero, ite_self, add_zero]

@[simp] theorem path_one (a b : P) : path a b 1 = vertex b := by
  classical
  funext j
  unfold path affine vertex
  rw [Fin.sum_univ_two, Geo.edge_weight]
  change (if a = j then (1 - 1 : ℝ) else 0) + (if b = j then (1 : ℝ) else 0) = _
  rw [sub_self, ite_self, zero_add]

theorem face0 (a b c : P) (x : Geo 2) :
    affine ![a, b, c] (Geo.face 0 x) = affine ![b, c] x := by
  rw [affine_face]
  rfl

theorem face1 (a b c : P) (x : Geo 2) :
    affine ![a, b, c] (Geo.face 1 x) = affine ![a, c] x := by
  rw [affine_face]
  congr 1
  funext i
  fin_cases i <;> rfl

theorem face2 (a b c : P) (x : Geo 2) :
    affine ![a, b, c] (Geo.face 2 x) = affine ![a, b] x := by
  rw [affine_face]
  congr 1
  funext i
  fin_cases i <;> rfl

variable [Fintype P] {s : Finset P}

theorem path_mem (ha : a ∈ s) (hb : b ∈ s) (t : I) : path a b t ∈ Skel 2 s := by
  apply affine_skel
  intro i
  fin_cases i
  · exact ha
  · exact hb

theorem vertex_mem (ha : a ∈ s) : vertex a ∈ Skel 2 s := by
  simpa only [path_zero] using path_mem ha ha 0

omit [Fintype P] in
theorem labels (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s) :
    ∀ i, ![a, b, c] i ∈ s := by
  intro i
  fin_cases i
  · exact ha
  · exact hb
  · exact hc

theorem repeat_mem (ha : a ∈ s) (hb : b ∈ s) (x : Geo 3) :
    affine ![a, b, b] x ∈ Skel 2 s := by
  classical
  refine ⟨{a, b}, Finset.insert_subset ha (Finset.singleton_subset_iff.mpr hb), ?_,
    affine_on fun i _ ↦ ?_⟩
  · exact (Finset.card_insert_le _ _).trans (by simp)
  · exact labels (by simp) (by simp) (by simp) i

end Weights

end TopologyByExample.CellLike
