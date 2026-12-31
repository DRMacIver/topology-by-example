/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChainCoupling
public import Mathlib.Topology.Algebra.Ring.Real
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# Chain weights in a specified set of directions

Keep a common ambient coordinate space as the allowed subset varies.
Restriction and rescaling then have coordinate formulas that also work
at the cone point and on the empty set of directions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologyByExample.McCord

namespace TopologyByExample.PL

variable {P : Type*} [PartialOrder P]

/-- The cone on the order complex of a subset of a poset. Its radial
coordinate is the sum of all the weights. -/
def Directions (s : Set P) :=
  {w : P → ℝ // ChainMass w ∧ ∀ ⦃i⦄, 0 < w i → i ∈ s}

namespace Directions

variable {s : Set P}

instance (s : Set P) : TopologicalSpace (Directions s) :=
  inferInstanceAs (TopologicalSpace {w : P → ℝ // ChainMass w ∧ ∀ ⦃i⦄, 0 < w i → i ∈ s})

instance (s : Set P) : T2Space (Directions s) :=
  inferInstanceAs (T2Space {w : P → ℝ // ChainMass w ∧ ∀ ⦃i⦄, 0 < w i → i ∈ s})

/-- The ambient weights. -/
def wt (x : Directions s) : P → ℝ := x.val

@[ext]
theorem ext {x y : Directions s} (h : ∀ i, x.wt i = y.wt i) : x = y :=
  Subtype.ext (funext h)

theorem chain (x : Directions s) : ChainMass x.wt := x.property.1

theorem nonneg (x : Directions s) (i : P) : 0 ≤ x.wt i := x.chain.nonneg i

theorem mem (x : Directions s) {i : P} (hi : 0 < x.wt i) : i ∈ s := x.property.2 hi

theorem off (x : Directions s) {i : P} (hi : i ∉ s) : x.wt i = 0 :=
  le_antisymm (not_lt.mp fun h ↦ hi (x.mem h)) (x.nonneg _)

@[fun_prop]
theorem continuous_wt (i : P) : Continuous (fun x : Directions s ↦ x.wt i) :=
  (continuous_apply i).comp continuous_subtypeVal

theorem continuous_of_wt {Z : Type*} [TopologicalSpace Z] {f : Z → Directions s}
    (h : ∀ i, Continuous fun z ↦ (f z).wt i) : Continuous f :=
  Continuous.subtype_mk (continuous_pi h) (fun z ↦ (f z).property)

instance (s : Set P) : Zero (Directions s) :=
  ⟨⟨fun _ ↦ 0, ⟨fun _ ↦ le_rfl, fun _ _ h ↦ (lt_irrefl _ h).elim⟩,
    fun _ h ↦ (lt_irrefl _ h).elim⟩⟩

@[simp]
theorem zero_wt (i : P) : (0 : Directions s).wt i = 0 := rfl

/-- Restrict the weights to the given set. -/
def cut (s : Set P) (w : P → ℝ) (hw : ChainMass w) : Directions s := by
  have h (i : P) : 0 < s.indicator w i → i ∈ s ∧ 0 < w i := by
    by_cases hi : i ∈ s <;> simp [hi]
  have hn (i) : 0 ≤ s.indicator w i := by
    by_cases hi : i ∈ s <;> simp [hi, hw.nonneg]
  exact ⟨s.indicator w, ⟨hn,
    fun _ _ hi hj ↦ hw.comparable (h _ hi).2 (h _ hj).2⟩, fun _ hi ↦ (h _ hi).1⟩

theorem cut_wt {w : P → ℝ} (hw : ChainMass w) {i : P} (hi : i ∈ s) :
    (cut s w hw).wt i = w i := Set.indicator_of_mem hi _

theorem continuous_cut {Z : Type*} [TopologicalSpace Z] {w : Z → P → ℝ}
    (s : Set P) (hw : ∀ z, ChainMass (w z)) (h : ∀ i, Continuous fun z ↦ w z i) :
    Continuous fun z ↦ cut s (w z) (hw z) := by
  refine continuous_of_wt fun i ↦ ?_
  by_cases hi : i ∈ s
  · exact (h i).congr fun _ ↦ (cut_wt _ hi).symm
  · exact continuous_const.congr fun _ ↦ (off _ hi).symm

/-- Nonnegative dilation of chain weights. -/
def scale (x : Directions s) (a : ℝ) (ha : 0 ≤ a) : Directions s := by
  have h (i : P) (hi : 0 < a * x.wt i) : 0 < x.wt i := pos_of_mul_pos_right hi ha
  exact ⟨fun i ↦ a * x.wt i, ⟨fun _ ↦ mul_nonneg ha (x.nonneg _),
    fun _ _ hi hj ↦ x.chain.comparable (h _ hi) (h _ hj)⟩, fun _ hi ↦ x.mem (h _ hi)⟩

theorem scale_wt (x : Directions s) (a : ℝ) (ha : 0 ≤ a) (i : P) :
    (x.scale a ha).wt i = a * x.wt i := rfl

@[simp]
theorem scale_zero (x : Directions s) : x.scale 0 le_rfl = 0 := by
  ext
  simp [scale_wt]

@[simp]
theorem scale_one (x : Directions s) : x.scale 1 zero_le_one = x := by
  ext
  simp [scale_wt]

theorem continuous_scale {Z : Type*} [TopologicalSpace Z] {a : Z → ℝ}
    {x : Z → Directions s} (ha : Continuous a) (hx : Continuous x) (h : ∀ z, 0 ≤ a z) :
    Continuous fun z ↦ (x z).scale (a z) (h z) :=
  continuous_of_wt fun i ↦ ha.mul ((continuous_wt i).comp hx)

variable [Fintype P]

/-- The radial coordinate. -/
def mass (x : Directions s) : ℝ := ∑ i, x.wt i

theorem mass_nonneg (x : Directions s) : 0 ≤ x.mass :=
  Finset.sum_nonneg fun i _ ↦ x.nonneg i

theorem wt_le_mass (x : Directions s) (i : P) : x.wt i ≤ x.mass :=
  Finset.single_le_sum (f := x.wt) (fun j _ ↦ x.nonneg j) (Finset.mem_univ i)

@[simp]
theorem mass_zero : (0 : Directions s).mass = 0 := by simp [mass]

@[simp]
theorem mass_eq_zero {x : Directions s} : x.mass = 0 ↔ x = 0 := by
  refine ⟨fun h ↦ ext fun i ↦ le_antisymm ((x.wt_le_mass i).trans_eq h) (x.nonneg i), ?_⟩
  rintro rfl
  exact mass_zero

theorem mass_scale (x : Directions s) (a : ℝ) (ha : 0 ≤ a) :
    (x.scale a ha).mass = a * x.mass := by simp [mass, scale_wt, Finset.mul_sum]

@[fun_prop]
theorem continuous_mass : Continuous (mass : Directions s → ℝ) :=
  continuous_finsetSum _ fun i _ ↦ continuous_wt i

end Directions

end TopologyByExample.PL
