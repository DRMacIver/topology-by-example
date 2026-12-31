/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Character

/-!
# Countable π-character and countable π-weight on the row construction

For pointwise cutoffs a countable local π-base rules out a region in which every open
set sees infinitely many active sites. Thus one can always shrink to a base open meeting
only finitely many active sites. A single cutoff then suffices on that open set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube.Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

private theorem finite_tube {U : Set (Space A S T)} (hu : IsOpen U) {V : Set A.B}
    (hV : V ⊆ base ⁻¹' U) (hf : {d : A.D | d.val ∈ V ∧ d ∈ A.active}.Finite) :
    ∃ n : ℕ, tube V (fun _ ↦ n) ⊆ U := by
  let D := {d : A.D | d.val ∈ V ∧ d ∈ A.active}
  have : Finite D := hf.to_subtype
  choose f hh using fun d : D ↦ has_tail hu d.val d.property.2 (hV d.property.1)
  obtain ⟨n, hn⟩ := (finite_range f).bddAbove
  refine ⟨n, ?_⟩
  rintro (c | ⟨⟨d, j⟩, i⟩ | s | t) hx
  · exact hV (base_tube.mp hx)
  · obtain ⟨hd, ha, hj⟩ := row_tube.mp hx
    let a : D := ⟨d, hd, ha⟩
    exact hh a j ((hn (mem_range_self a)).trans hj) i
  · exact (show False from hx.2).elim
  · exact (show False from hx.2).elim

/-- On a second countable base these two countability tests coincide for arbitrary
sites, active sets, cutoffs and attachments. -/
theorem pi_weight_iff_character [SecondCountableTopology A.B] :
    CountablePiWeight (Space A S T) ↔ CountablePiCharacter (Space A S T) := by
  refine ⟨fun _ ↦ CountablePiWeight.character, fun h ↦ ?_⟩
  by_cases ha : A.uniform = true
  · exact pi_weight ha
  refine ⟨basic A S T, ⟨fun _ ↦ basic_open, fun U hu hU ↦ ?_⟩, countable_range _⟩
  obtain ⟨x, hx⟩ := hU
  have hv := (open_iff.mp hu).trace
  have hn : (base ⁻¹' U).Nonempty := ⟨foot x, (open_iff.mp hu).site x hx⟩
  have he : ∃ V : Set A.B, IsOpen V ∧ V.Nonempty ∧ V ⊆ base ⁻¹' U ∧
      {d : A.D | d.val ∈ V ∧ d ∈ A.active}.Finite := by
    by_contra! H
    exact no_pi_character (Bool.eq_false_iff.mpr ha)
      ⟨_, hv, hn, fun V ho hne hs ↦ H V ho hne hs⟩ h
  obtain ⟨V, ho, ⟨b, hb⟩, hs, hf⟩ := he
  obtain ⟨n, ht⟩ := finite_tube hu hs hf
  obtain ⟨W, hw, _, hsub⟩ := (isBasis_countableBasis A.B).exists_subset_of_mem_open hb ho
  exact ⟨_, ⟨(⟨W, hw⟩, n), rfl⟩, (tube_mono hsub le_rfl).trans ht⟩

end TopologyByExample.CoreCube.Space
