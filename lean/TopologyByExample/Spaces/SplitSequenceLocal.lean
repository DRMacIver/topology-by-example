/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceCompact
public import TopologyByExample.Theorems.LocalProperties

/-!
# Reading off the fibre from any tip

A neighbourhood of a tip contains a whole closed fibre. This gives
necessary conditions for local compactness and local countability.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Space Topology

variable {X F : Type} [TopologicalSpace F] (M : Data X F)

theorem cell_subset {x : X} {U : Set M.Space} (h : U ∈ 𝓝 (tip x)) :
    ∃ n : ℕ, range (site (M := M) (x, n)) ⊆ U := by
  obtain ⟨V, hs, ho, hp⟩ := mem_nhds_iff.mp h
  obtain ⟨k, hk⟩ := row_of_open ho hp
  exact ⟨k, range_subset_iff.mpr fun _ ↦ hs (hk (site_row.mpr ⟨rfl, le_rfl⟩))⟩

variable [Nonempty X]

theorem local_iff : WeaklyLocallyCompactSpace M.Space ↔ CompactSpace F := by
  refine ⟨fun h ↦ ?_, fun _ ↦ M.weaklyLocallyCompact⟩
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨C, hc, hu⟩ := exists_compact_mem_nhds (tip (M := M) x)
  obtain ⟨n, hn⟩ := M.cell_subset hu
  have hs := hc.of_isClosed_subset (M.site_clopen (x, n)).1 hn
  constructor
  rw [(M.site_embedding (x, n)).isEmbedding.isCompact_iff, image_univ]
  exact hs

theorem not_locallyCountable [Uncountable F] : ¬ LocallyCountableSpace M.Space := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨U, hu, hc⟩ := h.out (tip x)
  obtain ⟨n, hn⟩ := M.cell_subset hu
  apply not_countable_univ (α := F)
  exact (hc.preimage (M.site_injective (x, n))).mono fun _ _ ↦ hn (mem_range_self _)

end TopologyByExample.SplitSequences.Data
