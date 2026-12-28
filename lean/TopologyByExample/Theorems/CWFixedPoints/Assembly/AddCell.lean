/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Blocks.HighCell
public import TopologyByExample.Theorems.CWFixedPoints.Attachment.Attachment

/-!
# Attaching one cell in an ambient space

The attaching map may identify arbitrary points on the boundary sphere.
The open cell is the complement of the old closed subspace, with the
embedding supplied by compactness of the closed disk and uniqueness of
the interior fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

section

variable {m : ℕ}

local notation "V" => Fin m → ℝ

/-- Radial retraction to the closed unit ball. -/
def capBall : C(V, V) :=
  ⟨fun x ↦ (max 1 ‖x‖)⁻¹ • x, by
    have h (x : V) : max 1 ‖x‖ ≠ 0 := ne_of_gt (lt_of_lt_of_le zero_lt_one (le_max_left _ _))
    fun_prop (disch := exact h _)⟩

theorem capBall_mem (x : V) : capBall x ∈ closedBall 0 1 := by
  rw [mem_closedBall_zero_iff]
  change ‖(max 1 ‖x‖)⁻¹ • x‖ ≤ 1
  have h : 0 < max 1 ‖x‖ := lt_of_lt_of_le zero_lt_one (le_max_left _ _)
  rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr h), inv_mul_le_iff₀ h, mul_one]
  exact le_max_right _ _

theorem capBall_self {x : V} (hx : x ∈ closedBall 0 1) : capBall x = x := by
  change (max 1 ‖x‖)⁻¹ • x = x
  rw [max_eq_left (mem_closedBall_zero_iff.mp hx), inv_one, one_smul]

end

namespace HighCell

variable {X : Type} [TopologicalSpace X] [T2Space X] (D : HighCell X) {Y Z : Set X}
  (hy : IsClosed Y) (hl : range D.wall ⊆ Y) (hd : Disjoint D.cell Y) (hz : Z = Y ∪ D.whole)

/-- Attach the closed cell to a subspace containing its boundary and
missing its interior. -/
def attachment : DiskAttachment D.dim Y Z := by
  let j : C(Y, Z) := ⟨fun y ↦ ⟨y.val, by rw [hz]; exact Or.inl y.property⟩, by fun_prop⟩
  let d : C(D.V, Z) := ⟨fun x ↦ ⟨D.disk (capBall x), by
    rw [hz]
    exact Or.inr (mem_image_of_mem _ (capBall_mem x))⟩, by fun_prop⟩
  have hj : range j = Subtype.val ⁻¹' Y := by
    ext z
    constructor
    · rintro ⟨y, rfl⟩
      exact y.property
    exact fun h ↦ ⟨⟨z.val, h⟩, rfl⟩
  have he (x : D.V) (hx : x ∈ closedBall 0 1) : (d x).val = D.disk x :=
    congrArg D.disk (capBall_self hx)
  have hu : d '' ball 0 1 = (range j)ᶜ := by
    rw [hj]
    ext z
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact disjoint_left.mp hd ⟨x, hx, (he x (ball_subset_closedBall hx)).symm⟩
    intro h
    have hh : z.val ∈ Y ∪ D.whole := (congrArg (fun S : Set X ↦ z.val ∈ S) hz).mp z.property
    rw [D.whole_eq] at hh
    obtain ⟨x, hx, h'⟩ := (hh.resolve_left h).resolve_right (fun hw ↦ h (hl hw))
    exact ⟨x, hx, Subtype.ext ((he x (ball_subset_closedBall hx)).trans h')⟩
  refine ⟨j, fun _ _ h ↦ Subtype.ext (congrArg (fun z : Z ↦ z.val) h), d,
    ⟨fun s ↦ ⟨D.wall s, hl (mem_range_self s)⟩, by fun_prop⟩,
    fun s ↦ Subtype.ext (he s.val (sphere_subset_closedBall s.property)), ?_, hu⟩
  constructor
  · refine IsEmbedding.of_comp (d.continuous.comp continuous_subtypeVal)
      (g := (Subtype.val : Z → X)) continuous_subtypeVal ?_
    rw [show (Subtype.val ∘ fun x : ball (0 : D.V) 1 ↦ d x.val) =
      (fun x ↦ D.disk x.val) from funext fun x ↦ he _ (ball_subset_closedBall x.property)]
    exact D.embedding
  rw [show range (fun x : ball (0 : D.V) 1 ↦ d x.val) = d '' ball 0 1 from by
    ext z
    exact ⟨by rintro ⟨x, rfl⟩; exact ⟨x.val, x.property, rfl⟩,
      by rintro ⟨x, hx, rfl⟩; exact ⟨⟨x, hx⟩, rfl⟩⟩, hu, hj]
  exact (hy.preimage continuous_subtypeVal).isOpen_compl

theorem attachment_chart (x : D.V) :
    ((D.attachment hy hl hd hz).chart x).val = D.chart x :=
  congrArg D.disk (capBall_self (ball_subset_closedBall (Homeomorph.unitBall x).property))

end HighCell

end TopologyByExample.FixedPointIndex
