/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.BlockSphere
public import TopologyByExample.Theorems.FixedPointCubical.ClearSparse
import Mathlib.Topology.Bases

/-!
# Coordinates for a single detour

Use a fixed rectangular block. The two anchors are opposite corners
of its horizontal midsection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {S T D E K L P Q U V O : Set Pt} {a b x y : Pt} {h r t : ℝ} {i j k : Axis}

theorem Block.touch {R : Block} (hx : x ∈ R.region) (i : Axis)
    (he : x i = R.lo i ∨ x i = R.hi i) : x ∈ frontier R.region := by
  refine ⟨subset_closure hx, fun h ↦ ?_⟩
  let f : Pt → ℝ := Function.eval i
  have hs : R.region ⊆ f ⁻¹' Icc (R.lo i) (R.hi i) :=
    fun _ hy ↦ ⟨hy.1 i, hy.2 i⟩
  have ho : IsOpenMap f := isOpenMap_eval i
  have hm : x i ∈ interior (Icc (R.lo i) (R.hi i)) :=
    ho.interior_preimage_subset_preimage_interior (interior_mono hs h)
  rw [interior_Icc] at hm
  exact he.elim hm.1.ne' hm.2.ne

namespace Ramp

variable {u v w : ℝ}

/-- Cartesian coordinates. -/
def vec (x y z : ℝ) : Pt := fun i ↦ if i = 0 then x else if i = 1 then y else z

@[simp] theorem vec_zero (x y z) : vec x y z 0 = x := rfl
@[simp] theorem vec_one (x y z) : vec x y z 1 = y := rfl
@[simp] theorem vec_two (x y z) : vec x y z 2 = z := rfl

@[simp] theorem vec_coords (x : Pt) : vec (x 0) (x 1) (x 2) = x := (cyclic 0).ext rfl rfl rfl

theorem eq (h₀ : x 0 = y 0) (h₁ : x 1 = y 1) (h₂ : x 2 = y 2) : x = y :=
  (cyclic 0).ext h₀ h₁ h₂

theorem all {p : Axis → Prop} (h₀ : p 0) (h₁ : p 1) (h₂ : p 2) : ∀ i, p i := by
  intro i
  rcases (cyclic 0).covers i with rfl | rfl | rfl
  · exact h₀
  · exact h₁
  · exact h₂

theorem continuous_vec {Z : Type*} [TopologicalSpace Z] {f g j : Z → ℝ}
    (hf : Continuous f) (hg : Continuous g) (hj : Continuous j) :
    Continuous (fun z ↦ vec (f z) (g z) (j z)) :=
  continuous_pi (all hf hg hj)

theorem one_level : Level 1 := ⟨1, Rat.cast_one⟩

/-- The fixed rectangular block for the normalized problem. -/
def block : Block where
  lo := vec 0 0 (-1)
  hi := vec 1 1 1
  width := all zero_lt_one zero_lt_one (neg_lt_self zero_lt_one)
  low := all Level.zero Level.zero one_level.neg
  high := all one_level one_level one_level

theorem mem_block :
    x ∈ block.region ↔ x 0 ∈ Icc (0 : ℝ) 1 ∧ x 1 ∈ Icc (0 : ℝ) 1 ∧ x 2 ∈ Icc (-1 : ℝ) 1 :=
  ⟨fun h ↦ ⟨⟨h.1 0, h.2 0⟩, ⟨h.1 1, h.2 1⟩, h.1 2, h.2 2⟩,
    fun h ↦ ⟨all h.1.1 h.2.1.1 h.2.2.1, all h.1.2 h.2.1.2 h.2.2.2⟩⟩

end Ramp

end TopologyByExample.FixedPointIndex.Cubical
