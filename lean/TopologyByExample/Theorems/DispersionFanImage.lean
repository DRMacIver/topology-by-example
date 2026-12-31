/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionFanClosure
public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.CountableDispersionSet
public import Mathlib.Topology.Connected.LocallyPathConnected
import TopologyByExample.Theorems.ForcingBaseTwin092
import all TopologyByExample.Theorems.CoverGames

/-!
# Closed maps by fan tightness

Suppose countable compact sets that are totally disconnected off one point
are closed. In a T₁ space with countable fan tightness and a countable
dispersion set, every continuous map from a locally path connected, first
countable space has closed graph. A compact Hausdorff source then gives a
Hausdorff image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.DispersionFan

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem compact_blocks {y : X} (F : ℕ → Set X) (h : ∀ n, (F n).Finite)
    (he : ∀ U ∈ 𝓝 y, ∃ k, ∀ n ≥ k, F n ⊆ U) : IsCompact (insert y (⋃ n, F n)) := by
  classical
  rw [isCompact_iff_finite_subcover]
  intro ι U ho hu
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hu (mem_insert _ _))
  obtain ⟨k, hk⟩ := he _ ((ho i).mem_nhds hi)
  have hf : (⋃ n ∈ Finset.range k, F n).Finite :=
    (Finset.range k).finite_toSet.biUnion fun n _ ↦ h n
  obtain ⟨S, hS⟩ := hf.isCompact.elim_finite_subcover U ho
    (fun _ hx ↦ by
      obtain ⟨n, -, hn⟩ := mem_iUnion₂.mp hx
      exact hu (Or.inr (mem_iUnion.mpr ⟨n, hn⟩)))
  refine ⟨insert i S, ?_⟩
  rintro x (rfl | hx)
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hi⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  by_cases hn' : n ≥ k
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hk n hn' hn⟩
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp
    (hS (mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr (lt_of_not_ge hn'), hn⟩))
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hj'⟩

variable {A : Type*} [TopologicalSpace A] [LocallyPathConnectedSpace A]
variable [T1Space X]

private theorem countable_piece {f : A → X} (hf : Continuous f) {B : Set A}
    (ho : IsOpen B) (hp : IsPathConnected B) {D : Set X} (hd : D.Countable)
    {U : Set X} (hu : IsOpen U) (hmeet : (f '' B ∩ U).Nonempty)
    (ht : f '' B ∩ U ⊆ D) : (f '' B).Subsingleton := by
  obtain ⟨_, ⟨x, hx, rfl⟩, hxu⟩ := hmeet
  let E := B ∩ f ⁻¹' {f x}
  have hE : IsOpen E := by
    refine isOpen_iff_mem_nhds.mpr fun a ha ↦ ?_
    have he : f a = f x := ha.2
    obtain ⟨V, ⟨hvo, hva, hvp⟩, hs⟩ := (isOpen_isPathConnected_basis a).mem_iff.mp
      ((ho.inter (hu.preimage hf)).mem_nhds
        (show a ∈ B ∩ f ⁻¹' U from ⟨ha.1, show f a ∈ U from he.symm ▸ hxu⟩))
    refine mem_of_superset (hvo.mem_nhds hva) fun b hb ↦ ⟨(hs hb).1, ?_⟩
    let q : V → D := fun p ↦ ⟨f p.val,
      ht ⟨mem_image_of_mem _ (hs p.property).1, (hs p.property).2⟩⟩
    have : Countable D := hd.to_subtype
    have : PathConnectedSpace V := isPathConnected_iff_pathConnectedSpace.mp hvp
    have hq : Continuous q := (hf.comp continuous_subtypeVal).subtype_mk _
    have hba : f b = f a := congrArg Subtype.val
      ((PathConnectedSpace.joined (⟨b, hb⟩ : V) ⟨a, hva⟩).map hq).eq_of_countable
    exact hba.trans he
  have hsub : B ⊆ E := by
    refine hp.isConnected.isPreconnected.subset_left_of_subset_union hE
      (isClosed_singleton.preimage hf).isOpen_compl
      (disjoint_compl_right.mono_left inter_subset_right) ?_ ⟨x, hx, hx, rfl⟩
    intro a ha
    by_cases h : f a = f x
    · exact Or.inl ⟨ha, h⟩
    · exact Or.inr h
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
  exact (show f a = f x from (hsub ha).2).trans (show f b = f x from (hsub hb).2).symm

variable [HasCountableDispersionSet X] [h : FanTightness .fin X] [FirstCountableTopology A]

/-- Distinct target points can be avoided even in the closure of a small image. -/
theorem no_contact (hc : ClosedOff X) {f : A → X} (hf : Continuous f)
    {a : A} {z : X} (hne : z ≠ f a) : ∃ V ∈ 𝓝 a, z ∉ closure (f '' V) := by
  by_contra! hall
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  obtain ⟨B, hB, hanti⟩ := (𝓝 a).exists_antitone_basis
  have ha : f ⁻¹' ({z}ᶜ : Set X) ∈ 𝓝 a :=
    (isClosed_singleton.isOpen_compl.preimage hf).mem_nhds hne.symm
  choose V hv hs using fun n ↦ (isOpen_isPathConnected_basis a).mem_iff.mp
    (inter_mem (hB.mem_of_mem (i := n) trivial) ha)
  have hz (n : ℕ) : z ∈ closure (f '' V n \ D) := by
    rw [mem_closure_iff]
    intro U hu hzu
    obtain ⟨ho, ha', hp⟩ := hv n
    have hc' := hall _ (ho.mem_nhds ha')
    by_contra hm
    have hsub : f '' V n ∩ U ⊆ D := by
      intro b hb
      by_contra hb'
      exact hm ⟨b, hb.2, hb.1, hb'⟩
    have he := countable_piece hf ho hp hd hu
      (inter_comm _ _ ▸ mem_closure_iff.mp hc' _ hu hzu) hsub
    exact hne (isClosed_singleton.closure_subset_iff.mpr
      (show f '' V n ⊆ {f a} from fun _ hb ↦ he hb (mem_image_of_mem _ ha')) hc')
  obtain ⟨F, hfsub, hff, hF⟩ := h.out z _ hz
  have hfin : ∀ n, (F n).Finite := hff
  have he (U : Set X) (hU : U ∈ 𝓝 (f a)) : ∃ k, ∀ n ≥ k, F n ⊆ U := by
    obtain ⟨k, -, hk⟩ := hB.mem_iff.mp (hf.continuousAt.preimage_mem_nhds hU)
    refine ⟨k, fun n hn b hb ↦ ?_⟩
    obtain ⟨x, hx, rfl⟩ := (hfsub n hb).1
    exact hk (hanti hn (hs n hx).1)
  let C := insert (f a) (⋃ n, F n)
  have hsub : C \ {f a} ⊆ Dᶜ := by
    rintro b ⟨hb, hb'⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp ((mem_insert_iff.mp hb).resolve_left hb')
    exact (hfsub n hn).2
  have hclosed : IsClosed C := hc C (f a) (compact_blocks _ hfin he)
    ((countable_iUnion fun n ↦ (hfin n).countable).insert _) (fun _ hw ↦ ht _ (hw.trans hsub))
  obtain ⟨n, hn⟩ := mem_iUnion.mp ((mem_insert_iff.mp
    (hclosed.closure_subset_iff.mpr (subset_insert _ _) hF)).resolve_left hne)
  obtain ⟨x, hx, hxe⟩ := (hfsub n hn).1
  exact (hs n hx).2 hxe

variable [CompactSpace A]

/-- Closedness follows by covering the compact source set by finitely many neighborhoods. -/
theorem closedMap (hc : ClosedOff X) {f : A → X} (hf : Continuous f) : IsClosedMap f := by
  intro C hC
  refine isClosed_of_closure_subset fun z hz ↦ ?_
  by_contra h
  choose V hv he using fun a : C ↦ no_contact hc hf (a := a.val)
    (show z ≠ f a from fun ha ↦ h ⟨a.val, a.property, ha.symm⟩)
  obtain ⟨S, hs⟩ := hC.isCompact.elim_finite_subcover (fun a ↦ interior (V a))
    (fun _ ↦ isOpen_interior)
    (fun a ha ↦ mem_iUnion.mpr ⟨⟨a, ha⟩, mem_interior_iff_mem_nhds.mpr (hv ⟨a, ha⟩)⟩)
  have hsub : f '' C ⊆ ⋃ a ∈ S, closure (f '' V a) := by
    rintro _ ⟨b, hb, rfl⟩
    obtain ⟨a, ha, hba⟩ := mem_iUnion₂.mp (hs hb)
    exact mem_iUnion₂.mpr ⟨a, ha, subset_closure (mem_image_of_mem _ (interior_subset hba))⟩
  obtain ⟨a, -, ha⟩ := mem_iUnion₂.mp
    ((isClosed_biUnion_finset fun _ _ ↦ isClosed_closure).closure_subset_iff.mpr hsub hz)
  exact he a ha

/-- Separating closed fibres in the source and using closedness on the complements
gives disjoint open neighborhoods in the image. -/
theorem t2_range [T2Space A] (hc : ClosedOff X) {f : A → X} (hf : Continuous f) :
    T2Space (range f) where
  t2 x y hxy := by
    have hx : IsClosed (f ⁻¹' {x.val}) := isClosed_singleton.preimage hf
    have hy : IsClosed (f ⁻¹' {y.val}) := isClosed_singleton.preimage hf
    obtain ⟨U, V, hu, hv, hU, hV, hdj⟩ := normal_separation hx hy
      (disjoint_left.mpr fun _ ha hb ↦ hxy (Subtype.ext ((Eq.symm ha).trans hb)))
    have hcl := closedMap hc hf
    refine ⟨_, _, (hcl _ hu.isClosed_compl).isOpen_compl.preimage continuous_subtypeVal,
      (hcl _ hv.isClosed_compl).isOpen_compl.preimage continuous_subtypeVal,
      fun ⟨_, hk, he⟩ ↦ hk (hU he), fun ⟨_, hk, he⟩ ↦ hk (hV he), ?_⟩
    apply disjoint_left.mpr
    rintro ⟨_, k, rfl⟩ h₁ h₂
    exact disjoint_left.mp hdj (show k ∈ U from by_contra fun hn ↦ h₁ ⟨k, hn, rfl⟩)
      (by_contra fun hn ↦ h₂ ⟨k, hn, rfl⟩)

end TopologyByExample.DispersionFan
