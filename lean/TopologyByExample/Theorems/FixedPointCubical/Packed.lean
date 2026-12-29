/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.BlockGerm

/-!
# A solid assembled from chart blocks

Place one closed block in each labelled chart so that adjacent blocks
overlap strictly in each coordinate. The compact solid is the union of
these lifted blocks.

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

/-- Chart data with an inner family of generic rectangular blocks. -/
structure Packed (π : X → Pt) (U : ι → Set Pt) (A : Nerve ι) (V : ι → Set X)
    (P : ι → Block) : Prop extends Atlas π U A V where
  generic : Generic P
  inside (i : ι) : (P i).region ⊆ U i
  linked ⦃i j : ι⦄ : A.edge i j → ∀ l, (P i).lo l < (P j).hi l

/-- One lifted block. -/
def brick (π : X → Pt) (V : ι → Set X) (P : ι → Block) (i : ι) : Set X :=
  V i ∩ π ⁻¹' (P i).region

/-- The union of the lifted blocks. -/
def solid (π : X → Pt) (V : ι → Set X) (P : ι → Block) : Set X :=
  ⋃ i, brick π V P i

omit [MetricSpace X] in
theorem in_solid (hx : x ∈ brick π V P i) : x ∈ solid π V P :=
  mem_iUnion.mpr ⟨i, hx⟩

namespace Packed

variable (h : Packed π U A V P)

include h in
theorem lift_exists (i : ι) (a : Pt) : ∃ x ∈ V i, a ∈ (P i).region → π x = a := by
  by_cases ha : a ∈ (P i).region
  · obtain ⟨x, hx, he⟩ := h.onto (h.inside i ha)
    exact ⟨_, hx, fun _ ↦ he⟩
  have hn : (P i).lo ∈ (P i).region := ⟨le_rfl, fun l ↦ ((P i).width l).le⟩
  obtain ⟨x, hx, -⟩ := h.onto (h.inside i hn)
  exact ⟨_, hx, fun he ↦ (ha he).elim⟩

/-- The inverse chart on the closed block. -/
def lift (i : ι) (a : Pt) : X := (h.lift_exists i a).choose

theorem labelled (i : ι) (a : Pt) : h.lift i a ∈ V i :=
  (h.lift_exists i a).choose_spec.1

theorem project_lift (ha : a ∈ (P i).region) : π (h.lift i a) = a :=
  (h.lift_exists i a).choose_spec.2 ha

theorem lift_mem (ha : a ∈ (P i).region) : h.lift i a ∈ brick π V P i :=
  ⟨h.labelled .., show π (h.lift i a) ∈ _ from (h.project_lift ha).symm ▸ ha⟩

theorem lift_project (hx : x ∈ brick π V P i) : h.lift i (π x) = x :=
  h.toAtlas.inj i (h.labelled ..) hx.1 (h.project_lift hx.2)

theorem lift_dist (ha : a ∈ (P i).region) (hb : b ∈ (P i).region) :
    dist (h.lift i a) (h.lift i b) = dist a b := by
  rw [← h.metric (h.labelled i a) (h.labelled i b), h.project_lift ha, h.project_lift hb]

theorem lift_continuousOn (i : ι) : ContinuousOn (h.lift i) (P i).region := by
  rw [Metric.continuousOn_iff]
  exact fun _ ha _ hr ↦ ⟨_, hr, fun _ hb hd ↦ (h.lift_dist hb ha).symm ▸ hd⟩

include h in
theorem compact_brick (i : ι) : IsCompact (brick π V P i) := by
  have he : h.lift i '' (P i).region = brick π V P i :=
    subset_antisymm (image_subset_iff.mpr fun _ ↦ h.lift_mem)
      (fun _ hx ↦ ⟨_, hx.2, h.lift_project hx⟩)
  exact he ▸ (P i).compact.image_of_continuousOn (h.lift_continuousOn i)

include h in
theorem compact [Finite ι] : IsCompact (solid π V P) := isCompact_iUnion h.compact_brick

end Packed

end TopologyByExample.FixedPointIndex.Cubical
