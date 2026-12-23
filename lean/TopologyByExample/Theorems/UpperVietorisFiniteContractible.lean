/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ForkTools
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.UpperVietorisFiniteBasis
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Compact sets, contractions and category in the finite upper Vietoris hyperspace

* The union of a compact set of finite subsets of `X` is compact. If the compact subsets of `X`
  are finite, the same holds for the hyperspace.
* Every nonempty box is contractible: fix a point `e` of the open set and move `A` through
  `A ∪ {e}` to `{e}`. The hyperspace is therefore locally contractible.
* If the hyperspace is a Baire space, so is `X`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FiniteUpper

variable {X : Type*} [TopologicalSpace X]

/-- Compact sets of finite subsets are finite if the compact subsets of the space are. -/
instance anticompactSpace [AnticompactSpace X] : AnticompactSpace (FiniteUpper X) where
  finite_of_isCompact K hK := by
    have hc : IsCompact (⋃ s ∈ K, (s.val : Set X)) := by
      refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
      classical
      obtain ⟨F, hF⟩ := hK.elim_finite_subcover
        (fun J : Finset ι ↦ box (⋃ i ∈ J, U i))
        (fun J ↦ open_box (isOpen_biUnion fun i _ ↦ hU i)) fun s hs ↦ by
          have hsU : (s.val : Set X) ⊆ ⋃ i, U i := (subset_biUnion_of_mem hs).trans hcov
          obtain ⟨J, hJ⟩ := s.val.finite_toSet.isCompact.elim_finite_subcover U hU hsU
          exact mem_iUnion.mpr ⟨J, hJ⟩
      refine ⟨F.biUnion id, iUnion₂_subset fun s hs ↦ ?_⟩
      obtain ⟨J, hJF, hsJ⟩ := mem_iUnion₂.mp (hF hs)
      refine (show (s.val : Set X) ⊆ _ from hsJ).trans (iUnion₂_subset fun i hi ↦ ?_)
      exact subset_biUnion_of_mem (u := fun i ↦ U i)
        (show i ∈ F.biUnion id from Finset.mem_biUnion.mpr ⟨J, hJF, hi⟩)
    have hf := AnticompactSpace.finite_of_isCompact _ hc
    refine Finite.of_finite_image (f := fun s : FiniteUpper X ↦ s.val)
      ((Finset.finite_toSet hf.toFinset.powerset).subset ?_)
      (Function.Injective.injOn fun _ _ ↦ FiniteUpper.ext)
    rintro _ ⟨s, hs, rfl⟩
    refine Finset.mem_coe.mpr (Finset.mem_powerset.mpr fun x hx ↦ ?_)
    exact hf.mem_toFinset.mpr (mem_iUnion₂.mpr ⟨s, hs, hx⟩)

/-- A subspace of the hyperspace that contains the singletons is a Baire space only if the
original space is. -/
theorem baireSpace_of_subspace {P : Set (FiniteUpper X)} (hP : range one ⊆ P) [BaireSpace P] :
    BaireSpace X := by
  refine ⟨fun D hDo hDd ↦ dense_iff_inter_open.mpr fun U hU ⟨x, hx⟩ ↦ ?_⟩
  let q (x : X) : P := ⟨one x, hP (mem_range_self x)⟩
  have hd := dense_iInter_of_isOpen_nat
    (fun n ↦ (open_box (hDo n)).preimage (continuous_subtypeVal (p := (· ∈ P)))) fun n ↦ by
      refine dense_iff_inter_open.mpr ?_
      rintro _ ⟨W, hW, rfl⟩ ⟨s, hs⟩
      obtain ⟨V, hV, hsV, hVW⟩ := hW _ hs
      obtain ⟨y, hy⟩ := s.val.nonempty
      obtain ⟨z, hzV, hzD⟩ := (hDd n).inter_open_nonempty V hV ⟨y, hsV hy⟩
      exact ⟨q z, hVW (one_mem.mpr hzV), one_mem.mpr hzD⟩
  obtain ⟨s, hsU, hsD⟩ := hd.inter_open_nonempty _
    ((open_box hU).preimage continuous_subtypeVal) ⟨q x, one_mem.mpr hx⟩
  obtain ⟨y, hy⟩ := s.val.nonempty
  exact ⟨y, hsU hy, mem_iInter.mpr fun n ↦ mem_iInter.mp hsD n hy⟩

/-- If the hyperspace is a Baire space, so is the original space. -/
theorem baireSpace_of_finiteUpper [BaireSpace (FiniteUpper X)] : BaireSpace X :=
  have : BaireSpace (univ : Set (FiniteUpper X)) := isOpen_univ.baireSpace
  baireSpace_of_subspace (subset_univ _)

/-- The finite subsets of a nonempty open set form a contractible space. -/
theorem contractibleSpace_box {U : Set X} {e : X} (he : e ∈ U) : ContractibleSpace (box U) := by
  classical
  let r : box U → box U := fun s ↦ ⟨⟨insert e s.val.val, Finset.insert_nonempty _ _⟩, by
    change ((insert e s.val.val : Finset X) : Set X) ⊆ U
    rw [Finset.coe_insert]
    exact insert_subset he s.property⟩
  have hr : Continuous r := by
    refine Continuous.subtype_mk (continuous_def.mpr fun W hW ↦ ?_) _
    refine isOpen_iff_forall_mem_open.mpr fun s hs ↦ ?_
    obtain ⟨V, hV, hsV, hVW⟩ := hW _ hs
    have hsV' : insert e (s.val.val : Set X) ⊆ V := by
      rw [← Finset.coe_insert]
      exact hsV
    refine ⟨Subtype.val ⁻¹' box V, fun t ht ↦ hVW ?_,
      (open_box hV).preimage continuous_subtypeVal, (subset_insert _ _).trans hsV'⟩
    change ((insert e t.val.val : Finset X) : Set X) ⊆ V
    rw [Finset.coe_insert]
    exact insert_subset (hsV' (mem_insert _ _)) ht
  refine contractibleSpace_of_common_specialization
    ⟨one e, one_mem.mpr he⟩ r hr (fun s ↦ ?_) fun s ↦ ?_
  · exact IsInducing.subtypeVal.specializes_iff.mp
      (spec (Finset.subset_insert e s.val.val))
  · exact IsInducing.subtypeVal.specializes_iff.mp (spec
      (Finset.singleton_subset_iff.mpr (Finset.mem_insert_self e s.val.val)))

/-- The hyperspace has a basis of contractible open sets. -/
theorem localContractible : LocalHomotopy.LocalContractible (FiniteUpper X) := by
  intro s N hN
  obtain ⟨W, hWN, hW, hs⟩ := mem_nhds_iff.mp hN
  obtain ⟨U, hU, hsU, hUW⟩ := hW s hs
  obtain ⟨e, he⟩ := s.nonempty
  exact ⟨box U, (open_box hU).mem_nhds hsU, open_box hU, hUW.trans hWN,
    contractibleSpace_box (hsU he)⟩

end TopologyByExample.FiniteUpper
