/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OscillatingCategory
public import TopologyByExample.Spaces.OscillatingExtension
public import TopologyByExample.Spaces.OscillatingIsolated
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems

/-!
# Further properties of the oscillating pairs and their isolated extension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OscillatingPairs

/-- A closed copy of the rows is the complement of a countable dense
set of isolated points. -/
theorem extension_structure :
    ∃ i : Space → Extension, IsClosedEmbedding i ∧ (range i)ᶜ.Countable ∧
      Dense (range i)ᶜ ∧ ∀ x ∈ (range i)ᶜ, IsOpen ({x} : Set Extension) := by
  let i : Space → Extension := ArensFortExtension.includeBase sequence
  refine ⟨i, ArensFortExtension.closedEmbedding, ?_⟩
  have he : (range i)ᶜ = ArensFortExtension.dots (range row) sequence := by
    ext x
    rw [ArensFortExtension.mem_dots]
    exact not_congr (ArensFortExtension.mem_base_iff (x := x))
  rw [he]
  exact ⟨ArensFortExtension.countable_dots, ArensFortExtension.dense_dots dense_sequence,
    fun _ h ↦ ArensFortExtension.isolated h⟩

/-- Countable tightness in a weak P-space would make every subset closed. -/
theorem not_tight_of_rows {X : Type*} [TopologicalSpace X] [LindelofSpace X]
    (hs : CountableSetsClosed X) (hu : ¬ Countable X) : ¬ CountablyTightSpace X := by
  intro h
  have : DiscreteTopology X := by
    rw [discreteTopology_iff_forall_isClosed]
    intro A
    apply isClosed_of_closure_subset
    intro x hx
    obtain ⟨C, hc, hC, he⟩ := h.out A x hx
    rw [(hs.out _ hC).closure_eq] at he
    exact hc he
  exact hu countable_of_Lindelof_of_discrete

theorem not_countablyTight : ¬ CountablyTightSpace Space := by
  have : HereditarilyLindelofSpace Space := hereditarilyLindelof
  exact not_tight_of_rows countableSetsClosed uncountable

namespace Extension

theorem dense_isolated : DenseIsolatedPoints Extension := by
  obtain ⟨_, -, -, hd, ho⟩ := extension_structure
  exact hd.mono fun x hx ↦ ho x hx

theorem not_countablyTight : ¬ CountablyTightSpace Extension := by
  intro h
  obtain ⟨_, hi, -⟩ := extension_structure
  exact OscillatingPairs.not_countablyTight
    (CompactHausdorff.countablyTight_of_isEmbedding hi.isEmbedding)

theorem not_extremallyDisconnected : ¬ ExtremallyDisconnected Extension :=
  ArensFortExtension.not_extremallyDisconnected dense_sequence OscillatingPairs.nonempty

end Extension

end TopologyByExample.OscillatingPairs
