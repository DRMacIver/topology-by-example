/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCharacter
public import Mathlib.Topology.Order
public import Mathlib.Topology.Separation.Regular

/-!
# Refining a topology by principal initial sets

A reflexive transitive relation gives a refinement whose local bases are the
old local bases intersected with the principal initial set of the point.
Closed relations preserve regularity and zero-dimensionality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrderRefinement

universe u
variable {X : Type u} [t : TopologicalSpace X] (R : X → X → Prop)

/-- The principal initial set of a point for a reflexive relation. -/
def initial (x : X) : Set X := {y | R y x}

/-- The topology obtained by adjoining all principal initial sets. -/
@[instance_reducible] def topology : TopologicalSpace X := t ⊓ generateFrom (range (initial R))

/-- The refinement is finer than the original topology. -/
theorem topology_le : topology R ≤ t := inf_le_left

/-- Every original open set remains open. -/
theorem isOpen_of_isOpen {U : Set X} (hU : IsOpen U) :
    @IsOpen X (topology R) U :=
  TopologicalSpace.le_def.mp (topology_le R) U hU

/-- Every original closed set remains closed. -/
theorem isClosed_of_isClosed {U : Set X} (hU : IsClosed U) :
    @IsClosed X (topology R) U := by
  exact (@isOpen_compl_iff X U (topology R)).mp
    (isOpen_of_isOpen R hU.isOpen_compl)

/-- Principal initial sets are open in the refined topology. -/
theorem isOpen_initial (x : X) : @IsOpen X (topology R) (initial R x) :=
  TopologicalSpace.le_def.mp inf_le_right _
    (isOpen_generateFrom_of_mem (mem_range_self x))

/-- For a preorder, the refined neighbourhood filter is the trace on the initial set. -/
theorem nhds_eq (hrefl : ∀ x, R x x) (htrans : ∀ ⦃x y z⦄, R x y → R y z → R x z) (x : X) :
    @nhds X (topology R) x = 𝓝 x ⊓ 𝓟 (initial R x) := by
  rw [topology, nhds_inf, nhds_generateFrom]
  congr 1
  apply le_antisymm
  · exact iInf₂_le _ ⟨hrefl x, mem_range_self x⟩
  · refine le_iInf₂ fun U hU => ?_
    obtain ⟨y, rfl⟩ := hU.2
    exact principal_mono.mpr fun z hz => htrans hz hU.1

/-- Every refined neighbourhood contains the initial trace of an old neighbourhood. -/
theorem exists_nhds_trace (hrefl : ∀ x, R x x) (htrans : ∀ ⦃x y z⦄, R x y → R y z → R x z)
    {x : X} {U : Set X} (hU : U ∈ @nhds X (topology R) x) :
    ∃ V ∈ 𝓝 x, V ∩ initial R x ⊆ U := by
  rw [nhds_eq R hrefl htrans, mem_inf_principal] at hU
  exact ⟨_, hU, fun _ hz => hz.1 hz.2⟩

/-- Intersecting an original local base with the initial set gives a refined local base. -/
theorem isLocalBase_image (hrefl : ∀ x, R x x) (htrans : ∀ ⦃x y z⦄, R x y → R y z → R x z)
    {x : X} {B : Set (Set X)} (hB : CardinalFunctions.IsLocalBase x B) :
    @CardinalFunctions.IsLocalBase X (topology R) x
      ((fun U => U ∩ initial R x) '' B) := by
  refine @CardinalFunctions.IsLocalBase.mk X (topology R) x _ ?_ ?_
  · rintro U ⟨V, hV, rfl⟩
    rw [nhds_eq R hrefl htrans]
    exact mem_inf_of_inter (hB.mem_nhds V hV) (mem_principal_self _) Subset.rfl
  · intro U hU
    obtain ⟨V, hV, hVU⟩ := exists_nhds_trace R hrefl htrans hU
    obtain ⟨W, hW, hWV⟩ := hB.cofinal V hV
    exact ⟨W ∩ initial R x, mem_image_of_mem _ hW,
      (inter_subset_inter_left _ hWV).trans hVU⟩

/-- Adjoining the initial sets of a preorder does not increase any local character. -/
theorem localCharacter_le (hrefl : ∀ x, R x x) (htrans : ∀ ⦃x y z⦄, R x y → R y z → R x z) (x : X) :
    @CardinalFunctions.localCharacter X (topology R) x ≤
      CardinalFunctions.localCharacter x := by
  obtain ⟨B, hB, hcard⟩ := CardinalFunctions.exists_localBase_cardinal_eq x
  exact ((@CardinalFunctions.IsLocalBase.localCharacter_le X (topology R) x _
    (isLocalBase_image R hrefl htrans hB)).trans mk_image_le).trans_eq hcard

/-- Adjoining the initial sets of a preorder does not increase the character of the space. -/
theorem character_le (hrefl : ∀ x, R x x) (htrans : ∀ ⦃x y z⦄, R x y → R y z → R x z) :
    @CardinalFunctions.character X (topology R) ≤ CardinalFunctions.character X := by
  apply ciSup_le'
  intro x
  exact (localCharacter_le R hrefl htrans x).trans
    (CardinalFunctions.localCharacter_le_character x)

/-- Refining a Hausdorff topology preserves the Hausdorff property. -/
theorem t2Space [T2Space X] : @T2Space X (topology R) :=
  t2Space_antitone (topology_le R) inferInstance

variable (hclosed : IsClosed {p : X × X | R p.1 p.2})
include hclosed

/-- A closed relation has closed principal initial sets in the original topology. -/
theorem isClosed_initial (x : X) : IsClosed (initial R x) :=
  hclosed.preimage (continuous_id.prodMk continuous_const)

/-- For a closed relation every adjoined initial set is clopen. -/
theorem isClopen_initial (x : X) : @IsClopen X (topology R) (initial R x) :=
  ⟨isClosed_of_isClosed R (isClosed_initial R hclosed x), isOpen_initial R x⟩

/-- The refined closure of an initial trace lies in the old closure intersected with that trace. -/
theorem closure_inter_subset (U : Set X) (x : X) :
    @closure X (topology R) (U ∩ initial R x) ⊆ closure U ∩ initial R x := by
  apply @closure_minimal X (topology R)
  · exact inter_subset_inter_left _ subset_closure
  · exact @IsClosed.inter X _ _ (topology R)
      (isClosed_of_isClosed R isClosed_closure) (isClopen_initial R hclosed x).1

/-- Refinement by a closed preorder preserves regularity. -/
theorem regularSpace [RegularSpace X] (hrefl : ∀ x, R x x)
    (htrans : ∀ ⦃x y z⦄, R x y → R y z → R x z) :
    @RegularSpace X (topology R) := by
  apply @RegularSpace.of_exists_mem_nhds_isClosed_subset X (topology R)
  intro x U hU
  obtain ⟨V, hV, hVU⟩ := exists_nhds_trace R hrefl htrans hU
  obtain ⟨K, hK, hKc, hKV⟩ := exists_mem_nhds_isClosed_subset hV
  refine ⟨K ∩ initial R x, ?_, ?_, (inter_subset_inter_left _ hKV).trans hVU⟩
  · rw [nhds_eq R hrefl htrans]
    exact mem_inf_of_inter hK (mem_principal_self _) Subset.rfl
  · exact @IsClosed.inter X _ _ (topology R)
      (isClosed_of_isClosed R hKc) (isClopen_initial R hclosed x).1

/-- Refinement by a closed preorder preserves zero-dimensionality. -/
theorem zeroDimensionalSpace [ZeroDimensionalSpace X]
    (hrefl : ∀ x, R x x) (htrans : ∀ ⦃x y z⦄, R x y → R y z → R x z) :
    @ZeroDimensionalSpace X (topology R) := by
  rw [@zeroDimensionalSpace_iff_nhds_hasBasis_isClopen X (topology R)]
  intro x
  constructor
  intro U
  constructor
  · intro hU
    obtain ⟨V, hV, hVU⟩ := exists_nhds_trace R hrefl htrans hU
    obtain ⟨K, ⟨hK, hxK⟩, hKV⟩ :=
      (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp inferInstance x).mem_iff.mp hV
    refine ⟨K ∩ initial R x, ⟨?_, ⟨hxK, hrefl x⟩⟩,
      (inter_subset_inter_left _ hKV).trans hVU⟩
    exact @IsClopen.inter X (topology R) _ _
      ⟨isClosed_of_isClosed R hK.isClosed, isOpen_of_isOpen R hK.isOpen⟩
      (isClopen_initial R hclosed x)
  · rintro ⟨V, ⟨hV, hxV⟩, hVU⟩
    exact mem_of_superset (@IsOpen.mem_nhds X (topology R) x V hV.2 hxV) hVU

end TopologyByExample.OrderRefinement
