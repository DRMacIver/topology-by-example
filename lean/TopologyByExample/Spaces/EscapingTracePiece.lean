/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceCore
public import TopologyByExample.Spaces.EscapingTraceCompact
public import TopologyByExample.Spaces.MooreTracePieces

/-!
# Compact pieces lifted from the integer extension

A basic set carried by a compact set misses all escaping ultrafilters.
Its lift is therefore unchanged upon adjoining their limit points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Topology Filter

variable {X : Type} [TopologicalSpace X] {M : Data X} {K : Set X}

theorem patch_image {i : M.core.base} (hc : IsCompact K) (hi : i.val ⊆ K) (k : ℕ) :
    M.includeCore '' M.core.patch i k = M.patch i k := by
  rw [← M.preimage_patch]
  refine Subset.antisymm (image_preimage_subset _ _) ?_
  rintro (x | n | a) hp
  · exact ⟨.old x, hp, rfl⟩
  · exact ⟨.added n, hp, rfl⟩
  exact (misses_compact a hc (mem_of_superset (limit_patch.mp hp) hi)).elim

theorem compact_piece {i : M.core.base} (hc : IsCompact K) (hi : i.val ⊆ K) (k : ℕ) :
    IsCompact (old '' K ∪ M.patch i k) := by
  have hp := (MooreTraces.Data.compact_piece hc (i := i) hi k).image M.core_continuous
  rw [image_union, patch_image hc hi, image_image] at hp
  exact hp

end TopologyByExample.EscapingTraces.Data
