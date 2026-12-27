/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceSeparation
public import Mathlib.Topology.Compactness.LocallyCompact

/-!
# Compact tails from compact fibres

A neighbourhood of a tip or a limit leaves only finitely many
cells of its own basic tail to cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Space Topology TopologicalSpace

theorem compact_rest {Y : Type*} [TopologicalSpace Y] {C : Set Y} {p : Y} (hp : p ∈ C)
    (h : ∀ U : Set Y, IsOpen U → p ∈ U → IsCompact (C \ U)) : IsCompact C := by
  classical
  apply isCompact_of_finite_subcover
  intro I V ho hc
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hp)
  obtain ⟨t, ht⟩ := (h _ (ho i) hi).elim_finite_subcover V ho (sdiff_subset.trans hc)
  refine ⟨insert i t, fun y hy ↦ ?_⟩
  by_cases hv : y ∈ V i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hv⟩
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (ht ⟨hy, hv⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hj'⟩

variable {X F : Type} [TopologicalSpace F] [CompactSpace F] (M : Data X F)

theorem compact_cell (u : X × ℕ) : IsCompact (range (site (M := M) u)) :=
  isCompact_range (M.site_continuous u)

theorem compact_row (x : X) (k : ℕ) : IsCompact (M.row x k) := by
  refine compact_rest (p := tip x) rfl fun U ho hp ↦ ?_
  obtain ⟨l, hl⟩ := row_of_open ho hp
  have hc := (finite_Iio l).isCompact_biUnion fun n _ ↦ M.compact_cell (x, n)
  refine hc.of_isClosed_subset ((M.row_clopen x k).1.sdiff ho) ?_
  rintro (y | d | ⟨⟨y, n⟩, a⟩) ⟨hy, hn⟩
  · exact (hn (hl (tip_row.mpr (tip_row.mp hy)))).elim
  · exact (limit_row hy).elim
  obtain rfl := (site_row.mp hy).1
  have hlt : n < l := lt_of_not_ge fun h ↦ hn (hl (site_row.mpr ⟨rfl, h⟩))
  exact mem_iUnion₂.mpr ⟨n, hlt, mem_range_self a⟩

theorem compact_ray (d : Direction X) (k : ℕ) : IsCompact (M.ray d k) := by
  refine compact_rest (p := limit d) rfl fun U ho hp ↦ ?_
  obtain ⟨l, hl⟩ := ray_of_open ho hp
  have hc := (d.low l).isCompact_biUnion fun u _ ↦ M.compact_cell u
  refine hc.of_isClosed_subset ((M.ray_clopen d k).1.sdiff ho) ?_
  rintro (x | e | ⟨u, a⟩) ⟨he, hn⟩
  · exact (tip_ray he).elim
  · exact (hn (hl (limit_ray.mpr (limit_ray.mp he)))).elim
  obtain ⟨hu, _, ha⟩ := site_ray.mp he
  have hlt : u.2 < l := lt_of_not_ge fun h ↦ hn (hl (site_ray.mpr ⟨hu, h, ha⟩))
  exact mem_iUnion₂.mpr ⟨u, ⟨hu, hlt⟩, mem_range_self a⟩

theorem weaklyLocallyCompact : WeaklyLocallyCompactSpace M.Space := by
  constructor
  rintro (x | d | ⟨u, a⟩)
  · exact ⟨_, M.compact_row x 0, (M.row_clopen x 0).2.mem_nhds rfl⟩
  · exact ⟨_, M.compact_ray d 0, (M.ray_clopen d 0).2.mem_nhds rfl⟩
  exact ⟨_, M.compact_cell u, (M.site_clopen u).2.mem_nhds (mem_range_self a)⟩

theorem locallyCompact [ZeroDimensionalSpace F] [T1Space F] :
    LocallyCompactSpace M.Space := by
  have := M.weaklyLocallyCompact
  infer_instance

end TopologyByExample.SplitSequences.Data
