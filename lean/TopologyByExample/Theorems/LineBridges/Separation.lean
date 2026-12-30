/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Edges
public import TopologyByExample.Theorems.SeparationMore
import all TopologyByExample.Theorems.LineBridges.Graph

/-!
# Semi-Hausdorff separation for arbitrary line bridges

At an inseparable pair, take either the other side at the
given mark or the other branch of the bridge. This supplies
an open set accumulating at the second point and missing a
neighbourhood of the first.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] (D : Rows Y I)

private theorem separator {x y : D.Space} {U V : Set D.Space} (hu : U ∈ 𝓝 x)
    (hv : IsOpen V) (hy : y ∈ closure V) (hd : Disjoint U V) :
    ∃ W : Set D.Space, IsRegularOpen W ∧ x ∈ W ∧ y ∉ W := by
  refine ⟨_, isRegularOpen_interior_closure U,
    mem_interior_iff_mem_nhds.mpr (mem_of_superset hu subset_closure), ?_⟩
  exact fun he ↦ disjoint_left.mp (((hd.closure_left hv).mono_left
    interior_subset).closure_right isOpen_interior) he hy

private theorem side_separator {x y : D.Space} (b : I × ℕ) {s : Set ℝ}
    (hs : IsOpen s) [NeBot (D.side b s)]
    (hy : map D.base (D.side b s) ≤ 𝓝 y)
    (hd : Disjoint (𝓝 x) (map D.base (D.side b s))) :
    ∃ W : Set D.Space, IsRegularOpen W ∧ x ∈ W ∧ y ∉ W := by
  obtain ⟨U, hu, V, hv, hd⟩ := Filter.disjoint_iff.mp hd
  obtain ⟨G, hg, hz, hs'⟩ := mem_nhdsWithin.mp
    (show D.chart b ⁻¹' (D.base ⁻¹' V) ∈ 𝓝[s] 0 from hv)
  have hm : D.chart b '' (G ∩ s) ∈ D.side b s :=
    image_mem_map (inter_mem (nhdsWithin_le_nhds (hg.mem_nhds hz)) self_mem_nhdsWithin)
  exact D.separator hu (D.open_base.isOpenMap _ ((D.opened b).isOpenMap _ (hg.inter hs)))
    (mem_closure_iff_nhds.mpr fun _ ht ↦ nonempty_of_mem (inter_mem (hy ht) (image_mem_map hm)))
    (hd.mono_right (image_subset_iff.mpr (image_subset_iff.mpr hs')))

private theorem branch {b : I × ℕ} {s : Set ℝ} :
    map D.base (D.side b s) ≤ 𝓝 (D.point b) := by
  rw [point, ← D.open_base.map_nhds_eq]
  exact map_mono (D.side_le _ _)

private theorem left_branch (b : I × ℕ) : map D.base (D.side b (Iio 0)) ≤ 𝓝 (D.joint b) := by
  rw [D.joint_filter]
  exact le_sup_of_le_right (map_mono le_sup_left)

private theorem right_branch (b : I × ℕ) :
    map D.base (D.side (step b) (Ioi 0)) ≤ 𝓝 (D.joint b) := by
  rw [D.joint_filter]
  exact le_sup_of_le_right (map_mono le_sup_right)

variable [T2Space Y]

private theorem distinct_points (b : I × ℕ) :
    Disjoint (𝓝 (D.point b)) (𝓝 (D.point (step b))) := by
  rw [point, point, ← D.open_base.map_nhds_eq, ← D.open_base.map_nhds_eq,
    Filter.disjoint_map D.base_injective]
  exact disjoint_nhds_nhds.mpr (D.distinct.ne (step_ne b).symm)

/-- Any Hausdorff old space gives a semi-Hausdorff extension. -/
theorem semi_hausdorff : SemiHausdorffSpace D.Space := by
  have := D.t1
  constructor
  intro x y hn
  by_cases hd : Disjoint (𝓝 x) (𝓝 y)
  · obtain ⟨U, hu, V, hv, he⟩ := Filter.disjoint_iff.mp hd
    exact D.separator hu isOpen_interior (subset_closure (mem_interior_iff_mem_nhds.mpr hv))
      (he.mono_right interior_subset)
  have ha : Adjacent x y := ⟨hn, hd⟩
  rcases x with z | b
  · obtain ⟨b, rfl, rfl | rfl⟩ := D.at_base ha
    · exact D.side_separator (step b) isOpen_Ioi (D.right_branch b)
        ((D.distinct_points b).mono_right D.branch)
    exact D.side_separator b isOpen_Iio (D.left_branch b)
      ((D.distinct_points b).symm.mono_right D.branch)
  change ∃ W : Set D.Space, IsRegularOpen W ∧ D.joint b ∈ W ∧ y ∉ W
  rcases D.at_joint ha with rfl | rfl
  · refine D.side_separator b (s := Ioi 0) isOpen_Ioi D.branch ?_
    rw [D.joint_filter, disjoint_sup_left]
    refine ⟨(disjoint_pure_nhds (D.apart _ _).symm).mono_right D.branch, ?_⟩
    rw [Filter.disjoint_map D.base_injective]
    exact disjoint_sup_left.mpr ⟨D.opposite _ _, D.separate (step_ne b) _ _⟩
  refine D.side_separator (step b) (s := Iio 0) isOpen_Iio D.branch ?_
  rw [D.joint_filter, disjoint_sup_left]
  refine ⟨(disjoint_pure_nhds (D.apart _ _).symm).mono_right D.branch, ?_⟩
  rw [Filter.disjoint_map D.base_injective]
  exact disjoint_sup_left.mpr ⟨D.separate (step_ne b).symm _ _, (D.opposite _ _).symm⟩

end Rows

end TopologyByExample.LineBridges
