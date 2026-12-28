/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.PanelFlat
import Mathlib.Tactic.Linarith

/-!
# Conforming rectangular decompositions

Whenever the relative interior of one rectangle meets another
rectangle, the entire first rectangle is contained in the second.
This condition permits nonuniform subdivisions of lower faces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ}

/-- The angular cube in which the grids are constructed. -/
def cube (m : ℕ) : Set (V m) := {x | ‖x‖ ≤ 1 / 4}

theorem mem_cube {x : V m} :
    x ∈ cube m ↔ ∀ i, -(1 / 4 : ℝ) ≤ x i ∧ x i ≤ 1 / 4 := by
  change ‖_‖ ≤ _ ↔ _
  simp only [pi_norm_le_iff_of_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 4),
    Real.norm_eq_abs, abs_le]

/-- A finite decomposition of the angular cube into rectangular faces. -/
structure Tiling (m : ℕ) where
  /-- Rectangles of all dimensions. -/
  faces : Set (Panel m)
  /-- Finiteness of the decomposition. -/
  finite : faces.Finite
  /-- The faces lie in the cube. -/
  bound : ∀ {A}, A ∈ faces → A.region ⊆ cube m
  /-- The relative interiors cover the cube. -/
  cover : ∀ x ∈ cube m, ∃ A ∈ faces, x ∈ A.core
  /-- Closed faces contain the closures of all relative interiors that they meet. -/
  touch : ∀ {A B}, A ∈ faces → B ∈ faces →
    ∀ {x}, x ∈ A.core → x ∈ B.region → A.region ⊆ B.region

namespace Tiling

variable {P : Tiling m} {A B C : Panel m} {x : V m}

theorem core_unique (ha : A ∈ P.faces) (hb : B ∈ P.faces)
    (hx : x ∈ A.core) (hy : x ∈ B.core) : A = B :=
  Panel.region_injective (Subset.antisymm (P.touch ha hb hx hy.1) (P.touch hb ha hy hx.1))

theorem proper (ha : A ∈ P.faces) (hb : B ∈ P.faces)
    (hs : A.region ⊆ B.region) (hne : A ≠ B) :
    A.dim < B.dim ∧ ∀ x ∈ A.region, x ∉ B.core := by
  have h : A.ctr ∉ B.core := fun hx ↦ hne (core_unique ha hb A.ctr_core hx)
  have hi : ¬∀ i ∈ B.axes, B.lo i < A.ctr i ∧ A.ctr i < B.hi i :=
    fun hi ↦ h ⟨hs A.ctr_mem, hi⟩
  push Not at hi
  obtain ⟨i, hi, hbad⟩ := hi
  obtain ⟨hl, hu⟩ := Panel.sub_iff.mp hs
  have hn : i ∉ A.axes := by
    intro hy
    obtain ⟨a,b⟩ := A.ctr_core.2 i hy
    exact (b.trans_le (hu i)).not_ge (hbad ((hl i).trans_lt a))
  have hlt := Finset.card_lt_card (show A.axes ⊂ B.axes from
    ⟨Panel.axes_mono hs, fun h ↦ hn (h hi)⟩)
  refine ⟨hlt, fun x hx hc ↦ ?_⟩
  obtain ⟨a,b⟩ := hc.2 i hi
  have he : x i = A.ctr i := (Panel.pinned hx hn).trans (Panel.pinned A.ctr_mem hn).symm
  rw [he] at a b
  exact b.not_ge (hbad a)

theorem eq_of_le (ha : A ∈ P.faces) (hb : B ∈ P.faces)
    (h : A.region ⊆ B.region) (hd : B.dim ≤ A.dim) : A = B :=
  by_contra fun hn ↦ hd.not_gt (proper ha hb h hn).1

theorem bottom (ha : A ∈ P.faces) (hx : x ∈ A.region)
    (h : ∀ i, x i = A.lo i ∨ x i = A.hi i) :
    ∃ B ∈ P.faces, B.dim = 0 ∧ B.region = {x} := by
  obtain ⟨B, hb, hy⟩ := P.cover x (P.bound ha hx)
  obtain ⟨hl, hu⟩ := Panel.sub_iff.mp (P.touch hb ha hy hx)
  have hd : B.dim = 0 := by
    apply Finset.card_eq_zero.mpr
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro i hi
    obtain ⟨a,b⟩ := hy.2 i hi
    rcases h i with e | e
    · exact (hl i).not_gt (a.trans_eq e)
    · exact (hu i).not_gt (e ▸ b)
  refine ⟨B, hb, hd, ?_⟩
  have hx' := hy.1
  rw [Panel.zero_region hd] at hx' ⊢
  rw [mem_singleton_iff.mp hx']

end Tiling

end TopologyByExample.FixedPointIndex.Sweep
