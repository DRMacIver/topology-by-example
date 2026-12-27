/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceGraph
public import TopologyByExample.Spaces.SplitSequenceCompact
public import TopologyByExample.Spaces.TransversalFanObstruction

/-!
# Compact tests of countable sets of tips

A direction above the cutoffs carries a marked point in every one
of its cells. The marks and the limit form a countable compact test.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Space CompactTraceTests

variable {X F : Type} [TopologicalSpace F] (M : Data X F)

/-- A marked point in the patch at the indicated cell. -/
def mark (d : Direction X) (u : X × ℕ) : M.Space :=
  site u (M.inhabited d u.2).choose

theorem mark_ray {d : Direction X} {u : X × ℕ} (hu : u ∈ d.cells)
    {k : ℕ} (hk : k ≤ u.2) : M.mark d u ∈ M.ray d k :=
  site_ray.mpr ⟨hu, hk, (M.inhabited _ _).choose_spec⟩

/-- The limit and one marked point per cell of the direction. -/
def test (d : Direction X) : Set M.Space :=
  insert (limit d) (M.mark d '' d.cells)

theorem test_countable (d : Direction X) : (M.test d).Countable :=
  (d.countable.image (M.mark d)).insert _

theorem test_compact (d : Direction X) : IsCompact (M.test d) := by
  refine compact_rest (p := limit d) (mem_insert _ _) fun U ho hp ↦ ?_
  obtain ⟨k, hk⟩ := ray_of_open ho hp
  refine Set.Finite.isCompact (((d.low k).image (M.mark d)).subset ?_)
  rintro _ ⟨rfl | ⟨u, hu, rfl⟩, hn⟩
  · exact (hn hp).elim
  exact ⟨u, ⟨hu, lt_of_not_ge fun h ↦ hn (hk (M.mark_ray hu h))⟩, rfl⟩

theorem tests (a : ℝ ↪ X) : CompactTests M.Space := by
  refine ⟨X, tip, fun x ↦ M.row x 0, fun x ↦ ⟨(M.row_clopen x 0).2, rfl⟩, fun R hr ↦ ?_⟩
  choose f hf using fun x ↦ row_of_open (hr x).1 (hr x).2
  refine ⟨a, fun T ht ↦ ?_⟩
  obtain ⟨d, hd, hs⟩ := Direction.above f (ht.image a)
  refine ⟨_, M.test_countable d, M.test_compact d, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨n, hn, hu⟩ := hd _ (mem_image_of_mem a hi)
    exact ⟨M.mark d (a i, n), Or.inr (mem_image_of_mem _ hu), hf _ (site_row.mpr ⟨rfl, hn⟩)⟩
  refine disjoint_left.mpr ?_
  rintro _ (rfl | ⟨u, hu, rfl⟩) hp
  · exact limit_row hp
  obtain ⟨j, hj, he⟩ := hs u hu
  exact hi (a.injective (he.trans (site_row.mp hp).1) ▸ hj)

end TopologyByExample.SplitSequences.Data
