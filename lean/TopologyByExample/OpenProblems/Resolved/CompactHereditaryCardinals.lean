/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.Axioms.Independence.Diamond
import all TopologyByExample.OpenProblems.Resolved.DiamondCompanions
import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
import TopologyByExample.Spaces.CompactSuslinInterval

/-!
# Opposite inequalities between hereditary density and hereditary Lindelöf degree

Under diamond a compact Suslin interval and the compact S-space constructed from CH
witness the two strict inequalities in TBE-OP-0519. For the countable upper bounds we
use Evgenii Pavlov's lemmas in DiamondCompanions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CompactHereditaryCardinals

open Resolved.DiamondCompanions SuslinProductCone OrdinalCombinatorics

variable {X : Type} [TopologicalSpace X]

/-- Countable hereditary density is equivalent to hereditary separability. -/
public theorem topHereditaryDensity_le_aleph0_iff :
    topHereditaryDensity X ≤ ℵ₀ ↔ HereditarilySeparableSpace X := by
  refine ⟨fun h ↦ ⟨fun Y ↦ ?_⟩, fun _ ↦ hereditary_density⟩
  have hY : topDensity Y ≤ ℵ₀ := (le_ciSup bddAbove_of_small Y).trans h
  let sizes := {κ : Cardinal.{0} | ∃ D : Set Y, Dense D ∧ #D = κ}
  have hmin : topDensity Y ∈ sizes := csInf_mem (s := sizes) ⟨_, univ, dense_univ, rfl⟩
  obtain ⟨D, hd, he⟩ := hmin
  exact ⟨⟨D, le_aleph0_iff_set_countable.mp (he.trans_le hY), hd⟩⟩

private theorem lindelof_of_degree_le (h : topLindelofDegree X ≤ ℵ₀) : LindelofSpace X := by
  let bounds := {κ : Cardinal.{0} | ∀ U : Set (Set X), (∀ V ∈ U, IsOpen V) → ⋃₀ U = Set.univ →
    ∃ W ⊆ U, #W ≤ κ ∧ ⋃₀ W = Set.univ}
  have hb : bounds.Nonempty :=
    ⟨#(Set X), fun U _ hu ↦ ⟨U, subset_rfl, mk_set_le U, hu⟩⟩
  have hmin : topLindelofDegree X ∈ bounds := csInf_mem hb
  refine ⟨isLindelof_of_countable_subcover ?_⟩
  intro ι U ho hu
  obtain ⟨W, hw, hc, he⟩ := hmin (range U) (forall_mem_range.mpr ho)
    (by rw [sUnion_range]; exact univ_subset_iff.mp hu)
  have : Countable W := le_aleph0_iff_set_countable.mp (hc.trans h)
  choose f hf using fun V : W ↦ hw V.property
  refine ⟨range f, countable_range f, fun x _ ↦ ?_⟩
  obtain ⟨V, hv, hx⟩ := mem_sUnion.mp (he.symm ▸ mem_univ x : x ∈ ⋃₀ W)
  exact mem_iUnion₂.mpr ⟨_, mem_range_self (f := f) ⟨V, hv⟩, by rw [hf]; exact hx⟩

/-- Countable hereditary Lindelöf degree is equivalent to hereditary Lindelöfness. -/
public theorem topHereditaryLindelof_le_aleph0_iff :
    topHereditaryLindelof X ≤ ℵ₀ ↔ HereditarilyLindelofSpace X := by
  refine ⟨fun h ↦ ⟨fun Y _ ↦ ?_⟩, fun _ ↦ hereditary_lindelof⟩
  exact isLindelof_iff_lindelofSpace.mpr
    (lindelof_of_degree_le ((le_ciSup bddAbove_of_small Y).trans h))

/-- TBE-OP-0519 holds under diamond, with the smaller invariant countable in both examples. -/
public theorem op0519 (h : Diamond) :
    CardinalInvariantsAndPartitions.TodorcevicCompactHdGtHlAndHlGtHdZfc := by
  let ht := SetTheory.existsBinarySouslinTree_of_diamond h
  let hc := SetTheory.ch_of_diamond h
  refine ⟨⟨Interval ht, inferInstance, inferInstance, inferInstance, ?_⟩,
    ⟨CHCompactSSpace.Space hc, inferInstance, CHCompactSSpace.compactSpace,
      CHCompactSSpace.t2Space, ?_⟩⟩
  · have : HereditarilyLindelofSpace (Interval ht) :=
      hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
    refine lt_of_le_of_lt hereditary_lindelof (lt_of_not_ge fun hd ↦ ?_)
    have := topHereditaryDensity_le_aleph0_iff.mp hd
    exact interval_not_separable ht CompactHausdorff.hereditarilySeparable_separable
  · have : HereditarilySeparableSpace (CHCompactSSpace.Space hc) :=
      CHCompactSSpace.hereditarilySeparableSpace
    refine lt_of_le_of_lt hereditary_density (lt_of_not_ge fun hl ↦ ?_)
    exact CHCompactSSpace.not_hereditarilyLindelofSpace
      (topHereditaryLindelof_le_aleph0_iff.mp hl)

end TopologyByExample.OpenProblems.Solutions.CompactHereditaryCardinals
