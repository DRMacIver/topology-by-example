/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Blocks.SingleFiber
public import TopologyByExample.Theorems.CWComplexOfClosed
public import Mathlib.Topology.CWComplex.Classical.Finite
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# A finite family of characteristic maps

Index cells by one finite type with a dimension function. The frontier
of each is carried by lower-dimensional closed cells. An interior point
has a unique preimage in the closed disk, so inverse continuity follows
from compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Metric Filter

namespace TopologyByExample.FixedPointIndex

/-- A characteristic map with singleton fibres over the interior. -/
structure Piece (X : Type) [TopologicalSpace X] where
  /-- Cell dimension. -/
  dim : ℕ
  /-- Characteristic map. -/
  disk : C((Fin dim → ℝ), X)
  /-- An interior point has no other preimage in the closed disk. -/
  unique : ∀ x ∈ ball 0 1, ∀ y ∈ closedBall 0 1, disk y = disk x → y = x

namespace Piece

variable {X ι : Type} [TopologicalSpace X] (D : Piece X)

/-- Image of the interior. -/
def cell := D.disk '' ball 0 1

/-- Image of the whole closed disk. -/
def whole := D.disk '' closedBall 0 1

/-- Image of the boundary. -/
def rim := D.disk '' sphere 0 1

theorem inj : InjOn D.disk (ball 0 1) :=
  fun x hx y hy h ↦ D.unique y hy x (ball_subset_closedBall hx) h

/-- Partial equivalence with the open cell. -/
def chart := D.inj.toPartialEquiv D.disk (ball 0 1)

theorem compact : IsCompact D.whole :=
  (isCompact_closedBall _ _).image D.disk.continuous

variable [T2Space X]

theorem continuous_inverse : ContinuousOn D.chart.symm D.chart.target := by
  have he := embedding_on_unique (isCompact_closedBall _ _) ball_subset_closedBall
    D.disk.continuous D.unique
  let g (y : D.chart.target) : ball (0 : Fin D.dim → ℝ) 1 :=
    ⟨D.chart.symm y, D.chart.map_target y.property⟩
  have hg : Continuous g := he.continuous_iff.mpr
    (continuous_subtypeVal.congr fun y ↦ (D.chart.right_inv y.property).symm)
  exact continuousOn_iff_continuous_domRestrict.mpr (continuous_subtypeVal.comp hg)

theorem cw [Finite ι] (F : ι → Piece X) {Y : Set X} (hn : Y.Nonempty)
    (hd : Pairwise fun i j ↦ Disjoint (F i).cell (F j).cell)
    (hl : ∀ i x, x ∈ (F i).rim → ∃ j, (F j).dim < (F i).dim ∧ x ∈ (F j).whole)
    (hu : ∀ x, x ∈ Y ↔ ∃ i, x ∈ (F i).whole) : CWComplexSpace Y := by
  classical
  let := Fintype.ofFinite ι
  let cell (n : ℕ) := {i : ι // (F i).dim = n}
  let map (n : ℕ) (i : cell n) : PartialEquiv (Fin n → ℝ) X :=
    i.property ▸ (F i.val).chart
  have hy : Y = ⋃ i, (F i).whole := by ext x; rw [hu, mem_iUnion]
  have hc : IsClosed Y := by
    rw [hy]
    exact (isCompact_iUnion fun i ↦ (F i).compact).isClosed
  obtain ⟨y, hy'⟩ := hn
  suffices CWComplex Y from cwComplexSpaceOfClosed hc y hy'
  refine CWComplex.mkFinite Y cell map ?_ (fun _ ↦ inferInstance) ?_ ?_ ?_ ?_ ?_ ?_
  · filter_upwards [eventually_gt_atTop (∑ i, (F i).dim)] with n hn
    refine ⟨fun i ↦ hn.not_ge ?_⟩
    rw [← i.property]
    exact Finset.single_le_sum (f := fun i ↦ (F i).dim) (fun _ _ ↦ Nat.zero_le _)
      (Finset.mem_univ _)
  · rintro _ ⟨i, rfl⟩
    rfl
  · rintro _ ⟨i, rfl⟩
    exact (F i).disk.continuous.continuousOn
  · rintro _ ⟨i, rfl⟩
    exact (F i).continuous_inverse
  · rintro ⟨_, ⟨i, rfl⟩⟩ - ⟨_, ⟨j, rfl⟩⟩ - h
    exact hd (show i ≠ j from fun he ↦ h (he ▸ rfl))
  · rintro _ ⟨i, rfl⟩ v hv
    obtain ⟨j, hj, hx⟩ := hl i _ (mem_image_of_mem _ hv)
    exact mem_iUnion₂.mpr ⟨(F j).dim, hj, mem_iUnion.mpr ⟨⟨j, rfl⟩, hx⟩⟩
  ext x
  rw [hu]
  constructor
  · intro h
    obtain ⟨_, ⟨i, rfl⟩, hx⟩ := mem_iUnion₂.mp h
    exact ⟨i, hx⟩
  rintro ⟨i, hi⟩
  exact mem_iUnion₂.mpr ⟨_, ⟨i, rfl⟩, hi⟩

end Piece

end TopologyByExample.FixedPointIndex
