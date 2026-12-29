/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.Plane
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Int.Interval
import Mathlib.Tactic.Linarith

/-!
# Finite labels for the torus cells

Modulo translations the relative interior of a slice of a unit cube is
specified by the coordinates which are not integral and the sum of all
integer parts. This sum lies in a finite interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

open Set

variable {ι : Type*} [Fintype ι]

/-- The integral coordinates and sum of floors, constant on an open cell. -/
def label (v : Plane ι) : Set ι × ℤ :=
  ({i | Int.fract (v.val i) = 0}, ∑ i, ⌊v.val i⌋)

theorem label_embed_add (n : Lattice ι) (v : Plane ι) : label (embed n + v) = label v := by
  simp only [label, Submodule.coe_add, Pi.add_apply, embed_apply]
  simp_rw [add_comm (_ : ℝ) (v.val _), Int.fract_add_intCast, Int.floor_add_intCast,
    Finset.sum_add_distrib, sum_zero, add_zero]

private theorem label_bounds (v : Plane ι) :
    (label v).2 ∈ Icc (-(Fintype.card ι : ℤ)) 0 := by
  have hu : ∑ i, (⌊v.val i⌋ : ℝ) ≤ ∑ i, v.val i :=
    Finset.sum_le_sum fun i _ ↦ Int.floor_le _
  have hl : ∑ i, v.val i ≤ ∑ i, ((⌊v.val i⌋ : ℝ) + 1) :=
    Finset.sum_le_sum fun i _ ↦ (Int.lt_floor_add_one _).le
  rw [sum_zero] at hu hl
  rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one] at hl
  have h : -(Fintype.card ι : ℝ) ≤ ∑ i, (⌊v.val i⌋ : ℝ) := by linarith
  rw [← Int.cast_sum] at h hu
  change -(Fintype.card ι : ℤ) ≤ ∑ i, ⌊v.val i⌋ ∧ ∑ i, ⌊v.val i⌋ ≤ 0
  exact ⟨by exact_mod_cast h, by exact_mod_cast hu⟩

/-- An occurring fibre-cell label. -/
abbrev Label (ι : Type*) [Fintype ι] := range (label (ι := ι))

theorem finite_label (ι : Type*) [Fintype ι] : Finite (Label ι) := by
  have hf := (finite_univ (α := Set ι)).prod (finite_Icc (-(Fintype.card ι : ℤ)) 0)
  exact (hf.subset (range_subset_iff.mpr fun v ↦ ⟨mem_univ _, label_bounds v⟩)).to_subtype

/-- Pick an interior point of each occurring label. -/
def center (c : Label ι) : Plane ι := c.property.choose

theorem label_center (c : Label ι) : label (center c) = c.val := c.property.choose_spec

theorem height_eq_of_label {v w : Plane ι} (h : label v = label w) : height v = height w := by
  have h' (i : ι) : Int.fract (v.val i) = 0 ↔ Int.fract (w.val i) = 0 :=
    Set.ext_iff.mp (congrArg Prod.fst h) i
  have ht : tangent v = tangent w := by
    ext u
    change (∀ i, Int.fract (v.val i) = 0 → u.val i = 0) ↔
      (∀ i, Int.fract (w.val i) = 0 → u.val i = 0)
    simp_rw [h']
  rw [height, height, ht]

end TopologyByExample.TwistedTorus
