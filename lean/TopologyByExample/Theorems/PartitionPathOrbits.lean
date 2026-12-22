/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.PartitionActions
public import TopologyByExample.Theorems.PartitionLarge
public import TopologyByExample.Theorems.PartitionLocal

/-!
# Block sizes allowed by local injective paths

Every nonsingleton block must have size at least the continuum. Up to
the successor of the continuum there are at most three block sizes, so
there are only finitely many homeomorphism orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.PartitionTopologySpace

universe u

variable {Y : Type u} [TopologicalSpace Y] [PartitionTopologySpace Y]

private theorem quotient_discrete : DiscreteTopology (SeparationQuotient Y) := by
  have := regular (X := Y)
  have := alexandrov (X := Y)
  have : T1Space (SeparationQuotient Y) := SeparationQuotient.t1Space_iff.mpr inferInstance
  have : AlexandrovDiscrete (SeparationQuotient Y) := inferInstanceAs
    (AlexandrovDiscrete (Quotient (inseparableSetoid Y)))
  infer_instance

variable [LocallyInjectivelyPathConnectedSpace Y]

/-- Infinitely many orbits require infinitely many cardinalities between
the continuum and the size of the space. -/
theorem room_of_infinite_orbits (ho : ¬ FinitelyManyOrbitsSpace Y) :
    PartitionModels.Room #Y := by
  have := quotient_discrete (Y := Y)
  let p : Y → SeparationQuotient Y := SeparationQuotient.mk
  let m := fun x ↦ #{y // p y = x}
  have h : IndiscreteFibres m p := IndiscreteFibres.quotient Y
  have hi : (range m).Infinite := fun hf ↦ ho (h.partition_orbits.mpr hf)
  let e := (hi.sdiff (finite_singleton 1)).natEmbedding _
  refine ⟨fun n ↦ (e n).val, Subtype.val_injective.comp e.injective, fun n ↦ ?_⟩
  obtain ⟨⟨x, hx⟩, hn⟩ := (e n).property
  change 𝔠 ≤ (e n).val ∧ (e n).val ≤ #Y
  rw [← hx] at hn ⊢
  exact ⟨h.partition_paths.mp inferInstance x hn, h.fibre_le x⟩

/-- At most three sizes occur if the space has cardinality at most the successor
of the continuum. -/
theorem finite_orbits_of_local_paths_succ (hk : #Y ≤ Order.succ 𝔠) :
    FinitelyManyOrbitsSpace Y := by
  have := quotient_discrete (Y := Y)
  have h := IndiscreteFibres.quotient Y
  apply h.partition_orbits.mpr
  refine (((finite_singleton (Order.succ 𝔠)).insert 𝔠).insert 1).subset ?_
  rintro _ ⟨x, rfl⟩
  rw [mem_insert_iff, mem_insert_iff, mem_singleton_iff]
  refine or_iff_not_imp_left.mpr fun hx ↦ ?_
  rcases (h.partition_paths.mp inferInstance x hx).eq_or_lt with he | hl
  · exact Or.inl he.symm
  exact Or.inr (((h.fibre_le x).trans hk).antisymm (Order.succ_le_of_lt hl))

/-- Local injective paths give finitely many orbits at size at most the continuum. -/
theorem finite_orbits_of_local_paths (hk : #Y ≤ 𝔠) : FinitelyManyOrbitsSpace Y :=
  finite_orbits_of_local_paths_succ (hk.trans (Order.le_succ _))

/-- Under GCH this finiteness extends to the power set of the continuum. -/
theorem finite_orbits_of_local_paths_gch (hgch : Cardinals.GCH.{u}) (hk : #Y ≤ 2 ^ 𝔠) :
    FinitelyManyOrbitsSpace Y :=
  finite_orbits_of_local_paths_succ (hk.trans_eq (hgch 𝔠 aleph0_le_continuum))

end TopologyByExample.PartitionTopologySpace
