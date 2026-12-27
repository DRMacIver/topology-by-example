/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Tubes
public import TopologyByExample.Theorems.CoreCube.RowBounds
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# The presence and absence of compact neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- Every nonempty open set contains a whole row when all sites are active. -/
theorem nowhere_of_active (had : Dense A.D) (ha : A.active = univ) :
    NowhereLocallyCompactSpace (Space A S T) := by
  refine ⟨fun K hk ↦ eq_empty_iff_forall_notMem.mpr ?_⟩
  intro x hx
  have ho : Opens (interior K) := open_iff.mp isOpen_interior
  obtain ⟨b, hb, hbd⟩ := dense_iff_inter_open.mp had _ ho.trace ⟨foot x, ho.site _ hx⟩
  obtain ⟨j, hj⟩ := has_tail isOpen_interior (U := interior K) ⟨b, hbd⟩
    (ha.symm ▸ mem_univ _) hb
  exact no_full_row hk (⟨b, hbd⟩, j) fun i ↦ interior_subset (hj j le_rfl i)

/-- A compact piece with interior away from all active sites still has interior. -/
theorem compact_of_inactive
    (h : ∃ K U : Set A.B, IsCompact K ∧ IsOpen U ∧ U.Nonempty ∧ U ⊆ K ∧
      ∀ d : A.D, d.val ∈ U → d ∉ A.active) : ¬NowhereLocallyCompactSpace (Space A S T) := by
  rintro hn
  obtain ⟨K, U, hk, hu, ⟨b, hb⟩, hsub, hi⟩ := h
  have hsubset : (tube U (fun _ ↦ 0) : Set (Space A S T)) ⊆ base '' K := by
    rintro (c | ⟨⟨d, j⟩, i⟩ | s | t) hx
    · exact ⟨c, hsub (base_tube.mp hx), rfl⟩
    · exact (hi d hx.1 hx.2.1).elim
    · exact (show False from hx.2).elim
    · exact (show False from hx.2).elim
  have hm := interior_maximal hsubset (open_tube hu (allowed_const A 0))
    (base_tube.mpr hb)
  rw [hn.out _ (hk.image continuous_base)] at hm
  exact hm

end Space

end TopologyByExample.CoreCube
