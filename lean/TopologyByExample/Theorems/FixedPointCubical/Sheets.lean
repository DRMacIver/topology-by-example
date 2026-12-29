/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Tags

/-!
# Realising the nerve as a space over the coordinate domain

Take the union of the tagged charts as a subspace of the product.
The labels giving any one lift are exactly those with positive tag.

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

/-- The union of the labelled chart images. -/
def tagged (U : ι → Set Pt) (A : Nerve ι) : Set (Pt × (ι → ℝ)) :=
  {z | ∃ i, z.1 ∈ U i ∧ z.2 = tag U A i z.1}

/-- Forget the extra coordinates. -/
def project (x : tagged U A) : Pt := x.val.1

/-- The region of one label on a tagged space. -/
def region (U : ι → Set Pt) (A : Nerve ι) (i : ι) : Set (tagged U A) :=
  {x | 0 < x.val.2 i}

namespace Coherent

theorem region_iff (h : Coherent U A) (x : tagged U A) (i : ι) :
    x ∈ region U A i ↔ project x ∈ U i ∧ x.val.2 = tag U A i (project x) := by
  obtain ⟨j, hj, he⟩ := x.property
  change 0 < x.val.2 i ↔ _
  constructor
  · rw [he, h.tag_pos]
    exact fun hx ↦ ⟨hx.2, h.tag_eq hj hx.2 hx.1⟩
  rintro ⟨hx, ht⟩
  rw [ht, h.tag_pos]
  exact ⟨A.refl _, hx⟩

theorem atlas [Fintype ι] (h : Coherent U A) :
    Atlas project U A (region U A) := by
  refine ⟨fun i ↦ ?_, h.target, fun i ↦ ?_, fun x ↦ ?_, fun i x y hx hy ↦ ?_,
    fun i j x hx ↦ ?_⟩
  · exact isOpen_lt continuous_const ((continuous_apply i).comp
      (continuous_snd.comp continuous_subtypeVal))
  · refine subset_antisymm (image_subset_iff.mpr fun x hx ↦ ((h.region_iff x i).mp hx).1) ?_
    intro a ha
    let x : tagged U A := ⟨(a, tag U A i a), i, ha, rfl⟩
    exact ⟨x, (h.region_iff x i).mpr ⟨ha, rfl⟩, rfl⟩
  · obtain ⟨i, hi, he⟩ := x.property
    exact ⟨i, (h.region_iff x i).mpr ⟨hi, he⟩⟩
  · rw [Subtype.dist_eq, Prod.dist_eq, ((h.region_iff x i).mp hx).2,
      ((h.region_iff y i).mp hy).2]
    exact (max_eq_left (tag_dist U A i (project x) (project y))).symm
  change 0 < x.val.2 j ↔ _
  rw [((h.region_iff x i).mp hx).2, h.tag_pos]

end Coherent

end TopologyByExample.FixedPointIndex.Cubical
