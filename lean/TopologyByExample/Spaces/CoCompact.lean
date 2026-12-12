/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Spaces.WeakPPointDeletion

/-!
# Compact complements on a locally compact Hausdorff space

The compact subsets after the change of topology are precisely the old closed sets.
On an ω-bounded space the change preserves the limits of sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample

/-- A copy with the compact-complement topology. -/
def CompactComplementCopy (X : Type*) := X

namespace CompactComplementCopy
variable {X : Type*}

/-- Change the topology without changing the points. -/
def of : X ≃ CompactComplementCopy X := Equiv.refl X

variable [TopologicalSpace X] [T2Space X]

instance : TopologicalSpace (CompactComplementCopy X) where
  IsOpen U := U = ∅ ∨ IsCompact (of ⁻¹' Uᶜ)
  isOpen_univ := Or.inr (by simp)
  isOpen_inter U V hu hv := by
    rcases hu with rfl | hu
    · exact Or.inl (empty_inter V)
    rcases hv with rfl | hv
    · exact Or.inl (inter_empty U)
    exact Or.inr (by rw [compl_inter, preimage_union]; exact hu.union hv)
  isOpen_sUnion S hS := by
    by_cases h : ⋃₀ S = ∅
    · exact Or.inl h
    obtain ⟨x, U, hU, hx⟩ := ne_empty_iff_nonempty.mp h
    refine Or.inr (((hS U hU).resolve_left (ne_empty_iff_nonempty.mpr ⟨x, hx⟩)).of_isClosed_subset
      ?_ (preimage_mono (compl_subset_compl.mpr (subset_sUnion_of_mem hU))))
    rw [preimage_compl, isClosed_compl_iff, preimage_sUnion]
    refine isOpen_biUnion fun V hV ↦ ?_
    rcases hS V hV with rfl | hv
    · simp
    exact isClosed_compl_iff.mp hv.isClosed

theorem continuous_of : Continuous (of (X := X)) := by
  refine continuous_def.mpr fun U hU ↦ ?_
  rcases hU with rfl | h
  · simp
  exact isClosed_compl_iff.mp h.isClosed

theorem closed_image {K : Set X} (hK : IsCompact K) : IsClosed (of '' K) := by
  refine isOpen_compl_iff.mp (Or.inr ?_)
  simpa using hK

theorem continuousOn_symm {K : Set X} (hK : IsCompact K) :
    ContinuousOn of.symm (of '' K) := by
  refine continuousOn_iff'.mpr fun U hU ↦
    ⟨(of '' (K ∩ Uᶜ))ᶜ, (closed_image (hK.inter_right hU.isClosed_compl)).isOpen_compl, ?_⟩
  ext x
  obtain ⟨x, rfl⟩ := of.surjective x
  simp
  tauto

theorem compact_image {A : Set X} (hA : IsClosed A) : IsCompact (of '' A) := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hc
  rcases (of '' A).eq_empty_or_nonempty with h | ⟨x, hx⟩
  · exact ⟨∅, by simp [h]⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  have hk : IsCompact (of ⁻¹' (U i)ᶜ) :=
    (show U i = ∅ ∨ _ from ho i).resolve_left (ne_empty_iff_nonempty.mpr ⟨x, hi⟩)
  have h : IsCompact ((of '' A) ∩ (U i)ᶜ) := by
    simpa only [image_inter_preimage] using (hk.inter_left hA).image continuous_of
  obtain ⟨t, ht⟩ := h.elim_finite_subcover U ho (inter_subset_left.trans hc)
  refine ⟨insert i t, fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (ht ⟨hy, h⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hyj⟩

instance : CompactSpace (CompactComplementCopy X) where
  isCompact_univ := by simpa using compact_image (isClosed_univ (X := X))

theorem compact_iff [CompactlyGeneratedSpace X] {A : Set (CompactComplementCopy X)} :
    IsCompact A ↔ IsClosed (of ⁻¹' A) := by
  refine ⟨fun h ↦ (CompactlyGeneratedSpace.isClosed_iff_of_t2 _).mpr fun K hK ↦ ?_,
    fun h ↦ by simpa using compact_image h⟩
  have hc := (h.inter_right (closed_image hK)).image_of_continuousOn
    ((continuousOn_symm hK).mono inter_subset_right)
  convert hc.isClosed using 1
  ext x
  simp [Equiv.image_eq_preimage_symm]

instance [CompactlyGeneratedSpace X] : CoherentSpace (CompactComplementCopy X) where
  isCompact_inter _ _ h _ k _ :=
    compact_iff.mpr ((compact_iff.mp h).inter (compact_iff.mp k))

instance [LocallyCompactSpace X] : LocallyCompactSpace (CompactComplementCopy X) where
  local_compact_nhds x N hN := by
    obtain ⟨x, rfl⟩ := of.surjective x
    obtain ⟨U, hU, ho, hx⟩ := mem_nhds_iff.mp hN
    have hK : IsCompact (of ⁻¹' Uᶜ) :=
      (show U = ∅ ∨ _ from ho).resolve_left (ne_empty_iff_nonempty.mpr ⟨_, hx⟩)
    obtain ⟨L, hL, hi, hl⟩ := exists_compact_between hK
      (isClosed_singleton (x := x)).isOpen_compl (by simpa using hx)
    refine ⟨of '' (interior L)ᶜ, mem_of_superset
      ((closed_image hL).isOpen_compl.mem_nhds ?_) ?_, ?_,
      compact_image isOpen_interior.isClosed_compl⟩
    · simpa using (show x ∉ L from fun h ↦ hl h rfl)
    · rintro y hy
      obtain ⟨y, rfl⟩ := of.surjective y
      exact ⟨_, fun h ↦ hy ⟨_, interior_subset h, rfl⟩, rfl⟩
    · rintro _ ⟨y, hy, rfl⟩
      exact hU (by_contra fun h ↦ hy (hi h))

theorem sequentiallyDiscreteSpace [SequentiallyDiscreteSpace X]
    (h : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    SequentiallyDiscreteSpace (CompactComplementCopy X) where
  eventually_eq_of_tendsto u x hu := by
    let A := insert (of.symm x) (range (of.symm ∘ u))
    have hk := h A ((countable_range _).insert _)
    have hx : x ∈ of '' closure A :=
      ⟨_, subset_closure (mem_insert _ _), of.apply_symm_apply x⟩
    have hu' : Tendsto u atTop (𝓝[of '' closure A] x) :=
      tendsto_nhdsWithin_iff.mpr ⟨hu, Eventually.of_forall fun n ↦
        ⟨_, subset_closure (mem_insert_of_mem _ (mem_range_self n)), of.apply_symm_apply (u n)⟩⟩
    exact (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
      ((continuousOn_symm hk x hx).tendsto.comp hu')).mono fun _ he ↦ of.symm.injective he

theorem compact_of_closed_image {A : Set X} (hc : IsClosed (of '' A)) (ha : A ≠ univ) :
    IsCompact A := by
  have ho : (of '' A)ᶜ = ∅ ∨ IsCompact (of ⁻¹' (of '' A)ᶜᶜ) := hc.isOpen_compl
  rcases ho with h | h
  · exact (ha (by simpa using congrArg (preimage of) h)).elim
  simpa using h

theorem compactSpace_of_preservesClosed [WeaklyLocallyCompactSpace X]
    (h : ∀ A : Set X, IsClosed A → IsClosed (of '' A)) : CompactSpace X := by
  rcases isEmpty_or_nonempty X with he | hn
  · infer_instance
  let x := Classical.choice hn
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds x
  have hx : x ∈ interior K := mem_interior_iff_mem_nhds.mpr hn
  have hc := compact_of_closed_image (h _ isOpen_interior.isClosed_compl)
    (show (interior K)ᶜ ≠ univ by simpa using ne_empty_iff_nonempty.mpr ⟨x, hx⟩)
  exact ⟨(hk.union hc).of_isClosed_subset isClosed_univ fun y _ ↦
    or_iff_not_imp_left.mpr fun hy hi ↦ hy (interior_subset hi)⟩

theorem not_kcSpace [WeaklyLocallyCompactSpace X] (h : ¬ CompactSpace X) :
    ¬KCSpace (CompactComplementCopy X) := by
  intro hk
  exact h (compactSpace_of_preservesClosed fun _ ha ↦
    KCSpace.isClosed_of_isCompact _ (compact_image ha))

theorem not_countablyTightSpace [WeaklyLocallyCompactSpace X] (hn : ¬ CompactSpace X)
    (h : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    ¬CountablyTightSpace (CompactComplementCopy X) := by
  intro ht
  apply hn
  apply compactSpace_of_preservesClosed
  intro A ha
  apply isClosed_of_closure_subset
  intro x hx
  obtain ⟨C, hC, hc, hx⟩ := ht.out _ _ hx
  have hk := h (of ⁻¹' C) (hc.preimage of.injective)
  have hsub : of ⁻¹' C ⊆ A := by simpa using preimage_mono (f := of) hC
  have : C ⊆ of '' closure (of ⁻¹' C) := by
    simpa using image_mono (f := of) (subset_closure (s := of ⁻¹' C))
  exact image_mono (closure_minimal hsub ha) (closure_minimal this (closed_image hk) hx)

end CompactComplementCopy

/-- The compact-complement topology of the punctured remainder. -/
abbrev CoWeakPPointDeletion := CompactComplementCopy WeakPPointDeletion

namespace CoWeakPPointDeletion

theorem compactSpace : CompactSpace CoWeakPPointDeletion := inferInstance

theorem locallyCompactSpace : LocallyCompactSpace CoWeakPPointDeletion := inferInstance

theorem coherentSpace : CoherentSpace CoWeakPPointDeletion := inferInstance

theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace CoWeakPPointDeletion :=
  CompactComplementCopy.sequentiallyDiscreteSpace WeakPPointDeletion.omegaBounded

theorem not_kcSpace : ¬KCSpace CoWeakPPointDeletion :=
  CompactComplementCopy.not_kcSpace WeakPPointDeletion.not_compactSpace

theorem not_countablyTightSpace : ¬CountablyTightSpace CoWeakPPointDeletion :=
  CompactComplementCopy.not_countablyTightSpace WeakPPointDeletion.not_compactSpace
    WeakPPointDeletion.omegaBounded

end CoWeakPPointDeletion
end TopologyByExample
