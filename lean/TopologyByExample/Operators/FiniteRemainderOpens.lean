/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenSetCount
public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.LindelofExtension
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Operators.TwoOpenPoints
public import TopologyByExample.Theorems.VolterraSpaces

/-!
# Countable topologies and finite extensions

An open set is determined by its trace and its intersection with the finite
remainder. The two isolated points above a space also ensure the almost P property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A finite remainder does not affect countability of the topology. -/
theorem CountablyManyOpenSets.finite_remainder {f : X → Y} (hf : IsInducing f)
    (he : (range f)ᶜ.Finite) : CountablyManyOpenSets Y ↔ CountablyManyOpenSets X := by
  let g : Opens Y → Opens X := fun U ↦ ⟨_, U.isOpen.preimage hf.continuous⟩
  constructor
  · intro h
    refine Function.Surjective.countable (f := g) fun U ↦ ?_
    obtain ⟨V, hv, heq⟩ := hf.isOpen_iff.mp U.isOpen
    exact ⟨⟨V, hv⟩, SetLike.coe_injective heq⟩
  · intro h
    have := he.to_subtype
    let k : Opens Y → Opens X × Set ↥((range f)ᶜ : Set Y) :=
      fun U ↦ (g U, {z | (z : Y) ∈ U})
    refine Function.Injective.countable (f := k) fun U V huv ↦ ?_
    ext y
    by_cases hy : y ∈ range f
    · obtain ⟨x, rfl⟩ := hy
      exact SetLike.ext_iff.mp (congrArg Prod.fst huv) x
    exact Set.ext_iff.mp (congrArg Prod.snd huv) ⟨y, hy⟩

/-- The closed extension has a countable topology precisely when the original space does. -/
theorem ClosedExtension.countableOpens_iff :
    CountablyManyOpenSets (ClosedExtension X) ↔ CountablyManyOpenSets X := by
  apply CountablyManyOpenSets.finite_remainder ClosedExtension.isEmbedding_some.isInducing
  rw [ClosedExtension.range_some, compl_compl]
  exact finite_singleton _

/-- The open extension has a countable topology precisely when the original space does. -/
theorem OpenExtension.countableOpens_iff :
    CountablyManyOpenSets (OpenExtension X) ↔ CountablyManyOpenSets X := by
  apply CountablyManyOpenSets.finite_remainder OpenExtension.isOpenEmbedding_some.isInducing
  rw [OpenExtension.range_some, compl_compl]
  exact finite_singleton _

/-- Adjoining a Lindelöf point preserves and reflects countability of the topology. -/
theorem LindelofExtension.countableOpens_iff :
    CountablyManyOpenSets (LindelofExtension X) ↔ CountablyManyOpenSets X := by
  apply CountablyManyOpenSets.finite_remainder LindelofExtension.isOpenEmbedding_point.isInducing
  rw [LindelofExtension.range_point, compl_compl]
  exact finite_singleton _

/-- Adjoining a cofinite point preserves and reflects countability of the topology. -/
theorem CofinitePoint.countableOpens_iff :
    CountablyManyOpenSets (CofinitePoint X) ↔ CountablyManyOpenSets X := by
  apply CountablyManyOpenSets.finite_remainder CofinitePoint.openEmbedding.isInducing
  refine (finite_singleton CofinitePoint.point).subset ?_
  rintro (⟨⟩ | x) h
  · rfl
  exact (h (mem_range_self x)).elim

namespace TwoOpenPoints

/-- Adjoining two isolated points preserves and reflects countability of the topology. -/
theorem countableOpens_iff :
    CountablyManyOpenSets (TwoOpenPoints X) ↔ CountablyManyOpenSets X := by
  apply CountablyManyOpenSets.finite_remainder isClosedEmbedding_old.isInducing
  refine (finite_range tip).subset ?_
  rintro (x | b) h
  · exact (h (mem_range_self x)).elim
  · exact mem_range_self b

/-- Every nonempty Gδ set contains an isolated tip. -/
theorem almostP : AlmostPSpace (TwoOpenPoints X) := by
  intro A ha hn
  obtain ⟨U, ho, rfl⟩ := ha.eq_iInter_nat
  have hm : ∃ b, tip b ∈ ⋂ n, U n := by
    obtain ⟨x, hx⟩ := hn
    cases x with
    | old x => exact ⟨false, mem_iInter.mpr fun n ↦ (ho n).2 x (mem_iInter.mp hx n) false⟩
    | tip b => exact ⟨b, hx⟩
  obtain ⟨b, hb⟩ := hm
  exact ⟨_, interior_maximal (singleton_subset_iff.mpr hb) (isOpen_tip b) (mem_singleton _)⟩

end TwoOpenPoints

end TopologyByExample
