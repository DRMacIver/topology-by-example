/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Ruling
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith

/-!
# The frame of an elementary face move

The three other sides belong to the protected graph. The square
parametrization from the fourth side is called a stroke.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Steps
open scoped Topology

variable {S O U V B : Set Pt} {a b x y : Pt} {h r t u : ℝ} {i j k : Axis}

namespace Tiling

variable (A : Tiling S h) {C : Set A.E} {e d : A.E} {f : A.F}

/-- All sides of a square other than one specified edge are protected. -/
def Others (e : A.E) (f : A.F) (C : Set A.E) : Prop :=
  ∀ d : A.E, A.s.onEdge d.val f.val → d ≠ e → d ∈ C

theorem protected_side (hc : A.Others e f C) {a : A.Sites}
    (he : A.s.onEdge (i, a) f.val) (hne : (i, a) ≠ e.val)
    (ht : t ∈ Icc (0 : ℝ) 1) : rail a.val h i t ∈ A.graph C := by
  let d : A.E := ⟨(i, a), edge_iff.mpr ⟨f, he⟩⟩
  have hd := hc d he (fun h ↦ hne (congrArg Subtype.val h))
  exact mem_biUnion hd (show rail a.val h i t ∈ A.bar d by
    rw [A.bar_eq]
    exact ⟨t, ht, rfl⟩)

theorem protected_ends (hc : A.Others e f C) (hr : A.Ruling f (A.axis e) j)
    (hu : u ∈ Icc (0 : ℝ) 1) :
    tile (A.origin f) h (A.axis e) j 0 u ∈ A.graph C ∧
    tile (A.origin f) h (A.axis e) j 1 u ∈ A.graph C := by
  rw [tile_left, tile_right, ← A.origin_step]
  exact ⟨A.protected_side hc hr.left (fun he ↦ hr.axes.jk (congrArg Prod.fst he).symm) hu,
    A.protected_side hc hr.right (fun he ↦ hr.axes.jk (congrArg Prod.fst he).symm) hu⟩

/-- A displacement vector across a marked face from `e` into the clear frame. -/
structure Stroke (e : A.E) (C : Set A.E) (w : Pt) : Prop where
  away : ∀ t ∈ Ioo (0 : ℝ) 1, ∀ u ∈ Ioo (0 : ℝ) 1,
    dist (A.pt (A.foot e)) (A.path e t + u • w) < h ∧ A.path e t + u • w ∈ S ∧
      ∀ d : A.E, A.path e t + u • w ∉ A.bar d
  far : ∀ t ∈ Icc (0 : ℝ) 1, A.path e t + (1 : ℝ) • w ∈ A.graph C
  ends : ∀ u ∈ Icc (0 : ℝ) 1, A.path e 0 + u • w ∈ A.graph C ∧
    A.path e 1 + u • w ∈ A.graph C

theorem stroke_low (hc : A.Others e f C) (hr : A.Ruling f (A.axis e) j)
    (he : e.val.2 = f.val.2) : A.Stroke e C (stride h j) := by
  have ha : A.pt (A.foot e) = A.origin f := congrArg Subtype.val he
  have eq (t u : ℝ) :
      A.path e t + u • stride h j = tile (A.origin f) h (A.axis e) j t u := by
    rw [path, ha]
    rfl
  refine ⟨fun t ht u hu ↦ ?_, fun t ht ↦ ?_, fun u hu ↦ ?_⟩
  · rw [eq, ha]
    exact ⟨tile_lt _ hr.axes.jk A.pos ⟨ht.1.le, ht.2⟩ ⟨hu.1.le, hu.2⟩,
      A.tile_inside hr ht hu, A.tile_away hr ht hu⟩
  · rw [eq, tile_high, ← A.origin_step]
    exact A.protected_side hc hr.high (fun h ↦
      A.genuine.move f.property j hr.axes.ik.symm ((congrArg Prod.snd h).trans he)) ht
  · rw [eq, eq]
    exact A.protected_ends hc hr hu

theorem stroke_high (hc : A.Others e f C) (hr : A.Ruling f (A.axis e) j)
    (he : e.val.2 = A.s j f.val.2) : A.Stroke e C (-stride h j) := by
  have ha : A.pt (A.foot e) = A.origin f + stride h j :=
    (congrArg Subtype.val he).trans (A.origin_step f j)
  have eq (t u : ℝ) :
      A.path e t + u • -stride h j = tile (A.origin f) h (A.axis e) j t (1 - u) := by
    rw [path, ha]
    simp only [tile, rail, smul_neg, sub_smul, one_smul]
    abel
  refine ⟨fun t ht u hu ↦ ?_, fun t ht ↦ ?_, fun u hu ↦ ?_⟩
  · have hu' : 1 - u ∈ Ioo (0 : ℝ) 1 :=
      ⟨sub_pos.mpr hu.2, sub_lt_self _ hu.1⟩
    rw [eq, ha]
    exact ⟨tile_upper_lt _ hr.axes.jk A.pos ⟨ht.1.le, ht.2⟩ ⟨hu'.1, hu'.2.le⟩,
      A.tile_inside hr ht hu', A.tile_away hr ht hu'⟩
  · rw [eq, sub_self, tile_low]
    exact A.protected_side hc hr.low (fun h ↦
      A.genuine.move f.property j hr.axes.ik.symm
        ((congrArg Prod.snd h).trans he).symm) ht
  · rw [eq, eq]
    exact A.protected_ends hc hr ⟨sub_nonneg.mpr hu.2, sub_le_self _ hu.1⟩

theorem stroke (hc : A.Others e f C) (he : A.s.onEdge e.val f.val) :
    ∃ w, A.Stroke e C w := by
  obtain ⟨j, hr, ha | ha⟩ := A.ruling he
  · exact ⟨_, A.stroke_low hc hr ha⟩
  exact ⟨_, A.stroke_high hc hr ha⟩

end Tiling

end TopologyByExample.FixedPointIndex.Cubical
