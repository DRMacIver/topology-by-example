/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ForkTools
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.SmallClasses
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Nonempty finite subsets of an anticompact space

Let `E` be a space. Give the set of nonempty finite subsets of `E` the topology with basic open
sets `box U`, the finite sets contained in the open set `U`.

* Every `box U` with `U` nonempty is contractible: fix `e ∈ U` and move `s` through `s ∪ {e}` to
  `{e}`. The space is therefore locally contractible.
* The union of a compact set of finite subsets is compact in `E`. If the compact subsets of `E` are
  finite, the same holds for the space of finite subsets.
* If `E` is not a Baire space, neither is the space of finite subsets.

For a countable set with a free ultrafilter as its nonempty open sets this gives a countable,
anticompact, locally contractible space that is not a Baire space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.FiniteSubsetsNonBaire

/-- The nonempty finite subsets of a space. -/
def Fin (E : Type*) : Type _ := {s : Finset E // s.Nonempty}

variable {E : Type*} [TopologicalSpace E]

omit [TopologicalSpace E] in
/-- The finite subsets contained in a given set. -/
def box (U : Set E) : Set (Fin E) := {s | (s.val : Set E) ⊆ U}

instance : TopologicalSpace (Fin E) where
  IsOpen W := ∀ s ∈ W, ∃ U, IsOpen U ∧ s ∈ box U ∧ box U ⊆ W
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, subset_univ _, subset_univ _⟩
  isOpen_inter := by
    rintro A B hA hB s ⟨hsA, hsB⟩
    obtain ⟨U, hU, hsU, hUA⟩ := hA s hsA
    obtain ⟨V, hV, hsV, hVB⟩ := hB s hsB
    exact ⟨U ∩ V, hU.inter hV, subset_inter hsU hsV,
      fun t ht ↦ ⟨hUA (ht.trans inter_subset_left), hVB (ht.trans inter_subset_right)⟩⟩
  isOpen_sUnion := by
    rintro S hS s ⟨A, hA, hs⟩
    obtain ⟨U, hU, hsU, hUA⟩ := hS A hA s hs
    exact ⟨U, hU, hsU, hUA.trans (subset_sUnion_of_mem hA)⟩

/-- The defining description of open sets. -/
theorem isOpen_iff {W : Set (Fin E)} :
    IsOpen W ↔ ∀ s ∈ W, ∃ U, IsOpen U ∧ s ∈ box U ∧ box U ⊆ W :=
  Iff.rfl

/-- The finite subsets of an open set form an open set. -/
theorem isOpen_box {U : Set E} (hU : IsOpen U) : IsOpen (box U) :=
  isOpen_iff.mpr fun _ hs ↦ ⟨U, hU, hs, Subset.rfl⟩

/-- The set with a single element. -/
def single (e : E) : Fin E := ⟨{e}, Finset.singleton_nonempty e⟩

omit [TopologicalSpace E] in
/-- A singleton lies in a box when its element lies in the set. -/
theorem single_mem_box {e : E} {U : Set E} : single e ∈ box U ↔ e ∈ U := by
  change ((({e} : Finset E) : Set E) ⊆ U) ↔ e ∈ U
  rw [Finset.coe_singleton, singleton_subset_iff]

/-- A subset of a finite set lies in all neighbourhoods of that set. -/
theorem specializes_of_subset {s t : Fin E} (h : s.val ⊆ t.val) : s ⤳ t := by
  refine specializes_iff_forall_open.mpr fun W hW ht ↦ ?_
  obtain ⟨U, -, htU, hUW⟩ := isOpen_iff.mp hW t ht
  exact hUW ((Finset.coe_subset.mpr h).trans htU)

/-- Compact sets of finite subsets are finite if the compact subsets of the space are. -/
instance [AnticompactSpace E] : AnticompactSpace (Fin E) where
  finite_of_isCompact K hK := by
    have hc : IsCompact (⋃ s ∈ K, (s.val : Set E)) := by
      refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
      classical
      obtain ⟨F, hF⟩ := hK.elim_finite_subcover
        (fun J : Finset ι ↦ box (⋃ i ∈ J, U i))
        (fun J ↦ isOpen_box (isOpen_biUnion fun i _ ↦ hU i)) fun s hs ↦ by
          have hsU : (s.val : Set E) ⊆ ⋃ i, U i := (subset_biUnion_of_mem hs).trans hcov
          obtain ⟨J, hJ⟩ := s.val.finite_toSet.isCompact.elim_finite_subcover U hU hsU
          exact mem_iUnion.mpr ⟨J, hJ⟩
      refine ⟨F.biUnion id, iUnion₂_subset fun s hs ↦ ?_⟩
      obtain ⟨J, hJF, hsJ⟩ := mem_iUnion₂.mp (hF hs)
      refine (show (s.val : Set E) ⊆ _ from hsJ).trans (iUnion₂_subset fun i hi ↦ ?_)
      exact subset_biUnion_of_mem (u := fun i ↦ U i)
        (show i ∈ F.biUnion id from Finset.mem_biUnion.mpr ⟨J, hJF, hi⟩)
    have hf := AnticompactSpace.finite_of_isCompact _ hc
    refine Finite.of_finite_image (f := fun s : Fin E ↦ s.val)
      ((Finset.finite_toSet hf.toFinset.powerset).subset ?_) Subtype.val_injective.injOn
    rintro _ ⟨s, hs, rfl⟩
    refine Finset.mem_coe.mpr (Finset.mem_powerset.mpr fun x hx ↦ ?_)
    exact hf.mem_toFinset.mpr (mem_iUnion₂.mpr ⟨s, hs, hx⟩)

/-- If the space of finite subsets is a Baire space, so is the space itself. -/
theorem baireSpace_of_fin [BaireSpace (Fin E)] : BaireSpace E := by
  refine ⟨fun D hDo hDd ↦ dense_iff_inter_open.mpr ?_⟩
  rintro U hU ⟨x, hx⟩
  have hd := dense_iInter_of_isOpen_nat (fun n ↦ isOpen_box (hDo n)) fun n ↦ by
    refine dense_iff_inter_open.mpr ?_
    rintro W hW ⟨s, hs⟩
    obtain ⟨V, hV, hsV, hVW⟩ := isOpen_iff.mp hW s hs
    obtain ⟨y, hy⟩ := s.property
    obtain ⟨z, hzV, hzD⟩ := (hDd n).inter_open_nonempty V hV ⟨y, hsV hy⟩
    exact ⟨single z, hVW (single_mem_box.mpr hzV), single_mem_box.mpr hzD⟩
  obtain ⟨s, hsU, hsD⟩ := hd.inter_open_nonempty (box U) (isOpen_box hU)
    ⟨single x, single_mem_box.mpr hx⟩
  obtain ⟨y, hy⟩ := s.property
  exact ⟨y, hsU hy, mem_iInter.mpr fun n ↦ mem_iInter.mp hsD n hy⟩

/-- The finite subsets of a nonempty open set form a contractible space. -/
theorem contractibleSpace_box {U : Set E} {e : E} (he : e ∈ U) : ContractibleSpace (box U) := by
  classical
  let r : box U → box U := fun s ↦ ⟨⟨insert e s.val.val, Finset.insert_nonempty _ _⟩, by
    change ((insert e s.val.val : Finset E) : Set E) ⊆ U
    rw [Finset.coe_insert]
    exact insert_subset he s.property⟩
  have hr : Continuous r := by
    refine Continuous.subtype_mk (continuous_def.mpr fun W hW ↦ ?_) _
    refine isOpen_iff_forall_mem_open.mpr fun s hs ↦ ?_
    obtain ⟨V, hV, hsV, hVW⟩ := isOpen_iff.mp hW _ hs
    have hsV' : insert e (s.val.val : Set E) ⊆ V := by
      rw [← Finset.coe_insert]
      exact hsV
    refine ⟨Subtype.val ⁻¹' box V, fun t ht ↦ hVW ?_,
      (isOpen_box hV).preimage continuous_subtypeVal, (subset_insert _ _).trans hsV'⟩
    change ((insert e t.val.val : Finset E) : Set E) ⊆ V
    rw [Finset.coe_insert]
    exact insert_subset (hsV' (mem_insert _ _)) ht
  refine contractibleSpace_of_common_specialization
    ⟨single e, single_mem_box.mpr he⟩ r hr (fun s ↦ ?_) fun s ↦ ?_
  · exact IsInducing.subtypeVal.specializes_iff.mp
      (specializes_of_subset (Finset.subset_insert e s.val.val))
  · exact IsInducing.subtypeVal.specializes_iff.mp (specializes_of_subset
      (Finset.singleton_subset_iff.mpr (Finset.mem_insert_self e s.val.val)))

/-- The space of finite subsets has a basis of contractible open sets. -/
theorem localContractible : LocalHomotopy.LocalContractible (Fin E) := by
  intro s N hN
  obtain ⟨W, hWN, hW, hs⟩ := mem_nhds_iff.mp hN
  obtain ⟨U, hU, hsU, hUW⟩ := isOpen_iff.mp hW s hs
  obtain ⟨e, he⟩ := s.property
  exact ⟨box U, (isOpen_box hU).mem_nhds hsU, isOpen_box hU, hUW.trans hWN,
    contractibleSpace_box (hsU he)⟩

/-- Closed sets contain the finite sets that include a member, so nonempty closed sets meet. -/
instance : UltraconnectedSpace (Fin E) := by
  classical
  refine ⟨fun s t ↦ ⟨⟨s.val ∪ t.val, s.property.mono Finset.subset_union_left⟩, ?_, ?_⟩⟩
  · exact (specializes_of_subset Finset.subset_union_left).mem_closure
  · exact (specializes_of_subset Finset.subset_union_right).mem_closure

/-! ### The countable example -/

/-- The natural numbers with the sets in a free ultrafilter as nonempty open sets. -/
abbrev Base : Type := UltrafilterTopology (hyperfilter ℕ)

/-- The base space is not a Baire space. -/
theorem not_baireSpace_base : ¬ BaireSpace Base := by
  intro _
  have := UltrafilterTopology.t1Space_hyperfilter
  have hd (x : Base) : Dense ({x}ᶜ : Set Base) := by
    refine dense_compl_singleton_iff_not_open.mpr fun hx ↦ ?_
    exact UltrafilterTopology.notMem_filter_of_finite hyperfilter_le_cofinite (finite_singleton x)
      (UltrafilterTopology.mem_filter_of_isOpen hx (singleton_nonempty x))
  have := dense_iInter_of_isOpen (fun x : Base ↦ isOpen_compl_singleton (x := x)) hd
  obtain ⟨y, hy⟩ := this.nonempty_iff.mpr ⟨(UltrafilterTopology.equivNat _).symm 0⟩
  exact mem_iInter.mp hy y rfl

/-- The nonempty finite subsets of the base space. -/
abbrev Example : Type := Fin Base

instance : Countable Example :=
  inferInstanceAs (Countable {s : Finset Base // s.Nonempty})

instance : AnticompactSpace Example :=
  have := UltrafilterTopology.anticompactSpace_hyperfilter
  inferInstance

/-- The example is not a Baire space. -/
theorem not_baireSpace : ¬ BaireSpace Example := fun _ ↦ not_baireSpace_base baireSpace_of_fin

/-- An anticompact, countable, locally contractible space need not be a Baire space. Countability
gives separability and countable tightness, and the empty set is a totally disconnected
complement of a countable set. -/
theorem exists_anticompact_countable_localContractible_not_baire :
    ∃ (X : Type) (_ : TopologicalSpace X), AnticompactSpace X ∧ Countable X ∧
      LocalHomotopy.LocalContractible X ∧ LocallyContractibleSpace X ∧
      LocalHomotopy.LocalSimple X ∧ LocalHomotopy.LCOne X ∧ LocallyPathConnectedSpace X ∧
      SeparableSpace X ∧ UltraconnectedSpace X ∧ NormalSpace X ∧ LocallyConnectedSpace X ∧
      CountablyTightSpace X ∧ HasCountableDispersionSet X ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable) ∧ ¬ BaireSpace X := by
  have hc := localContractible (E := Base)
  have hs := LocalHomotopy.simple_of_local hc
  have h₁ := LocalHomotopy.one_of_simple hs
  exact ⟨Example, inferInstance, inferInstance, inferInstance, hc, LocalHomotopy.lc_of_local hc,
    hs, h₁, LocalHomotopy.local_of_one h₁, inferInstance, inferInstance, inferInstance,
    have := LocalHomotopy.local_of_one h₁; inferInstance,
    ⟨fun A _ hx ↦ ⟨A, Subset.rfl, A.to_countable, hx⟩⟩,
    ⟨univ, countable_univ, by simp [isTotallyDisconnected_empty]⟩,
    fun S hS hd ↦ hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) fun s hs ↦ (hS s hs).2,
    not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.FiniteSubsetsNonBaire
