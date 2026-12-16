/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidCW
public import TopologyByExample.Theorems.ArcConnectedness
import Mathlib.Topology.DiscreteSubset
import TopologyByExample.Theorems.BinaryCW
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Connected components of the rigid CW complex

Each component is a clopen summand, so it inherits the CW structure and rigidity.
At any point the branches meet its component in disjoint nonempty open subsets.
Choosing one point from each gives a closed discrete subset as large as the point's label.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample

private def splitClopen {X : Type*} [TopologicalSpace X] {C : Set X} (h : IsClopen C) :
    C ⊕ ↥(Cᶜ) ≃ₜ X := by
  classical
  exact (Equiv.Set.sumCompl C).toHomeomorphOfContinuousOpen
    (continuous_subtypeVal.sumElim continuous_subtypeVal)
    (h.isOpen.isOpenMap_subtypeVal.sumElim h.compl.isOpen.isOpenMap_subtypeVal)

/-- A clopen subspace of a CW complex admits a CW structure. -/
theorem CWComplexSpace.of_isClopen {X : Type*} [TopologicalSpace X] [CWComplexSpace X]
    {C : Set X} (h : IsClopen C) : CWComplexSpace C :=
  (CWComplexes.sum_cwComplexSpace_iff.mp
    ((Homeomorph.cwComplexSpace_iff (splitClopen h)).mpr inferInstance)).1

/-- A homeomorphism of a clopen subspace extends by the identity on its complement. -/
theorem RigidSpace.of_isClopen {X : Type*} [TopologicalSpace X] [RigidSpace X]
    {C : Set X} (h : IsClopen C) : RigidSpace C := by
  by_contra hn
  exact PolishSpaces.sum_not_rigid_of_left hn
    ((Homeomorph.rigidSpace_iff (splitClopen h)).mpr inferInstance)

namespace RigidCW.Data

variable (D : Data) (p : D.X)

/-- The component of the point `p` in the rigid CW complex. -/
abbrev Component := ↥(connectedComponent p)

/-- Local connectedness makes each connected component a clopen summand. -/
theorem component_clopen : IsClopen (connectedComponent p) :=
  let := CWComplexes.cw_locallyConnected (X := D.X)
  isClopen_connectedComponent

/-- The component inherits a CW structure. -/
theorem component_cw : CWComplexSpace (D.Component p) :=
  CWComplexSpace.of_isClopen (D.component_clopen p)

/-- The component inherits rigidity. -/
theorem component_rigid : RigidSpace (D.Component p) :=
  RigidSpace.of_isClopen (D.component_clopen p)

/-- The component is nonempty and connected. -/
theorem component_connected : ConnectedSpace (D.Component p) :=
  isConnected_iff_connectedSpace.mp isConnected_connectedComponent

/-- Connected CW complexes are path connected. -/
theorem component_pathConnected : PathConnectedSpace (D.Component p) :=
  let := D.component_cw p
  let := D.component_connected p
  CWComplexes.cw_connected_nonempty_pathConnected

/-- Paths between distinct points in the component contain arcs joining those points. -/
theorem component_injectivelyPathConnected : InjectivelyPathConnectedSpace (D.Component p) :=
  let := D.component_pathConnected p
  injectivelyPathConnectedSpace_of_t2_pathPreconnected

/-- Every CW complex is locally path connected, hence locally injectively path connected. -/
theorem component_locallyInjectivelyPathConnected : LocallyInjectivelyPathConnectedSpace
    (D.Component p) :=
  let := D.component_cw p
  let := CWComplexes.cw_locallyPathConnected (X := D.Component p)
  locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

/-- The inclusion of the open component identifies the neighbourhood filters at `p`. -/
theorem component_not_firstCountable : ¬FirstCountableTopology (D.Component p) := by
  intro h
  apply D.not_firstCountable_at p
  let x : D.Component p := ⟨p, mem_connectedComponent⟩
  have he : map Subtype.val (𝓝 x) = 𝓝 p :=
    (D.component_clopen p).isOpen.isOpenEmbedding_subtypeVal.map_nhds_eq x
  rw [← he]
  infer_instance

private def trace (i : (D.label p).out) : Set (D.Component p) :=
  Subtype.val ⁻¹' D.branch p i

private theorem trace_open (i : (D.label p).out) : IsOpen (D.trace p i) :=
  (D.branch_open p i).preimage continuous_subtypeVal

private theorem trace_nonempty (i : (D.label p).out) : (D.trace p i).Nonempty := by
  obtain ⟨x, hx, hi⟩ := mem_closure_iff.mp (D.mem_closure_branch p i)
    (connectedComponent p) (D.component_clopen p).isOpen mem_connectedComponent
  exact ⟨⟨x, hx⟩, hi⟩

private theorem trace_disjoint :
    Pairwise fun i j ↦ Disjoint (D.trace p i) (D.trace p j) :=
  fun _ _ h ↦ (D.branch_disjoint p h).preimage Subtype.val

/-- Choosing one point from each branch in the component gives a closed discrete
subset whose cardinality is precisely the label of `p`. -/
theorem component_closed_discrete :
    ∃ x : (D.label p).out → D.Component p,
      Injective x ∧ IsClosed (range x) ∧ IsDiscrete (range x) := by
  choose x hx using D.trace_nonempty p
  have unique {i j : (D.label p).out} (h : x j ∈ D.trace p i) : i = j :=
    (D.trace_disjoint p).eq (not_disjoint_iff.mpr ⟨x j, h, hx j⟩)
  refine ⟨x, fun i j he ↦ unique (he ▸ hx i), ?_, ?_⟩
  · have hc := D.branch_selection_closed p injective_id (Subtype.val ∘ x) hx
    rw [range_comp] at hc
    exact IsInducing.subtypeVal.isClosed_iff.mpr
      ⟨_, hc, preimage_image_eq _ Subtype.val_injective⟩
  · apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨i, rfl⟩
    refine ⟨D.trace p i, D.trace_open p i, Set.Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨hx i, mem_range_self i⟩)⟩
    rintro _ ⟨h, j, rfl⟩
    exact congrArg x (unique h).symm

/-- The label of each point bounds the cardinality of its component from below. -/
theorem component_mk_le : D.κ (p.level, p.index) ≤ #(D.Component p) := by
  obtain ⟨_, hi, _, _⟩ := D.component_closed_discrete p
  exact (mk_out (D.label p)).ge.trans (mk_le_of_injective hi)

/-- The disjoint traces of the branches violate the countable chain condition. -/
theorem component_not_ccc :
    ¬∀ S : Set (Set (D.Component p)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  have hi : Injective (D.trace p) := by
    intro i j he
    obtain ⟨x, hx⟩ := D.trace_nonempty p i
    exact (D.trace_disjoint p).eq (not_disjoint_iff.mpr ⟨x, hx, he ▸ hx⟩)
  have hc : (range (D.trace p)).Countable := by
    apply h
    · rintro _ ⟨i, rfl⟩
      exact ⟨D.trace_open p i, D.trace_nonempty p i⟩
    · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hn
      exact D.trace_disjoint p (fun he ↦ hn (congrArg (D.trace p) he))
  let := hc.to_subtype
  exact (D.index_large p).not_ge (mk_le_aleph0_iff.mpr
    (hi.codRestrict (mem_range_self (f := D.trace p))).countable)

/-- The component is nonseparable. -/
theorem component_not_separable : ¬SeparableSpace (D.Component p) :=
  fun _ ↦ D.component_not_ccc p countableChainCondition_of_separableSpace

/-- In a Lindelöf space every closed discrete subset is countable. -/
theorem component_not_lindelof : ¬LindelofSpace (D.Component p) := by
  intro h
  obtain ⟨x, hi, hc, hd⟩ := D.component_closed_discrete p
  let := (hc.isLindelof.countable_of_isDiscrete hd).to_subtype
  exact (D.index_large p).not_ge (mk_le_aleph0_iff.mpr
    (hi.codRestrict (mem_range_self (f := x))).countable)

/-- The continuum lower bound on every label yields an uncountable component. -/
theorem component_uncountable : Uncountable (D.Component p) :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_le
    ((D.lower (p.level, p.index)).trans (D.component_mk_le p)))

/-- Every component contains distinct points. -/
theorem component_nontrivial : Nontrivial (D.Component p) :=
  let := D.component_uncountable p
  inferInstance

/-- A connected locally compact CW complex would be separable. -/
theorem component_not_locallyCompact : ¬LocallyCompactSpace (D.Component p) :=
  let := D.component_cw p
  let := D.component_connected p
  fun _ ↦ D.component_not_separable p CWComplexes.cw_connected_locallyCompact_separable

end RigidCW.Data

end TopologyByExample
