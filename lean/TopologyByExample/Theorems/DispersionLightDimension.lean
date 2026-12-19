/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactDispersionPieces
import Mathlib.Tactic.TypeStar

/-!
# Light maps to spaces with a countable dispersion set

Intersect the fibres above the dispersion set with a compact cover of the
domain. The remaining subspace is totally disconnected since any connected
subset of it lies in a single fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.MonotoneLight

/-- A regular T₁ σ-compact space admitting a light map to a T₁ space with a countable
dispersion set has covering dimension at most one. -/
theorem dimension {Y X : Type*} [TopologicalSpace Y] [SigmaCompactSpace Y]
    [RegularSpace Y] [T1Space Y] [TopologicalSpace X] [T1Space X] [HasCountableDispersionSet X]
    (q : C(Y, X)) (hl : ∀ x, IsTotallyDisconnected (q ⁻¹' {x})) : DimAtMostOneSpace Y := by
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  have := hd.to_subtype
  let K (i : D × ℕ) := compactCovering Y i.2 ∩ q ⁻¹' {i.1.val}
  have hc (i) : IsCompact (K i) :=
    (isCompact_compactCovering Y i.2).inter_right (isClosed_singleton.preimage q.continuous)
  have htd (i) : IsTotallyDisconnected (K i) :=
    fun s hs ↦ hl _ s (hs.trans inter_subset_right)
  apply PolishSpaces.dimAtMostOne_of_compact_pieces K hc htd
  intro s hs hconn a ha b hb
  have hi : q '' s ⊆ Dᶜ := by
    rintro _ ⟨y, hy, rfl⟩ hmem
    have hy' : y ∈ ⋃ n, compactCovering Y n := by rw [iUnion_compactCovering]; trivial
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy'
    exact hs hy (mem_iUnion.mpr ⟨(⟨q y, hmem⟩, n), hn, rfl⟩)
  have he := ht _ hi (hconn.image q q.continuous.continuousOn)
  exact hl (q a) s (fun y hy ↦ he ⟨y, hy, rfl⟩ ⟨a, ha, rfl⟩) hconn ha hb

end TopologyByExample.MonotoneLight
