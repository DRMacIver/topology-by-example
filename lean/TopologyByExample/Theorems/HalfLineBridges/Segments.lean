/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Routes

/-!
# Affine segments of routes

Restricting to a segment keeps the filters at interior points. At an endpoint it
keeps one side of the filter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Route

variable {Y : Type*}

variable {a b : ℝ} {r : ℝ → Y} {f : Route Y} {h : a < b}

/-- A part of the parametrization runs through a given route. -/
def Segment (r : ℝ → Y) (h : a < b) (f : Route Y) : Prop :=
  ∀ t ∈ Icc (0 : ℝ) 1, r (stretch h t) = f.run t

theorem Segment.first (H : Segment r h f) : r a = f.first := by
  simpa [Route.first] using H 0 (left_mem_Icc.mpr zero_le_one)

theorem Segment.last (H : Segment r h f) : r b = f.last := by
  simpa [Route.last] using H 1 (right_mem_Icc.mpr zero_le_one)

theorem segment_cover (h : a < b) : stretch h '' Icc 0 1 = Icc a b := by
  rw [OrderIso.image_Icc, stretch_start, stretch_end]

theorem Segment.mem (H : Segment r h f) {s : ℝ} (hs : s ∈ Icc a b) : r s ∈ f.track := by
  obtain ⟨t, ht, rfl⟩ := (segment_cover h).symm.subset hs
  exact ⟨t, ht, (H t ht).symm⟩

theorem Segment.image (H : Segment r h f) : r '' Icc a b = f.track := by
  refine Subset.antisymm (image_subset_iff.mpr fun _ ht ↦ H.mem ht) ?_
  rintro _ ⟨t, ht, rfl⟩
  exact ⟨_, (segment_cover h).subset (mem_image_of_mem _ ht), H t ht⟩

theorem Segment.inj (H : Segment r h f) : InjOn r (Icc a b) := by
  intro s hs t ht
  obtain ⟨u, hu, rfl⟩ := (segment_cover h).symm.subset hs
  obtain ⟨v, hv, rfl⟩ := (segment_cover h).symm.subset ht
  rw [H u hu, H v hv]
  exact fun he ↦ congrArg _ (f.inj hu hv he)

theorem Segment.fromFirst (H : Segment r h f) : map r (𝓝[≥] a) = f.fromFirst := by
  have he : map (stretch h) (𝓝[≥] 0) = 𝓝[≥] a := by rw [map_right, stretch_start]
  rw [← he, map_map]
  exact map_congr (mem_of_superset (Icc_mem_nhdsGE zero_lt_one) H)

theorem Segment.toLast (H : Segment r h f) : map r (𝓝[≤] b) = f.toLast := by
  have he : map (stretch h) (𝓝[≤] 1) = 𝓝[≤] b := by rw [map_left, stretch_end]
  rw [← he, map_map]
  exact map_congr (mem_of_superset (Icc_mem_nhdsLE zero_lt_one) H)

theorem Segment.follows (H : Segment r h f) {G : Y → Filter Y} (hf : f.Follows G)
    {t : ℝ} (ht : t ∈ Ioo a b) : map r (𝓝 t) = G (r t) := by
  obtain ⟨u, hu, rfl⟩ := (segment_cover h).symm.subset (Ioo_subset_Icc_self ht)
  have h0 : 0 < u := (stretch h).lt_iff_lt.mp (by rw [stretch_start]; exact ht.1)
  have h1 : u < 1 := (stretch h).lt_iff_lt.mp (by rw [stretch_end]; exact ht.2)
  rw [H u hu, ← map_nhds, map_map, ← hf u ⟨h0, h1⟩]
  exact map_congr (mem_of_superset (Icc_mem_nhds h0 h1) H)

/-- The filters at adjacent endpoints combine to give the full filter. -/
theorem Segment.join {c : ℝ} {k : b < c} {g : Route Y}
    (H : Segment r h f) (K : Segment r k g) :
    map r (𝓝 b) = f.toLast ⊔ g.fromFirst := by
  rw [← nhdsLE_sup_nhdsGE b, map_sup, H.toLast, K.fromFirst]

end Route

end TopologyByExample.HalfLineBridges
