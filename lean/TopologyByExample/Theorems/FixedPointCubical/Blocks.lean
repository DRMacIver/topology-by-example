/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Down
public import Mathlib.Data.Pi.Interval

/-!
# Rational rectangular blocks and their faces

The genericity condition separates all endpoint levels on each axis
across the family. Thus a single choice of preferred directions points
inward at every face.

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

/-- A nondegenerate closed rectangular block with rational faces. -/
structure Block where
  /-- Lower endpoint. -/
  lo : Pt
  /-- Upper endpoint. -/
  hi : Pt
  width (l : Axis) : lo l < hi l
  low (l : Axis) : Level (lo l)
  high (l : Axis) : Level (hi l)

/-- All face levels on any one axis are distinct. -/
structure Generic (P : ι → Block) : Prop where
  low (l : Axis) : Function.Injective fun i ↦ (P i).lo l
  high (l : Axis) : Function.Injective fun i ↦ (P i).hi l
  separate (i j : ι) (l : Axis) : (P i).lo l ≠ (P j).hi l

namespace Block

variable {R : Block}

/-- The closed region of the block. -/
def region (R : Block) : Set Pt := Icc R.lo R.hi

/-- The sign is allowed along this coordinate. -/
def admits (R : Block) (a : Pt) (l : Axis) (s : Bool) : Prop :=
  (a l = R.lo l → s = true) ∧ (a l = R.hi l → s = false)

/-- Octants pointing into the block at a point of the closed region. -/
def mask (R : Block) (a : Pt) : Mask := fun b ↦ ∀ l, R.admits a l (b l)

theorem compact (R : Block) : IsCompact R.region := isCompact_Icc

theorem replace (hp : R.mask a p) (l : Axis) {s : Bool} (hs : R.admits a l s) :
    R.mask a (Function.update p l s) := by
  intro m
  by_cases he : m = l
  · rwa [he, Function.update_self]
  rw [Function.update_of_ne he]
  exact hp m

theorem uses (hp : (R.mask a).uses l) : a l = R.lo l ∨ a l = R.hi l := by
  by_contra! hh
  obtain ⟨b, s, hb, hu⟩ := hp
  exact hu (replace hb l ⟨fun h ↦ (hh.1 h).elim, fun h ↦ (hh.2 h).elim⟩)

end Block

variable {P : ι → Block}

open Classical in
/-- The normal points in the positive direction on lower faces. -/
def normals (P : ι → Block) : Signs :=
  fun l r ↦ decide (∃ i, r = (P i).lo l)

theorem Generic.preferred (h : Generic P) (i : ι) (a : Pt) :
    (P i).mask a (polar (normals P) a) := by
  classical
  intro l
  refine ⟨fun he ↦ ?_, fun he ↦ ?_⟩
  · exact decide_eq_true (show ∃ j, a l = (P j).lo l from ⟨i, he⟩)
  exact decide_eq_false (show ¬∃ j, a l = (P j).lo l from fun ⟨j, hj⟩ ↦
    h.separate j i l (hj.symm.trans he))

theorem Generic.inc (h : Generic P) (i : ι) (a : Pt) :
    ((P i).mask a).Inc (polar (normals P) a) :=
  fun _ hp l ↦ Block.replace hp l (h.preferred i a l)

end TopologyByExample.FixedPointIndex.Cubical
