/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.WeakCoverDegrees
public import TopologyByExample.Cardinals.KNetworkWeight

/-!
# Counting locally finite families

Choose neighbourhoods meeting only finitely many members. A subcover counts
all the nonempty members. For open families a dense union suffices, giving
a bound in terms of the weak Lindelöf degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X ι : Type u} [TopologicalSpace X] {κ : Cardinal.{u}}

/-- The indexed cover test for the weak Lindelöf degree. -/
theorem exists_dense_union_of_weakLindelofDegree_le (h : weakLindelofDegree X ≤ κ)
    {U : ι → Set X} (ho : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) :
    ∃ s : Set ι, #s ≤ κ ∧ Dense (⋃ i ∈ s, U i) := by
  obtain ⟨V, hv, hm, hd⟩ :=
    (weakLindelofDegree_le_iff ((aleph0_le_weakLindelofDegree X).trans h)).mp h
      (range U) (forall_mem_range.mpr ho) (by rw [sUnion_range, hc])
  obtain ⟨s, _, hs, rfl⟩ := lift_subfamily (U := univ) (f := U) (by rwa [image_univ] : V ⊆ _)
  exact ⟨s, hs.trans hm, by rwa [sUnion_image] at hd⟩

/-- Nonempty members of a locally finite open family, counted with multiplicity. -/
theorem mk_nonempty_le_weakLindelofDegree {f : ι → Set X}
    (hl : LocallyFinite f) (ho : ∀ i, IsOpen (f i)) :
    #{i | (f i).Nonempty} ≤ weakLindelofDegree X := by
  choose U hu hf using hl
  obtain ⟨s, hs, hd⟩ := exists_dense_union_of_weakLindelofDegree_le (X := X) le_rfl
    (U := fun x ↦ interior (U x)) (fun _ ↦ isOpen_interior)
    (iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, mem_interior_iff_mem_nhds.mpr (hu x)⟩)
  have h := mk_iUnion_finite_le (aleph0_le_weakLindelofDegree X) hs (fun x : s ↦ hf x)
  refine le_trans (mk_le_mk_of_subset ?_) h
  intro i hi
  obtain ⟨y, hy, hym⟩ := hd.inter_open_nonempty _ (ho i) hi
  obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp hym
  exact mem_iUnion.mpr ⟨⟨x, hx⟩, y, hy, interior_subset hyx⟩

/-- A locally finite family of arbitrary subsets is bounded by the Lindelöf degree. -/
theorem mk_locallyFinite_le_lindelofDegree {N : Set (Set X)}
    (hl : LocallyFinite (fun b : N ↦ (b : Set X))) : #N ≤ lindelofDegree X := by
  choose U hu hf using hl
  obtain ⟨s, hs, hc⟩ := exists_indexed_subcover_of_lindelofDegree_le (X := X) le_rfl
    (U := fun x ↦ interior (U x)) (fun _ ↦ isOpen_interior)
    (iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, mem_interior_iff_mem_nhds.mpr (hu x)⟩)
  have hk := aleph0_le_lindelofDegree X
  have h := mk_iUnion_finite_le hk (lift_le.mp hs) (fun x : s ↦ hf x)
  have h₀ : #({∅} : Set (Set X)) ≤ lindelofDegree X := by
    rw [mk_singleton]
    exact one_le_aleph0.trans hk
  refine le_trans (mk_le_mk_of_subset ?_)
    (mk_union_le_of_bounds hk h₀ ((mk_image_le (f := Subtype.val)).trans h))
  intro A ha
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact Or.inl rfl
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ y ∈ s, interior (U y))
  exact Or.inr ⟨⟨A, ha⟩, mem_iUnion.mpr ⟨⟨y, hy⟩, x, hx, interior_subset hxy⟩, rfl⟩

/-- On paracompact spaces the weak degree bounds the ordinary Lindelöf degree. -/
theorem lindelofDegree_le_weakLindelofDegree (X : Type u) [TopologicalSpace X]
    [ParacompactSpace X] : lindelofDegree X ≤ weakLindelofDegree X := by
  refine (lindelofDegree_le_iff (aleph0_le_weakLindelofDegree X)).mpr fun U ho hu ↦ ?_
  obtain ⟨V, hv, hc, hf, hs⟩ := precise_refinement (fun i : U ↦ (i : Set X))
    (fun i ↦ ho _ i.property) (by simpa only [iUnion_subtype, ← sUnion_eq_biUnion] using hu)
  refine ⟨Subtype.val '' {i | (V i).Nonempty}, image_subset_iff.mpr (fun i _ ↦ i.property),
    mk_image_le.trans (mk_nonempty_le_weakLindelofDegree hf hv), eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ i, V i)
  exact mem_sUnion.mpr ⟨_, ⟨i, ⟨x, hi⟩, rfl⟩, hs i hi⟩

/-- The weak degree bounds weight in the presence of a σ-locally finite base. -/
theorem weight_le_weakLindelofDegree (X : Type u) [TopologicalSpace X]
    [SigmaLocallyFiniteBase X] : weight X ≤ weakLindelofDegree X := by
  obtain ⟨B, hb, hf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  have hk := aleph0_le_weakLindelofDegree X
  let C := fun n ↦ Subtype.val '' {b : B n | (b : Set X).Nonempty}
  have hm : #(⋃ n, C n) ≤ weakLindelofDegree X := mk_iUnion_nat_le_of_bounds hk fun n ↦
    mk_image_le.trans (mk_nonempty_le_weakLindelofDegree (hf n)
      fun b ↦ hb.isOpen (mem_iUnion.mpr ⟨n, b.property⟩))
  refine (weight_le_iff hk).mpr ⟨_, hb.sdiff_empty, (mk_le_mk_of_subset ?_).trans hm⟩
  rintro A ⟨ha, hn⟩
  obtain ⟨n, h⟩ := mem_iUnion.mp ha
  exact mem_iUnion.mpr ⟨n, ⟨⟨A, h⟩, ne_empty_iff_nonempty.mp hn, rfl⟩⟩

/-- A σ-locally finite network has size at most the Lindelöf degree. -/
theorem networkWeight_le_lindelofDegree (X : Type u) [TopologicalSpace X]
    [SigmaLocallyFiniteNetwork X] : networkWeight X ≤ lindelofDegree X := by
  obtain ⟨B, hb, hf⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  have hk := aleph0_le_lindelofDegree X
  exact (networkWeight_le_iff hk).mpr ⟨_, hb,
    mk_iUnion_nat_le_of_bounds hk fun n ↦ mk_locallyFinite_le_lindelofDegree (hf n)⟩

/-- A σ-locally finite k-network has size at most the Lindelöf degree. -/
theorem kNetworkWeight_le_lindelofDegree (X : Type u) [TopologicalSpace X]
    [SigmaLocallyFiniteKNetwork X] : kNetworkWeight X ≤ lindelofDegree X := by
  obtain ⟨B, hb, hf⟩ := SigmaLocallyFiniteKNetwork.out (X := X)
  have hk := aleph0_le_lindelofDegree X
  exact (kNetworkWeight_le_iff hk).mpr ⟨_, hb,
    mk_iUnion_nat_le_of_bounds hk fun n ↦ mk_locallyFinite_le_lindelofDegree (hf n)⟩

end TopologyByExample.Cardinals
