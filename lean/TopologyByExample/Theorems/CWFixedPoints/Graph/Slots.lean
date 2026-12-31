/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Graph.Layout
public import TopologyByExample.Theorems.CWFixedPoints.Graph.EdgeModel

/-!
# Separation of the two types of fixed sets on edges

The negative fixed set precedes the constant value. When that constant
value lies in the interior, the two fixed sets are disjoint and both
lie in the assigned part of the open edge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.EdgeSpace.Layout

variable {Y : Type} [TopologicalSpace Y] {G : EdgeSpace Y} {κ : Type}
  (L : Layout G κ)

/-- Negative model on the edge. -/
def negative (a : κ) := (L.pair a).model.map (G.edge (L.edge a))

/-- Positive model at the constant value. -/
def positive (a : κ) := IntervalModel.point (G.edge (L.edge a) (L.pair a).q)

/-- Part of the open edge used by this crossing. -/
def slot (a : κ) : Set Y :=
  G.edge (L.edge a) '' ((L.pair a).zone ∩ Ioo 0 1)

theorem away_vertex (v : G.V) (a : κ) : G.vertex v ∉ L.slot a := by
  rintro ⟨t, ht, he⟩
  exact G.away _ _ ht.2 ⟨v, he.symm⟩

theorem disjoint_slots : Pairwise fun a b ↦ Disjoint (L.slot a) (L.slot b) := by
  intro a b h
  apply disjoint_left.mpr
  rintro _ ⟨s, hs, rfl⟩ ⟨t, ht, he⟩
  obtain ⟨he', rfl⟩ := G.same ht.2 hs.2 he
  exact disjoint_left.mp (L.separate _ _ he'.symm h) hs.1 ht.1

theorem negative_subset (a : κ) : (L.negative a).locus ⊆ L.slot a := by
  rw [negative, IntervalModel.locus_map]
  apply image_mono
  intro t ht
  refine ⟨(L.pair a).locus_zone ht, ?_⟩
  obtain ⟨u, -, rfl⟩ := ht
  exact (L.pair a).inside u

theorem positive_subset {a : κ} (ha : (L.pair a).q < 1) :
    (L.positive a).locus ⊆ L.slot a := by
  rw [positive, IntervalModel.point_locus, singleton_subset_iff]
  exact ⟨_, ⟨(L.pair a).mem_zone, (L.pair a).qpos, ha⟩, rfl⟩

theorem separate_signs (a : κ) {b : κ} (hb : (L.pair b).q < 1) :
    Disjoint (L.negative a).locus (L.positive b).locus := by
  by_cases h : a = b
  · subst b
    rw [negative, IntervalModel.locus_map, positive, IntervalModel.point_locus,
      disjoint_singleton_right]
    rintro ⟨t, ht, he⟩
    have hi : t ∈ Ioo (0 : ℝ) 1 := by
      obtain ⟨u, -, rfl⟩ := ht
      exact (L.pair a).inside u
    exact ((L.pair a).before ht).ne (G.injective _ hi ⟨(L.pair a).qpos, hb⟩ he)
  exact (L.disjoint_slots h).mono (L.negative_subset a) (L.positive_subset hb)

end TopologyByExample.FixedPointIndex.EdgeSpace.Layout
