/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTracePiece
public import Mathlib.Topology.Compactness.LocallyCompact

/-!
# Local compactness in the extension

At old points use lifts of compact neighbourhoods. The extra points
have compact tails and singletons.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Topology Filter

variable {X : Type} [TopologicalSpace X] (M : Data X)

instance [WeaklyLocallyCompactSpace X] : WeaklyLocallyCompactSpace M.Space where
  exists_compact_mem_nhds p := by
    cases p with
    | added n => exact ⟨_, isCompact_singleton, (M.singleton_open n).mem_nhds rfl⟩
    | limit a => exact ⟨_, M.tail_compact a 0, (M.tail_open a 0).mem_nhds (limit_tail.mpr rfl)⟩
    | old x =>
      obtain ⟨K, hc, hk⟩ := exists_compact_mem_nhds x
      obtain ⟨V, hv, hx, hs⟩ := M.core.basis.mem_nhds_iff.mp hk
      let i : M.core.base := ⟨V, hv⟩
      exact ⟨_, compact_piece (M := M) hc (i := i) hs 0,
        mem_of_superset ((M.patch_open i 0).mem_nhds (old_patch.mpr hx)) subset_union_right⟩

theorem weakly_locally_compact_iff :
    WeaklyLocallyCompactSpace M.Space ↔ WeaklyLocallyCompactSpace X :=
  ⟨fun _ ↦ M.embedding.weaklyLocallyCompactSpace, fun _ ↦ inferInstance⟩

instance [LocallyCompactSpace X] : LocallyCompactSpace M.Space where
  local_compact_nhds p U hu := by
    cases p with
    | added n =>
      exact ⟨_, (M.singleton_open n).mem_nhds rfl, singleton_subset_iff.mpr (mem_of_mem_nhds hu),
        isCompact_singleton⟩
    | limit a =>
      obtain ⟨W, ht, hw, hp⟩ := mem_nhds_iff.mp hu
      obtain ⟨k, hk⟩ := tail_of_open hw hp
      exact ⟨_, (M.tail_open a k).mem_nhds (limit_tail.mpr rfl), hk.trans ht, M.tail_compact a k⟩
    | old x =>
      obtain ⟨W, ht, hw, hp⟩ := mem_nhds_iff.mp hu
      obtain ⟨j, k, hj, he⟩ := patch_of_open hw hp
      obtain ⟨K, hk, hK, hc⟩ := local_compact_nhds (M.core.basis.mem_nhds j.property hj)
      obtain ⟨V, hv, hx, hs⟩ := M.core.basis.mem_nhds_iff.mp hk
      let i : M.core.base := ⟨V, hv⟩
      obtain ⟨l, hl⟩ := patch_inside (M := M) (i := i) (j := j) (hs.trans hK) k
      refine ⟨_, mem_of_superset ((M.patch_open i l).mem_nhds (old_patch.mpr hx))
        subset_union_right, ?_, compact_piece (M := M) hc (i := i) hs l⟩
      refine (union_subset ?_ hl).trans (he.trans ht)
      rintro _ ⟨y, hy, rfl⟩
      exact old_patch.mpr (hK hy)

theorem locally_compact_iff : LocallyCompactSpace M.Space ↔ LocallyCompactSpace X :=
  ⟨fun _ ↦ M.embedding.locallyCompactSpace, fun _ ↦ inferInstance⟩

end TopologyByExample.EscapingTraces.Data
