/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Attachment.Retain
public import TopologyByExample.Theorems.CWFixedPoints.Transfer.Realize
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Advancing the deformation across one cell

A finite collection of fixed sets on the old space is split into those
to retain and those with paths lifting to the attaching sphere. The latter
move into the new disk. Given disjoint prescribed placements there with
the appropriate total weight, we realize precisely the retained and new
models by a deformation stationary on the final fixed set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.DiskAttachment

open Lefschetz

variable {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z] [T2Space Y] [T2Space Z]
  [CompactSpace Y] [CompactSpace Z] [CWComplexSpace Z]
  {m : ℕ} (D : DiskAttachment m Y Z) {ι κ α : Type} [Fintype ι] [Fintype κ] [Finite α]

local notation "V" => Fin m → ℝ
local notation "S" => sphere (0 : V) 1

theorem advance (hm : 2 ≤ m)
    {f : C(Y, Y)} (H : (ContinuousMap.id Y).HomotopicRel f {y | f y = y})
    (M : ι → IntervalModel Y) (B : α → IntervalModel Y)
    (hM : Pairwise fun i j ↦ Disjoint (M i).locus (M j).locus)
    (hB : Pairwise fun i j ↦ Disjoint (B i).locus (B j).locus)
    (hd : ∀ i j, Disjoint (B i).locus (M j).locus)
    (hr : ∀ i, (M i).Realized f) (hb : ∀ i, (B i).Realized f)
    (hcov : ∀ y, f y = y → (∃ i, y ∈ (M i).locus) ∨ (∃ i, y ∈ (B i).locus))
    (hl : ∀ i, ∃ b : C(I, S), ∀ t, D.wall (b t) = (B i).path t)
    (hu : ∀ i, ∃ U : Set Y, IsOpen U ∧ range (B i).path ⊆ U ∧ ContractibleSpace U)
    {N : κ → IntervalModel Z} (P : ∀ i, (N i).Placement m)
    (hP : Pairwise fun i j ↦ Disjoint (P i).outer (P j).outer)
    (hs : ∀ i, (P i).outer ⊆ range D.chart)
    (hp : ∀ i, range (N i).path ⊆ range D.chart)
    (hχ : (∑ i, ((M i).weight : ℚ)) + ∑ i, ((N i).weight : ℚ) =
      number (ContinuousMap.id Z)) :
    ∃ g : C(Z, Z), (ContinuousMap.id Z).HomotopicRel g {z | g z = z} ∧
      (∀ i, ((M i).map D.incl).Realized g) ∧ (∀ i, (N i).Realized g) ∧
      ∀ z, g z = z →
        (∃ i, z ∈ ((M i).map D.incl).locus) ∨ (∃ i, z ∈ (N i).locus) := by
  let R := ⋃ i, (M i).locus
  have hR : IsClosed R := isClosed_iUnion_of_finite fun i ↦ (M i).compact_locus.isClosed
  have hfix (y : Y) (hy : y ∈ R) : f y = y := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    exact (hr i).fixed hi
  have hdis (i : α) : Disjoint (B i).locus R := disjoint_iUnion_right.mpr (hd i)
  obtain ⟨L⟩ := D.lifts_of_models hm B hB hb hl hu hR hdis fun y hy h ↦
    (hcov y hy).resolve_left (fun he ↦ h (mem_iUnion.mpr he))
  have : NeZero m := ⟨by omega⟩
  obtain ⟨F⟩ := H
  obtain ⟨A⟩ := L.alignment F
  obtain ⟨C, hC⟩ := D.collar_for (isCompact_iUnion fun i ↦ (P i).compact_outer)
    (iUnion_subset hs)
  have hout (i : κ) : (P i).outer ⊆ D.disk '' closedBall 0 C.core :=
    (subset_iUnion (fun i ↦ (P i).outer) i).trans hC
  obtain ⟨g, hg, hi, hg'⟩ := A.extend C hfix
  refine realize hm D.chart_embedding (M := fun i ↦ (M i).map D.incl) P ?_ hP hp
    (A.open_region C) (A.connected_region C) (A.region_subset C) ?_
    (fun i ↦ (hout i).trans (image_mono (C.core_subset_sector A.amount))) ?_ ?_ hg
    (A.maps_region C hg') (A.compact_fixed C hg') ?_ ?_ hχ
  · intro i j hij
    rw [IntervalModel.locus_map, IntervalModel.locus_map]
    exact disjoint_image_of_injective D.inj (hM hij)
  · intro i
    rw [IntervalModel.locus_map]
    rintro _ ⟨y, -, rfl⟩
    exact A.incl_notMem_region C y
  · intro i
    rw [IntervalModel.locus_map]
    exact (image_mono (subset_iUnion (fun i ↦ (M i).locus) i)).trans subset_union_left
  · exact fun i ↦ (P i).locus_subset.trans ((P i).core_subset.trans
      ((hout i).trans subset_union_right))
  · exact fun i ↦ L.transfer C (hr i) (subset_iUnion (fun i ↦ (M i).locus) i) hi
      (fun _ hx hr ↦ A.terminal C hg' hx hr)
  intro z hz he
  obtain ⟨y, hy, rfl⟩ := A.fixed_outside C hi hg' hz he
  obtain ⟨i, hy⟩ := mem_iUnion.mp hy
  exact ⟨i, by rw [IntervalModel.locus_map]; exact mem_image_of_mem _ hy⟩

assert_standard_axioms advance

end TopologyByExample.FixedPointIndex.DiskAttachment
