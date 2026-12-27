/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointRefinement
public import TopologyByExample.Theorems.CompactPointTraps
public import TopologyByExample.Theorems.SparseTwin062

/-!
# A winning finite-memory Markov strategy forces σ-metacompactness

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactPoint

variable {X : Type} [TopologicalSpace X] {B : Bounds X}

theorem Bounds.sigmaMetacompact (hl : B.Late) (ht : B.Traps) : SigmaMetacompact X := by
  intro U ho hc
  have covers (x : X) : ∃ u ∈ U, x ∈ u :=
    mem_sUnion.mp (hc.symm ▸ mem_univ x)
  choose u hu hx using covers
  choose a ha using ht
  choose V hs hv hm using fun x ↦ mem_nhds_iff.mp
    (inter_mem ((ho _ (hu x)).mem_nhds (hx x)) (ha x))
  obtain ⟨F, hf, he⟩ := Bounds.refine_assigned hl hv hm a (fun x _ hy ↦ (hs x hy).2)
  refine ⟨F, fun n ↦ ⟨?_, (hf n).2⟩, he⟩
  intro W hw
  obtain ⟨x, rfl⟩ := (hf n).1 hw
  exact ⟨hv x, u x, hu x, (hs x).trans inter_subset_left⟩

/-- The Markov part of Clontz's Question 1.6. -/
theorem Strategy.Wins.sigmaMetacompact [WeaklyLocallyCompactSpace X] [T2Space X]
    {s : Strategy X} (hw : s.Wins) : SigmaMetacompact X := by
  obtain ⟨B, hl, ht⟩ := hw.bounds
  exact Bounds.sigmaMetacompact hl ht

end TopologyByExample.CompactPoint
