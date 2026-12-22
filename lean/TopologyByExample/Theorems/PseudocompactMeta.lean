/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PseudocompactBaire
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Metacompact completely regular pseudocompact spaces are compact

In a Baire space, a point-finite family of open sets is locally finite on a
dense open set. If a point-finite open cover has no finite subfamily with dense
union, we can successively choose nonempty open sets so that each cover member
meets at most one of them. Complete regularity and pseudocompactness rule out
this infinite locally finite family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X ι : Type*} [TopologicalSpace X]

/-- On a suitable open subset the set of indices containing a point is constant.
First find a region where points of a fixed multiplicity are dense. -/
private theorem exists_open_finite_meeting [BaireSpace X] (U : ι → Set X)
    (ho : ∀ i, IsOpen (U i)) (hf : ∀ x, {i | x ∈ U i}.Finite)
    {V : Set X} (hv : IsOpen V) (hne : V.Nonempty) :
    ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧ W ⊆ V ∧ {i | (W ∩ U i).Nonempty}.Finite := by
  classical
  let S (x : X) := (hf x).toFinset
  have mem (x : X) (i : ι) : i ∈ S x ↔ x ∈ U i := (hf x).mem_toFinset
  let F (n : ℕ) := {x : X | (S x).card = n}
  have cover : ⋃ n, closure (F n) = univ := eq_univ_of_forall fun x ↦
    mem_iUnion.mpr ⟨(S x).card, subset_closure (show x ∈ F (S x).card from rfl)⟩
  obtain ⟨y, hyv, hy⟩ :=
    (dense_iUnion_interior_of_closed (fun _ ↦ isClosed_closure) cover).inter_open_nonempty V hv hne
  obtain ⟨n, hyn⟩ := mem_iUnion.mp hy
  let G := V ∩ interior (closure (F n))
  have hg : IsOpen G := hv.inter isOpen_interior
  obtain ⟨x, hxg, hx⟩ := mem_closure_iff.mp (interior_subset hyn) G hg ⟨hyv, hyn⟩
  let W := G ∩ ⋂ i ∈ S x, U i
  have hw : IsOpen W := hg.inter (isOpen_biInter_finset fun i _ ↦ ho i)
  refine ⟨W, hw, ⟨x, hxg, mem_iInter₂.mpr fun i hi ↦ (mem x i).mp hi⟩,
    fun _ h ↦ h.1.1, (hf x).subset ?_⟩
  rintro i ⟨z, hz, hzi⟩
  obtain ⟨w, ⟨hwW, hwi⟩, hwn⟩ :=
    mem_closure_iff.mp (interior_subset hz.1.2) _ (hw.inter (ho i)) ⟨hz, hzi⟩
  have hsub : S x ⊆ S w := fun j hj ↦ (mem w j).mpr (mem_iInter₂.mp hwW.2 j hj)
  have he : S x = S w := Finset.eq_of_subset_of_card_le hsub
    ((show (S w).card = n from hwn).trans (show (S x).card = n from hx).symm).le
  exact (mem x i).mp (he.symm ▸ (mem w i).mpr hwi)

variable [CompletelyRegularSpace X] [PseudocompactSpace X]

/-- A point-finite open cover of a completely regular pseudocompact space
has a finite subfamily with dense union. -/
theorem finite_dense_of_pointFinite (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ⋃ i, U i = univ) (hf : ∀ x, {i | x ∈ U i}.Finite) :
    ∃ s : Finset ι, Dense (⋃ i ∈ s, U i) := by
  classical
  have : BaireSpace X := PseudocompactSpace.baireSpace_of_completelyRegularSpace
  by_contra h
  have hne (s : Finset ι) : (interior (⋃ i ∈ s, U i)ᶜ).Nonempty :=
    ne_empty_iff_nonempty.mp fun he ↦ h ⟨s, interior_compl_eq_empty_iff_dense.mp he⟩
  choose W hw hwne havoid hfin using fun s ↦
    exists_open_finite_meeting U ho hf isOpen_interior (hne s)
  let T : ℕ → Finset ι := Nat.rec ∅ fun _ s ↦ s ∪ (hfin s).toFinset
  have step (n : ℕ) : T (n + 1) = T n ∪ (hfin (T n)).toFinset := rfl
  have mono : Monotone T := monotone_nat_of_le_succ fun n ↦ by
    rw [step]
    exact Finset.subset_union_left
  have once (i : ι) (m n : ℕ) (hmn : m < n) (hm : (W (T m) ∩ U i).Nonempty) :
      ¬ (W (T n) ∩ U i).Nonempty := by
    rintro ⟨x, hx, hxi⟩
    have hi : i ∈ T (m + 1) := by
      rw [step]
      exact Finset.mem_union_right _ ((hfin (T m)).mem_toFinset.mpr hm)
    exact interior_subset (havoid _ hx) (mem_iUnion₂.mpr ⟨i, mono hmn hi, hxi⟩)
  have hlf : LocallyFinite (fun n ↦ W (T n)) := by
    intro x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ i, U i)
    refine ⟨U i, (ho i).mem_nhds hi, Set.Subsingleton.finite ?_⟩
    intro m hm n hn
    exact le_antisymm (le_of_not_gt fun h ↦ once i n m h hn hm)
      (le_of_not_gt fun h ↦ once i m n h hm hn)
  exact infinite_univ ((finite_nonempty_locallyFinite_open hlf fun _ ↦ hw _).subset
    fun _ _ ↦ hwne _)

/-- Apply the dense subfamily result to a point-finite refinement of a cover
whose members have closures inside the original cover. -/
theorem compactSpace_of_pseudocompact_metacompact [MetacompactSpace X] : CompactSpace X := by
  classical
  refine ⟨isCompact_of_finite_subcover fun {κ} U ho hc ↦ ?_⟩
  have shrink (x : X) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ∃ i, closure V ⊆ U i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ x))
    obtain ⟨K, hk, hkc, hsub⟩ := exists_mem_nhds_isClosed_subset ((ho i).mem_nhds hi)
    exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hk, i,
      (closure_minimal interior_subset hkc).trans hsub⟩
  choose V hv hx hsub using shrink
  obtain ⟨W, hw, hcov, hf, href⟩ := MetacompactSpace.pointFinite_refinement (range V)
    (forall_mem_range.mpr hv) (by
      rw [sUnion_range]
      exact iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, hx x⟩)
  obtain ⟨s, hs⟩ := finite_dense_of_pointFinite (fun w : W ↦ w.val)
    (fun w ↦ hw _ w.property) (by rwa [iUnion_subtype, ← sUnion_eq_biUnion]) hf
  have refines (w : W) : ∃ i, closure w.val ⊆ U i := by
    obtain ⟨_, ⟨x, rfl⟩, h⟩ := href _ w.property
    obtain ⟨i, hi⟩ := hsub x
    exact ⟨i, (closure_mono h).trans hi⟩
  choose f h using refines
  refine ⟨s.image f, fun x _ ↦ ?_⟩
  have hxs := hs x
  rw [Finset.closure_biUnion] at hxs
  obtain ⟨w, hw, hxw⟩ := mem_iUnion₂.mp hxs
  exact mem_iUnion₂.mpr ⟨f w, Finset.mem_image_of_mem f hw, h w hxw⟩

end TopologyByExample
