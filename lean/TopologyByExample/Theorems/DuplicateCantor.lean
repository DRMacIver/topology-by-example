/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
import all TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
import TopologyByExample.Theorems.DuplicateCovering

/-!
# Two obstructions for the Alexandroff duplicate of the Cantor set

A compact zero-dimensional locally orderable space is a finite coproduct
of compact ordered spaces. For the second obstruction, use the duplicate
projection on any cozero set avoiding the outer copy of a dense set.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Clopen refinement and finite concatenation turn the local orders
on a compact zero-dimensional space into a compatible linear order. -/
theorem linearlyOrderable_of_compact_zeroDimensional_locallyOrderable
    [CompactSpace X] [ZeroDimensionalSpace X] [h : LocallyOrderableSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  classical
  choose U hu ho using h.out
  choose V hv hx hs using fun x ↦
    exists_isClopen_mem_of_isOpen isOpen_interior (mem_interior_iff_mem_nhds.mpr (hu x))
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover V (fun x ↦ (hv x).isOpen)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  have aux (s : Finset X) (K : Set X) (hk : IsClopen K) (hc : K ⊆ ⋃ i ∈ s, V i) :
      ∃ o : LinearOrder K, @OrderTopology K _ o.toPreorder := by
    induction s using Finset.induction_on generalizing K with
    | empty =>
      have he (x : K) : False := by simpa using hc x.property
      have : CompactSpace K := isCompact_iff_compactSpace.mp hk.isClosed.isCompact
      exact CompactHausdorff.linearlyOrderable_of_compact_continuous_injective
        (f := fun _ : K ↦ (0 : ℝ)) continuous_const (fun {x} ↦ (he x).elim)
    | @insert i s _ ih =>
      have hi := hk.inter (hv i)
      have ht' := hk.inter (hv i).compl
      refine CompactHausdorff.linearlyOrderable_of_clopen_union hk hi ht'
        (by ext; simp) (disjoint_left.mpr fun _ h₁ h₂ ↦ h₂.2 h₁.2) ?_ (ih _ ht' ?_)
      · have : CompactSpace ↥(K ∩ V i) := isCompact_iff_compactSpace.mp hi.isClosed.isCompact
        obtain ⟨o, horder⟩ := ho i
        let _ : LinearOrder (U i) := o
        have : OrderTopology (U i) := horder
        let incl : ↥(K ∩ V i) → U i := fun z ↦ ⟨z.val, interior_subset (hs i z.property.2)⟩
        exact CompactHausdorff.linearlyOrderable_of_compact_continuous_injective
          (f := incl) (continuous_subtypeVal.subtype_mk _)
          (fun _ _ he ↦ Subtype.ext (congrArg (fun v : U i ↦ v.val) he))
      · intro y hy
        obtain ⟨j, hj, hjy⟩ := mem_iUnion₂.mp (hc hy.1)
        rcases Finset.mem_insert.mp hj with rfl | hj
        · exact (hy.2 hjy).elim
        exact mem_iUnion₂.mpr ⟨j, hj, hjy⟩
  exact (Homeomorph.linearlyOrderable_iff (Homeomorph.Set.univ X)).mp
    (aux t univ isClopen_univ ht)

namespace AlexandroffDuplicate

/-- A cozero complement to the outer copy of a countable dense set
projects locally constantly, and hence onto only countably many points. -/
theorem countable_of_cozeroComplemented (ht : T1Space X) (hs : SeparableSpace X)
    (hl : LindelofSpace X) (hc : CozeroComplementedSpace (AlexandroffDuplicate X)) :
    Countable X := by
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense X
  let A (x : X) : Set (AlexandroffDuplicate X) := {outer x}
  let U := ⋃₀ (A '' D)
  have hu : IsCozero U := isCozero_sUnion (hd.image A) (by
    rintro _ ⟨x, _, rfl⟩
    exact clopen_zero (isClopen_singleton_outer x).compl)
  obtain ⟨V, hv, hdisj, hdv⟩ := hc.out U hu
  have hL : LindelofSpace (AlexandroffDuplicate X) := lindelofSpace_iff.mpr hl
  have hvl : IsLindelof V := by
    obtain ⟨f, hf, he⟩ := hv
    have hg : IsGδ Vᶜ := by rw [← he]; exact isClosed_singleton.isGδ.preimage hf
    obtain ⟨W, hw, heq⟩ := hg.eq_iInter_nat
    rw [← compl_compl V, heq, compl_iInter]
    exact isLindelof_iUnion fun i ↦ (hw i).isClosed_compl.isLindelof
  let B (x : X) := interior (fst ⁻¹' ({x} : Set X))
  have hcover : V ⊆ ⋃ x, B x := by
    intro p hp
    induction p using AlexandroffDuplicate.induction with
    | outer x =>
      exact mem_iUnion.mpr ⟨x, mem_interior.mpr
        ⟨{outer x}, singleton_subset_iff.mpr rfl, isOpen_singleton_outer _, rfl⟩⟩
    | inner x =>
      obtain ⟨W, hw, hwV⟩ := mem_nhds_inner_iff.mp (hv.isOpen.mem_nhds hp)
      have hx : ({x} : Set X) ∈ 𝓝 x := by
        obtain ⟨O, how, ho, hxo⟩ := mem_nhds_iff.mp hw
        refine Filter.mem_of_superset (ho.mem_nhds hxo) fun y hy ↦ ?_
        by_contra hne
        obtain ⟨z, ⟨hz, hzx⟩, hzd⟩ := hdense.inter_open_nonempty _
          (ho.sdiff isClosed_singleton) ⟨y, hy, hne⟩
        exact disjoint_left.mp hdisj (mem_sUnion.mpr ⟨A z, ⟨z, hzd, rfl⟩, rfl⟩)
          (hwV (outer z) (how hz) (fun he ↦ hzx (congrArg fst he)))
      exact mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr
        (continuous_fst.continuousAt.preimage_mem_nhds hx)⟩
  obtain ⟨T, ht', htV⟩ := hvl.elim_countable_subcover B (fun _ ↦ isOpen_interior) hcover
  apply countable_univ_iff.mp
  refine (hd.union ht').mono fun x _ ↦ ?_
  obtain ⟨p, hp, hpv⟩ := hdv.inter_open_nonempty _ (isOpen_singleton_outer x) ⟨_, rfl⟩
  rw [show p = outer x from hp] at hpv
  rcases hpv with hxu | hxv
  · obtain ⟨_, ⟨y, hy, rfl⟩, he⟩ := mem_sUnion.mp hxu
    exact Or.inl ((show x = y from congrArg fst he).symm ▸ hy)
  · obtain ⟨y, hy, he⟩ := mem_iUnion₂.mp (htV hxv)
    exact Or.inr ((show x = y from interior_subset he).symm ▸ hy)

end AlexandroffDuplicate

namespace AlexandroffDuplicateCantor

/-- Local orderability would contradict failure of global orderability. -/
theorem not_locallyOrderableSpace : ¬ LocallyOrderableSpace Space := by
  intro h
  have := zeroDimensionalSpace
  exact not_linearlyOrderable linearlyOrderable_of_compact_zeroDimensional_locallyOrderable

/-- The Cantor set is uncountable, separable and compact. -/
theorem not_cozeroComplementedSpace : ¬ CozeroComplementedSpace Space := by
  intro h
  exact batch2_not_countable_cantor
    (AlexandroffDuplicate.countable_of_cozeroComplemented inferInstance inferInstance
      inferInstance h)

end AlexandroffDuplicateCantor

end TopologyByExample
