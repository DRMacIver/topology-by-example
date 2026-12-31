/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Graph.Slots

/-!
# Realization of disjoint crossings on all edges

The fixed sets on this graph consist of the vertices, the negative
models, and one constant model for each crossing that ends before the
right endpoint of its edge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.EdgeSpace.Layout

variable {Y : Type} [TopologicalSpace Y] [T2Space Y] [NormalSpace Y]
  {G : EdgeSpace Y} {κ : Type} [Finite κ] (L : Layout G κ)

theorem motion :
    ∃ f : C(Y, Y), (ContinuousMap.id Y).HomotopicRel f {y | f y = y} ∧
      (∀ v, (IntervalModel.point (G.vertex v)).Realized f) ∧
      (∀ a, (L.negative a).Realized f) ∧
      (∀ a, (L.pair a).q < 1 → (L.positive a).Realized f) ∧
      ∀ y, f y = y → y ∈ range G.vertex ∨ (∃ a, y ∈ (L.negative a).locus) ∨
        ∃ a, (L.pair a).q < 1 ∧ y ∈ (L.positive a).locus := by
  let := Fintype.ofFinite κ
  obtain ⟨f, h, hv, he⟩ := G.motion L.profile L.maps L.zero L.one
  refine ⟨f, h, fun v ↦ IntervalModel.point_realized (hv v), ?_, ?_, ?_⟩
  · intro a
    apply G.negative_realized
    intro t ht
    let A := L.pair a
    have hz : t ∈ A.zone :=
      ⟨A.left.trans ht.1, ht.2.trans (A.right.trans (A.next.trans (A.flat.trans A.tail)))⟩
    have hi : t ∈ I := ⟨(A.pos.trans hz.1).le, (ht.2.trans (A.right.trans (A.inside _).2)).le⟩
    rw [he _ _ hi, L.inside hz]
  · intro a ha
    have hq : (L.pair a).q ∈ Ioo (0 : ℝ) 1 := ⟨(L.pair a).qpos, ha⟩
    apply IntervalModel.point_realized
    refine G.eventually_edge hq ?_
    filter_upwards [isOpen_Ioo.mem_nhds hq, L.flat a] with t ht hf
    rw [he _ _ (Ioo_subset_Icc_self ht), hf]
  intro y hy
  rcases G.cover y with hv | ⟨e, t, ht, rfl⟩
  · exact Or.inl hv
  have hi : t ∈ I := Ioo_subset_Icc_self ht
  rw [he _ _ hi, G.fixed_iff (L.maps _ hi) ht] at hy
  obtain ⟨a, rfl, ha⟩ := L.fixed ht.1 hy
  refine Or.inr ?_
  rcases ha with ha | rfl
  · exact Or.inl ⟨a, by rw [negative, IntervalModel.locus_map]; exact mem_image_of_mem _ ha⟩
  exact Or.inr ⟨a, ht.2, by rw [positive, IntervalModel.point_locus]; exact mem_singleton _⟩

end TopologyByExample.FixedPointIndex.EdgeSpace.Layout
