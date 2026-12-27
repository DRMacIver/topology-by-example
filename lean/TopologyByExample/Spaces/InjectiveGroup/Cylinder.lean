/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Base
public import TopologyByExample.Spaces.InjectiveGroup.RoundingError
import Mathlib.Tactic.Linarith

/-!
# The pseudometric of mean absolute difference

A cylinder permits arbitrary horizontal dependence and uses a fixed finite
number of vertical coordinates. Values in the unit interval form a bounded
pseudometric space under mean absolute difference.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section

/-- The joint averaging operation. -/
def Base.total (B : Base) : Mean (B.X × Stream) := B.mean.prod avg

/-- A unit-interval-valued vertical cylinder. -/
structure Cylinder (B : Base) where
  /-- Values on the full product. -/
  val : B.X × Stream → ℝ
  /-- Number of vertical coordinates used. -/
  length : ℕ
  /-- Dependence on the specified prefix. -/
  finite : ∀ u, Prefix length (fun v ↦ val (u, v))
  /-- The range constraint. -/
  mem : ∀ x, val x ∈ Icc 0 1

namespace Cylinder

variable {B : Base}

instance : Inhabited (Cylinder B) :=
  ⟨fun _ ↦ 0, 0, fun _ _ _ _ ↦ rfl, fun _ ↦ ⟨le_rfl, zero_le_one⟩⟩

/-- A vertical section. -/
def row (h : Cylinder B) (u : B.X) (v : Stream) : ℝ := h.val (u, v)

theorem row_mem (h : Cylinder B) (u : B.X) (v : Stream) : h.row u v ∈ Icc 0 1 := h.mem _

theorem row_prefix (h : Cylinder B) (u : B.X) : Prefix h.length (h.row u) := h.finite u

instance : PseudoMetricSpace (Cylinder B) where
  dist f g := B.total fun x ↦ |f.val x - g.val x|
  dist_self f := by simp
  dist_comm f g := B.total.congr fun _ ↦ abs_sub_comm _ _
  dist_triangle f g h := by
    rw [← B.total.add]
    exact B.total.mono (a := 0) (b := 1 + 1) (fun _ ↦ abs_nonneg _)
      (fun x ↦ add_le_add (abs_le_one (f.mem x) (g.mem x)) (abs_le_one (g.mem x) (h.mem x)))
      fun _ ↦ abs_sub_le _ _ _

theorem dist_eq (f g : Cylinder B) : dist f g = B.total (fun x ↦ |f.val x - g.val x|) := rfl

theorem dist_rows (f g : Cylinder B) :
    dist f g = B.mean (fun u ↦ avg (fun v ↦ |f.row u v - g.row u v|)) := rfl

theorem dist_bound (f g : Cylinder B) : dist f g ≤ 1 :=
  (B.total.bounds _ 0 1 fun _ ↦ ⟨abs_nonneg _, abs_le_one (f.mem _) (g.mem _)⟩).2

/-- Total fractionality. -/
def amount (h : Cylinder B) := B.total (fun x ↦ defect (h.val x))

theorem amount_mem (h : Cylinder B) : h.amount ∈ Icc 0 1 :=
  B.total.bounds _ 0 1 fun x ↦ defect_mem (h.mem x)

theorem amount_change (f g : Cylinder B) : f.amount - g.amount ≤ dist f g := by
  rw [amount, amount, ← B.total.sub, dist_eq]
  refine B.total.mono (a := -1) (b := 1) ?_ (fun _ ↦ abs_le_one (f.mem _) (g.mem _))
    fun x ↦ defect_lip (f.mem x) (g.mem x)
  intro x
  linarith only [(defect_mem (f.mem x)).1, (defect_mem (g.mem x)).2]

theorem amount_lip (f g : Cylinder B) : |f.amount - g.amount| ≤ dist f g := by
  rw [abs_sub_le_iff]
  exact ⟨f.amount_change g, (g.amount_change f).trans_eq (dist_comm _ _)⟩

end Cylinder
end
end TopologyByExample.InjectiveGroup
