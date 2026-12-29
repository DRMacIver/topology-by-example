/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Filling
public import TopologyByExample.Theorems.FixedPointCubical.Shell

/-!
# The integer boxes of a solid

The lower corners of the small cubes in a block run from its lower
endpoint to one step below its upper endpoint. At an incident vertex,
membership is equivalent to the prescribed octant pointing inwards.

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

variable {l m n : Axis} {p q : Bits} {σ : Signs}

variable {P : ι → Block} {R : Block}
  {h : ℝ} {v w u : Vertices π T h} {s : Steps (Vertices π T h)} {d e : Site}

theorem index_order {x y : ℝ} (hx : Line h x) (hy : Line h y) (hh : 0 < h) :
    index h x ≤ index h y ↔ x ≤ y := by
  have he : (index h x : ℝ) ≤ index h y ↔ x ≤ y := by
    rw [← mul_le_mul_iff_left₀ hh, ← hx.coord hh, ← hy.coord hh]
  exact_mod_cast he

theorem index_equal {x y : ℝ} (hx : Line h x) (hy : Line h y) (hh : 0 < h) :
    index h x = index h y ↔ x = y := by
  rw [le_antisymm_iff, index_order hx hy hh, index_order hy hx hh, le_antisymm_iff]

theorem index_strict {x y : ℝ} (hx : Line h x) (hy : Line h y) (hh : 0 < h) :
    index h x < index h y ↔ x < y := by
  rw [← not_le, index_order hy hx hh, not_le]

namespace Block

/-- Both endpoint triples lie in the same lattice. -/
def Aligned (R : Block) (h : ℝ) : Prop := Lattice h R.lo ∧ Lattice h R.hi

/-- Integer lower corners of the elementary cubes in a block. -/
def slots (R : Block) (h : ℝ) : Set Site := Icc (indices h R.lo) (indices h R.hi - 1)

theorem aligned (R : Block) : ∀ᶠ h in fine, R.Aligned h :=
  (eventually_all.mpr (fun l ↦ eventually_line (R.low l))).and
    (eventually_all.mpr (fun l ↦ eventually_line (R.high l)))

theorem slot_iff : d ∈ R.slots h ↔
    ∀ i, index h (R.lo i) ≤ d i ∧ d i < index h (R.hi i) := by
  refine ⟨fun hd i ↦ ⟨hd.1 i, ?_⟩, fun hd ↦ ⟨fun i ↦ (hd i).1, fun i ↦ ?_⟩⟩
  · have he : d i ≤ index h (R.hi i) - 1 := hd.2 i
    omega
  change d i ≤ index h (R.hi i) - 1
  have := hd i
  omega

theorem Aligned.corner (hr : R.Aligned h) (hh : 0 < h) (ha : Lattice h a)
    (hd : Near d (indices h a)) (he : d ≤ indices h a) :
    d ∈ R.slots h ↔ a ∈ R.region ∧ R.mask a (Mesh.facing d (indices h a)) := by
  have ha' (l : Axis) : (index h (R.lo l) ≤ d l ∧ d l < index h (R.hi l)) ↔
      (R.lo l ≤ a l ∧ a l ≤ R.hi l) ∧
        R.admits a l (Mesh.facing d (indices h a) l) := by
    have h₁ : d l ≤ index h (a l) := he l
    have h₂ : index h (a l) ≤ d l + 1 := (hd l).2
    rw [← index_order (hr.1 l) (ha l) hh, ← index_order (ha l) (hr.2 l) hh, admits,
      ← index_equal (ha l) (hr.1 l) hh, ← index_equal (ha l) (hr.2 l) hh]
    by_cases hx : d l = index h (a l)
    · have hi : Mesh.facing d (indices h a) l = true := decide_eq_true hx
      simp [hi]
      omega
    have hi : Mesh.facing d (indices h a) l = false := decide_eq_false hx
    simp [hi]
    omega
  rw [slot_iff]
  exact ⟨fun hv ↦ ⟨⟨fun l ↦ ((ha' l).mp (hv l)).1.1, fun l ↦ ((ha' l).mp (hv l)).1.2⟩,
    fun l ↦ ((ha' l).mp (hv l)).2⟩,
    fun hv l ↦ (ha' l).mpr ⟨⟨hv.1.1 l, hv.1.2 l⟩, hv.2 l⟩⟩

theorem Aligned.region (hr : R.Aligned h) (hh : 0 < h) (hd : d ∈ R.slots h) :
    locate h d ∈ R.region := by
  apply ((hr.corner hh (locate_mem h d) (by rw [indices_locate hh]) (by
    rw [indices_locate hh])).mp hd).1

end Block

end TopologyByExample.FixedPointIndex.Cubical
