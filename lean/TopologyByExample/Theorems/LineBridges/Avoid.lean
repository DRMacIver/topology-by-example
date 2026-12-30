/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Graph

/-!
# Hausdorff subspaces of a bridge extension

Suppose a subspace contains a bridge and one of its adjacent marks.
If it avoids the common side of their two neighbourhood filters,
the two points become separable there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] [T2Space Y] (D : Rows Y I)

open scoped Filter

private theorem separate_side {x : Y} {b : I × ℕ} {S : Set D.Space} {s : Set ℝ}
    (ha : D.point b ∈ S → ∀ᶠ t in 𝓝[s] (0 : ℝ), D.base (D.chart b t) ∉ S) (hx : D.base x ∈ S) :
    Disjoint (𝓝 (D.base x)) (map D.base (D.side b s) ⊓ 𝓟 S) := by
  by_cases he : x = D.mark b
  · subst x
    have hz : map D.base (D.side b s) ⊓ 𝓟 S = ⊥ := by
      rw [inf_principal_eq_bot, mem_map, side, mem_map]
      exact ha hx
    rw [hz]
    exact disjoint_bot_right
  apply Disjoint.mono_right inf_le_left
  rw [← D.open_base.map_nhds_eq, Filter.disjoint_map D.base_injective]
  exact (disjoint_nhds_nhds.mpr he).mono_right (D.side_le b s)

/-- If a bridge and an adjacent mark are both retained, deleting their
shared side suffices for Hausdorff separation in the subspace. -/
theorem hausdorff_gaps {S : Set D.Space}
    (ha : ∀ b, D.joint b ∈ S →
      (D.point b ∈ S → ∀ᶠ t in 𝓝[<] (0 : ℝ), D.base (D.chart b t) ∉ S) ∧
      (D.point (step b) ∈ S → ∀ᶠ t in 𝓝[>] (0 : ℝ), D.base (D.chart (step b) t) ∉ S)) :
    T2Space S := by
  have := D.t1
  have separate {x : Y} {b : I × ℕ} (hx : D.base x ∈ S) (hb : D.joint b ∈ S) :
      Disjoint (𝓝[S] (D.base x)) (𝓝[S] (D.joint b)) := by
    apply Disjoint.mono_left nhdsWithin_le_nhds
    rw [nhdsWithin, D.joint_filter, map_sup, inf_sup_right, inf_sup_right,
      disjoint_sup_right, disjoint_sup_right]
    exact ⟨(disjoint_nhds_pure (D.apart x b)).mono_right inf_le_left,
      D.separate_side (s := Iio 0) (ha b hb).1 hx,
      D.separate_side (s := Ioi 0) (ha b hb).2 hx⟩
  apply t2Space_iff_disjoint_nhds.mpr
  rintro ⟨x, hx⟩ ⟨y, hy⟩ h
  apply Filter.disjoint_of_map (f := (Subtype.val : S → D.Space))
  rw [map_nhds_subtypeVal, map_nhds_subtypeVal]
  have hn : x ≠ y := fun he ↦ h (Subtype.ext he)
  rcases x with x | b <;> rcases y with y | c
  · apply Disjoint.mono nhdsWithin_le_nhds nhdsWithin_le_nhds
    change Disjoint (𝓝 (D.base x)) (𝓝 (D.base y))
    rw [← D.open_base.map_nhds_eq, ← D.open_base.map_nhds_eq,
      Filter.disjoint_map D.base_injective]
    exact disjoint_nhds_nhds.mpr fun he ↦ hn (congrArg D.base he)
  · exact separate hx hy
  · exact (separate hy hx).symm
  exact (D.disjoint_joint (show b ≠ c from fun he ↦ hn (congrArg D.joint he))).mono
    nhdsWithin_le_nhds nhdsWithin_le_nhds

omit [T2Space Y] in
private theorem avoids_germ {S : Set D.Space} (h : T2Space S) {x y : D.Space}
    (hx : x ∈ S) (hy : y ∈ S) (hn : x ≠ y)
    {s : Set ℝ} {b : I × ℕ}
    (hl : map D.base (D.side b s) ≤ 𝓝 x)
    (hr : map D.base (D.side b s) ≤ 𝓝 y) :
    ∀ᶠ t in 𝓝[s] (0 : ℝ), D.base (D.chart b t) ∉ S := by
  have hd : Disjoint (𝓝 (⟨x, hx⟩ : S)) (𝓝 (⟨y, hy⟩ : S)) :=
    disjoint_nhds_nhds.mpr fun he ↦ hn (congrArg Subtype.val he)
  rw [← Filter.disjoint_map (m := (Subtype.val : S → D.Space)) Subtype.val_injective,
    map_nhds_subtypeVal, map_nhds_subtypeVal] at hd
  have he : map D.base (D.side b s) ⊓ 𝓟 S = ⊥ :=
    le_bot_iff.mp (hd (inf_le_inf_right _ hl) (inf_le_inf_right _ hr))
  rw [inf_principal_eq_bot, mem_map, side, mem_map] at he
  exact he

/-- A subspace is Hausdorff exactly when, for each retained bridge and
endpoint, a small common half-interval is absent. -/
theorem hausdorff_iff (S : Set D.Space) :
    T2Space S ↔ ∀ b, D.joint b ∈ S →
      (D.point b ∈ S → ∀ᶠ t in 𝓝[<] (0 : ℝ), D.base (D.chart b t) ∉ S) ∧
      (D.point (step b) ∈ S → ∀ᶠ t in 𝓝[>] (0 : ℝ), D.base (D.chart (step b) t) ∉ S) := by
  refine ⟨?_, D.hausdorff_gaps⟩
  intro h b hb
  constructor
  · intro hp
    apply D.avoids_germ h hp hb (D.apart _ _)
    · rw [point, ← D.open_base.map_nhds_eq]
      exact map_mono (D.side_le b _)
    rw [D.joint_filter]
    exact le_sup_of_le_right (map_mono le_sup_left)
  intro hp
  apply D.avoids_germ h hp hb (D.apart _ _)
  · rw [point, ← D.open_base.map_nhds_eq]
    exact map_mono (D.side_le (step b) _)
  rw [D.joint_filter]
  exact le_sup_of_le_right (map_mono le_sup_right)

theorem hausdorff_on {S : Set D.Space}
    (ha : ∀ b, D.joint b ∈ S →
      (D.point b ∈ S → ∀ t < 0, D.base (D.chart b t) ∉ S) ∧
      (D.point (step b) ∈ S → ∀ t > 0, D.base (D.chart (step b) t) ∉ S)) :
    T2Space S :=
  D.hausdorff_gaps fun b hb ↦
    ⟨fun hp ↦ eventually_mem_nhdsWithin.mono fun t ht ↦ (ha b hb).1 hp t ht,
      fun hp ↦ eventually_mem_nhdsWithin.mono fun t ht ↦ (ha b hb).2 hp t ht⟩

end Rows

end TopologyByExample.LineBridges
