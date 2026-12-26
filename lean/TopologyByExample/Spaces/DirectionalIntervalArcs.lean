/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalLegs
public import TopologyByExample.Spaces.DirectionalIntervalEmbedding

/-!
# Arcs in products of directional intervals

Two auxiliary coordinates supply polygonal real projections. The third
coordinate distinguishes the two ends of the polygon, including when
all the original real coordinates coincide.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

variable {ι : Type*}

/-- Two real coordinates trace consecutive sides. Closed sets, chosen either in
that projection or in another coordinate, separate the two outer sides. -/
theorem arc_of_turns {B : ι → Block} {x y : ι → Point} (hx : x ∈ box B) (hy : y ∈ box B)
    {j k : ι} (hjk : j ≠ k) {a b : ℝ × ℝ}
    (ha : a.1 ∈ accessible (B j) (x j) ∧ a.2 ∈ accessible (B k) (x k))
    (hb : b.1 ∈ accessible (B j) (y j) ∧ b.2 ∈ accessible (B k) (y k))
    (hxa : (plane j k x).1 ≠ a.1) (hab : a.1 ≠ b.1) (hby : b.1 ≠ (plane j k y).1)
    (h₁ : Turn (plane j k x) a b) (h₂ : Turn a b (plane j k y))
    {U V : Set (ι → Point)} (hU : IsClosed U) (hV : IsClosed V) (hne : Disjoint U V)
    (hu : ∀ t z, plane j k z = line (plane j k x) a t →
      (∀ i, i ≠ j → i ≠ k → z i = x i) → z ∈ U)
    (hv : ∀ t z, plane j k z = line (plane j k y) b t →
      (∀ i, i ≠ j → i ≠ k → z i = y i) → z ∈ V) :
    ∃ p : Path x y, IsEmbedding p ∧ ∀ t, p t ∈ box B := by
  obtain ⟨z, p, hzj, hzk, hp, hp', hp₀⟩ := outer_leg hjk hx ha
  obtain ⟨w, r, hwj, hwk, hr, hr', hr₀⟩ := outer_leg hjk hy hb
  have hz : z ∈ box B := by simpa using hp 1
  have hw : w ∈ box B := by simpa using hr 1
  obtain ⟨q, hq, hq'⟩ := middle_leg hjk hz hw hzj hzk hwj hwk
    ⟨ha.1.1, ha.2.1⟩ ⟨hb.1.1, hb.2.1⟩
  have hr'' : ∀ t, plane j k (r.symm t) = line b (plane j k y) t := by
    intro t
    rw [Path.symm_apply, Function.comp_apply, hr']
    change ((Path.segment (plane j k y).1 b.1).symm t,
      (Path.segment (plane j k y).2 b.2).symm t) = _
    rw [Path.segment_symm, Path.segment_symm]
    rfl
  refine ⟨(p.trans q).trans r.symm, embedding_three (continuous_plane j k) continuous_id
    ?_ ?_ ?_ ?_ ?_ hU hV (fun t ↦ hu t _ (hp' t) (fun i h h' ↦ hp₀ i h h' t))
      (fun t ↦ hv (unitInterval.symm t) _ (hr' _) (fun i h h' ↦ hr₀ i h h' _)) hne, ?_⟩
  · rw [show plane j k ∘ p = line (plane j k x) a from funext hp']
    exact line_injective hxa
  · rw [show plane j k ∘ q = line a b from funext hq']
    exact line_injective hab
  · rw [show plane j k ∘ r.symm = line b (plane j k y) from funext hr'']
    exact line_injective hby
  · intro s t
    rw [hp', hq']
    exact h₁.meet
  · intro s t
    rw [hq', hr'']
    exact h₂.meet
  have hsub : range ((p.trans q).trans r.symm) ⊆ box B := by
    rw [Path.trans_range, Path.trans_range, Path.symm_range]
    exact union_subset (union_subset (range_subset_iff.mpr hp) (range_subset_iff.mpr hq))
      (range_subset_iff.mpr hr)
  exact fun t ↦ hsub (mem_range_self t)

/-- Every pair of points in a product of blocks can be joined by an arc, provided
that we have two auxiliary coordinates outside a coordinate distinguishing them. -/
theorem arc_in_box {B : ι → Block} {x y : ι → Point} (hx : x ∈ box B) (hy : y ∈ box B)
    (i j k : ι) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) (hxy : x i ≠ y i) :
    ∃ p : Path x y, IsEmbedding p ∧ ∀ t, p t ∈ box B := by
  obtain ⟨a, b, ha, hb, hxa, hab, hby, h₁, h₂⟩ :=
    choose_corners (plane j k x) (plane j k y) (infinite_accessible (hx j))
      (infinite_accessible (hx k)) (infinite_accessible (hy j)) (infinite_accessible (hy k))
  refine arc_of_turns hx hy hjk ha hb hxa hab hby h₁ h₂
    (isClosed_singleton.preimage (continuous_apply i) :
      IsClosed ((fun z : ι → Point ↦ z i) ⁻¹' {x i}))
    (isClosed_singleton.preimage (continuous_apply i) :
      IsClosed ((fun z : ι → Point ↦ z i) ⁻¹' {y i})) ?_
    (fun _ _ _ h ↦ h i hij hik) (fun _ _ _ h ↦ h i hij hik)
  exact disjoint_left.mpr fun z ha hb ↦ hxy ((show z i = x i from ha).symm.trans hb)

/-- Any coordinate can be supplemented by two other distinct coordinates. -/
def HasRoom (ι : Type*) : Prop := ∀ i : ι, ∃ j k : ι, i ≠ j ∧ i ≠ k ∧ j ≠ k

/-- Infinite index types admit the two auxiliary coordinates. -/
theorem hasRoom_of_infinite [Infinite ι] : HasRoom ι := by
  intro i
  obtain ⟨j, hj⟩ := exists_ne i
  obtain ⟨k, -, hk⟩ := (Set.infinite_univ (α := ι)).exists_notMem_finite ({i, j} : Set ι).toFinite
  exact ⟨j, k, hj.symm, fun e ↦ hk (Or.inl e.symm), fun e ↦ hk (Or.inr e.symm)⟩

end TopologyByExample.DirectionalInterval
