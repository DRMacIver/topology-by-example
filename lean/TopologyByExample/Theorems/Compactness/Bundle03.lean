/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Evgenii Pavlov
-/
module

public import Mathlib.Data.Nat.Pairing
public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Order.Filter.AtTopBot.Finite
public import Mathlib.Order.WellFoundedSet
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Order
public import Mathlib.Topology.Algebra.Monoid
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Instances.Nat
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Order.T5
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Sequences
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.RealAndMetric.Bundle06
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle03
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle04
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.General.Bundle02
import TopologyByExample.Theorems.General.Bundle06
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Theorems.Compactness.Bundle03`

Consolidated from 36 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.ParacompactScattered
section _Consolidated_001

/-!
# Telgársky's theorem: paracompact Hausdorff scattered spaces are zero-dimensional

We prove the locally finite closed sum theorem for separation of disjoint closed sets by clopen
sets (ultranormality, `Ind X ≤ 0`), and deduce Telgársky's theorem: every paracompact Hausdorff
scattered space separates disjoint closed sets by clopen sets and is therefore zero-dimensional.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every pair of disjoint closed subsets of `X` is separated by a clopen set. -/
private def IsUltranormal (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ {A B : Set X}, IsClosed A → IsClosed B → Disjoint A B →
    ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ Disjoint U B

private theorem isUltranormal_of_isClosedEmbedding {e : X → Y} (he : IsClosedEmbedding e)
    (hY : IsUltranormal Y) : IsUltranormal X := by
  intro A B hA hB hAB
  obtain ⟨U, hUclop, hAU, hUB⟩ := hY (he.isClosedMap A hA) (he.isClosedMap B hB)
    (Set.disjoint_image_of_injective he.injective hAB)
  refine ⟨e ⁻¹' U, hUclop.preimage he.continuous, fun x hx ↦ hAU ⟨x, hx, rfl⟩, ?_⟩
  exact disjoint_left.mpr fun x hxU hxB ↦ disjoint_left.mp hUB hxU ⟨x, hxB, rfl⟩

/-- **Locally finite closed sum theorem for clopen separation.** If `X` has a locally finite closed
cover each member of which separates disjoint closed sets by clopen sets, then `X` itself separates
disjoint closed sets by clopen sets. -/
theorem exists_isClopen_separator_of_locallyFinite_closed_cover {ι : Type*}
    (F : ι → Set X) (hFc : ∀ i, IsClosed (F i)) (hFf : LocallyFinite F) (hFcov : ⋃ i, F i = univ)
    (hFu : ∀ i, ∀ {A B : Set (F i)}, IsClosed A → IsClosed B → Disjoint A B →
      ∃ U : Set (F i), IsClopen U ∧ A ⊆ U ∧ Disjoint U B)
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ Disjoint U B := by
  classical
  let r : ι → ι → Prop := WellOrderingRel
  have hwf : WellFounded r := (inferInstance : IsWellOrder ι WellOrderingRel).wf
  have htri : ∀ j k : ι, r j k ∨ j = k ∨ r k j :=
    fun j k ↦ trichotomous_of WellOrderingRel j k
  let step : ∀ i, (∀ j, r j i → Set X × Set X) → Set X × Set X := fun i rec ↦
    let Ai : Set X := A ∪ ⋃ (j : ι) (h : r j i), (rec j h).1
    let Bi : Set X := B ∪ ⋃ (j : ι) (h : r j i), (rec j h).2
    if h : IsClosed Ai ∧ IsClosed Bi ∧ Disjoint Ai Bi then
      let hsep := hFu i (h.1.preimage continuous_subtypeVal) (h.2.1.preimage continuous_subtypeVal)
        (h.2.2.preimage Subtype.val)
      (Subtype.val '' hsep.choose, Subtype.val '' (hsep.choose)ᶜ)
    else
      (∅, ∅)
  let P : ι → Set X × Set X := hwf.fix step
  have hP_inv : ∀ i,
      (P i).1 ⊆ F i ∧ (P i).2 ⊆ F i ∧ IsClosed (P i).1 ∧ IsClosed (P i).2 ∧
      Disjoint (P i).1 (P i).2 ∧ (P i).1 ∪ (P i).2 = F i ∧
      A ∩ F i ⊆ (P i).1 ∧ B ∩ F i ⊆ (P i).2 ∧
      ∀ j, r j i → (P j).1 ∩ F i ⊆ (P i).1 ∧ (P j).2 ∩ F i ⊆ (P i).2 := by
    intro i
    induction i using hwf.induction with
    | h i ih =>
      let Ai : Set X := A ∪ ⋃ (j : ι) (_ : r j i), (P j).1
      let Bi : Set X := B ∪ ⋃ (j : ι) (_ : r j i), (P j).2
      have hAi_cl : IsClosed Ai := by
        refine hA.union ?_
        have heq : (⋃ (j : ι) (_ : r j i), (P j).1) = ⋃ j : ι, if r j i then (P j).1 else ∅ := by
          ext x
          simp
        rw [heq]
        refine (hFf.subset fun j ↦ ?_).isClosed_iUnion fun j ↦ ?_
        · split_ifs with hji
          · exact (ih j hji).1
          · exact empty_subset _
        · split_ifs with hji
          · exact (ih j hji).2.2.1
          · exact isClosed_empty
      have hBi_cl : IsClosed Bi := by
        refine hB.union ?_
        have heq : (⋃ (j : ι) (_ : r j i), (P j).2) = ⋃ j : ι, if r j i then (P j).2 else ∅ := by
          ext x
          simp
        rw [heq]
        refine (hFf.subset fun j ↦ ?_).isClosed_iUnion fun j ↦ ?_
        · split_ifs with hji
          · exact (ih j hji).2.1
          · exact empty_subset _
        · split_ifs with hji
          · exact (ih j hji).2.2.2.1
          · exact isClosed_empty
      have hAiBi : Disjoint Ai Bi := by
        refine disjoint_left.mpr fun x hxA hxB ↦ ?_
        rcases hxA with hxA | hxA
        · rcases hxB with hxB | hxB
          · exact disjoint_left.mp hAB hxA hxB
          · obtain ⟨k, hki, hxk⟩ := mem_iUnion₂.mp hxB
            have hk := ih k hki
            exact disjoint_left.mp hk.2.2.2.2.1 (hk.2.2.2.2.2.2.1 ⟨hxA, hk.2.1 hxk⟩) hxk
        · obtain ⟨j, hji, hxj⟩ := mem_iUnion₂.mp hxA
          have hj := ih j hji
          rcases hxB with hxB | hxB
          · exact disjoint_left.mp hj.2.2.2.2.1 hxj (hj.2.2.2.2.2.2.2.1 ⟨hxB, hj.1 hxj⟩)
          · obtain ⟨k, hki, hxk⟩ := mem_iUnion₂.mp hxB
            have hk := ih k hki
            rcases htri j k with hjk | rfl | hkj
            · exact disjoint_left.mp hk.2.2.2.2.1
                ((hk.2.2.2.2.2.2.2.2 j hjk).1 ⟨hxj, hk.2.1 hxk⟩) hxk
            · exact disjoint_left.mp hj.2.2.2.2.1 hxj hxk
            · exact disjoint_left.mp hj.2.2.2.2.1 hxj
                ((hj.2.2.2.2.2.2.2.2 k hkj).2 ⟨hxk, hj.1 hxj⟩)
      have hcond : IsClosed Ai ∧ IsClosed Bi ∧ Disjoint Ai Bi := ⟨hAi_cl, hBi_cl, hAiBi⟩
      have hfix : P i = step i (fun j _ ↦ P j) := WellFounded.fix_eq hwf step i
      rw [hfix]
      dsimp only [step]
      split_ifs with hcond'
      swap
      · exact (hcond' hcond).elim
      set hsep := hFu i (hcond'.1.preimage continuous_subtypeVal)
        (hcond'.2.1.preimage continuous_subtypeVal) (hcond'.2.2.preimage Subtype.val)
      set U : Set (F i) := hsep.choose
      have hUclop : IsClopen U := hsep.choose_spec.1
      have hAU : Subtype.val ⁻¹' Ai ⊆ U := hsep.choose_spec.2.1
      have hUB : Disjoint U (Subtype.val ⁻¹' Bi) := hsep.choose_spec.2.2
      have hclosedMap : IsClosedMap (Subtype.val : F i → X) :=
        (hFc i).isClosedEmbedding_subtypeVal.isClosedMap
      refine ⟨Subtype.coe_image_subset (F i) U, Subtype.coe_image_subset (F i) Uᶜ,
        hclosedMap U hUclop.isClosed, hclosedMap Uᶜ hUclop.isOpen.isClosed_compl,
        Set.disjoint_image_of_injective Subtype.val_injective disjoint_compl_right, ?_,
        ?_, ?_, fun j hji ↦ ⟨?_, ?_⟩⟩
      · rw [← image_union, union_compl_self, Subtype.coe_image_univ]
      · rintro x ⟨hxA, hxF⟩
        exact ⟨⟨x, hxF⟩, hAU (Or.inl hxA), rfl⟩
      · rintro x ⟨hxB, hxF⟩
        refine ⟨⟨x, hxF⟩, fun hxU ↦ disjoint_left.mp hUB hxU (Or.inl hxB), rfl⟩
      · rintro x ⟨hxj, hxF⟩
        exact ⟨⟨x, hxF⟩, hAU (Or.inr (mem_iUnion₂.mpr ⟨j, hji, hxj⟩)), rfl⟩
      · rintro x ⟨hxj, hxF⟩
        refine ⟨⟨x, hxF⟩, fun hxU ↦
          disjoint_left.mp hUB hxU (Or.inr (mem_iUnion₂.mpr ⟨j, hji, hxj⟩)), rfl⟩
  let U : Set X := A ∪ ⋃ i, (P i).1
  let V : Set X := B ∪ ⋃ i, (P i).2
  have hUc : IsClosed U :=
    hA.union ((hFf.subset fun i ↦ (hP_inv i).1).isClosed_iUnion fun i ↦ (hP_inv i).2.2.1)
  have hVc : IsClosed V :=
    hB.union ((hFf.subset fun i ↦ (hP_inv i).2.1).isClosed_iUnion fun i ↦ (hP_inv i).2.2.2.1)
  have hUV : Disjoint U V := by
    refine disjoint_left.mpr fun x hxU hxV ↦ ?_
    rcases hxU with hxA | hxU
    · rcases hxV with hxB | hxV
      · exact disjoint_left.mp hAB hxA hxB
      · obtain ⟨k, hxk⟩ := mem_iUnion.mp hxV
        have hk := hP_inv k
        exact disjoint_left.mp hk.2.2.2.2.1 (hk.2.2.2.2.2.2.1 ⟨hxA, hk.2.1 hxk⟩) hxk
    · obtain ⟨j, hxj⟩ := mem_iUnion.mp hxU
      have hj := hP_inv j
      rcases hxV with hxB | hxV
      · exact disjoint_left.mp hj.2.2.2.2.1 hxj (hj.2.2.2.2.2.2.2.1 ⟨hxB, hj.1 hxj⟩)
      · obtain ⟨k, hxk⟩ := mem_iUnion.mp hxV
        have hk := hP_inv k
        rcases htri j k with hjk | rfl | hkj
        · exact disjoint_left.mp hk.2.2.2.2.1
            ((hk.2.2.2.2.2.2.2.2 j hjk).1 ⟨hxj, hk.2.1 hxk⟩) hxk
        · exact disjoint_left.mp hj.2.2.2.2.1 hxj hxk
        · exact disjoint_left.mp hj.2.2.2.2.1 hxj
            ((hj.2.2.2.2.2.2.2.2 k hkj).2 ⟨hxk, hj.1 hxj⟩)
  have hcov : U ∪ V = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hxi⟩ := mem_iUnion.mp (hFcov.symm ▸ mem_univ x : x ∈ ⋃ i, F i)
    rw [← (hP_inv i).2.2.2.2.2.1] at hxi
    rcases hxi with h1 | h2
    · exact Or.inl (Or.inr (mem_iUnion.mpr ⟨i, h1⟩))
    · exact Or.inr (Or.inr (mem_iUnion.mpr ⟨i, h2⟩))
  have hcompl : Uᶜ = V := by
    ext x
    constructor
    · intro hxU
      exact (show x ∈ U ∪ V from hcov ▸ mem_univ x).resolve_left hxU
    · intro hxV hxU
      exact disjoint_left.mp hUV hxU hxV
  refine ⟨U, ⟨hUc, isClosed_compl_iff.mp ?_⟩, subset_union_left, hUV.mono_right subset_union_left⟩
  rwa [hcompl]

private theorem isUltranormal_closed_subset_loc [ParacompactSpace X] {C : Set X} (hC : IsClosed C)
    (hCO : ∀ x ∈ C, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ IsUltranormal (closure U)) :
    IsUltranormal C := by
  classical
  have : ParacompactSpace C := hC.isClosedEmbedding_subtypeVal.paracompactSpace
  have hcov_pt : ∀ x : C, ∃ U : Set X, IsOpen U ∧ (x : X) ∈ U ∧ IsUltranormal (closure U) :=
    fun x ↦ hCO x.val x.property
  choose U hUo hxU hUu using hcov_pt
  obtain ⟨ι, W, hWo, hWcov, hWf, hWU⟩ := ParacompactSpace.locallyFinite_refinement C
    (fun x : C ↦ Subtype.val ⁻¹' U x) (fun x ↦ (hUo x).preimage continuous_subtypeVal)
    (eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, hxU x⟩)
  intro A B hA hB hAB
  refine exists_isClopen_separator_of_locallyFinite_closed_cover
    (fun i ↦ closure (W i)) (fun _ ↦ isClosed_closure) hWf.closure
    (eq_univ_of_subset (iUnion_mono fun i ↦ subset_closure) hWcov) ?_ hA hB hAB
  intro i A' B'
  obtain ⟨x, hWx⟩ := hWU i
  have hsub : Subtype.val '' closure (W i) ⊆ closure (U x) := by
    refine (image_closure_subset_closure_image continuous_subtypeVal).trans (closure_mono ?_)
    rintro _ ⟨y, hy, rfl⟩
    exact hWx hy
  let e : closure (W i) → closure (U x) := fun y ↦ ⟨y.val.val, hsub ⟨y.val, y.property, rfl⟩⟩
  have he_inj : Function.Injective e := fun a b hab ↦
    Subtype.ext (Subtype.ext (congrArg (fun z : closure (U x) ↦ z.val) hab))
  have hcomp : IsInducing ((Subtype.val : C → X) ∘ (Subtype.val : closure (W i) → C)) :=
    Topology.IsInducing.subtypeVal.comp Topology.IsInducing.subtypeVal
  have he_ind : IsInducing e :=
    Topology.IsInducing.of_comp ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _)
      continuous_subtypeVal hcomp
  have he_range : IsClosed (range e) := by
    have hclX : IsClosed (Subtype.val '' closure (W i) : Set X) :=
      hC.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_closure
    have hreq : range e = (Subtype.val : closure (U x) → X) ⁻¹' (Subtype.val '' closure (W i)) := by
      ext ⟨z, hz⟩
      constructor
      · rintro ⟨⟨y, hy⟩, hye⟩
        have hz' : y.val = z := Subtype.ext_iff.mp hye
        exact ⟨y, hy, hz'⟩
      · rintro ⟨y, hy, rfl⟩
        exact ⟨⟨y, hy⟩, rfl⟩
    rw [hreq]
    exact hclX.preimage continuous_subtypeVal
  exact isUltranormal_of_isClosedEmbedding ⟨⟨he_ind, he_inj⟩, he_range⟩ (hUu x)

/-- **Telgársky's theorem (clopen separation form).** In every paracompact Hausdorff scattered
space, any two disjoint closed sets are separated by a clopen set. -/
theorem exists_isClopen_separator_of_paracompactSpace_of_t2Space_of_scatteredSpace
    [ParacompactSpace X] [T2Space X] [ScatteredSpace X]
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ Disjoint U B := by
  classical
  have : NormalSpace X := inferInstance
  have : RegularSpace X := inferInstance
  let O : Set X := {x : X | ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ IsUltranormal (closure U)}
  let K : Set X := Oᶜ
  have hOo : IsOpen O := by
    rw [isOpen_iff_forall_mem_open]
    rintro x ⟨U, hUo, hxU, hUu⟩
    exact ⟨U, fun y hyU ↦ ⟨U, hUo, hyU, hUu⟩, hUo, hxU⟩
  have hKempty : K = ∅ := by
    by_contra hKne
    obtain ⟨p, hpK, W, hWnhds, hWK⟩ :=
      scatteredSpace_iff_exists_isolated.mp ‹_› K (Set.ne_empty_iff_nonempty.mp hKne)
    obtain ⟨t, ht, htc, htW⟩ := exists_mem_nhds_isClosed_subset hWnhds
    let G : Set X := interior t
    have hGo : IsOpen G := isOpen_interior
    have hpG : p ∈ G := mem_interior_iff_mem_nhds.mpr ht
    have hGW : closure G ⊆ W := (closure_minimal interior_subset htc).trans htW
    have hGu : IsUltranormal (closure G) := by
      have hsep_notMem : ∀ {A' B' : Set (closure G)}, IsClosed A' → IsClosed B' →
          Disjoint A' B' → p ∉ (Subtype.val '' A' : Set X) →
          ∃ U : Set (closure G), IsClopen U ∧ A' ⊆ U ∧ Disjoint U B' := by
        intro A' B' hA' hB' hA'B' hpA'
        let As : Set X := Subtype.val '' A'
        let Bs : Set X := Subtype.val '' B'
        have hAs_cl : IsClosed As := isClosed_closure.isClosedEmbedding_subtypeVal.isClosedMap _ hA'
        have hBs_cl : IsClosed Bs := isClosed_closure.isClosedEmbedding_subtypeVal.isClosedMap _ hB'
        have hAsBs : Disjoint As Bs := Set.disjoint_image_of_injective Subtype.val_injective hA'B'
        obtain ⟨s, hs, hsc, hsA⟩ :=
          exists_mem_nhds_isClosed_subset (hAs_cl.isOpen_compl.mem_nhds hpA')
        let H : Set X := interior s
        have hHo : IsOpen H := isOpen_interior
        have hpH : p ∈ H := mem_interior_iff_mem_nhds.mpr hs
        have hHA : closure H ⊆ Asᶜ := (closure_minimal interior_subset hsc).trans hsA
        have hHA_disj : Disjoint As (closure H) :=
          disjoint_left.mpr fun z hzA hzH ↦ hHA hzH hzA
        let C : Set X := closure G \ H
        have hCc : IsClosed C := isClosed_closure.sdiff hHo
        have hCO : ∀ z ∈ C, z ∈ O := by
          intro z ⟨hzG, hzH⟩
          by_contra hzK
          have hzp : z = p := mem_singleton_iff.mp (hWK ⟨hGW hzG, hzK⟩)
          exact hzH (hzp ▸ hpH)
        have hCu : IsUltranormal C := isUltranormal_closed_subset_loc hCc hCO
        let B2 : Set X := Bs ∪ (closure G ∩ closure H)
        have hB2_cl : IsClosed B2 := hBs_cl.union (isClosed_closure.inter isClosed_closure)
        have hAB2 : Disjoint As B2 := disjoint_union_right.mpr
          ⟨hAsBs, hHA_disj.mono_right inter_subset_right⟩
        obtain ⟨U₀, hU₀clop, hAU₀, hU₀B⟩ := hCu (hAs_cl.preimage continuous_subtypeVal)
          (hB2_cl.preimage continuous_subtypeVal) (hAB2.preimage Subtype.val)
        let U' : Set X := Subtype.val '' U₀
        have hU'_cl : IsClosed U' := hCc.isClosedEmbedding_subtypeVal.isClosedMap _ hU₀clop.isClosed
        have hcompl_eq : closure G \ U' = (Subtype.val '' U₀ᶜ) ∪ (closure G ∩ closure H) := by
          ext z
          constructor
          · rintro ⟨hzG, hzU'⟩
            by_cases hzH : z ∈ H
            · exact Or.inr ⟨hzG, subset_closure hzH⟩
            · refine Or.inl ⟨⟨z, hzG, hzH⟩, fun hzU₀ ↦ hzU' ⟨⟨z, hzG, hzH⟩, hzU₀, rfl⟩, rfl⟩
          · rintro (⟨y, hyU₀, rfl⟩ | ⟨hzG, hzH⟩)
            · refine ⟨y.property.1, ?_⟩
              rintro ⟨y', hy'U₀, hyy'⟩
              exact hyU₀ ((Subtype.ext hyy') ▸ hy'U₀)
            · refine ⟨hzG, ?_⟩
              rintro ⟨y, hyU₀, hyz⟩
              exact disjoint_left.mp hU₀B hyU₀ (Or.inr ⟨hyz.symm ▸ hzG, hyz.symm ▸ hzH⟩)
        have hcompl_cl : IsClosed (closure G \ U') := by
          rw [hcompl_eq]
          exact (hCc.isClosedEmbedding_subtypeVal.isClosedMap _ hU₀clop.isOpen.isClosed_compl).union
            (isClosed_closure.inter isClosed_closure)
        let U : Set (closure G) := Subtype.val ⁻¹' U'
        have hU_compl : Uᶜ = Subtype.val ⁻¹' (closure G \ U') := by
          ext ⟨z, hzG⟩
          simp [U]
        refine ⟨U, ⟨hU'_cl.preimage continuous_subtypeVal, isClosed_compl_iff.mp ?_⟩, ?_, ?_⟩
        · rw [hU_compl]
          exact hcompl_cl.preimage continuous_subtypeVal
        · intro a ha
          have haA : (a : X) ∈ As := ⟨a, ha, rfl⟩
          have haH : (a : X) ∉ H := fun h ↦ disjoint_left.mp hHA_disj haA (subset_closure h)
          exact ⟨⟨a.val, a.property, haH⟩, hAU₀ haA, rfl⟩
        · refine disjoint_left.mpr fun b hbU hbB ↦ ?_
          obtain ⟨y, hyU₀, hyb⟩ := hbU
          have hbB2 : (y : X) ∈ B2 := Or.inl (hyb.symm ▸ ⟨b, hbB, rfl⟩)
          exact disjoint_left.mp hU₀B hyU₀ hbB2
      intro A' B' hA' hB' hA'B'
      by_cases hpA' : p ∈ (Subtype.val '' A' : Set X)
      · have hpB' : p ∉ (Subtype.val '' B' : Set X) := fun hpB' ↦
          disjoint_left.mp (Set.disjoint_image_of_injective Subtype.val_injective hA'B') hpA' hpB'
        obtain ⟨V, hVclop, hBV, hVA⟩ := hsep_notMem hB' hA' hA'B'.symm hpB'
        exact ⟨Vᶜ, hVclop.compl, fun a ha haV ↦ disjoint_left.mp hVA haV ha,
          disjoint_left.mpr fun b hbVc hbB ↦ hbVc (hBV hbB)⟩
      · exact hsep_notMem hA' hB' hA'B' hpA'
    exact hpK ⟨G, hGo, hpG, hGu⟩
  have hOuniv : ∀ x ∈ (univ : Set X), x ∈ O := fun x _ ↦ by
    by_contra hxK
    exact (eq_empty_iff_forall_notMem.mp hKempty) x hxK
  have hXu : IsUltranormal (univ : Set X) := isUltranormal_closed_subset_loc isClosed_univ hOuniv
  have hXu' : IsUltranormal X :=
    isUltranormal_of_isClosedEmbedding (Homeomorph.Set.univ X).symm.isClosedEmbedding hXu
  exact hXu' hA hB hAB

/-- **Telgársky's theorem.** Every paracompact Hausdorff scattered space is zero-dimensional. -/
theorem zeroDimensionalSpace_of_paracompactSpace_of_t2Space_of_scatteredSpace
    [ParacompactSpace X] [T2Space X] [ScatteredSpace X] : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x V hx hVo ↦ ?_
  obtain ⟨U, hUclop, hxU, hUV⟩ :=
    exists_isClopen_separator_of_paracompactSpace_of_t2Space_of_scatteredSpace
      isClosed_singleton hVo.isClosed_compl
      (disjoint_singleton_left.mpr (not_not.mpr hx))
  refine ⟨U, hUclop, hxU (mem_singleton x), fun y hy ↦ by_contra fun hyV ↦
    disjoint_left.mp hUV hy hyV⟩

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.PerfectMetacompact
section _Consolidated_002

/-!
# Countable metacompactness when closed sets are G-delta

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- A countable closed refinement yields a point-finite open refinement. -/
theorem pointFinite_refinement_of_countable_closed_cover {X ι : Type*}
    [TopologicalSpace X] [Countable ι] (F U : ι → Set X)
    (hF : ∀ i, IsClosed (F i)) (hU : ∀ i, IsOpen (U i)) (hFU : ∀ i, F i ⊆ U i)
    (hcover : ⋃ i, F i = univ) :
    ∃ V : Set (Set X), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ x, {v : V | x ∈ (v : Set X)}.Finite) ∧ ∀ v ∈ V, ∃ i, v ⊆ U i := by
  classical
  obtain ⟨code, hcode⟩ := Countable.exists_injective_nat ι
  let earlier (i : ι) : Set X := ⋃ j ∈ code ⁻¹' Iio (code i), F j
  have he (i : ι) : IsClosed (earlier i) :=
    ((finite_Iio (code i)).preimage hcode.injOn).isClosed_biUnion fun j _ ↦ hF j
  let v (i : ι) := U i \ earlier i
  refine ⟨range v, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact (hU i).sdiff (he i)
  · apply eq_univ_of_forall
    intro x
    have hex : ∃ n, ∃ i, code i = n ∧ x ∈ F i := by
      obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hcover x
      exact ⟨code i, i, rfl, hi⟩
    obtain ⟨i, hi, hxi⟩ := Nat.find_spec hex
    refine mem_sUnion.mpr ⟨v i, mem_range_self i, hFU i hxi, ?_⟩
    intro hx
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hx
    exact Nat.find_min hex (by simpa [hi] using hj) ⟨j, rfl, hxj⟩
  · intro x
    obtain ⟨i, hxi⟩ := iUnion_eq_univ_iff.mp hcover x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((((finite_Iic (code i)).preimage hcode.injOn).image v)).subset
    rintro _ ⟨⟨w, ⟨j, rfl⟩⟩, hxj, rfl⟩
    refine ⟨j, ?_, rfl⟩
    change code j ≤ code i
    by_contra hj
    exact hxj.2 (mem_iUnion₂.mpr ⟨i, lt_of_not_ge hj, hxi⟩)
  · rintro _ ⟨i, rfl⟩
    exact ⟨i, sdiff_subset⟩

/-- If every closed set is a G-delta, the space is countably metacompact. -/
theorem countablyMetacompactSpace_of_closed_gdelta {X : Type*} [TopologicalSpace X]
    (hG : ∀ s : Set X, IsClosed s → IsGδ s) : CountablyMetacompactSpace X := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  let : Countable U := hUc.to_subtype
  have hrep (u : U) : ∃ F : ℕ → Set X, (∀ n, IsClosed (F n)) ∧ ⋃ n, F n = u := by
    obtain ⟨G, hGo, hG⟩ := (hG _ (hUo u u.property).isClosed_compl).eq_iInter_nat
    exact ⟨fun n ↦ (G n)ᶜ, fun n ↦ (hGo n).isClosed_compl,
      by rw [← compl_iInter, ← hG, compl_compl]⟩
  choose F hFc hFU using hrep
  let A (i : U × ℕ) : Set X := F i.1 i.2
  let B (i : U × ℕ) : Set X := i.1
  have hAB (i : U × ℕ) : A i ⊆ B i := by
    change F i.1 i.2 ⊆ (i.1 : Set X)
    rw [← hFU i.1]
    exact subset_iUnion _ i.2
  have hA : ⋃ i, A i = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU ▸ mem_univ x)
    have he : u = ⋃ n, F ⟨u, hu⟩ n := (hFU ⟨u, hu⟩).symm
    rw [he] at hxu
    obtain ⟨n, hn⟩ := mem_iUnion.mp hxu
    exact mem_iUnion.mpr ⟨(⟨u, hu⟩, n), hn⟩
  obtain ⟨V, hVo, hV, hVf, hVB⟩ := pointFinite_refinement_of_countable_closed_cover A B
    (fun i ↦ hFc i.1 i.2) (fun i ↦ hUo i.1 i.1.property) hAB hA
  refine ⟨V, hVo, hV, hVf, fun v hv ↦ ?_⟩
  obtain ⟨i, hi⟩ := hVB v hv
  exact ⟨i.1, i.1.property, hi⟩

/-- A T₁ space consisting of a closed discrete set and countably many other points
is countably metacompact. -/
theorem countablyMetacompactSpace_of_closed_discrete_countable_compl
    {X : Type*} [TopologicalSpace X] [T1Space X] {D : Set X}
    (hDc : IsClosed D) (hDd : IsDiscrete D) (hcount : Dᶜ.Countable) :
    CountablyMetacompactSpace X := by
  apply countablyMetacompactSpace_of_closed_gdelta
  intro A _
  have hclosed : IsClosed (Aᶜ ∩ D) :=
    isClosed_of_subset_discrete_closed inter_subset_right hDd hDc
  have hc : (Aᶜ ∩ Dᶜ).Countable := hcount.mono inter_subset_right
  have he : A = (Aᶜ ∩ D)ᶜ ∩ (Aᶜ ∩ Dᶜ)ᶜ := by
    ext x
    simp only [mem_inter_iff, mem_compl_iff]
    tauto
  rw [he]
  exact hclosed.isOpen_compl.isGδ.inter hc.isGδ_compl

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.ClosedDiscreteMetacompactExamples
section _Consolidated_003

/-!
# Countable metacompactness from a closed discrete remainder

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- The rational sequence space is countably metacompact. -/
theorem RationalSequence.countablyMetacompactSpace : CountablyMetacompactSpace RationalSequence :=
  countablyMetacompactSpace_of_closed_discrete_countable_compl
    isClosed_irrationals isDiscrete_irrationals countable_compl_irrationals

/-- The strong ultrafilter space is countably metacompact. -/
theorem StrongUltrafilter.countablyMetacompactSpace :
    CountablyMetacompactSpace StrongUltrafilter := by
  let : TotallySeparatedSpace StrongUltrafilter := StrongUltrafilter.totallySeparatedSpace
  have hc : IsClosed (range StrongUltrafilter.free) :=
    isOpen_compl_iff.mp fun F hF ↦ absurd ⟨F, rfl⟩ hF
  have hd : IsDiscrete (range StrongUltrafilter.free) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨F, rfl⟩
    refine ⟨_, StrongUltrafilter.isOpen_insert_free_range_nat F, ?_⟩
    ext y
    constructor
    · rintro ⟨hy, G, rfl⟩
      rcases hy with hy | ⟨n, hn⟩
      · exact hy
      · exact absurd hn (StrongUltrafilter.nat_ne_free n G)
    · rintro rfl
      exact ⟨mem_insert _ _, F, rfl⟩
  apply countablyMetacompactSpace_of_closed_discrete_countable_compl hc hd
  apply (countable_range StrongUltrafilter.nat).mono
  intro x hx
  cases x with
  | inl n => exact ⟨n, rfl⟩
  | inr F => exact (hx ⟨F, rfl⟩).elim

/-- Pointed extensions over a countable set are countably metacompact. -/
theorem PointedExtension.countablyMetacompactSpace {D : Set ℝ} (hD : D.Countable) :
    CountablyMetacompactSpace (PointedExtension D) := by
  let : T2Space (PointedExtension D) :=
    T2Space.of_injective_continuous toReal.injective continuous_toReal
  have hc : IsClosed (toReal ⁻¹' Dᶜ : Set (PointedExtension D)) :=
    isOpen_preimage.isClosed_compl
  have hd : IsDiscrete (toReal ⁻¹' Dᶜ : Set (PointedExtension D)) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun y hy ↦
      ⟨_, isOpen_preimage_insert (x := toReal y) isOpen_univ (mem_univ _), ?_⟩
    refine Subset.antisymm (fun z ⟨hz, hzc⟩ ↦ ?_) (singleton_subset_iff.mpr ⟨by simp, hy⟩)
    rcases hz with hz | hz
    · exact toReal.injective hz
    · exact absurd hz.1 hzc
  apply countablyMetacompactSpace_of_closed_discrete_countable_compl hc hd
  simpa only [← preimage_compl, compl_compl] using hD.preimage toReal.injective

/-- The pointed rational extension is countably metacompact. -/
theorem PointedRationalExtension.countablyMetacompactSpace :
    CountablyMetacompactSpace PointedRationalExtension :=
  PointedExtension.countablyMetacompactSpace (countable_range _)

/-- The rational extension of the plane is countably metacompact. -/
theorem RationalExtensionPlane.countablyMetacompactSpace :
    CountablyMetacompactSpace RationalExtensionPlane := by
  let : T2Space RationalExtensionPlane :=
    T2Space.of_injective_continuous toPlane.injective continuous_toPlane
  have hc : IsClosed (toPlane ⁻¹' rationalPointsᶜ : Set RationalExtensionPlane) :=
    isOpen_preimage_rationalPoints.isClosed_compl
  have hd : IsDiscrete (toPlane ⁻¹' rationalPointsᶜ : Set RationalExtensionPlane) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun y hy ↦
      ⟨_, isOpen_preimage_insert (x := toPlane y) isOpen_univ (mem_univ _), ?_⟩
    refine Subset.antisymm (fun z ⟨hz, hzc⟩ ↦ ?_) (singleton_subset_iff.mpr ⟨by simp, hy⟩)
    rcases hz with hz | hz
    · exact toPlane.injective hz
    · exact absurd hz.1 hzc
  apply countablyMetacompactSpace_of_closed_discrete_countable_compl hc hd
  simpa only [← preimage_compl, compl_compl] using
    countable_rationalPoints.preimage toPlane.injective

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CountableRemainderMetacompact
section _Consolidated_004

/-!
# Closed refinements with countably many missing points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample

/-- Countably many closed subsets subordinate to a countable open cover suffice
for point-finite refinement when only countably many points remain uncovered. -/
theorem pointFinite_refinement_of_countable_closed_refinement_countable_remainder
    {X ι : Type*} [TopologicalSpace X] [T1Space X] [Countable ι]
    (U : ι → Set X) (hUo : ∀ i, IsOpen (U i)) (hU : ⋃ i, U i = univ)
    (F : ι → ℕ → Set X) (hFc : ∀ i n, IsClosed (F i n))
    (hFU : ∀ i n, F i n ⊆ U i) (hR : (⋃ i, ⋃ n, F i n)ᶜ.Countable) :
    ∃ V : Set (Set X), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ x, {v : V | x ∈ (v : Set X)}.Finite) ∧ ∀ v ∈ V, ∃ i, v ⊆ U i := by
  classical
  let R := (⋃ i, ⋃ n, F i n)ᶜ
  let : Countable R := hR.to_subtype
  have hex (x : R) : ∃ i, (x : X) ∈ U i := iUnion_eq_univ_iff.mp hU x
  choose f hf using hex
  let A : (ι × ℕ) ⊕ R → Set X := Sum.elim (fun p ↦ F p.1 p.2) (fun x ↦ {(x : X)})
  let B : (ι × ℕ) ⊕ R → Set X := Sum.elim (fun p ↦ U p.1) (fun x ↦ U (f x))
  have hAc : ∀ j, IsClosed (A j) := by
    rintro (⟨i, n⟩ | x)
    · exact hFc i n
    · exact isClosed_singleton
  have hBo : ∀ j, IsOpen (B j) := by
    rintro (⟨i, n⟩ | x)
    · exact hUo i
    · exact hUo (f x)
  have hAB : ∀ j, A j ⊆ B j := by
    rintro (⟨i, n⟩ | x)
    · exact hFU i n
    · exact singleton_subset_iff.mpr (hf x)
  have hA : ⋃ j, A j = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ R
    · exact mem_iUnion.mpr ⟨Sum.inr ⟨x, hx⟩, rfl⟩
    · have hx' : x ∈ ⋃ i, ⋃ n, F i n := not_not.mp hx
      obtain ⟨i, n, hn⟩ := mem_iUnion₂.mp hx'
      exact mem_iUnion.mpr ⟨Sum.inl (i, n), hn⟩
  obtain ⟨V, hVo, hV, hVf, hVB⟩ :=
    pointFinite_refinement_of_countable_closed_cover A B hAc hBo hAB hA
  refine ⟨V, hVo, hV, hVf, fun v hv ↦ ?_⟩
  obtain ⟨j, hj⟩ := hVB v hv
  rcases j with ⟨i, n⟩ | x
  · exact ⟨i, hj⟩
  · exact ⟨f x, hj⟩

/-- A closed discrete remainder can be assigned to a countable cover without
losing the existence of a point-finite refinement. -/
theorem pointFinite_refinement_of_countable_closed_refinement_discrete_remainder
    {X ι : Type*} [TopologicalSpace X] [T1Space X] [Countable ι]
    (U : ι → Set X) (hUo : ∀ i, IsOpen (U i)) (hU : ⋃ i, U i = univ)
    (F : ι → ℕ → Set X) (hFc : ∀ i n, IsClosed (F i n))
    (hFU : ∀ i n, F i n ⊆ U i)
    (hRc : IsClosed (⋃ i, ⋃ n, F i n)ᶜ) (hRd : IsDiscrete (⋃ i, ⋃ n, F i n)ᶜ) :
    ∃ V : Set (Set X), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ x, {v : V | x ∈ (v : Set X)}.Finite) ∧ ∀ v ∈ V, ∃ i, v ⊆ U i := by
  let R := (⋃ i, ⋃ n, F i n)ᶜ
  let G (i : ι) : ℕ → Set X
    | 0 => R ∩ U i
    | n + 1 => F i n
  apply pointFinite_refinement_of_countable_closed_refinement_countable_remainder U hUo hU G
  · intro i n
    cases n with
    | zero => exact isClosed_of_subset_discrete_closed inter_subset_left hRd hRc
    | succ n => exact hFc i n
  · intro i n
    cases n with
    | zero => exact inter_subset_right
    | succ n => exact hFU i n
  · have he : ⋃ i, ⋃ n, G i n = univ := by
      apply eq_univ_of_forall
      intro x
      by_cases hx : x ∈ R
      · obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hU x
        exact mem_iUnion₂.mpr ⟨i, 0, hx, hi⟩
      · obtain ⟨i, n, hn⟩ := mem_iUnion₂.mp (not_not.mp hx)
        exact mem_iUnion₂.mpr ⟨i, n + 1, hn⟩
    rw [he, compl_univ]
    exact countable_empty

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.DeletedDiameterMetacompact
section _Consolidated_005

/-!
# Countable metacompactness of the deleted diameter plane

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.DeletedDiameter
open DeletedDiscPlane

/-- Punctured basic neighbourhoods are Euclidean open. -/
theorem isOpen_nbhd_diff (p : ℝ × ℝ) (r : ℝ) :
    IsOpen (nbhd {a : ℝ | a ≠ 0} p r \ {p}) := by
  have he : nbhd {a : ℝ | a ≠ 0} p r \ {p} =
      disc p r ∩ {z | z.2 ≠ p.2} := by
    ext z
    constructor
    · rintro ⟨⟨hd, hz⟩, hne⟩
      refine ⟨hd, fun h2 ↦ ?_⟩
      have h1 : z.1 = p.1 := by
        by_contra h1
        exact hz ⟨h2, sub_ne_zero.mpr h1⟩
      exact hne (Prod.ext h1 h2)
    · rintro ⟨hd, h2⟩
      exact ⟨⟨hd, fun hz ↦ h2 hz.1⟩, fun he ↦ h2 (congrArg Prod.snd he)⟩
  rw [he]
  exact (isOpen_disc p r).inter (isClosed_eq continuous_snd continuous_const).isOpen_compl

/-- The points missing all Euclidean interiors of an open cover form a closed
discrete set. -/
theorem closed_discrete_compl_interiors {ι : Type*} (U : ι → Set DeletedDiameter)
    (hU : ∀ i, IsOpen (U i)) (hcover : ⋃ i, U i = univ) :
    let R := {z : DeletedDiameter | DeletedDiscPlane.toPlane z ∉
      ⋃ i, interior (DeletedDiscPlane.ofPlane ⁻¹' U i)}
    IsClosed R ∧ IsDiscrete R := by
  let E (i : ι) : Set (ℝ × ℝ) := interior (DeletedDiscPlane.ofPlane ⁻¹' U i)
  let R := {z : DeletedDiameter | DeletedDiscPlane.toPlane z ∉ ⋃ i, E i}
  refine ⟨(isOpen_iUnion fun i ↦ isOpen_interior).isClosed_compl.preimage
    continuous_toPlane, ?_⟩
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro z hz
  obtain ⟨i, hzi⟩ := iUnion_eq_univ_iff.mp hcover z
  obtain ⟨r, hr, hrU⟩ := hU i z hzi
  refine ⟨_, DeletedDiscPlane.isOpen_nbhd add_notMem (DeletedDiscPlane.toPlane z) r, ?_⟩
  ext y
  constructor
  · rintro ⟨⟨q, hq, rfl⟩, hy⟩
    by_contra hne
    apply hy
    refine mem_iUnion.mpr ⟨i, interior_maximal ?_ (isOpen_nbhd_diff _ _) ⟨hq, ?_⟩⟩
    · intro w hw
      exact hrU ⟨w, hw.1, rfl⟩
    · intro he
      exact hne (congrArg DeletedDiscPlane.ofPlane he)
  · intro he
    rw [mem_singleton_iff] at he
    subst y
    exact ⟨⟨_, mem_nbhd_self zero_notMem _ hr, rfl⟩, hz⟩

/-- The deleted diameter plane is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace DeletedDiameter := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  let C := U
  let : Countable C := hUc.to_subtype
  let V : C → Set DeletedDiameter := fun c ↦ c.val
  have hVo (c : C) : IsOpen (V c) := hUo c c.property
  have hV : ⋃ c, V c = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU ▸ mem_univ x)
    exact mem_iUnion.mpr ⟨⟨u, hu⟩, hxu⟩
  let E (c : C) : Set (ℝ × ℝ) := interior (DeletedDiscPlane.ofPlane ⁻¹' V c)
  have hex (c : C) : ∃ F : ℕ → Set (ℝ × ℝ),
      (∀ n, IsClosed (F n)) ∧ ⋃ n, F n = E c := by
    obtain ⟨G, hGo, hG⟩ := isOpen_interior.isClosed_compl.isGδ.eq_iInter_nat
      (s := (E c)ᶜ)
    exact ⟨fun n ↦ (G n)ᶜ, fun n ↦ (hGo n).isClosed_compl,
      by rw [← compl_iInter, ← hG, compl_compl]⟩
  choose F hFc hFE using hex
  let H (c : C) (n : ℕ) : Set DeletedDiameter := DeletedDiscPlane.toPlane ⁻¹' F c n
  have hHc (c : C) (n : ℕ) : IsClosed (H c n) :=
    (hFc c n).preimage continuous_toPlane
  have hHV (c : C) (n : ℕ) : H c n ⊆ V c := by
    intro x hx
    have hx' : DeletedDiscPlane.toPlane x ∈ E c := by
      rw [← hFE c]
      exact mem_iUnion.mpr ⟨n, hx⟩
    exact @interior_subset (ℝ × ℝ) _ (DeletedDiscPlane.ofPlane ⁻¹' V c)
      (DeletedDiscPlane.toPlane x) hx'
  have he : (⋃ c, ⋃ n, H c n)ᶜ =
      {z : DeletedDiameter | DeletedDiscPlane.toPlane z ∉ ⋃ c, E c} := by
    ext z
    simp only [mem_compl_iff, mem_iUnion, H, mem_ofPred_eq]
    simp only [← hFE, mem_iUnion]
    rfl
  have hR := closed_discrete_compl_interiors V hVo hV
  rw [← he] at hR
  obtain ⟨W, hWo, hW, hWf, hWV⟩ :=
    pointFinite_refinement_of_countable_closed_refinement_discrete_remainder
      V hVo hV H hHc hHV hR.1 hR.2
  refine ⟨W, hWo, hW, hWf, fun w hw ↦ ?_⟩
  obtain ⟨c, hc⟩ := hWV w hw
  exact ⟨c, c.property, hc⟩

end TopologyByExample.DeletedDiameter

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.DeletedRadiusMetacompact
section _Consolidated_006

/-!
# Metacompactness of the deleted radius plane

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.DeletedRadius
open DeletedDiscPlane

/-- Only countably many points of an open cover miss all Euclidean interiors. -/
theorem countable_compl_interiors {ι : Type*} (U : ι → Set DeletedRadius)
    (hU : ∀ i, IsOpen (U i)) (hcover : ⋃ i, U i = univ) :
    {z : DeletedRadius | DeletedDiscPlane.toPlane z ∉
      ⋃ i, interior (DeletedDiscPlane.ofPlane ⁻¹' U i)}.Countable := by
  let S := Ioi (0 : ℝ)
  let s : Set DeletedRadius := univ
  have hsU : s ⊆ ⋃ i, U i := by rw [hcover]
  set E : ι → Set (ℝ × ℝ) := fun i ↦ interior (DeletedDiscPlane.ofPlane ⁻¹' U i)
  have hcov : ∀ z ∈ s, ∃ i, ∃ r > 0,
      (DeletedDiscPlane.ofPlane '' nbhd S (DeletedDiscPlane.toPlane z) r : Set DeletedRadius) ⊆
        U i := by
    intro z hz
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hsU hz)
    obtain ⟨r, hr, hrU⟩ := hU i z hi
    exact ⟨i, r, hr, hrU⟩
  let z₀ : DeletedRadius := DeletedDiscPlane.ofPlane (0, 0)
  have hz₀ : z₀ ∈ s := mem_univ _
  have : Nonempty ι := ⟨(hcov z₀ hz₀).choose⟩
  choose! f r hr hsub using hcov
  set R := {z ∈ s | DeletedDiscPlane.toPlane z ∉ ⋃ i, E i}
  -- the points of `R` lie in no deleted punctured neighbourhood of another one
  have key : ∀ z ∈ R, ∀ w ∈ R, w ≠ z →
      DeletedDiscPlane.toPlane w ∉ nbhd S (DeletedDiscPlane.toPlane z) (r z) := by
    intro z hz w hw hne hwz
    refine hw.2 (mem_iUnion.2 ⟨f z, interior_maximal ?_ (isOpen_nbhd_diff _ _) ⟨hwz, ?_⟩⟩)
    · intro q hq
      exact hsub z hz.1 ⟨q, hq.1, rfl⟩
    · exact fun h ↦ hne (DeletedDiscPlane.toPlane_injective h)
  have hR : R.Countable := by
    have hRU : R = ⋃ n : ℕ, {z ∈ R | 1 / ((n : ℝ) + 1) < r z} := by
      ext z
      simp only [mem_iUnion, mem_sep_iff]
      refine ⟨fun hz ↦ ?_, fun ⟨_, hz, _⟩ ↦ hz⟩
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (hr z hz.1)
      exact ⟨n, hz, hn⟩
    rw [hRU]
    refine countable_iUnion fun n ↦ ?_
    set ρ : ℝ := 1 / ((n : ℝ) + 1)
    refine Set.PairwiseDisjoint.countable_of_isOpen
      (s := fun z : DeletedRadius ↦ Metric.ball (DeletedDiscPlane.toPlane z) (ρ / 4)) ?_
      (fun _ _ ↦ Metric.isOpen_ball)
      (fun _ _ ↦ ⟨_, Metric.mem_ball_self (by positivity)⟩)
    intro z hz w hw hne
    refine Set.disjoint_left.2 fun q hqz hqw ↦ ?_
    have hd : dist (DeletedDiscPlane.toPlane z) (DeletedDiscPlane.toPlane w) < ρ / 2 := by
      rw [Metric.mem_ball] at hqz hqw
      linarith [dist_triangle_left (DeletedDiscPlane.toPlane z) (DeletedDiscPlane.toPlane w) q]
    have hwz := key z hz.1 w hw.1 (Ne.symm hne)
    have hzw := key w hw.1 z hz.1 hne
    have h1 : DeletedDiscPlane.toPlane w ∈ deleted S (DeletedDiscPlane.toPlane z) := by
      by_contra h
      exact hwz ⟨mem_disc_of_dist_lt hz.2.le hd, h⟩
    have h2 : DeletedDiscPlane.toPlane z ∈ deleted S (DeletedDiscPlane.toPlane w) := by
      by_contra h
      exact hzw ⟨mem_disc_of_dist_lt hw.2.le (by rwa [dist_comm]), h⟩
    have a := h1.2
    have b := h2.2
    simp only [S, mem_Ioi, sub_pos] at a b
    exact lt_asymm a b
  simpa only [R, s, mem_univ, true_and] using hR

/-- The deleted radius plane is metacompact. -/
theorem metacompactSpace : MetacompactSpace DeletedRadius := by
  classical
  let : HereditarilyLindelofSpace DeletedRadius := hereditarilyLindelofSpace
  refine ⟨fun U hUo hU ↦ ?_⟩
  obtain ⟨C, hCU, hCc, hCcov⟩ := isLindelof_univ.elim_countable_subcover_image
    (c := id) hUo (by
      simpa only [id, ← sUnion_eq_biUnion, hU] using
        (subset_univ (univ : Set DeletedRadius)))
  let : Countable C := hCc.to_subtype
  let V : C → Set DeletedRadius := fun c ↦ c.val
  have hVo (c : C) : IsOpen (V c) := hUo c (hCU c.property)
  have hV : ⋃ c, V c = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.mp (hCcov (mem_univ x))
    exact mem_iUnion.mpr ⟨⟨u, hu⟩, hxu⟩
  let E (c : C) : Set (ℝ × ℝ) := interior (DeletedDiscPlane.ofPlane ⁻¹' V c)
  have hex (c : C) : ∃ F : ℕ → Set (ℝ × ℝ),
      (∀ n, IsClosed (F n)) ∧ ⋃ n, F n = E c := by
    obtain ⟨G, hGo, hG⟩ := isOpen_interior.isClosed_compl.isGδ.eq_iInter_nat
      (s := (E c)ᶜ)
    exact ⟨fun n ↦ (G n)ᶜ, fun n ↦ (hGo n).isClosed_compl,
      by rw [← compl_iInter, ← hG, compl_compl]⟩
  choose F hFc hFE using hex
  let H (c : C) (n : ℕ) : Set DeletedRadius := DeletedDiscPlane.toPlane ⁻¹' F c n
  have hHc (c : C) (n : ℕ) : IsClosed (H c n) :=
    (hFc c n).preimage continuous_toPlane
  have hHV (c : C) (n : ℕ) : H c n ⊆ V c := by
    intro x hx
    have hx' : DeletedDiscPlane.toPlane x ∈ E c := by
      rw [← hFE c]
      exact mem_iUnion.mpr ⟨n, hx⟩
    exact @interior_subset (ℝ × ℝ) _ (DeletedDiscPlane.ofPlane ⁻¹' V c)
      (DeletedDiscPlane.toPlane x) hx'
  have hR : (⋃ c, ⋃ n, H c n)ᶜ.Countable := by
    have he : (⋃ c, ⋃ n, H c n)ᶜ =
        {z : DeletedRadius | DeletedDiscPlane.toPlane z ∉ ⋃ c, E c} := by
      ext z
      simp only [mem_compl_iff, mem_iUnion, H, mem_ofPred_eq]
      simp only [← hFE, mem_iUnion]
      rfl
    rw [he]
    exact countable_compl_interiors V hVo hV
  obtain ⟨W, hWo, hW, hWf, hWV⟩ :=
    pointFinite_refinement_of_countable_closed_refinement_countable_remainder
      V hVo hV H hHc hHV hR
  refine ⟨W, hWo, hW, hWf, fun w hw ↦ ?_⟩
  obtain ⟨c, hc⟩ := hWV w hw
  exact ⟨c, hCU c.property, hc⟩

end TopologyByExample.DeletedRadius

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.KatetovMetacompact
section _Consolidated_007

/-!
# Countable metacompactness of Katětov's subspace

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.KatetovSubspace

/-- Katětov's subspace is countably metacompact for every free ultrafilter parameter. -/
theorem countablyMetacompactSpace {v : Ultrafilter ℕ} (hv : (v : Filter ℕ) ≤ cofinite) :
    CountablyMetacompactSpace (KatetovSubspace v) := by
  apply countablyMetacompactSpace_of_closed_discrete_countable_compl
    (D := {x : KatetovSubspace v | x.val ∉ range pure})
    isOpen_setOf_mem_range_pure.isClosed_compl
  · refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun x hx ↦ ?_
    obtain ⟨r, hr, hrx⟩ : ∃ r, Irrational r ∧ point v r = x.val :=
      (mem_katetovSet.1 x.property).resolve_left fun ⟨k, hk⟩ ↦ hx ⟨k, hk.symm⟩
    refine ⟨Subtype.val ⁻¹' {u | range (code r) ∈ u},
      (ultrafilter_isOpen_basic _).preimage continuous_subtypeVal, ?_⟩
    ext y
    refine ⟨fun ⟨hy, hyp⟩ ↦ Subtype.ext ((eq_of_mem_of_notMem_range_pure hv hy hyp).trans hrx),
      ?_⟩
    rintro rfl
    exact ⟨by simp [← hrx, range_code_mem], hx⟩
  · apply (countable_range (nat v)).mono
    intro x hx
    have hx' : x.val ∈ range pure := not_not.mp hx
    obtain ⟨k, hk⟩ := hx'
    exact ⟨k, Subtype.ext hk⟩

/-- The canonical Katětov subspace is countably metacompact. -/
theorem countablyMetacompactSpace_hyperfilter :
    CountablyMetacompactSpace (KatetovSubspace (hyperfilter ℕ)) :=
  countablyMetacompactSpace hyperfilter_le_cofinite

end TopologyByExample.KatetovSubspace

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.OriginsMetacompact
section _Consolidated_008

/-!
# Countable metacompactness of lines with several origins

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- Splitting one point preserves the property that every closed set is a G-delta. -/
theorem WithOrigins.closed_gdelta {X I : Type*} [TopologicalSpace X] [T1Space X]
    [PerfectlyNormalSpace X] [Nonempty I] {p : X} {A : Set (WithOrigins X p I)}
    (hA : IsClosed A) : IsGδ A := by
  classical
  let i : I := Classical.choice inferInstance
  let D : Set (WithOrigins X p I) := proj ⁻¹' {p}
  have hD : IsGδ D := isClosed_singleton.isGδ.preimage continuous_proj
  have hB : IsGδ (proj ⁻¹' (chart i ⁻¹' A) : Set (WithOrigins X p I)) :=
    (hA.preimage (continuous_chart i)).isGδ.preimage continuous_proj
  have hDc : IsClosed D := isClosed_singleton.preimage continuous_proj
  let T : Set I := {j | origin j ∉ A}
  have hT : IsOpen ((origin '' T : Set (WithOrigins X p I))ᶜ) :=
    (isClosed_origin_image T).isOpen_compl
  have he : A = ((proj ⁻¹' (chart i ⁻¹' A)) ∩ Dᶜ) ∪
      (D ∩ (origin '' T)ᶜ) := by
    ext q
    obtain ⟨x, j, rfl⟩ := exists_mk q
    by_cases hx : x = p
    · subst x
      simp only [mem_union, mem_inter_iff, mem_preimage, proj_mk, mem_compl_iff,
        D, mem_singleton_iff, not_true_eq_false, and_false, false_or, true_and]
      constructor
      · intro ha ⟨k, hk, hkj⟩
        exact hk (hkj ▸ ha)
      · intro ha
        by_contra h
        exact ha ⟨j, h, rfl⟩
    · have hm : mk x i = (mk x j : WithOrigins X p I) := mk_eq_mk_of_ne hx i j
      simp [D, hx, chart, hm]
  rw [he]
  exact (hB.inter hDc.isOpen_compl.isGδ).union (hD.inter hT.isGδ)

/-- Every line with an arbitrary set of origins is countably metacompact. -/
theorem LineWithOrigins.countablyMetacompactSpace {I : Type*} :
    CountablyMetacompactSpace (LineWithOrigins I) := by
  cases isEmpty_or_nonempty I
  · infer_instance
  · exact countablyMetacompactSpace_of_closed_gdelta fun _ h ↦ WithOrigins.closed_gdelta h

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.PerfectOrderParacompact
section _Consolidated_009

/-!
# Linearly ordered spaces in which closed sets are `Gδ` are paracompact

Let `X` be a linear order with its order topology, and suppose every closed set of `X` is a `Gδ`
set. Then `X` is paracompact (`paracompactSpace_of_orderTopology_of_isGδ`). In particular a
perfectly normal linearly ordered space is paracompact
(`paracompactSpace_of_orderTopology_of_perfectlyNormalSpace`).

## Proof

Fix an open cover `𝒰`. Call two points *linked* when the closed interval between them is covered
by finitely many members of `𝒰`. This is an equivalence relation whose classes are convex and
open, hence also closed. It suffices to refine `𝒰` on each class `E` by a locally finite family of
open subsets of `E`, and by symmetry to do this on the part `R` of `E` to the right of a point `e`.

If `R` has a greatest element `m`, finitely many members of `𝒰` cover `[e, m]`. Otherwise `R` has
no supremum, because `E` is closed. The main step (`exists_cofinal_isWF_closed_discrete`) is that
`R` then has a cofinal, well-ordered subset `C` all of whose subsets are closed. Given `C`, write
`c⁺` for the successor of `c` in `C` and let `O c` be the set of the points of `E` that lie
below `c⁺` and strictly above every element of `C` below `c`. These sets are open, every point of
`E` lies in one of them, and `O c` meets `O c'` only when `c` and `c'` are equal or adjacent. The
traces on `O c` of finitely many members of `𝒰` covering `[e, c⁺]` form the refinement.

For the main step, take a cofinal well-ordered subset `W` of `R` and let `S` be the set of the
elements of `W` that are not limits of smaller elements of `W`; it is cofinal and relatively
discrete. Its set of accumulation points is closed, hence an intersection of open sets `Uₙ`, and
every subset of `S \ Uₙ` is closed. If some `S \ Uₙ` is cofinal we are done. Otherwise each
`S \ Uₙ` is bounded in `W`, so `W` has a countable cofinal subset, and the range of a monotone
cofinal sequence has the required properties because `R` has no supremum.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample

namespace PerfectOrder

variable {X : Type*} [LinearOrder X]

/-! ### Well-ordered cofinal subsets -/

/-- Every set in a linear order has a well-ordered cofinal subset. -/
theorem exists_isWF_cofinal (R : Set X) :
    ∃ W ⊆ R, W.IsWF ∧ ∀ r ∈ R, ∃ w ∈ W, r ≤ w := by
  have hwf : WellFounded (WellOrderingRel : X → X → Prop) := WellOrderingRel.isWellOrder.wf
  refine ⟨{r | r ∈ R ∧ ∀ s ∈ R, WellOrderingRel s r → s < r}, fun r hr => hr.1, ?_, fun r hr => ?_⟩
  · refine Set.WellFoundedOn.mono' (r := WellOrderingRel) (fun a ha b hb hab => ?_)
      hwf.wellFoundedOn
    by_contra hnab
    by_cases hba : WellOrderingRel b a
    · exact (ha.2 b hb.1 hba).not_gt hab
    · exact hab.ne (Std.Trichotomous.trichotomous (r := WellOrderingRel) a b hnab hba)
  · have hne : {s | s ∈ R ∧ r ≤ s}.Nonempty := ⟨r, hr, le_rfl⟩
    refine ⟨hwf.min _ hne, ⟨(hwf.min_mem _ hne).1, fun t ht htlt => ?_⟩, (hwf.min_mem _ hne).2⟩
    by_contra hlt
    exact hwf.not_lt_min {s | s ∈ R ∧ r ≤ s} (x := t)
      ⟨ht, (hwf.min_mem _ hne).2.trans (not_lt.1 hlt)⟩ htlt

/-- A nonempty subset of a well-ordered set has a least element. -/
theorem exists_least_of_isWF {C A : Set X} (hC : C.IsWF) (hA : A ⊆ C) (hne : A.Nonempty) :
    ∃ a ∈ A, ∀ b ∈ A, a ≤ b :=
  ⟨(hC.mono hA).min hne, (hC.mono hA).min_mem hne, fun _ hb => (hC.mono hA).min_le hne hb⟩

/-- In a well-ordered set without a greatest element every element has a successor. -/
theorem exists_succ_of_isWF {C : Set X} (hC : C.IsWF) (hmax : ∀ c ∈ C, ∃ d ∈ C, c < d) :
    ∀ c ∈ C, ∃ v ∈ C, c < v ∧ ∀ u ∈ C, c < u → v ≤ u := by
  intro c hc
  obtain ⟨d, hd, hcd⟩ := hmax c hc
  obtain ⟨v, ⟨hvC, hcv⟩, hv⟩ :=
    exists_least_of_isWF hC (A := {d | d ∈ C ∧ c < d}) (fun d hd => hd.1) ⟨d, hd, hcd⟩
  exact ⟨v, hvC, hcv, fun u hu hcu => hv u ⟨hu, hcu⟩⟩

/-- The running maximum of a sequence. -/
def runMax (f : ℕ → X) : ℕ → X
  | 0 => f 0
  | n + 1 => max (runMax f n) (f (n + 1))

/-- The running maximum is monotone. -/
theorem runMax_monotone (f : ℕ → X) : Monotone (runMax f) :=
  monotone_nat_of_le_succ fun _ => le_max_left _ _

/-- A sequence is below its running maximum. -/
theorem le_runMax (f : ℕ → X) : ∀ n, f n ≤ runMax f n
  | 0 => le_rfl
  | _ + 1 => le_max_right _ _

/-- The running maximum takes values in every set containing the sequence. -/
theorem runMax_mem {f : ℕ → X} {W : Set X} (hf : ∀ n, f n ∈ W) : ∀ n, runMax f n ∈ W
  | 0 => hf 0
  | n + 1 => by
    rcases max_choice (runMax f n) (f (n + 1)) with h | h
    · exact (show runMax f (n + 1) = runMax f n from h) ▸ runMax_mem hf n
    · exact (show runMax f (n + 1) = f (n + 1) from h) ▸ hf (n + 1)

variable [TopologicalSpace X] [OrderTopology X]

/-! ### Cofinal closed discrete sets -/

/-- The strict upper bounds of a closed set form an open set. -/
theorem isOpen_setOf_forall_lt {D : Set X} (hD : IsClosed D) : IsOpen {x | ∀ d ∈ D, d < x} := by
  refine isOpen_iff_mem_nhds.2 fun x hx => ?_
  rcases D.eq_empty_or_nonempty with rfl | ⟨d₀, hd₀⟩
  · exact mem_of_superset univ_mem fun y _ d hd => absurd hd (notMem_empty d)
  · have hxD : x ∉ D := fun h => lt_irrefl x (hx x h)
    obtain ⟨l, hl, hsub⟩ :=
      exists_Ioc_subset_of_mem_nhds (hD.isOpen_compl.mem_nhds hxD) ⟨d₀, hx d₀ hd₀⟩
    refine mem_of_superset (Ioi_mem_nhds hl) fun y hy d hd => ?_
    have hdl : d ≤ l := not_lt.1 fun hld => hsub ⟨hld, (hx d hd).le⟩ hd
    exact hdl.trans_lt hy

/-- Let closed sets be `Gδ`. A nonempty set `R` with no greatest element and no supremum has a
cofinal well-ordered subset all of whose subsets are closed. -/
theorem exists_cofinal_isWF_closed_discrete (hG : ∀ s : Set X, IsClosed s → IsGδ s) {R : Set X}
    (hne : R.Nonempty) (hmax : ∀ r ∈ R, ∃ r' ∈ R, r < r')
    (hsup : ∀ b ∈ upperBounds R, ∃ b' ∈ upperBounds R, b' < b) :
    ∃ C ⊆ R, C.IsWF ∧ (∀ r ∈ R, ∃ c ∈ C, r ≤ c) ∧ ∀ D ⊆ C, IsClosed D := by
  obtain ⟨W, hWR, hWF, hWcof⟩ := exists_isWF_cofinal R
  have hWmax : ∀ w ∈ W, ∃ v ∈ W, w < v := fun w hw => by
    obtain ⟨r', hr', hlt⟩ := hmax w (hWR hw)
    obtain ⟨v, hv, hle⟩ := hWcof r' hr'
    exact ⟨v, hv, hlt.trans_le hle⟩
  choose! sc hscW hsclt hscmin using exists_succ_of_isWF hWF hWmax
  -- the elements of `W` that are not limits of smaller elements of `W`
  let S : Set X := {s | s ∈ W ∧ s ∉ closure (W ∩ Iio s)}
  have hscS : ∀ w ∈ W, sc w ∈ S := fun w hw => by
    refine ⟨hscW w hw, fun hcl => ?_⟩
    have hsub : W ∩ Iio (sc w) ⊆ Iic w := fun u hu =>
      not_lt.1 fun hwu => (hscmin w hw u hu.1 hwu).not_gt hu.2
    exact (closure_minimal hsub isClosed_Iic hcl).not_gt (hsclt w hw)
  -- a neighbourhood of `s ∈ S` meeting `W` only in `s`
  let N : X → Set X := fun s => (closure (W ∩ Iio s))ᶜ ∩ Iio (sc s)
  have hNo : ∀ s, IsOpen (N s) := fun s => isClosed_closure.isOpen_compl.inter isOpen_Iio
  have hNs : ∀ s ∈ S, s ∈ N s := fun s hs => ⟨hs.2, hsclt s hs.1⟩
  have hNW : ∀ s ∈ S, N s ∩ W ⊆ {s} := fun s hs u hu => by
    have h1 : ¬ u < s := fun h => hu.1.1 (subset_closure ⟨hu.2, h⟩)
    have h2 : ¬ s < u := fun h => (hscmin s hs.1 u hu.2 h).not_gt hu.1.2
    exact le_antisymm (not_lt.1 h2) (not_lt.1 h1)
  let V : Set X := ⋃ s ∈ S, N s
  have hVo : IsOpen V := isOpen_biUnion fun s _ => hNo s
  obtain ⟨𝒯, hTo, hTc, hH⟩ := hG (closure S ∩ Vᶜ) (isClosed_closure.inter hVo.isClosed_compl)
  -- every subset of `S \ t` is closed
  have hcd : ∀ t ∈ 𝒯, ∀ D ⊆ S \ t, IsClosed D := by
    intro t ht D hD
    refine isClosed_of_closure_subset fun x hx => ?_
    have hxS : x ∈ closure S := closure_mono (fun d hd => (hD hd).1) hx
    have hxt : x ∈ tᶜ :=
      closure_minimal (fun d hd => (hD hd).2) (hTo t ht).isClosed_compl hx
    have hxV : x ∈ V := by
      by_contra hxV
      have hmem : x ∈ ⋂₀ 𝒯 := hH ▸ (⟨hxS, hxV⟩ : x ∈ closure S ∩ Vᶜ)
      exact hxt (hmem t ht)
    obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hxV
    have hx' : x ∈ closure (N s ∩ D) := (hNo s).inter_closure ⟨hxs, hx⟩
    have hsub : N s ∩ D ⊆ {s} := fun u hu => hNW s hs ⟨hu.1, (hD hu.2).1.1⟩
    have hxs' : x = s := closure_minimal hsub isClosed_singleton hx'
    obtain ⟨u, hu⟩ : (N s ∩ D).Nonempty := closure_nonempty_iff.1 ⟨x, hx'⟩
    have hus : u = s := hsub hu
    rw [hxs', ← hus]
    exact hu.2
  by_cases hA : ∃ t ∈ 𝒯, ∀ w ∈ W, ∃ s ∈ S \ t, w ≤ s
  · obtain ⟨t, ht, hcof⟩ := hA
    refine ⟨S \ t, fun s hs => hWR hs.1.1, hWF.mono fun s hs => hs.1.1, fun r hr => ?_, hcd t ht⟩
    obtain ⟨w, hw, hrw⟩ := hWcof r hr
    obtain ⟨s, hs, hws⟩ := hcof w hw
    exact ⟨s, hs, hrw.trans hws⟩
  · have hB : ∀ t ∈ 𝒯, ∃ w ∈ W, ∀ s ∈ S \ t, s < w := fun t ht => by
      by_contra hcon
      refine hA ⟨t, ht, fun w hw => ?_⟩
      by_contra hw'
      exact hcon ⟨w, hw, fun s hs => not_le.1 fun hws => hw' ⟨s, hs, hws⟩⟩
    obtain ⟨w₀, hw₀⟩ : W.Nonempty := by
      obtain ⟨r, hr⟩ := hne
      obtain ⟨w, hw, -⟩ := hWcof r hr
      exact ⟨w, hw⟩
    have : Nonempty X := ⟨w₀⟩
    choose! b hbW hb using hB
    have hBcof : ∀ w ∈ W, ∃ t ∈ 𝒯, w < b t := fun w hw => by
      have hs := hscS w hw
      have hnH : sc w ∉ ⋂₀ 𝒯 := by
        rw [← hH]
        exact fun h => h.2 (mem_biUnion hs (hNs _ hs))
      obtain ⟨t, ht, hst⟩ : ∃ t ∈ 𝒯, sc w ∉ t := by
        by_contra hcon
        exact hnH fun t ht => by_contra fun hst => hcon ⟨t, ht, hst⟩
      exact ⟨t, ht, (hsclt w hw).trans (hb t ht (sc w) ⟨hs, hst⟩)⟩
    have hBne : (b '' 𝒯).Nonempty := by
      obtain ⟨t, ht, -⟩ := hBcof w₀ hw₀
      exact ⟨b t, mem_image_of_mem b ht⟩
    obtain ⟨f, hf⟩ := (hTc.image b).exists_eq_range hBne
    have hfW : ∀ n, f n ∈ W := fun n => by
      obtain ⟨t, ht, htn⟩ : f n ∈ b '' 𝒯 := hf ▸ mem_range_self n
      exact htn ▸ hbW t ht
    have hcW : ∀ n, runMax f n ∈ W := runMax_mem hfW
    have hccof : ∀ r ∈ R, ∃ n, r ≤ runMax f n := fun r hr => by
      obtain ⟨w, hw, hrw⟩ := hWcof r hr
      obtain ⟨t, ht, hwt⟩ := hBcof w hw
      obtain ⟨n, hn⟩ : b t ∈ range f := hf ▸ mem_image_of_mem b ht
      exact ⟨n, hrw.trans (hwt.le.trans (hn ▸ le_runMax f n))⟩
    refine ⟨range (runMax f), ?_, hWF.mono ?_, fun r hr => ?_, fun D hD => ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact hWR (hcW n)
    · rintro _ ⟨n, rfl⟩
      exact hcW n
    · obtain ⟨n, hn⟩ := hccof r hr
      exact ⟨runMax f n, mem_range_self n, hn⟩
    · refine isClosed_of_closure_subset fun x hx => ?_
      by_cases hxn : ∃ n, x < runMax f n
      · obtain ⟨n, hn⟩ := hxn
        have hx' : x ∈ closure (Iio (runMax f n) ∩ D) := isOpen_Iio.inter_closure ⟨hn, hx⟩
        have hfin : (Iio (runMax f n) ∩ D).Finite := by
          refine ((finite_Iio n).image (runMax f)).subset fun d hd => ?_
          obtain ⟨k, rfl⟩ := hD hd.2
          exact ⟨k, lt_of_not_ge fun hnk => (runMax_monotone f hnk).not_gt hd.1, rfl⟩
        rw [hfin.isClosed.closure_eq] at hx'
        exact hx'.2
      · have hub : x ∈ upperBounds R := fun r hr => by
          obtain ⟨n, hn⟩ := hccof r hr
          exact hn.trans (not_lt.1 fun h => hxn ⟨n, h⟩)
        obtain ⟨b', hb', hlt⟩ := hsup x hub
        have hx' : x ∈ closure (Ioi b' ∩ D) := isOpen_Ioi.inter_closure ⟨hlt, hx⟩
        have hempty : Ioi b' ∩ D = ∅ := eq_empty_of_forall_notMem fun d hd => by
          obtain ⟨k, rfl⟩ := hD hd.2
          exact (hb' (hWR (hcW k))).not_gt hd.1
        rw [hempty, closure_empty] at hx'
        exact absurd hx' (notMem_empty x)

/-! ### Linked points -/

/-- Two points are linked by `𝒰` when the closed interval between them is covered by finitely
many members of `𝒰`. -/
def FinLinked (𝒰 : Set (Set X)) (x y : X) : Prop :=
  ∃ F ⊆ 𝒰, F.Finite ∧ uIcc x y ⊆ ⋃₀ F

variable {𝒰 : Set (Set X)}

omit [TopologicalSpace X] [OrderTopology X] in
/-- Every point is linked to itself by a cover. -/
theorem FinLinked.refl (h𝒰 : ⋃₀ 𝒰 = univ) (x : X) : FinLinked 𝒰 x x := by
  obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (h𝒰 ▸ mem_univ x : x ∈ ⋃₀ 𝒰)
  refine ⟨{u}, singleton_subset_iff.2 hu, finite_singleton u, ?_⟩
  rw [uIcc_self, sUnion_singleton]
  exact singleton_subset_iff.2 hxu

omit [TopologicalSpace X] [OrderTopology X] in
/-- Being linked is symmetric. -/
theorem FinLinked.symm {x y : X} (h : FinLinked 𝒰 x y) : FinLinked 𝒰 y x := by
  obtain ⟨F, hF, hfin, hcov⟩ := h
  exact ⟨F, hF, hfin, uIcc_comm x y ▸ hcov⟩

omit [TopologicalSpace X] [OrderTopology X] in
/-- Being linked is transitive. -/
theorem FinLinked.trans {x y z : X} (h₁ : FinLinked 𝒰 x y) (h₂ : FinLinked 𝒰 y z) :
    FinLinked 𝒰 x z := by
  obtain ⟨F₁, hF₁, hfin₁, h₁⟩ := h₁
  obtain ⟨F₂, hF₂, hfin₂, h₂⟩ := h₂
  refine ⟨F₁ ∪ F₂, union_subset hF₁ hF₂, hfin₁.union hfin₂,
    (uIcc_subset_uIcc_union_uIcc (b := y)).trans ?_⟩
  rw [sUnion_union]
  exact union_subset_union h₁ h₂

/-- The points linked to a given point form an open set. -/
theorem isOpen_setOf_finLinked (h𝒰o : ∀ u ∈ 𝒰, IsOpen u) (h𝒰 : ⋃₀ 𝒰 = univ) (e : X) :
    IsOpen {x | FinLinked 𝒰 e x} := by
  refine isOpen_iff_mem_nhds.2 fun x hx => ?_
  obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (h𝒰 ▸ mem_univ x : x ∈ ⋃₀ 𝒰)
  refine mem_of_superset (ordConnectedComponent_mem_nhds.2 ((h𝒰o u hu).mem_nhds hxu))
    fun z hz => FinLinked.trans hx ⟨{u}, singleton_subset_iff.2 hu, finite_singleton u, ?_⟩
  rw [sUnion_singleton]
  exact mem_ordConnectedComponent.1 hz

/-- The points linked to a given point form a closed set. -/
theorem isClosed_setOf_finLinked (h𝒰o : ∀ u ∈ 𝒰, IsOpen u) (h𝒰 : ⋃₀ 𝒰 = univ) (e : X) :
    IsClosed {x | FinLinked 𝒰 e x} := by
  refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun x hx => ?_)
  exact mem_of_superset ((isOpen_setOf_finLinked h𝒰o h𝒰 x).mem_nhds (FinLinked.refl h𝒰 x))
    fun z hz hez => hx (FinLinked.trans hez (FinLinked.symm hz))

/-! ### Locally finite sets of sets -/

/-- A set of sets is locally finite when every point has a neighbourhood meeting only finitely
many of its members. -/
def LocFinSets (𝒱 : Set (Set X)) : Prop :=
  ∀ x, ∃ N ∈ 𝓝 x, {v | v ∈ 𝒱 ∧ (v ∩ N).Nonempty}.Finite

omit [LinearOrder X] [OrderTopology X] in
/-- A locally finite set of sets is a locally finite family. -/
theorem LocFinSets.locallyFinite {𝒱 : Set (Set X)} (h : LocFinSets 𝒱) :
    LocallyFinite fun v : 𝒱 => (v : Set X) := fun x =>
  let ⟨N, hN, hfin⟩ := h x
  ⟨N, hN, (hfin.preimage Subtype.val_injective.injOn).subset fun v hv => ⟨v.property, hv⟩⟩

omit [LinearOrder X] [OrderTopology X] in
/-- The union of two locally finite sets of sets is locally finite. -/
theorem LocFinSets.union {𝒱₁ 𝒱₂ : Set (Set X)} (h₁ : LocFinSets 𝒱₁) (h₂ : LocFinSets 𝒱₂) :
    LocFinSets (𝒱₁ ∪ 𝒱₂) := fun x => by
  obtain ⟨N₁, hN₁, hfin₁⟩ := h₁ x
  obtain ⟨N₂, hN₂, hfin₂⟩ := h₂ x
  refine ⟨N₁ ∩ N₂, inter_mem hN₁ hN₂, (hfin₁.union hfin₂).subset ?_⟩
  rintro v ⟨hv | hv, y, hyv, hy₁, hy₂⟩
  · exact Or.inl ⟨hv, y, hyv, hy₁⟩
  · exact Or.inr ⟨hv, y, hyv, hy₂⟩

/-! ### Refining a cover on one side of a point -/

/-- Let closed sets be `Gδ`, let `E` be an open and closed set and `e ∈ E`, and suppose that for
every `x ∈ E` above `e` the interval `[e, x]` is covered by finitely many members of `𝒰`. Then
the part of `E` above `e` is covered by a locally finite set of open subsets of `E`, each
contained in a member of `𝒰`. -/
theorem exists_locFinSets_half (hG : ∀ s : Set X, IsClosed s → IsGδ s)
    (h𝒰o : ∀ u ∈ 𝒰, IsOpen u) {E : Set X} (hEo : IsOpen E) (hEc : IsClosed E) {e : X}
    (he : e ∈ E) (hfin : ∀ x ∈ E, e ≤ x → ∃ F ⊆ 𝒰, F.Finite ∧ Icc e x ⊆ ⋃₀ F) :
    ∃ 𝒱 : Set (Set X), (∀ v ∈ 𝒱, IsOpen v ∧ v ⊆ E ∧ ∃ u ∈ 𝒰, v ⊆ u) ∧
      E ∩ Ici e ⊆ ⋃₀ 𝒱 ∧ LocFinSets 𝒱 := by
  have heR : e ∈ E ∩ Ici e := ⟨he, self_mem_Ici⟩
  by_cases hmax : ∃ m ∈ E ∩ Ici e, ∀ r ∈ E ∩ Ici e, r ≤ m
  · -- a greatest element: finitely many members of `𝒰` suffice
    obtain ⟨m, hm, hmle⟩ := hmax
    obtain ⟨F, hF, hFfin, hcov⟩ := hfin m hm.1 hm.2
    refine ⟨(fun u => u ∩ E) '' F, ?_, fun r hr => ?_, fun x => ?_⟩
    · rintro _ ⟨u, hu, rfl⟩
      exact ⟨(h𝒰o u (hF hu)).inter hEo, inter_subset_right, u, hF hu, inter_subset_left⟩
    · obtain ⟨u, hu, hru⟩ := mem_sUnion.1 (hcov ⟨hr.2, hmle r hr⟩)
      exact mem_sUnion.2 ⟨u ∩ E, mem_image_of_mem _ hu, hru, hr.1⟩
    · exact ⟨univ, univ_mem, (hFfin.image _).subset fun v hv => hv.1⟩
  · have hmax' : ∀ r ∈ E ∩ Ici e, ∃ r' ∈ E ∩ Ici e, r < r' := fun r hr => by
      by_contra hcon
      exact hmax ⟨r, hr, fun r' hr' => not_lt.1 fun h => hcon ⟨r', hr', h⟩⟩
    -- no supremum, because `E ∩ Ici e` is closed
    have hsup : ∀ b ∈ upperBounds (E ∩ Ici e), ∃ b' ∈ upperBounds (E ∩ Ici e), b' < b := by
      intro b hb
      by_contra hcon
      have hlub : IsLUB (E ∩ Ici e) b :=
        ⟨hb, fun b' hb' => not_lt.1 fun h => hcon ⟨b', hb', h⟩⟩
      have hbR : b ∈ E ∩ Ici e :=
        (hEc.inter isClosed_Ici).closure_subset (hlub.mem_closure ⟨e, heR⟩)
      obtain ⟨r, hr, hlt⟩ := hmax' b hbR
      exact (hb hr).not_gt hlt
    obtain ⟨C, hCR, hCwf, hCcof, hCcd⟩ :=
      exists_cofinal_isWF_closed_discrete hG ⟨e, heR⟩ hmax' hsup
    have hCmax : ∀ c ∈ C, ∃ d ∈ C, c < d := fun c hc => by
      obtain ⟨r, hr, hlt⟩ := hmax' c (hCR hc)
      obtain ⟨d, hd, hle⟩ := hCcof r hr
      exact ⟨d, hd, hlt.trans_le hle⟩
    choose! sc hscC hsclt hscmin using exists_succ_of_isWF hCwf hCmax
    have hFex : ∀ c ∈ C, ∃ F ⊆ 𝒰, F.Finite ∧ Icc e (sc c) ⊆ ⋃₀ F := fun c hc =>
      hfin (sc c) (hCR (hscC c hc)).1 (hCR (hscC c hc)).2
    choose! F hF𝒰 hFfin hFcov using hFex
    -- the strip of `c`: the points of `E` below `sc c` and above the elements of `C` below `c`
    let O : X → Set X := fun c => E ∩ Iio (sc c) ∩ {x | ∀ d ∈ C ∩ Iio c, d < x}
    have hOo : ∀ c, IsOpen (O c) := fun c =>
      (hEo.inter isOpen_Iio).inter (isOpen_setOf_forall_lt (hCcd _ inter_subset_left))
    have hOE : ∀ c, O c ⊆ E := fun c y hy => hy.1.1
    -- every point of `E` lies in the strip of the least element of `C` above it
    have hpt : ∀ x ∈ E, ∃ c ∈ C, x ≤ c ∧ x ∈ O c := by
      intro x hx
      have hne : {c | c ∈ C ∧ x ≤ c}.Nonempty := by
        by_cases hxe : e ≤ x
        · obtain ⟨c, hc, hle⟩ := hCcof x ⟨hx, hxe⟩
          exact ⟨c, hc, hle⟩
        · obtain ⟨c, hc, hle⟩ := hCcof e heR
          exact ⟨c, hc, (not_le.1 hxe).le.trans hle⟩
      obtain ⟨c, ⟨hc, hxc⟩, hmin⟩ :=
        exists_least_of_isWF hCwf (A := {c | c ∈ C ∧ x ≤ c}) (fun c hc => hc.1) hne
      exact ⟨c, hc, hxc, ⟨hx, hxc.trans_lt (hsclt c hc)⟩,
        fun d hd => not_le.1 fun hxd => (hmin d ⟨hd.1, hxd⟩).not_gt hd.2⟩
    -- strips of non-adjacent elements are disjoint
    have hadj : ∀ c ∈ C, ∀ c' ∈ C, c < c' → (O c ∩ O c').Nonempty → c' = sc c := by
      rintro c hc c' hc' hlt ⟨y, hy, hy'⟩
      refine le_antisymm (not_lt.1 fun h => ?_) (hscmin c hc c' hc' hlt)
      exact (hy'.2 (sc c) ⟨hscC c hc, h⟩).not_gt hy.1.2
    refine ⟨{v | ∃ c ∈ C, ∃ u ∈ F c, v = u ∩ O c}, ?_, fun r hr => ?_, fun x => ?_⟩
    · rintro _ ⟨c, hc, u, hu, rfl⟩
      exact ⟨(h𝒰o u (hF𝒰 c hc hu)).inter (hOo c), fun y hy => hOE c hy.2, u, hF𝒰 c hc hu,
        inter_subset_left⟩
    · obtain ⟨c, hc, hrc, hrO⟩ := hpt r hr.1
      obtain ⟨u, hu, hru⟩ := mem_sUnion.1 (hFcov c hc ⟨hr.2, hrc.trans (hsclt c hc).le⟩)
      exact mem_sUnion.2 ⟨u ∩ O c, ⟨c, hc, u, hu, rfl⟩, hru, hrO⟩
    · by_cases hx : x ∈ E
      · obtain ⟨c₀, hc₀, -, hxO⟩ := hpt x hx
        refine ⟨O c₀, (hOo c₀).mem_nhds hxO, ?_⟩
        have hsub : {c | c ∈ C ∧ sc c = c₀}.Subsingleton := by
          intro a ha b hb
          by_contra hab
          rcases lt_or_gt_of_ne hab with h | h
          · exact ((hscmin a ha.1 b hb.1 h).trans_lt (hsclt b hb.1)).ne (ha.2.trans hb.2.symm)
          · exact ((hscmin b hb.1 a ha.1 h).trans_lt (hsclt a ha.1)).ne (hb.2.trans ha.2.symm)
        have hQfin : ({c₀, sc c₀} ∪ {c | c ∈ C ∧ sc c = c₀}).Finite :=
          (toFinite {c₀, sc c₀}).union hsub.finite
        have hQC : {c₀, sc c₀} ∪ {c | c ∈ C ∧ sc c = c₀} ⊆ C := by
          rintro c ((rfl | rfl) | hc)
          · exact hc₀
          · exact hscC _ hc₀
          · exact hc.1
        refine (hQfin.biUnion fun c hc => (hFfin c (hQC hc)).image fun u => u ∩ O c).subset ?_
        rintro _ ⟨⟨c, hc, u, hu, rfl⟩, y, hy, hy₀⟩
        refine mem_biUnion ?_ (mem_image_of_mem _ hu)
        rcases lt_trichotomy c c₀ with h | h | h
        · exact Or.inr ⟨hc, (hadj c hc c₀ hc₀ h ⟨y, hy.2, hy₀⟩).symm⟩
        · exact Or.inl (Or.inl h)
        · exact Or.inl (Or.inr (hadj c₀ hc₀ c hc h ⟨y, hy₀, hy.2⟩))
      · refine ⟨Eᶜ, hEc.isOpen_compl.mem_nhds hx, finite_empty.subset ?_⟩
        rintro _ ⟨⟨c, hc, u, hu, rfl⟩, y, hy, hyE⟩
        exact absurd (hOE c hy.2) hyE

/-! ### Refining a cover on a class of linked points -/

/-- Let closed sets be `Gδ` and let `𝒰` be an open cover. The set of the points linked to `e` is
covered by a locally finite set of open subsets of it, each contained in a member of `𝒰`. -/
theorem exists_locFinSets_class (hG : ∀ s : Set X, IsClosed s → IsGδ s)
    (h𝒰o : ∀ u ∈ 𝒰, IsOpen u) (h𝒰 : ⋃₀ 𝒰 = univ) (e : X) :
    ∃ 𝒱 : Set (Set X), (∀ v ∈ 𝒱, IsOpen v ∧ v ⊆ {x | FinLinked 𝒰 e x} ∧ ∃ u ∈ 𝒰, v ⊆ u) ∧
      {x | FinLinked 𝒰 e x} ⊆ ⋃₀ 𝒱 ∧ LocFinSets 𝒱 := by
  have hEo := isOpen_setOf_finLinked h𝒰o h𝒰 e
  have hEc := isClosed_setOf_finLinked h𝒰o h𝒰 e
  have he : e ∈ {x | FinLinked 𝒰 e x} := FinLinked.refl h𝒰 e
  obtain ⟨𝒱₁, h₁, hcov₁, hlf₁⟩ := exists_locFinSets_half hG h𝒰o hEo hEc he fun x hx hex => by
    obtain ⟨F, hF, hfin, hcov⟩ := hx
    exact ⟨F, hF, hfin, uIcc_of_le hex ▸ hcov⟩
  obtain ⟨𝒱₂, h₂, hcov₂, hlf₂⟩ :=
    exists_locFinSets_half (X := Xᵒᵈ) (𝒰 := 𝒰) (E := {x | FinLinked 𝒰 e x}) (e := e)
      hG h𝒰o hEo hEc he fun x hx hex => by
        have hx' : FinLinked 𝒰 e (OrderDual.ofDual x) := hx
        obtain ⟨F, hF, hfin, hcov⟩ := hx'
        have hxe : OrderDual.ofDual x ≤ e := hex
        refine ⟨F, hF, hfin, fun y hy => ?_⟩
        rw [uIcc_of_ge hxe] at hcov
        exact hcov ⟨hy.2, hy.1⟩
  refine ⟨𝒱₁ ∪ 𝒱₂, ?_, fun x hx => ?_, hlf₁.union hlf₂⟩
  · rintro v (hv | hv)
    · exact h₁ v hv
    · exact h₂ v hv
  · rcases le_total e x with h | h
    · exact sUnion_mono subset_union_left (hcov₁ ⟨hx, h⟩)
    · exact sUnion_mono subset_union_right (hcov₂ ⟨hx, h⟩)

end PerfectOrder

open PerfectOrder

variable {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]

/-- A linear order with the order topology in which every closed set is a `Gδ` set is
paracompact. -/
theorem paracompactSpace_of_orderTopology_of_isGδ (hG : ∀ s : Set X, IsClosed s → IsGδ s) :
    ParacompactSpace X := by
  refine paracompactSpace_iff_sets.2 fun 𝒰 h𝒰o h𝒰 => ?_
  have key : ∀ E : Set X, (∃ e, E = {x | FinLinked 𝒰 e x}) → ∃ 𝒱 : Set (Set X),
      (∀ v ∈ 𝒱, IsOpen v ∧ v ⊆ E ∧ ∃ u ∈ 𝒰, v ⊆ u) ∧ E ⊆ ⋃₀ 𝒱 ∧ LocFinSets 𝒱 := by
    rintro _ ⟨e, rfl⟩
    exact exists_locFinSets_class hG h𝒰o h𝒰 e
  choose! fam hfam using key
  have hcls : ∀ e, (∀ v ∈ fam {x | FinLinked 𝒰 e x},
      IsOpen v ∧ v ⊆ {x | FinLinked 𝒰 e x} ∧ ∃ u ∈ 𝒰, v ⊆ u) ∧
      {x | FinLinked 𝒰 e x} ⊆ ⋃₀ fam {x | FinLinked 𝒰 e x} ∧
      LocFinSets (fam {x | FinLinked 𝒰 e x}) := fun e => hfam _ ⟨e, rfl⟩
  refine ⟨⋃ e, fam {x | FinLinked 𝒰 e x}, fun v hv => ?_, eq_univ_of_forall fun x => ?_,
    LocFinSets.locallyFinite fun x => ?_, fun v hv => ?_⟩
  · obtain ⟨e, hve⟩ := mem_iUnion.1 hv
    exact ((hcls e).1 v hve).1
  · obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 ((hcls x).2.1 (FinLinked.refl h𝒰 x))
    exact mem_sUnion.2 ⟨v, mem_iUnion.2 ⟨x, hv⟩, hxv⟩
  · obtain ⟨N, hN, hfin⟩ := (hcls x).2.2 x
    refine ⟨N ∩ {y | FinLinked 𝒰 x y}, inter_mem hN
      ((isOpen_setOf_finLinked h𝒰o h𝒰 x).mem_nhds (FinLinked.refl h𝒰 x)), hfin.subset ?_⟩
    rintro v ⟨hv, y, hyv, hyN, hyx⟩
    obtain ⟨e, hve⟩ := mem_iUnion.1 hv
    have hey : FinLinked 𝒰 e y := ((hcls e).1 v hve).2.1 hyv
    have hcl : {z | FinLinked 𝒰 e z} = {z | FinLinked 𝒰 x z} := by
      ext z
      exact ⟨fun h => FinLinked.trans hyx (FinLinked.trans (FinLinked.symm hey) h),
        fun h => FinLinked.trans hey (FinLinked.trans (FinLinked.symm hyx) h)⟩
    exact ⟨hcl ▸ hve, y, hyv, hyN⟩
  · obtain ⟨e, hve⟩ := mem_iUnion.1 hv
    exact ((hcls e).1 v hve).2.2

/-- A perfectly normal linearly ordered space is paracompact. -/
theorem paracompactSpace_of_orderTopology_of_perfectlyNormalSpace [PerfectlyNormalSpace X] :
    ParacompactSpace X :=
  paracompactSpace_of_orderTopology_of_isGδ fun _ hs => PerfectlyNormalSpace.closed_gdelta hs

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.PointedIrrationalMetacompact
section _Consolidated_010

/-!
# Countable metacompactness fails for the pointed irrational extension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.PointedIrrationalExtension
open PointedExtension

/-- A rational tail after removing finitely many encoded rationals. -/
def rationalTail (n : ℕ) : Set PointedIrrationalExtension :=
  (fun q : ℚ ↦ toReal.symm (q : ℝ)) '' {q | n ≤ Encodable.encode q}

/-- Every tail is closed in the pointed irrational extension. -/
theorem isClosed_rationalTail (n : ℕ) : IsClosed (rationalTail n) := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  apply Filter.mem_of_superset
    ((PointedExtension.isOpen_preimage_insert (x := toReal x) isOpen_univ (mem_univ _)).mem_nhds
      (show x ∈ toReal ⁻¹' insert (toReal x) ({y | Irrational y} ∩ univ) by simp))
  intro y hy hyt
  rcases hy with hy | hy
  · exact hx (toReal.injective hy ▸ hyt)
  · obtain ⟨q, hq, rfl⟩ := hyt
    exact (Rat.not_irrational q) (by simpa using hy.1)

/-- The rational tails decrease. -/
theorem antitone_rationalTail : Antitone rationalTail := by
  intro m n hmn
  exact image_mono fun q hq ↦ hmn.trans hq

/-- The rational tails have empty intersection. -/
theorem iInter_rationalTail : ⋂ n, rationalTail n = ∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨q, _, hqx⟩ := mem_iInter.mp hx 0
  obtain ⟨r, hr, hrx⟩ := mem_iInter.mp hx (Encodable.encode q + 1)
  have he : r = q := Rat.cast_injective (toReal.symm.injective (hrx.trans hqx.symm))
  subst r
  change Encodable.encode q + 1 ≤ Encodable.encode q at hr
  omega

/-- Each rational tail is dense in the ordinary real line. -/
theorem dense_image_rationalTail (n : ℕ) : Dense (toReal '' rationalTail n) := by
  have hfinite : ({q : ℚ | Encodable.encode q < n} : Set ℚ).Finite :=
    (finite_Iio n).preimage Encodable.encode_injective.injOn
  apply (Rat.denseRange_cast.sdiff_finite (hfinite.image ((↑) : ℚ → ℝ))).mono
  rintro y ⟨⟨q, rfl⟩, hq⟩
  refine ⟨toReal.symm (q : ℝ), ⟨q, ?_, rfl⟩, by simp⟩
  change n ≤ Encodable.encode q
  by_contra hn
  exact hq ⟨q, lt_of_not_ge hn, rfl⟩

/-- The pointed irrational extension is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace PointedIrrationalExtension := by
  apply not_countablyMetacompactSpace_of_dense_traces id continuous_id rationalTail
    isClosed_rationalTail antitone_rationalTail iInter_rationalTail
  intro n U hU hFU
  change Dense U
  apply dense_iff_closure_eq.mpr
  rw [closure_eq hU, (dense_image_rationalTail n).mono (image_mono hFU) |>.closure_eq]
  exact preimage_univ

end TopologyByExample.PointedIrrationalExtension

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.PseudocompactCovers
section _Consolidated_011

/-!
# Covering consequences of pseudocompactness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
open scoped unitInterval
namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X] [CompletelyRegularSpace X] [PseudocompactSpace X]

/-- A locally finite family of open sets in a completely regular pseudocompact space has
only finitely many nonempty members. -/
theorem finite_nonempty_locallyFinite_open {ι : Type*} {U : ι → Set X}
    (hU : LocallyFinite U) (ho : ∀ i, IsOpen (U i)) : {i | (U i).Nonempty}.Finite := by
  classical
  by_contra hi
  let e := Set.Infinite.natEmbedding _ hi
  have hne (n : ℕ) : (U (e n)).Nonempty := (e n).property
  choose x hx using hne
  have hex (n : ℕ) := CompletelyRegularSpace.completely_regular_isOpen (x n) (U (e n))
    (ho _) (hx n)
  choose g hg hgx hgone using hex
  let f : ℕ → X → ℝ := fun n z ↦ (n : ℝ) * (1 - (g n z : ℝ))
  have hf : ∀ n, Continuous (f n) := fun n ↦
    continuous_const.mul (continuous_const.sub (continuous_subtypeVal.comp (hg n)))
  have hnonneg (n : ℕ) (z : X) : 0 ≤ f n z :=
    mul_nonneg (Nat.cast_nonneg n) (sub_nonneg.2 (g n z).property.2)
  have hsupport (n : ℕ) : Function.support (f n) ⊆ U (e n) := by
    intro z hz
    by_contra hn
    have he := hgone n hn
    apply hz
    simp [f, he]
  have hlf : LocallyFinite (fun n ↦ Function.support (f n)) :=
    (hU.comp_injective (Subtype.val_injective.comp e.injective)).subset hsupport
  let F : C(X, ℝ) := ⟨fun z ↦ ∑ᶠ n, f n z, continuous_finsum hf hlf⟩
  obtain ⟨M, hM⟩ := PseudocompactSpace.bddAbove_range F
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hle : f n (x n) ≤ F (x n) :=
    single_le_finsum n (hlf.point_finite (x n)) (fun k ↦ hnonneg k (x n))
  have heq : f n (x n) = n := by simp [f, hgx]
  rw [heq] at hle
  exact hn.not_ge (hle.trans (hM (mem_range_self (x n))))

/-- A completely regular pseudocompact countably paracompact space is countably compact. -/
theorem countablyCompactSpace_of_pseudocompact_of_countablyParacompact
    [CountablyParacompactSpace X] : CountablyCompactSpace X := by
  classical
  constructor
  apply isCountablyCompact_iff_countable_open_cover.2
  intro U ho hcover
  have hU : ⋃₀ range U = univ := by
    rw [sUnion_range]
    exact univ_subset_iff.1 hcover
  obtain ⟨V, hVo, hV, hVlf, hVU⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (range U) (countable_range U) (by simpa using ho) hU
  have hfin := finite_nonempty_locallyFinite_open hVlf (fun v ↦ hVo v.val v.property)
  have hex (v : V) : ∃ n, v.val ⊆ U n := by
    obtain ⟨_, ⟨n, rfl⟩, hv⟩ := hVU v.val v.property
    exact ⟨n, hv⟩
  choose n hn using hex
  refine ⟨hfin.toFinset.image n, ?_⟩
  intro x _
  obtain ⟨v, hvV, hxv⟩ := mem_sUnion.1 (hV.symm ▸ mem_univ x)
  refine mem_iUnion₂.2 ⟨n ⟨v, hvV⟩, ?_, hn ⟨v, hvV⟩ hxv⟩
  exact Finset.mem_image.2 ⟨⟨v, hvV⟩, hfin.mem_toFinset.2 ⟨x, hxv⟩, rfl⟩

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.PseudocompactProduct
section _Consolidated_012

/-!
# Pseudocompactness with a compact factor

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A pseudocompact space times a compact space is pseudocompact. -/
theorem PseudocompactSpace.prod_of_compactSpace [PseudocompactSpace X] [CompactSpace Y] :
    PseudocompactSpace (X × Y) := by
  refine ⟨fun f => ?_⟩
  let g : C(X, ℝ) := ⟨fun x => ‖f.curry x‖, f.curry.continuous.norm⟩
  obtain ⟨M, hM⟩ := PseudocompactSpace.bddAbove_range g
  constructor
  · refine ⟨M, ?_⟩
    rintro _ ⟨⟨x, y⟩, rfl⟩
    exact ((f.curry x).apply_le_norm y).trans (hM (mem_range_self x))
  · refine ⟨-M, ?_⟩
    rintro _ ⟨⟨x, y⟩, rfl⟩
    exact (neg_le_neg (hM (mem_range_self x))).trans ((f.curry x).neg_norm_le_apply y)

/-- A compact space times a pseudocompact space is pseudocompact. -/
theorem PseudocompactSpace.prod_of_compactSpace_left [CompactSpace X] [PseudocompactSpace Y] :
    PseudocompactSpace (X × Y) := by
  let := PseudocompactSpace.prod_of_compactSpace (X := Y) (Y := X)
  exact PseudocompactSpace.of_surjective continuous_swap (Homeomorph.prodComm Y X).surjective

end TopologyByExample

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.PseudocompactSubmetrizable
section _Consolidated_013

/-!
# Cardinality bound for pseudocompact submetrizable spaces

If a topological space `X` is both pseudocompact and submetrizable, then any coarser metrizable
topology on `X` is also pseudocompact, hence totally bounded (otherwise an `ε`-separated sequence
yields an unbounded continuous real-valued function), hence separable, and therefore `#X ≤ 𝔠`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample

/-- A pseudocompact metric space is totally bounded: for every `ε > 0`, finitely many open
`ε`-balls cover the space. -/
private theorem pseudocompact_metric_totallyBounded {X : Type*} [MetricSpace X]
    (hp : PseudocompactSpace X) {ε : ℝ} (hε : 0 < ε) :
    ∃ F : Finset X, ∀ y : X, ∃ x ∈ F, dist y x < ε := by
  classical
  by_contra hnot
  push Not at hnot
  -- Recursively build a growing finite set and an `ε`-separated sequence `seq : ℕ → X`.
  let next : Finset X → X := fun F ↦ Classical.choose (hnot F)
  have hnext : ∀ F : Finset X, ∀ x ∈ F, ε ≤ dist (next F) x := fun F ↦
    Classical.choose_spec (hnot F)
  let finSeq : ℕ → Finset X := Nat.rec ∅ (fun _ F ↦ insert (next F) F)
  let seq : ℕ → X := fun n ↦ next (finSeq n)
  have hfinSeq_mono : ∀ m n : ℕ, m ≤ n → finSeq m ⊆ finSeq n := by
    intro m n hmn
    induction hmn with
    | refl => exact Subset.rfl
    | @step k _ ih => exact ih.trans (Finset.subset_insert _ _)
  have hseq_mem : ∀ m n : ℕ, m < n → seq m ∈ finSeq n := fun m n hmn ↦
    hfinSeq_mono (m + 1) n hmn (Finset.mem_insert_self _ _)
  have hseq_gt : ∀ m n : ℕ, m < n → ε ≤ dist (seq n) (seq m) := fun m n hmn ↦
    hnext (finSeq n) (seq m) (hseq_mem m n hmn)
  have hseq_sep : ∀ m n : ℕ, m ≠ n → ε ≤ dist (seq m) (seq n) := fun m n hne ↦ by
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · rw [dist_comm]; exact hseq_gt m n hlt
    · exact hseq_gt n m hgt
  -- Define a continuous unbounded function `g : X → ℝ` with `g (seq n) = n`.
  let g : X → ℝ := fun y ↦
    if h : ∃ n : ℕ, dist y (seq n) < ε / 3 then
      let n := Classical.choose h
      (n : ℝ) * max 0 (1 - 3 * dist y (seq n) / ε)
    else 0
  have hg_cont : Continuous g := by
    rw [continuous_iff_continuousAt]
    intro y
    by_cases hnear : ∃ n₀ : ℕ, dist y (seq n₀) < ε / 2
    · obtain ⟨n₀, hn₀⟩ := hnear
      have heq : ∀ z ∈ Metric.ball y (ε / 6),
          g z = (n₀ : ℝ) * max 0 (1 - 3 * dist z (seq n₀) / ε) := by
        intro z hz
        rw [Metric.mem_ball] at hz
        have hother : ∀ n : ℕ, n ≠ n₀ → ¬ dist z (seq n) < ε / 3 := by
          intro n hne hlt
          have hsep := hseq_sep n₀ n hne.symm
          have htri : dist (seq n₀) (seq n) ≤
              dist (seq n₀) y + dist y z + dist z (seq n) := by
            calc dist (seq n₀) (seq n) ≤ dist (seq n₀) z + dist z (seq n) := dist_triangle _ _ _
              _ ≤ (dist (seq n₀) y + dist y z) + dist z (seq n) := by
                    gcongr; exact dist_triangle _ _ _
          rw [dist_comm (seq n₀) y, dist_comm y z] at htri
          linarith
        by_cases hz0 : dist z (seq n₀) < ε / 3
        · have hex : ∃ n : ℕ, dist z (seq n) < ε / 3 := ⟨n₀, hz0⟩
          have hch : Classical.choose hex = n₀ := by
            by_contra hne
            exact hother _ hne (Classical.choose_spec hex)
          simp only [g, hex, ↓reduceDIte, hch]
        · have hnex : ¬ ∃ n : ℕ, dist z (seq n) < ε / 3 := by
            rintro ⟨n, hn⟩
            by_cases hne : n = n₀
            · subst hne; exact hz0 hn
            · exact hother n hne hn
          have hle0 : 1 - 3 * dist z (seq n₀) / ε ≤ 0 := by
            have h1 : ε ≤ 3 * dist z (seq n₀) := by linarith
            have h2 : 1 ≤ 3 * dist z (seq n₀) / ε := (one_le_div hε).2 h1
            linarith
          simp only [g, hnex, ↓reduceDIte, max_eq_left hle0, mul_zero]
      have hcont_loc : Continuous (fun z : X ↦ (n₀ : ℝ) * max 0 (1 - 3 * dist z (seq n₀) / ε)) :=
        continuous_const.mul (continuous_const.max
          (continuous_const.sub
            ((continuous_const.mul (continuous_id.dist continuous_const)).div_const ε)))
      exact hcont_loc.continuousAt.congr
        (Filter.eventually_of_mem (Metric.ball_mem_nhds y (by positivity))
          fun z hz ↦ (heq z hz).symm)
    · push Not at hnear
      have heq : ∀ z ∈ Metric.ball y (ε / 6), g z = 0 := by
        intro z hz
        rw [Metric.mem_ball] at hz
        have hnex : ¬ ∃ n : ℕ, dist z (seq n) < ε / 3 := by
          rintro ⟨n, hn⟩
          have hle := hnear n
          have htri := dist_triangle y z (seq n)
          rw [dist_comm z y] at hz
          linarith
        simp only [g, hnex, ↓reduceDIte]
      exact continuousAt_const.congr
        (Filter.eventually_of_mem (Metric.ball_mem_nhds y (by positivity))
          fun z hz ↦ (heq z hz).symm)
  obtain ⟨⟨M, hM⟩, _⟩ := hp.bddAbove_and_bddBelow_range ⟨g, hg_cont⟩
  obtain ⟨N, hN⟩ := exists_nat_gt M
  have hgN : g (seq N) = (N : ℝ) := by
    have hex : ∃ n : ℕ, dist (seq N) (seq n) < ε / 3 := ⟨N, by rw [dist_self]; positivity⟩
    have hch : Classical.choose hex = N := by
      by_contra hne
      have hsep := hseq_sep N (Classical.choose hex) (Ne.symm hne)
      linarith [Classical.choose_spec hex]
    simp only [g, hex, ↓reduceDIte, hch, dist_self, mul_zero, zero_div, sub_zero,
      max_eq_right (zero_le_one' ℝ), mul_one]
  have hle : g (seq N) ≤ M := hM ⟨seq N, rfl⟩
  linarith

/-- Every pseudocompact submetrizable space has cardinality at most the continuum `𝔠`. -/
theorem PseudocompactSpace.card_le_continuum_of_submetrizable
    (X : Type) [τ : TopologicalSpace X] [hp : PseudocompactSpace X] [hs : SubmetrizableSpace X] :
    #X ≤ 𝔠 := by
  obtain ⟨t, hle, hmet⟩ := hs.exists_metrizable_le
  let _ : TopologicalSpace X := t
  have _ : TopologicalSpace.MetrizableSpace X := hmet
  let _ : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  have hp_t : @PseudocompactSpace X t := by
    refine ⟨fun f ↦ ?_⟩
    have hf_τ : @Continuous X ℝ τ _ f.toFun :=
      continuous_def.2 fun U hU ↦ hle _ (f.continuous.isOpen_preimage U hU)
    exact @PseudocompactSpace.bddAbove_and_bddBelow_range X τ hp
      (@ContinuousMap.mk X ℝ τ _ f.toFun hf_τ)
  by_cases hne : IsEmpty X
  · simp [Cardinal.mk_eq_zero]
  · rw [not_isEmpty_iff] at hne
    have htb : ∀ k : ℕ, ∃ F : Finset X, ∀ y : X, ∃ x ∈ F, dist y x < 1 / ((k : ℝ) + 1) :=
      fun k ↦ pseudocompact_metric_totallyBounded hp_t (by positivity)
    choose F hF using htb
    let D : Set X := ⋃ k : ℕ, (F k : Set X)
    have hD_count : D.Countable := countable_iUnion fun k ↦ (F k).countable_toSet
    have hD_ne : D.Nonempty := by
      obtain ⟨y⟩ := hne
      obtain ⟨x, hx, _⟩ := hF 0 y
      exact ⟨x, mem_iUnion.2 ⟨0, hx⟩⟩
    obtain ⟨e, he⟩ := hD_count.exists_eq_range hD_ne
    classical
    let φ : X → (ℕ × ℕ → Bool) := fun x p ↦ decide (dist x (e p.1) < 1 / ((p.2 : ℝ) + 1))
    have hφ_inj : Function.Injective φ := by
      intro x y hxy
      by_contra hneq
      have hpos : 0 < dist x y := dist_pos.2 hneq
      obtain ⟨k, hk⟩ := exists_nat_gt (2 / dist x y)
      have hk_lt : 2 / ((k : ℝ) + 1) < dist x y := by
        have h1 : 2 / dist x y < (k : ℝ) + 1 := by linarith
        have h2 : 2 < ((k : ℝ) + 1) * dist x y := (div_lt_iff₀ hpos).1 h1
        exact (div_lt_iff₀ (by positivity : (0 : ℝ) < (k : ℝ) + 1)).2 (by linarith)
      obtain ⟨z, hzF, hxz⟩ := hF k x
      have hzD : z ∈ D := mem_iUnion.2 ⟨k, hzF⟩
      rw [he] at hzD
      obtain ⟨m, rfl⟩ := hzD
      have htrue : φ x (m, k) = true := decide_eq_true hxz
      have htrue_y : φ y (m, k) = true := by rw [← hxy]; exact htrue
      have hyz : dist y (e m) < 1 / ((k : ℝ) + 1) := of_decide_eq_true htrue_y
      have htri : dist x y ≤ dist x (e m) + dist (e m) y := dist_triangle _ _ _
      rw [dist_comm (e m) y] at htri
      have hsum : (1 : ℝ) / ((k : ℝ) + 1) + 1 / ((k : ℝ) + 1) = 2 / ((k : ℝ) + 1) := by ring
      linarith
    calc #X ≤ #(ℕ × ℕ → Bool) := Cardinal.mk_le_of_injective hφ_inj
      _ = 2 ^ (ℵ₀ * ℵ₀) := by simp
      _ = 2 ^ ℵ₀ := by rw [Cardinal.mul_eq_self le_rfl]
      _ = 𝔠 := Cardinal.two_power_aleph0.symm

end TopologyByExample

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.RefinementSequence
section _Consolidated_014

/-!
# Convergent sequences for dense-open refinements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Set Filter Topology
namespace TopologyByExample

/-- Every point of a first-countable perfect Baire space is approached by a countable
set with dense complement, whose only possible missing limit is that point. -/
theorem exists_refinement_sequence_set {X : Type*} [TopologicalSpace X]
    [T2Space X] [FirstCountableTopology X] [PerfectSpace X] [BaireSpace X] (p : X) :
    ∃ K : Set X, K.Countable ∧ p ∉ K ∧ p ∈ closure K ∧
      IsClosed (insert p K) ∧ Dense Kᶜ := by
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp ((dense_compl_singleton p) p)
  refine ⟨range u, countable_range u, ?_, ?_, ht.isCompact_insert_range.isClosed, ?_⟩
  · rintro ⟨n, hn⟩
    exact hu n (by simpa using hn)
  · exact mem_closure_of_tendsto ht (Eventually.of_forall fun n => mem_range_self n)
  · have hd : Dense (⋂ n, ({u n}ᶜ : Set X)) :=
      dense_iInter_of_isOpen (fun _ => isOpen_compl_singleton)
        (fun n => dense_compl_singleton (u n))
    simpa only [← compl_iUnion, iUnion_singleton_eq_range] using hd

end TopologyByExample

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.RetractMetacompactness
section _Consolidated_015

/-!
# Point-finite refinements on continuous retracts and product factors

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private def HasPointFiniteOpenRefinement (U : Set (Set X)) : Prop :=
  ∃ V : Set (Set X), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
    (∀ x, {v : V | x ∈ (v : Set X)}.Finite) ∧ ∀ v ∈ V, ∃ u ∈ U, v ⊆ u

private theorem refinement_of_retract {s : Y → X} {r : X → Y}
    (hs : Continuous s) (hr : Continuous r) (hrs : Function.LeftInverse r s)
    (U : Set (Set Y)) (hUo : ∀ u ∈ U, IsOpen u) (hU : ⋃₀ U = univ)
    (href : (∀ u ∈ (preimage r) '' U, IsOpen u) → ⋃₀ (preimage r '' U) = univ →
      HasPointFiniteOpenRefinement (preimage r '' U)) : HasPointFiniteOpenRefinement U := by
  obtain ⟨V, hVo, hV, hpf, hVU⟩ := href
    (fun _ ⟨u, hu, he⟩ ↦ he ▸ (hUo u hu).preimage hr) (eq_univ_of_forall fun x ↦ by
      obtain ⟨u, hu, hx⟩ := mem_sUnion.1 (hU ▸ mem_univ (r x))
      exact mem_sUnion.2 ⟨_, mem_image_of_mem _ hu, hx⟩)
  refine ⟨preimage s '' V, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact (hVo v hv).preimage hs
  · refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨v, hv, hy⟩ := mem_sUnion.1 (hV ▸ mem_univ (s y))
    exact mem_sUnion.2 ⟨_, mem_image_of_mem _ hv, hy⟩
  · intro y
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((hpf (s y)).image (fun v : V ↦ s ⁻¹' (v : Set X))).subset
    rintro _ ⟨⟨_, v, hv, rfl⟩, hy, rfl⟩
    exact ⟨⟨v, hv⟩, hy, rfl⟩
  · rintro _ ⟨v, hv, rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv
    exact ⟨u, hu, fun y hy ↦ hrs y ▸ hvu hy⟩

/-- Metacompactness passes to a continuous retract. -/
theorem metacompactSpace_of_retract [h : MetacompactSpace X] {s : Y → X} {r : X → Y}
    (hs : Continuous s) (hr : Continuous r) (hrs : Function.LeftInverse r s) : MetacompactSpace Y :=
  ⟨fun U hUo hU ↦ refinement_of_retract hs hr hrs U hUo hU (h.pointFinite_refinement _)⟩

/-- Countable metacompactness passes to a continuous retract. -/
theorem countablyMetacompactSpace_of_retract [h : CountablyMetacompactSpace X]
    {s : Y → X} {r : X → Y} (hs : Continuous s) (hr : Continuous r)
    (hrs : Function.LeftInverse r s) : CountablyMetacompactSpace Y :=
  ⟨fun U hc hUo hU ↦ refinement_of_retract hs hr hrs U hUo hU
    (h.pointFinite_refinement _ (hc.image _))⟩

/-- The first factor of a metacompact product is metacompact if the other factor is nonempty. -/
theorem metacompactSpace_of_prod_left [Nonempty Y] (h : MetacompactSpace (X × Y)) :
    MetacompactSpace X :=
  metacompactSpace_of_retract (s := fun x ↦ (x, Classical.arbitrary Y))
    (continuous_id.prodMk continuous_const) continuous_fst (fun _ ↦ rfl)

/-- The second factor of a metacompact product is metacompact if the other factor is nonempty. -/
theorem metacompactSpace_of_prod_right [Nonempty X] (h : MetacompactSpace (X × Y)) :
    MetacompactSpace Y :=
  metacompactSpace_of_retract (s := fun y ↦ (Classical.arbitrary X, y))
    (continuous_const.prodMk continuous_id) continuous_snd (fun _ ↦ rfl)

/-- Countable metacompactness passes to the first factor if the second is nonempty. -/
theorem countablyMetacompactSpace_of_prod_left [Nonempty Y]
    (h : CountablyMetacompactSpace (X × Y)) : CountablyMetacompactSpace X :=
  countablyMetacompactSpace_of_retract (s := fun x ↦ (x, Classical.arbitrary Y))
    (continuous_id.prodMk continuous_const) continuous_fst (fun _ ↦ rfl)

/-- Countable metacompactness passes to the second factor if the first is nonempty. -/
theorem countablyMetacompactSpace_of_prod_right [Nonempty X]
    (h : CountablyMetacompactSpace (X × Y)) : CountablyMetacompactSpace Y :=
  countablyMetacompactSpace_of_retract (s := fun y ↦ (Classical.arbitrary X, y))
    (continuous_const.prodMk continuous_id) continuous_snd (fun _ ↦ rfl)

end TopologyByExample

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.SelectionCovers
section _Consolidated_016

/-!
# Cover families for selection principles

Covers are sets of subsets, so repeated enumerated members do not count as
new members. Nontrivial covers exclude the whole space. We also require a
cover family to be nonempty: this makes the usual selection properties
vacuous on the empty space. Omega covers cover each finite subset; gamma
covers are infinite with only finitely many members missing each point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.SelectionPrinciples

universe u
variable {X : Type u}

/-- A nonempty nontrivial cover family of a set's entire ambient type. -/
structure IsCover (𝒰 : Set (Set X)) : Prop where
  /-- Empty families are excluded, including for the empty space. -/
  nonempty : 𝒰.Nonempty
  /-- Every point is covered. -/
  covers : ∀ x, ∃ U ∈ 𝒰, x ∈ U
  /-- The entire space is not a member. -/
  not_univ : univ ∉ 𝒰

/-- A cover is open if every member is open. -/
structure IsOpenCover [TopologicalSpace X] (𝒰 : Set (Set X)) : Prop extends IsCover 𝒰 where
  /-- All members of the cover are open sets. -/
  isOpen : ∀ U ∈ 𝒰, IsOpen U

/-- An omega cover contains a member covering each finite set. -/
structure IsOmegaCover (𝒰 : Set (Set X)) : Prop extends IsCover 𝒰 where
  /-- Every finite subset is contained in some member. -/
  finite_subset : ∀ F : Finset X, ∃ U ∈ 𝒰, (↑F : Set X) ⊆ U

/-- A gamma cover is infinite and each point misses only finitely many members. -/
structure IsGammaCover (𝒰 : Set (Set X)) : Prop extends IsCover 𝒰 where
  /-- Infinitely many distinct sets occur. -/
  infinite : 𝒰.Infinite
  /-- Each point belongs to all but finitely many members of the family. -/
  finite_missing : ∀ x, {U ∈ 𝒰 | x ∉ U}.Finite

/-- A cover family has no finite subcover. -/
def NoFiniteSubcover (𝒰 : Set (Set X)) : Prop :=
  ∀ F : Finset (Set X), (↑F : Set (Set X)) ⊆ 𝒰 → ⋃₀ (↑F : Set (Set X)) ≠ univ

/-- A gamma cover is an omega cover, using its distinct members. -/
theorem IsGammaCover.isOmegaCover {𝒰 : Set (Set X)} (h𝒰 : IsGammaCover 𝒰) :
    IsOmegaCover 𝒰 := by
  classical
  refine ⟨h𝒰.toIsCover, ?_⟩
  intro F
  let bad : Set (Set X) := ⋃ x ∈ F, {U ∈ 𝒰 | x ∉ U}
  have hb : bad.Finite := F.finite_toSet.biUnion (fun x _ ↦ h𝒰.finite_missing x)
  obtain ⟨U, hU, hnot⟩ := (h𝒰.infinite.sdiff hb).nonempty
  refine ⟨U, hU, ?_⟩
  intro x hx
  by_contra h
  exact hnot (mem_iUnion₂.mpr ⟨x, hx, hU, h⟩)

/-- Nontrivial omega covers must have infinitely many distinct members. -/
theorem IsOmegaCover.infinite {𝒰 : Set (Set X)} (h𝒰 : IsOmegaCover 𝒰) : 𝒰.Infinite := by
  classical
  intro hfin
  have hproper : ∀ U : 𝒰, ∃ x : X, x ∉ U.val := by
    intro U
    exact not_forall.mp (fun h ↦ h𝒰.not_univ ((eq_univ_iff_forall.mpr h) ▸ U.property))
  choose x hx using hproper
  let : Fintype 𝒰 := hfin.fintype
  obtain ⟨U, hU, hsub⟩ := h𝒰.finite_subset (Finset.univ.image x)
  exact hx ⟨U, hU⟩ (hsub (Finset.mem_image.mpr ⟨⟨U, hU⟩, Finset.mem_univ _, rfl⟩))

/-- Removing finitely many members of an omega cover preserves its finite-set condition. -/
theorem IsOmegaCover.finite_subset_avoid {𝒰 : Set (Set X)} (h𝒰 : IsOmegaCover 𝒰)
    (F : Finset X) {𝒱 : Set (Set X)} (h𝒱 : 𝒱.Finite) :
    ∃ U ∈ 𝒰 \ 𝒱, (↑F : Set X) ⊆ U := by
  classical
  let 𝒲 := 𝒰 ∩ 𝒱
  have hwfin : 𝒲.Finite := h𝒱.subset inter_subset_right
  have hproper : ∀ U : 𝒲, ∃ x : X, x ∉ U.val := by
    intro U
    exact not_forall.mp (fun h ↦ h𝒰.not_univ ((eq_univ_iff_forall.mpr h) ▸ U.property.1))
  choose x hx using hproper
  let : Fintype 𝒲 := hwfin.fintype
  obtain ⟨U, hU, hsub⟩ := h𝒰.finite_subset (F ∪ Finset.univ.image x)
  refine ⟨U, ⟨hU, ?_⟩, fun y hy ↦ hsub (Finset.mem_union_left _ hy)⟩
  intro hv
  exact hx ⟨U, hU, hv⟩ (hsub (Finset.mem_union_right _
    (Finset.mem_image.mpr ⟨⟨U, hU, hv⟩, Finset.mem_univ _, rfl⟩)))

/-- The class of nontrivial open covers. -/
def openCovers (X : Type u) [TopologicalSpace X] : Set (Set (Set X)) :=
  {𝒰 | IsOpenCover 𝒰}

/-- The class of open omega covers. -/
def omegaCovers (X : Type u) [TopologicalSpace X] : Set (Set (Set X)) :=
  {𝒰 | IsOpenCover 𝒰 ∧ IsOmegaCover 𝒰}

/-- The class of open gamma covers. -/
def gammaCovers (X : Type u) [TopologicalSpace X] : Set (Set (Set X)) :=
  {𝒰 | IsOpenCover 𝒰 ∧ IsGammaCover 𝒰}

/-- Every open gamma cover is an open omega cover. -/
theorem gammaCovers_subset_omegaCovers [TopologicalSpace X] :
    gammaCovers X ⊆ omegaCovers X := fun _ h ↦ ⟨h.1, h.2.isOmegaCover⟩

/-- Every open omega cover is an open cover. -/
theorem omegaCovers_subset_openCovers [TopologicalSpace X] :
    omegaCovers X ⊆ openCovers X := fun _ h ↦ h.1

end TopologyByExample.SelectionPrinciples

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.SelectionPrinciples
section _Consolidated_017

/-!
# The basic cover-selection principles

The single, finite and finite-union selection principles are stated for
classes of cover families. Their variance and singleton-selection implication
are independent of topology. Menger, Rothberger, Hurewicz and the Gerlits–Nagy
property are then defined using the actual open cover classes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.SelectionPrinciples

universe u
variable {X : Type u}

/-- Select one member of each input cover, with the selected family in the target class. -/
def SOne (𝒜 ℬ : Set (Set (Set X))) : Prop :=
  ∀ 𝒰 : ℕ → Set (Set X), (∀ n, 𝒰 n ∈ 𝒜) →
    ∃ U : ℕ → Set X, (∀ n, U n ∈ 𝒰 n) ∧ range U ∈ ℬ

/-- Select finitely many members from each cover, with their combined family in the target. -/
def SFinite (𝒜 ℬ : Set (Set (Set X))) : Prop :=
  ∀ 𝒰 : ℕ → Set (Set X), (∀ n, 𝒰 n ∈ 𝒜) →
    ∃ F : ℕ → Finset (Set X), (∀ n, (↑(F n) : Set (Set X)) ⊆ 𝒰 n) ∧
      (⋃ n, (↑(F n) : Set (Set X))) ∈ ℬ

/-- Select finite families from covers without finite subcovers, with unions in the target. -/
def UFinite (𝒜 ℬ : Set (Set (Set X))) : Prop :=
  ∀ 𝒰 : ℕ → Set (Set X), (∀ n, 𝒰 n ∈ 𝒜) → (∀ n, NoFiniteSubcover (𝒰 n)) →
    ∃ F : ℕ → Finset (Set X), (∀ n, (↑(F n) : Set (Set X)) ⊆ 𝒰 n) ∧
      range (fun n ↦ ⋃₀ (↑(F n) : Set (Set X))) ∈ ℬ

/-- Single selection is contravariant in inputs and covariant in outputs. -/
theorem SOne.mono {𝒜 ℬ 𝒜' ℬ' : Set (Set (Set X))} (h : SOne 𝒜 ℬ)
    (hA : 𝒜' ⊆ 𝒜) (hB : ℬ ⊆ ℬ') : SOne 𝒜' ℬ' := by
  intro 𝒰 h𝒰
  obtain ⟨U, hU, hr⟩ := h 𝒰 (fun n ↦ hA (h𝒰 n))
  exact ⟨U, hU, hB hr⟩

/-- Finite selection is contravariant in inputs and covariant in outputs. -/
theorem SFinite.mono {𝒜 ℬ 𝒜' ℬ' : Set (Set (Set X))} (h : SFinite 𝒜 ℬ)
    (hA : 𝒜' ⊆ 𝒜) (hB : ℬ ⊆ ℬ') : SFinite 𝒜' ℬ' := by
  intro 𝒰 h𝒰
  obtain ⟨F, hF, hr⟩ := h 𝒰 (fun n ↦ hA (h𝒰 n))
  exact ⟨F, hF, hB hr⟩

/-- Finite-union selection has the same variance in cover classes. -/
theorem UFinite.mono {𝒜 ℬ 𝒜' ℬ' : Set (Set (Set X))} (h : UFinite 𝒜 ℬ)
    (hA : 𝒜' ⊆ 𝒜) (hB : ℬ ⊆ ℬ') : UFinite 𝒜' ℬ' := by
  intro 𝒰 h𝒰 hn
  obtain ⟨F, hF, hr⟩ := h 𝒰 (fun n ↦ hA (h𝒰 n)) hn
  exact ⟨F, hF, hB hr⟩

/-- A single selection gives a finite selection of singleton families. -/
theorem SOne.sFinite {𝒜 ℬ : Set (Set (Set X))} (h : SOne 𝒜 ℬ) : SFinite 𝒜 ℬ := by
  classical
  intro 𝒰 h𝒰
  obtain ⟨U, hU, hr⟩ := h 𝒰 h𝒰
  refine ⟨fun n ↦ {U n}, fun n ↦ ?_, ?_⟩
  · simpa only [Finset.coe_singleton, singleton_subset_iff] using hU n
  · simpa only [Finset.coe_singleton, iUnion_singleton_eq_range] using hr

/-- The Menger property is finite selection from open covers into open covers. -/
def Menger (X : Type u) [TopologicalSpace X] : Prop := SFinite (openCovers X) (openCovers X)

/-- The Rothberger property is single selection from open covers into open covers. -/
def Rothberger (X : Type u) [TopologicalSpace X] : Prop := SOne (openCovers X) (openCovers X)

/-- The Hurewicz property selects finite unions forming a gamma cover. -/
def Hurewicz (X : Type u) [TopologicalSpace X] : Prop := UFinite (openCovers X) (gammaCovers X)

/-- The Gerlits–Nagy gamma property selects a gamma cover from omega covers. -/
def GerlitsNagy (X : Type u) [TopologicalSpace X] : Prop := SOne (omegaCovers X) (gammaCovers X)

/-- Rothberger spaces are Menger. -/
theorem Rothberger.menger [TopologicalSpace X] (h : Rothberger X) : Menger X := h.sFinite

/-- The gamma property implies single omega-to-omega selection. -/
theorem GerlitsNagy.sOne_omega_omega [TopologicalSpace X] (h : GerlitsNagy X) :
    SOne (omegaCovers X) (omegaCovers X) :=
  h.mono subset_rfl gammaCovers_subset_omegaCovers

/-- The gamma property implies single gamma-to-gamma selection. -/
theorem GerlitsNagy.sOne_gamma_gamma [TopologicalSpace X] (h : GerlitsNagy X) :
    SOne (gammaCovers X) (gammaCovers X) :=
  h.mono gammaCovers_subset_omegaCovers subset_rfl

/-- Single omega-to-omega selection implies finite omega-to-omega selection. -/
theorem sFinite_omega_omega_of_sOne [TopologicalSpace X]
    (h : SOne (omegaCovers X) (omegaCovers X)) :
    SFinite (omegaCovers X) (omegaCovers X) := h.sFinite

end TopologyByExample.SelectionPrinciples

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.SelectionBasic
section _Consolidated_018

/-!
# Countable spaces and basic selection implications

Countable spaces are Rothberger. Hurewicz spaces are Menger, with the case
of an input cover admitting a finite subcover treated separately. The proof
uses actual finite subfamilies and the family of their members, not a list
in which repetition changes the meaning of a gamma cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.SelectionPrinciples

universe u
variable {X : Type u} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- A nonempty nontrivial cover can exist only on a nonempty type. -/
theorem IsCover.nonempty_type {𝒰 : Set (Set X)} (h𝒰 : IsCover 𝒰) : Nonempty X := by
  obtain ⟨U, hU⟩ := h𝒰.nonempty
  have hne : U ≠ univ := fun h ↦ h𝒰.not_univ (h ▸ hU)
  obtain ⟨x, _⟩ := nonempty_compl.mpr hne
  exact ⟨x⟩

/-- Every countable space has the Rothberger property. -/
theorem rothberger_of_countable [Countable X] : Rothberger X := by
  classical
  intro 𝒰 h𝒰
  let : Nonempty X := (h𝒰 0).toIsCover.nonempty_type
  obtain ⟨e, he⟩ := exists_surjective_nat X
  choose U hU hx using fun n ↦ (h𝒰 n).covers (e n)
  refine ⟨U, hU, ⟨⟨range_nonempty U, ?_, ?_⟩, ?_⟩⟩
  · intro x
    obtain ⟨n, rfl⟩ := he x
    exact ⟨U n, mem_range_self n, hx n⟩
  · rintro ⟨n, hn⟩
    exact (h𝒰 n).not_univ (hn ▸ hU n)
  · rintro V ⟨n, rfl⟩
    exact (h𝒰 n).isOpen _ (hU n)

/-- Finite selections form an open cover when their members cover every point. -/
theorem isOpenCover_iUnion_selections [Nonempty X]
    {𝒰 : ℕ → Set (Set X)} (h𝒰 : ∀ n, IsOpenCover (𝒰 n))
    (F : ℕ → Finset (Set X)) (hF : ∀ n, (↑(F n) : Set (Set X)) ⊆ 𝒰 n)
    (hc : ∀ x, ∃ n, ∃ U ∈ F n, x ∈ U) :
    IsOpenCover (⋃ n, (↑(F n) : Set (Set X))) := by
  classical
  refine ⟨⟨?_, ?_, ?_⟩, ?_⟩
  · obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨n, U, hU, _⟩ := hc x
    exact ⟨U, mem_iUnion.mpr ⟨n, hU⟩⟩
  · intro x
    obtain ⟨n, U, hU, hx⟩ := hc x
    exact ⟨U, mem_iUnion.mpr ⟨n, hU⟩, hx⟩
  · intro h
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    exact (h𝒰 n).not_univ (hF n hn)
  · intro U hU
    obtain ⟨n, hn⟩ := mem_iUnion.mp hU
    exact (h𝒰 n).isOpen U (hF n hn)

/-- Finite-union selection into open covers implies the Menger property. -/
theorem menger_of_uFinite_open_open
    (h : UFinite (openCovers X) (openCovers X)) : Menger X := by
  classical
  intro 𝒰 h𝒰
  let : Nonempty X := (h𝒰 0).toIsCover.nonempty_type
  by_cases hn : ∀ n, NoFiniteSubcover (𝒰 n)
  · obtain ⟨F, hF, hc⟩ := h 𝒰 h𝒰 hn
    refine ⟨F, hF, isOpenCover_iUnion_selections h𝒰 F hF ?_⟩
    intro x
    obtain ⟨V, ⟨n, rfl⟩, hx⟩ := hc.covers x
    obtain ⟨U, hU, hxU⟩ := hx
    exact ⟨n, U, hU, hxU⟩
  · simp only [NoFiniteSubcover, not_forall, not_ne_iff, exists_prop] at hn
    obtain ⟨n, F, hF, hc⟩ := hn
    let G : ℕ → Finset (Set X) := fun k ↦ if k = n then F else ∅
    have hG : ∀ k, (↑(G k) : Set (Set X)) ⊆ 𝒰 k := by
      intro k
      by_cases hk : k = n
      · simpa [G, hk] using hF
      · simp only [G, ite_eq_right hk, Finset.coe_empty, empty_subset]
    refine ⟨G, hG, isOpenCover_iUnion_selections h𝒰 G hG ?_⟩
    intro x
    have hx : x ∈ ⋃₀ (↑F : Set (Set X)) := hc.symm ▸ mem_univ x
    obtain ⟨U, hU, hxU⟩ := hx
    exact ⟨n, U, by simpa [G] using hU, hxU⟩

/-- Every Hurewicz space is Menger. -/
theorem Hurewicz.menger (h : Hurewicz X) : Menger X :=
  menger_of_uFinite_open_open (h.mono subset_rfl (fun _ h ↦ h.1))

/-- Every countable space is Menger. -/
theorem menger_of_countable [Countable X] : Menger X := rothberger_of_countable.menger

end TopologyByExample.SelectionPrinciples

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.GammaSelections
section _Consolidated_019

/-!
# Point-cofinite selections and sigma compactness

A sequence of proper sets which eventually contains every point determines
an actual gamma-cover family. Its range must be infinite: every finite set
of points is eventually covered together, and a finite omega cover would
contain the whole space. Increasing compact exhaustions then give the
Hurewicz property of sigma-compact spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SelectionPrinciples

universe u
variable {X : Type u}

/-- An eventually covering sequence of proper sets has an omega-cover range. -/
theorem isOmegaCover_range_of_eventually (U : ℕ → Set X) (hp : ∀ n, U n ≠ univ)
    (hc : ∀ x, ∀ᶠ n in atTop, x ∈ U n) : IsOmegaCover (range U) := by
  classical
  refine ⟨⟨range_nonempty U, ?_, ?_⟩, ?_⟩
  · intro x
    obtain ⟨n, hn⟩ := (hc x).exists
    exact ⟨U n, mem_range_self n, hn⟩
  · rintro ⟨n, hn⟩
    exact hp n hn
  · intro F
    have hf : ∀ᶠ n in atTop, ∀ x ∈ F, x ∈ U n :=
      F.eventually_all.mpr (fun x _ ↦ hc x)
    obtain ⟨n, hn⟩ := hf.exists
    exact ⟨U n, mem_range_self n, hn⟩

/-- Eventual pointwise coverage yields a gamma family even if the sequence has repetitions. -/
theorem isGammaCover_range_of_eventually (U : ℕ → Set X) (hp : ∀ n, U n ≠ univ)
    (hc : ∀ x, ∀ᶠ n in atTop, x ∈ U n) : IsGammaCover (range U) := by
  classical
  have ho := isOmegaCover_range_of_eventually U hp hc
  refine ⟨ho.toIsCover, ho.infinite, ?_⟩
  intro x
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hc x)
  apply ((finite_Iio N).image U).subset
  rintro V ⟨⟨n, rfl⟩, hx⟩
  exact ⟨n, lt_of_not_ge (fun hn ↦ hx (hN n hn)), rfl⟩

variable [TopologicalSpace X]

/-- Finite unions selected from an open cover are open. -/
theorem isOpen_sUnion_selection {𝒰 : Set (Set X)} (h𝒰 : IsOpenCover 𝒰)
    {F : Finset (Set X)} (hF : (↑F : Set (Set X)) ⊆ 𝒰) :
    IsOpen (⋃₀ (↑F : Set (Set X))) := isOpen_sUnion (fun U hU ↦ h𝒰.isOpen U (hF hU))

/-- Eventually covering finite unions give the Hurewicz output with no finite-subcover loophole. -/
theorem gammaCovers_of_eventual_finite_selections
    {𝒰 : ℕ → Set (Set X)} (h𝒰 : ∀ n, IsOpenCover (𝒰 n))
    (hn : ∀ n, NoFiniteSubcover (𝒰 n)) (F : ℕ → Finset (Set X))
    (hF : ∀ n, (↑(F n) : Set (Set X)) ⊆ 𝒰 n)
    (hc : ∀ x, ∀ᶠ n in atTop, x ∈ ⋃₀ (↑(F n) : Set (Set X))) :
    range (fun n ↦ ⋃₀ (↑(F n) : Set (Set X))) ∈ gammaCovers X := by
  have hg := isGammaCover_range_of_eventually _ (fun n ↦ hn n (F n) (hF n)) hc
  refine ⟨⟨hg.toIsCover, ?_⟩, hg⟩
  rintro U ⟨n, rfl⟩
  exact isOpen_sUnion_selection (h𝒰 n) (hF n)

/-- Sigma-compact spaces have the Hurewicz covering property. -/
theorem hurewicz_of_sigmaCompact [SigmaCompactSpace X] : Hurewicz X := by
  classical
  intro 𝒰 h𝒰 hn
  obtain ⟨K, hK, hcov⟩ := SigmaCompactSpace.exists_compact_covering (X := X)
  let L : ℕ → Set X := fun n ↦ ⋃ k ∈ Finset.range (n + 1), K k
  have hL (n : ℕ) : IsCompact (L n) :=
    (Finset.range (n + 1)).finite_toSet.isCompact_biUnion (fun k _ ↦ hK k)
  have he : ∀ n, ∃ F : Finset (𝒰 n), L n ⊆ ⋃ U ∈ F, (U : Set X) := by
    intro n
    apply (hL n).elim_finite_subcover (fun U : 𝒰 n ↦ U.val)
      (fun U ↦ (h𝒰 n).isOpen _ U.property)
    intro x _
    obtain ⟨U, hU, hx⟩ := (h𝒰 n).covers x
    exact mem_iUnion.mpr ⟨⟨U, hU⟩, hx⟩
  choose F hF using he
  let G : ℕ → Finset (Set X) := fun n ↦ (F n).image Subtype.val
  have hG : ∀ n, (↑(G n) : Set (Set X)) ⊆ 𝒰 n := by
    intro n U hU
    obtain ⟨V, _, rfl⟩ := Finset.mem_image.mp hU
    exact V.property
  refine ⟨G, hG, gammaCovers_of_eventual_finite_selections h𝒰 hn G hG ?_⟩
  intro x
  obtain ⟨k, hx⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ x)
  filter_upwards [eventually_ge_atTop k] with n hkn
  have hxL : x ∈ L n := mem_iUnion₂.mpr
    ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hkn), hx⟩
  obtain ⟨U, hU, hxU⟩ := mem_iUnion₂.mp (hF n hxL)
  exact ⟨U.val, Finset.mem_image.mpr ⟨U, hU, rfl⟩, hxU⟩

/-- Compact spaces in particular have the Hurewicz property. -/
theorem hurewicz_of_compact [CompactSpace X] : Hurewicz X := hurewicz_of_sigmaCompact

end TopologyByExample.SelectionPrinciples

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.OmegaRothberger
section _Consolidated_020

/-!
# Omega selection implies the Rothberger property

Partition the input sequence into countably many infinite blocks. Finite
unions of one choice from each member of a block form an omega cover unless
one such union already covers the space. Selecting among these block covers
then supplies one choice from every original cover. Disjoint block indices
prevent incompatible choices at the same input position.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.SelectionPrinciples

universe u
variable {X : Type u} [TopologicalSpace X]

/-- A selected open family is a nontrivial open cover when it covers every point. -/
theorem isOpenCover_range_selection {𝒰 : ℕ → Set (Set X)}
    (h𝒰 : ∀ n, IsOpenCover (𝒰 n)) {U : ℕ → Set X} (hU : ∀ n, U n ∈ 𝒰 n)
    (hc : ∀ x, ∃ n, x ∈ U n) : IsOpenCover (range U) := by
  refine ⟨⟨range_nonempty U, ?_, ?_⟩, ?_⟩
  · intro x
    obtain ⟨n, hn⟩ := hc x
    exact ⟨U n, mem_range_self n, hn⟩
  · rintro ⟨n, hn⟩
    exact (h𝒰 n).not_univ (hn ▸ hU n)
  · rintro V ⟨n, rfl⟩
    exact (h𝒰 n).isOpen _ (hU n)

namespace OmegaRothberger

/-- Finite unions of single choices from one infinite block of the inputs. -/
def blockFamily (𝒰 : ℕ → Set (Set X)) (n : ℕ) : Set (Set X) :=
  {W | ∃ U : ℕ → Set X, (∀ k, U k ∈ 𝒰 (Nat.pair n k)) ∧
    ∃ F : Finset ℕ, W = ⋃ k ∈ F, U k}

/-- A block family contains a member covering any prescribed finite set. -/
theorem block_covers_finite {𝒰 : ℕ → Set (Set X)} (h𝒰 : ∀ n, IsOpenCover (𝒰 n))
    (n : ℕ) (F : Finset X) :
    ∃ W ∈ blockFamily 𝒰 n, (↑F : Set X) ⊆ W := by
  classical
  obtain ⟨e, he⟩ := exists_injective_nat F
  have hex : ∀ k, ∃ U ∈ 𝒰 (Nat.pair n k), ∀ x : F, e x = k → x.val ∈ U := by
    intro k
    by_cases hk : k ∈ range e
    · obtain ⟨x, rfl⟩ := hk
      obtain ⟨U, hU, hx⟩ := (h𝒰 (Nat.pair n (e x))).covers x.val
      refine ⟨U, hU, ?_⟩
      intro y hy
      simpa only [he hy] using hx
    · obtain ⟨U, hU⟩ := (h𝒰 (Nat.pair n k)).nonempty
      exact ⟨U, hU, fun x hx ↦ (hk ⟨x, hx⟩).elim⟩
  choose U hU hx using hex
  let J : Finset ℕ := Finset.univ.image e
  refine ⟨⋃ k ∈ J, U k, ⟨U, hU, J, rfl⟩, ?_⟩
  intro x hxF
  exact mem_iUnion₂.mpr ⟨e ⟨x, hxF⟩,
    Finset.mem_image.mpr ⟨⟨x, hxF⟩, Finset.mem_univ _, rfl⟩, hx _ ⟨x, hxF⟩ rfl⟩

/-- Every block union is open. -/
theorem isOpen_of_mem_block {𝒰 : ℕ → Set (Set X)} (h𝒰 : ∀ n, IsOpenCover (𝒰 n))
    {n : ℕ} {W : Set X} (hW : W ∈ blockFamily 𝒰 n) : IsOpen W := by
  obtain ⟨U, hU, F, rfl⟩ := hW
  exact isOpen_iUnion (fun k ↦ isOpen_iUnion (fun _ ↦ (h𝒰 _).isOpen _ (hU k)))

/-- If no block union covers the whole space, the block family is an open omega cover. -/
theorem block_isOmega {𝒰 : ℕ → Set (Set X)} (h𝒰 : ∀ n, IsOpenCover (𝒰 n))
    (n : ℕ) (hn : univ ∉ blockFamily 𝒰 n) : blockFamily 𝒰 n ∈ omegaCovers X := by
  have hc : IsCover (blockFamily 𝒰 n) := by
    refine ⟨?_, ?_, hn⟩
    · obtain ⟨W, hW, _⟩ := block_covers_finite h𝒰 n ∅
      exact ⟨W, hW⟩
    · intro x
      obtain ⟨W, hW, hx⟩ := block_covers_finite h𝒰 n {x}
      exact ⟨W, hW, hx (Finset.mem_singleton_self x)⟩
  exact ⟨⟨hc, fun _ h ↦ isOpen_of_mem_block h𝒰 h⟩,
    ⟨hc, block_covers_finite h𝒰 n⟩⟩

/-- Choice functions on all blocks combine into one choice function on the original sequence. -/
theorem exists_selection_of_blocks {𝒰 : ℕ → Set (Set X)}
    (h𝒰 : ∀ n, IsOpenCover (𝒰 n)) (U : ℕ → ℕ → Set X)
    (hU : ∀ n k, U n k ∈ 𝒰 (Nat.pair n k))
    (hc : ∀ x, ∃ n k, x ∈ U n k) :
    ∃ V : ℕ → Set X, (∀ n, V n ∈ 𝒰 n) ∧ range V ∈ openCovers X := by
  let V : ℕ → Set X := fun m ↦ U (Nat.unpair m).1 (Nat.unpair m).2
  have hV : ∀ m, V m ∈ 𝒰 m := by
    intro m
    simpa only [Nat.pair_unpair] using hU (Nat.unpair m).1 (Nat.unpair m).2
  refine ⟨V, hV, isOpenCover_range_selection h𝒰 hV ?_⟩
  intro x
  obtain ⟨n, k, hx⟩ := hc x
  exact ⟨Nat.pair n k, by simpa only [V, Nat.unpair_pair] using hx⟩

/-- A single block covering the whole space already solves the original selection problem. -/
theorem exists_selection_of_univ_block {𝒰 : ℕ → Set (Set X)}
    (h𝒰 : ∀ n, IsOpenCover (𝒰 n)) {n : ℕ} (hn : univ ∈ blockFamily 𝒰 n) :
    ∃ V : ℕ → Set X, (∀ n, V n ∈ 𝒰 n) ∧ range V ∈ openCovers X := by
  classical
  obtain ⟨U, hU, F, hc⟩ := hn
  choose D hD using fun m ↦ (h𝒰 m).nonempty
  let W : ℕ → ℕ → Set X := fun i k ↦ if i = n then U k else D (Nat.pair i k)
  apply exists_selection_of_blocks h𝒰 W
  · intro i k
    by_cases hi : i = n
    · simpa [W, hi] using hU k
    · simpa [W, hi] using hD (Nat.pair i k)
  · intro x
    have hx : x ∈ ⋃ k ∈ F, U k := hc ▸ mem_univ x
    obtain ⟨k, _, hxk⟩ := mem_iUnion₂.mp hx
    exact ⟨n, k, by simpa [W] using hxk⟩

end OmegaRothberger

/-- Single omega-to-omega selection implies the Rothberger property. -/
theorem rothberger_of_sOne_omega_omega
    (h : SOne (omegaCovers X) (omegaCovers X)) : Rothberger X := by
  classical
  intro 𝒰 h𝒰
  by_cases hex : ∃ n, univ ∈ OmegaRothberger.blockFamily 𝒰 n
  · obtain ⟨n, hn⟩ := hex
    exact OmegaRothberger.exists_selection_of_univ_block h𝒰 hn
  · have hn : ∀ n, univ ∉ OmegaRothberger.blockFamily 𝒰 n := by simpa using hex
    obtain ⟨W, hW, hc⟩ := h (OmegaRothberger.blockFamily 𝒰)
      (fun n ↦ OmegaRothberger.block_isOmega h𝒰 n (hn n))
    choose U hU F hF using hW
    apply OmegaRothberger.exists_selection_of_blocks h𝒰 U hU
    intro x
    obtain ⟨V, ⟨n, rfl⟩, hx⟩ := hc.1.covers x
    rw [hF n] at hx
    obtain ⟨k, _, hxk⟩ := mem_iUnion₂.mp hx
    exact ⟨n, k, hxk⟩

/-- The Gerlits–Nagy gamma property implies the Rothberger property. -/
theorem GerlitsNagy.rothberger (h : GerlitsNagy X) : Rothberger X :=
  rothberger_of_sOne_omega_omega h.sOne_omega_omega

end TopologyByExample.SelectionPrinciples

end

end _Consolidated_020

-- Source: TopologyByExample.Theorems.FinitePowerSelection
section _Consolidated_021

/-!
# Finite powers of omega-selection spaces

An open neighbourhood of the finite power of a finite subset contains the
finite power of an open neighbourhood of that subset. This explicit uniform
shrinking reduces omega covers of a finite power to omega covers of the
original space. Consequently single omega-to-omega selection is preserved
by finite powers, and every finite power is Rothberger.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.SelectionPrinciples

universe u v
variable {X : Type u} [TopologicalSpace X] {ι : Type v} [Finite ι]

/-- Uniformly shrink around a finite set inside an open neighbourhood of its finite power. -/
theorem exists_open_uniform_power (F : Finset X) {W : Set (ι → X)} (hW : IsOpen W)
    (hF : Set.univ.pi (fun _ : ι ↦ (↑F : Set X)) ⊆ W) :
    ∃ U : Set X, IsOpen U ∧ (↑F : Set X) ⊆ U ∧ Set.univ.pi (fun _ : ι ↦ U) ⊆ W := by
  classical
  have hp : ∀ p : ι → F, ∃ V : ι → Set X,
      (∀ i, IsOpen (V i) ∧ (p i).val ∈ V i) ∧ Set.univ.pi V ⊆ W := by
    intro p
    exact isOpen_pi_iff'.mp hW (fun i ↦ (p i).val)
      (hF (fun i _ ↦ (p i).property))
  choose V hV hpV using hp
  let O : F → Set X := fun x ↦ ⋂ p : ι → F, ⋂ i : ι, ⋂ (_ : p i = x), V p i
  let U : Set X := ⋃ x : F, O x
  have hO (x : F) : IsOpen (O x) := isOpen_iInter_of_finite (fun p ↦
    isOpen_iInter_of_finite (fun i ↦ isOpen_iInter_of_finite (fun _ ↦ (hV p i).1)))
  refine ⟨U, isOpen_iUnion hO, ?_, ?_⟩
  · intro x hx
    apply mem_iUnion.mpr
    refine ⟨⟨x, hx⟩, ?_⟩
    simp only [O, mem_iInter]
    intro p i he
    have h := (hV p i).2
    simpa only [he] using h
  · intro f hf
    have hchoice : ∀ i, ∃ x : F, f i ∈ O x := fun i ↦ mem_iUnion.mp (hf i (mem_univ i))
    choose p hp using hchoice
    apply hpV p
    intro i _
    exact mem_iInter.mp (mem_iInter.mp (mem_iInter.mp (hp i) p) i) rfl

namespace FinitePowerSelection

/-- Open sets whose uniform powers refine one member of a given cover. -/
def uniformFamily (𝒰 : Set (Set (ι → X))) : Set (Set X) :=
  {U | IsOpen U ∧ ∃ W ∈ 𝒰, Set.univ.pi (fun _ : ι ↦ U) ⊆ W}

/-- Uniform refinements of an open omega cover form an open omega cover. -/
theorem uniformFamily_isOmega {𝒰 : Set (Set (ι → X))}
    (h𝒰 : 𝒰 ∈ omegaCovers (ι → X)) : uniformFamily 𝒰 ∈ omegaCovers X := by
  classical
  let : Fintype ι := Fintype.ofFinite ι
  have hfinite : ∀ F : Finset X, ∃ U ∈ uniformFamily 𝒰, (↑F : Set X) ⊆ U := by
    intro F
    let P : Finset (ι → X) := Finset.univ.image (fun p : ι → F ↦ fun i ↦ (p i).val)
    obtain ⟨W, hW, hPW⟩ := h𝒰.2.finite_subset P
    have hFW : Set.univ.pi (fun _ : ι ↦ (↑F : Set X)) ⊆ W := by
      intro f hf
      apply hPW
      exact Finset.mem_image.mpr ⟨fun i ↦ ⟨f i, hf i (mem_univ i)⟩,
        Finset.mem_univ _, rfl⟩
    obtain ⟨U, ho, hFU, hUW⟩ := exists_open_uniform_power F (h𝒰.1.isOpen W hW) hFW
    exact ⟨U, ⟨ho, W, hW, hUW⟩, hFU⟩
  have hc : IsCover (uniformFamily 𝒰) := by
    refine ⟨?_, ?_, ?_⟩
    · obtain ⟨U, hU, _⟩ := hfinite ∅
      exact ⟨U, hU⟩
    · intro x
      obtain ⟨U, hU, hx⟩ := hfinite {x}
      exact ⟨U, hU, hx (Finset.mem_singleton_self x)⟩
    · rintro ⟨_, W, hW, hsub⟩
      apply h𝒰.1.not_univ
      have he : W = univ := eq_univ_iff_forall.mpr (fun f ↦ hsub (fun _ _ ↦ trivial))
      exact he ▸ hW
  exact ⟨⟨hc, fun _ h ↦ h.1⟩, ⟨hc, hfinite⟩⟩

end FinitePowerSelection

/-- Single omega-to-omega selection is preserved by every finite power. -/
theorem sOne_omega_omega_finite_power
    (h : SOne (omegaCovers X) (omegaCovers X)) :
    SOne (omegaCovers (ι → X)) (omegaCovers (ι → X)) := by
  classical
  let : Fintype ι := Fintype.ofFinite ι
  intro 𝒰 h𝒰
  obtain ⟨U, hU, huω⟩ := h (fun n ↦ FinitePowerSelection.uniformFamily (𝒰 n))
    (fun n ↦ FinitePowerSelection.uniformFamily_isOmega (h𝒰 n))
  choose W hW hUW using fun n ↦ (hU n).2
  have hfinite : ∀ F : Finset (ι → X), ∃ n, (↑F : Set (ι → X)) ⊆ W n := by
    intro F
    let A : Finset X := F.biUnion (fun f ↦ Finset.univ.image f)
    obtain ⟨V, ⟨n, rfl⟩, hAV⟩ := huω.2.finite_subset A
    refine ⟨n, ?_⟩
    intro f hf
    apply hUW n
    intro i _
    exact hAV (Finset.mem_biUnion.mpr ⟨f, hf,
      Finset.mem_image.mpr ⟨i, Finset.mem_univ _, rfl⟩⟩)
  have hc : IsOpenCover (range W) := isOpenCover_range_selection
    (fun n ↦ (h𝒰 n).1) hW (fun x ↦ by
      obtain ⟨n, hn⟩ := hfinite {x}
      exact ⟨n, hn (Finset.mem_singleton_self x)⟩)
  refine ⟨W, hW, hc, hc.toIsCover, ?_⟩
  intro F
  obtain ⟨n, hn⟩ := hfinite F
  exact ⟨W n, mem_range_self n, hn⟩

/-- Every finite power of an omega-selection space is Rothberger. -/
theorem rothberger_finite_power_of_sOne_omega_omega
    (h : SOne (omegaCovers X) (omegaCovers X)) : Rothberger (ι → X) :=
  rothberger_of_sOne_omega_omega (sOne_omega_omega_finite_power h)

end TopologyByExample.SelectionPrinciples

end

end _Consolidated_021

-- Source: TopologyByExample.Theorems.SelectionSequences
section _Consolidated_022

/-!
# Removing repetitions and repeating finite selections

An infinite range admits an increasing subsequence with distinct values.
For gamma covers this gives genuine eventual membership along the subsequence.
For Menger spaces, applying the selection property to every tail and combining
finitely many selections at each index makes every point recur infinitely often.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SelectionPrinciples

/-- An infinite range has a strictly increasing subsequence with distinct values. -/
theorem exists_strictMono_injective_subsequence {α : Type*} {u : ℕ → α}
    (hu : (range u).Infinite) :
    ∃ e : ℕ → ℕ, StrictMono e ∧ Function.Injective (u ∘ e) := by
  classical
  let v := hu.natEmbedding (range u)
  choose e he using fun n ↦ (v n).property
  have hei : Function.Injective e := by
    intro n m h
    apply v.injective
    apply Subtype.ext
    exact (he n).symm.trans (h ▸ he m)
  have ht : Tendsto e atTop atTop := by
    apply tendsto_atTop.2
    intro k
    have hfin := (finite_Iio k).preimage hei.injOn
    simpa only [Nat.cofinite_eq_atTop, mem_preimage, mem_Iio, not_lt] using
      hfin.eventually_cofinite_notMem
  obtain ⟨φ, hφ, hmono⟩ := strictMono_subseq_of_tendsto_atTop ht
  refine ⟨e ∘ φ, hmono, ?_⟩
  intro n m h
  apply hφ.injective
  apply v.injective
  apply Subtype.ext
  exact (he (φ n)).symm.trans (h.trans (he (φ m)))

/-- Distinctly enumerated members of a gamma cover eventually contain each point. -/
theorem IsGammaCover.eventually_mem_of_injective {X : Type*} {𝒰 : Set (Set X)}
    (h𝒰 : IsGammaCover 𝒰) {U : ℕ → Set X} (hU : ∀ n, U n ∈ 𝒰)
    (hi : Function.Injective U) (x : X) : ∀ᶠ n in atTop, x ∈ U n := by
  have hfin := (h𝒰.finite_missing x).preimage hi.injOn
  have h := hfin.eventually_cofinite_notMem
  simpa only [Nat.cofinite_eq_atTop, mem_preimage, mem_ofPred_eq, hU, true_and,
    not_not] using h

/-- An increasing family absorbs each of its finite subfamilies into one member. -/
theorem exists_bound_finite_subfamily {X : Type*} {U : ℕ → Set X}
    (hU : Monotone U) (F : Finset (Set X)) (hF : (↑F : Set (Set X)) ⊆ range U) :
    ∃ k, ⋃₀ (↑F : Set (Set X)) ⊆ U k := by
  classical
  have hex : ∀ V : F, ∃ n, U n = V.val := fun V ↦ hF V.property
  choose n hn using hex
  let k := Finset.univ.sup n
  refine ⟨k, ?_⟩
  rintro x ⟨V, hV, hx⟩
  apply hU (Finset.le_sup (f := n) (Finset.mem_univ (⟨V, hV⟩ : F)))
  exact hn ⟨V, hV⟩ ▸ hx

/-- Menger selections may be arranged to cover every point infinitely often. -/
theorem Menger.frequently_finite_selections {X : Type*} [TopologicalSpace X]
    (hX : Menger X) {𝒰 : ℕ → Set (Set X)} (h𝒰 : ∀ n, IsOpenCover (𝒰 n)) :
    ∃ F : ℕ → Finset (Set X), (∀ n, (↑(F n) : Set (Set X)) ⊆ 𝒰 n) ∧
      ∀ x, ∃ᶠ n in atTop, x ∈ ⋃₀ (↑(F n) : Set (Set X)) := by
  classical
  have he (k : ℕ) := hX (fun n ↦ 𝒰 (n + k)) (fun n ↦ h𝒰 (n + k))
  choose F hF hc using he
  let G (n : ℕ) := (Finset.range (n + 1)).biUnion (fun k ↦ F k (n - k))
  refine ⟨G, ?_, ?_⟩
  · intro n U hU
    obtain ⟨k, hk, hUk⟩ := Finset.mem_biUnion.mp hU
    have hkn := Nat.le_of_lt_succ (Finset.mem_range.mp hk)
    simpa only [Nat.sub_add_cancel hkn] using hF k (n - k) hUk
  · intro x
    rw [frequently_atTop]
    intro k
    obtain ⟨U, hU, hx⟩ := (hc k).covers x
    obtain ⟨n, hn⟩ := mem_iUnion.mp hU
    refine ⟨n + k, Nat.le_add_left _ _, U, ?_, hx⟩
    apply Finset.mem_biUnion.mpr
    refine ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le (Nat.le_add_left _ _)), ?_⟩
    simpa only [Nat.add_sub_cancel_right, Finset.mem_coe] using hn

end TopologyByExample.SelectionPrinciples

end

end _Consolidated_022

-- Source: TopologyByExample.Theorems.SelectionImages
section _Consolidated_023

/-!
# Baire-space images of Hurewicz and Menger spaces

Every continuous Baire-space image of a Hurewicz space is eventually bounded;
every such image of a Menger space is not dominating. Increasing covers by
finite-coordinate bounds give the actual witnesses. The gamma-cover argument
passes to distinct selected unions, so repeated enumerated sets cannot create
a spurious eventual bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X]

/-- A uniform bound on a finite initial segment of a Baire-space-valued map. -/
def prefixBound (f : X → ℕ → ℕ) (n m : ℕ) : Set X := {x | ∀ i ≤ n, f x i ≤ m}

omit [TopologicalSpace X] in
/-- Increasing the bound enlarges the prefix set. -/
theorem prefixBound_mono (f : X → ℕ → ℕ) (n : ℕ) : Monotone (prefixBound f n) := by
  intro m k h x hx i hi
  exact (hx i hi).trans h

/-- Finite-coordinate bound sets of continuous Baire-space maps are open. -/
theorem isOpen_prefixBound {f : X → ℕ → ℕ} (hf : Continuous f) (n m : ℕ) :
    IsOpen (prefixBound f n m) := by
  have he : prefixBound f n m = ⋂ i ∈ Finset.range (n + 1), {x | f x i ≤ m} := by
    ext x
    simp only [prefixBound, mem_ofPred_eq, mem_iInter, Finset.mem_range, Nat.lt_succ_iff]
  rw [he]
  exact isOpen_biInter_finset fun i _ ↦
    (isOpen_discrete {k : ℕ | k ≤ m}).preimage ((continuous_apply i).comp hf)

omit [TopologicalSpace X] in
/-- Every point satisfies some bound on each finite initial segment. -/
theorem exists_mem_prefixBound (f : X → ℕ → ℕ) (n : ℕ) (x : X) :
    ∃ m, x ∈ prefixBound f n m := by
  exact ⟨(Finset.range (n + 1)).sup (f x), fun i hi ↦
    Finset.le_sup (f := f x) (Finset.mem_range.mpr (Nat.lt_succ_of_le hi))⟩

omit [TopologicalSpace X] in
/-- An unbounded evaluation coordinate prevents every later prefix cover from being finite. -/
theorem noFiniteSubcover_prefixBound {f : X → ℕ → ℕ} {j n : ℕ}
    (hj : ¬BddAbove (range fun x ↦ f x j)) (hjn : j ≤ n) :
    NoFiniteSubcover (range (prefixBound f n)) := by
  intro F hF he
  obtain ⟨m, hm⟩ := exists_bound_finite_subfamily (prefixBound_mono f n) F hF
  apply hj
  refine ⟨m, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact hm (he.symm ▸ mem_univ x) j hjn

/-- Above an unbounded coordinate, prefix bounds form a nontrivial open cover. -/
theorem isOpenCover_prefixBound {f : X → ℕ → ℕ} (hf : Continuous f) {j n : ℕ}
    (hj : ¬BddAbove (range fun x ↦ f x j)) (hjn : j ≤ n) :
    IsOpenCover (range (prefixBound f n)) := by
  refine ⟨⟨range_nonempty _, ?_, ?_⟩, ?_⟩
  · intro x
    obtain ⟨m, hm⟩ := exists_mem_prefixBound f n x
    exact ⟨_, mem_range_self m, hm⟩
  · rintro ⟨m, hm⟩
    apply hj
    refine ⟨m, ?_⟩
    rintro _ ⟨x, rfl⟩
    exact (show x ∈ prefixBound f n m from hm.symm ▸ mem_univ x) j hjn
  · rintro _ ⟨m, rfl⟩
    exact isOpen_prefixBound hf n m

omit [TopologicalSpace X] in
/-- Pointwise bounded Baire-space images have a common eventual bound. -/
theorem isEventuallyBounded_range_of_pointwise {f : X → ℕ → ℕ}
    (hf : ∀ n, BddAbove (range fun x ↦ f x n)) : IsEventuallyBounded (range f) := by
  choose g hg using hf
  refine ⟨g, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact Eventually.of_forall fun n ↦ hg n (mem_range_self x)

/-- Every continuous image of a Hurewicz space in Baire space is eventually bounded. -/
theorem Hurewicz.isEventuallyBounded_range (hX : Hurewicz X)
    {f : X → ℕ → ℕ} (hf : Continuous f) : IsEventuallyBounded (range f) := by
  classical
  by_cases hpoint : ∀ n, BddAbove (range fun x ↦ f x n)
  · exact isEventuallyBounded_range_of_pointwise hpoint
  push Not at hpoint
  obtain ⟨j, hj⟩ := hpoint
  let 𝒰 (n : ℕ) := range (prefixBound f (n + j))
  have h𝒰 (n : ℕ) : IsOpenCover (𝒰 n) :=
    isOpenCover_prefixBound hf hj (Nat.le_add_left _ _)
  have hn (n : ℕ) : NoFiniteSubcover (𝒰 n) :=
    noFiniteSubcover_prefixBound hj (Nat.le_add_left _ _)
  obtain ⟨F, hF, hγ⟩ := hX 𝒰 h𝒰 hn
  let U (n : ℕ) := ⋃₀ (↑(F n) : Set (Set X))
  choose g hg using fun n ↦
    exists_bound_finite_subfamily (prefixBound_mono f (n + j)) (F n) (hF n)
  obtain ⟨e, he, hie⟩ := exists_strictMono_injective_subsequence hγ.2.infinite
  refine ⟨fun n ↦ g (e n), ?_⟩
  rintro _ ⟨x, rfl⟩
  have hx := hγ.2.eventually_mem_of_injective (fun n ↦ mem_range_self (e n)) hie x
  filter_upwards [hx] with n hx
  exact hg (e n) hx n ((he.id_le n).trans (Nat.le_add_right _ _))

/-- Every continuous image of a Menger space in Baire space is not dominating. -/
theorem Menger.not_isDominating_range (hX : Menger X)
    {f : X → ℕ → ℕ} (hf : Continuous f) : ¬IsDominating (range f) := by
  classical
  intro hdom
  by_cases hpoint : ∀ n, BddAbove (range fun x ↦ f x n)
  · exact hdom.isUnbounded (isEventuallyBounded_range_of_pointwise hpoint)
  push Not at hpoint
  obtain ⟨j, hj⟩ := hpoint
  let 𝒰 (n : ℕ) := range (prefixBound f (n + j))
  have h𝒰 (n : ℕ) : IsOpenCover (𝒰 n) :=
    isOpenCover_prefixBound hf hj (Nat.le_add_left _ _)
  obtain ⟨F, hF, hc⟩ := hX.frequently_finite_selections h𝒰
  choose g hg using fun n ↦
    exists_bound_finite_subfamily (prefixBound_mono f (n + j)) (F n) (hF n)
  obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hdom (fun n ↦ g n + 1)
  obtain ⟨n, hn, hxn⟩ := ((hc x).and_eventually hx).exists
  have hle := hg n hn n (Nat.le_add_right _ _)
  exact Nat.not_succ_le_self _ (hxn.trans hle)

/-- An unbounded Baire-space subspace cannot be Hurewicz. -/
theorem not_hurewicz_of_unbounded {F : Set (ℕ → ℕ)} (hF : IsUnbounded F) :
    ¬Hurewicz F := by
  intro h
  apply hF
  simpa only [Subtype.range_coe_subtype, ofPred_mem_eq] using
    h.isEventuallyBounded_range continuous_subtypeVal

/-- A dominating Baire-space subspace cannot be Menger. -/
theorem not_menger_of_dominating {F : Set (ℕ → ℕ)} (hF : IsDominating F) :
    ¬Menger F := by
  intro h
  apply h.not_isDominating_range continuous_subtypeVal
  simpa only [Subtype.range_coe_subtype, ofPred_mem_eq] using hF

end TopologyByExample.SelectionPrinciples

end

end _Consolidated_023

-- Source: TopologyByExample.Theorems.SeparableHereditarilyParacompact
section _Consolidated_024

/-!
# A separable hereditarily paracompact space is hereditarily Lindelöf

Every open subspace of a separable space is separable, and it is paracompact, hence
metacompact. A separable metacompact space is Lindelöf, so every open subset is Lindelöf, which
makes the space hereditarily Lindelöf.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A separable, hereditarily paracompact space is hereditarily Lindelöf. No separation axiom is
needed. -/
theorem hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact {X : Type*}
    [TopologicalSpace X] [SeparableSpace X] [HereditarilyParacompactSpace X] :
    HereditarilyLindelofSpace X := by
  refine HereditarilyLindelofSpace.of_forall_isOpen fun s hs ↦ ?_
  have : SeparableSpace s := hs.isOpenEmbedding_subtypeVal.separableSpace
  have : ParacompactSpace s := HereditarilyParacompactSpace.out s
  have : LindelofSpace s := lindelofSpace_of_separableSpace_of_metacompactSpace
  exact isLindelof_iff_lindelofSpace.2 this

end TopologyByExample

end

end _Consolidated_024

-- Source: TopologyByExample.Theorems.SeqCompactProduct
section _Consolidated_025

/-!
# Products of sequentially compact spaces

A countable product of sequentially compact spaces is sequentially compact. The proof is the
classical diagonal argument: one refines a subsequence once for each coordinate and then takes
the diagonal.

## Main statements

* `TopologyByExample.exists_strictMono_forall_tendsto`: the diagonal argument. Given sequences
  `u n` in spaces `Y n`, each of which has, along every reindexing, a further subsequence
  converging to a point of `s n`, there is a single subsequence along which every `u n`
  converges to a point of `s n`.
* `TopologyByExample.isSeqCompact_univ_pi`: a countable product of sequentially compact sets is
  sequentially compact.
* `TopologyByExample.seqCompactSpace_pi`: a countable product of sequentially compact spaces is
  sequentially compact (an instance).
* `TopologyByExample.seqCompactSpace_pi_nat`, `TopologyByExample.seqCompactSpace_nat_fun`: the
  special cases `∀ n : ℕ, X n` and `ℕ → X`.
* `TopologyByExample.IsSeqCompact.prod`, `TopologyByExample.instSeqCompactSpaceProd`: a product of
  two sequentially compact sets (spaces) is sequentially compact.

No separation axioms are needed.

## Tags

sequentially compact, product, diagonal argument

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample

/-- **The diagonal argument.** Let `u n` be a sequence in `Y n` for each `n : ℕ`, such that for
every reindexing `ψ : ℕ → ℕ` the sequence `u n ∘ ψ` has a subsequence converging to a point of
`s n`. Then there is a single strictly monotone `φ` such that every `u n ∘ φ` converges to a point
of `s n`. -/
theorem exists_strictMono_forall_tendsto {Y : ℕ → Type*} [∀ n, TopologicalSpace (Y n)]
    {s : ∀ n, Set (Y n)} (u : ∀ n, ℕ → Y n)
    (h : ∀ n (ψ : ℕ → ℕ), ∃ y ∈ s n, ∃ φ : ℕ → ℕ, StrictMono φ ∧
      Tendsto (u n ∘ ψ ∘ φ) atTop (𝓝 y)) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ n, ∃ y ∈ s n, Tendsto (u n ∘ φ) atTop (𝓝 y) := by
  choose y hys φ hφ hφy using h
  -- `Ψ n` is the subsequence after the first `n` refinements: `Ψ (n + 1) = Ψ n ∘ φ n (Ψ n)`.
  obtain ⟨Ψ, hΨ0, hΨ⟩ : ∃ Ψ : ℕ → ℕ → ℕ, Ψ 0 = id ∧ ∀ n, Ψ (n + 1) = Ψ n ∘ φ n (Ψ n) :=
    ⟨fun n ↦ Nat.rec (motive := fun _ ↦ ℕ → ℕ) id (fun n Ψn ↦ Ψn ∘ φ n Ψn) n, rfl, fun _ ↦ rfl⟩
  have hΨmono : ∀ n, StrictMono (Ψ n) := by
    intro n
    induction n with
    | zero => exact hΨ0 ▸ strictMono_id
    | succ n ih => exact hΨ n ▸ ih.comp (hφ n _)
  -- Each later stage is a subsequence of each earlier one, reindexed by a map `≥ id`.
  have hle : ∀ m j, m ≤ j → ∀ i, ∃ k ≥ i, Ψ j i = Ψ m k := by
    intro m j hmj
    induction j, hmj using Nat.le_induction with
    | base => exact fun i ↦ ⟨i, le_rfl, rfl⟩
    | succ j _ ih =>
      intro i
      obtain ⟨k, hk, hjk⟩ := ih (φ j (Ψ j) i)
      exact ⟨k, ((hφ j _).id_le i).trans hk, by rw [hΨ]; exact hjk⟩
  refine ⟨fun j ↦ Ψ j j, strictMono_nat_of_lt_succ fun j ↦ ?_, fun n ↦ ⟨_, hys n (Ψ n), ?_⟩⟩
  · rw [hΨ]
    exact hΨmono j (j.lt_succ_self.trans_le ((hφ j _).id_le _))
  · have hn : Tendsto (u n ∘ Ψ (n + 1)) atTop (𝓝 (y n (Ψ n))) := hΨ n ▸ hφy n (Ψ n)
    refine fun U hU ↦ mem_map.2 ?_
    obtain ⟨K, hK⟩ := eventually_atTop.1 (hn hU)
    filter_upwards [eventually_ge_atTop K, eventually_ge_atTop (n + 1)] with j hKj hnj
    obtain ⟨k, hjk, hk⟩ := hle (n + 1) j hnj j
    rw [mem_preimage, Function.comp_apply, hk]
    exact hK k (hKj.trans hjk)

/-- A countable product of sequentially compact sets is sequentially compact. -/
theorem isSeqCompact_univ_pi {ι : Type*} [Countable ι] {X : ι → Type*}
    [∀ i, TopologicalSpace (X i)] {s : ∀ i, Set (X i)} (hs : ∀ i, IsSeqCompact (s i)) :
    IsSeqCompact (univ.pi s) := by
  intro x hx
  rcases isEmpty_or_nonempty ι with hι | hι
  · exact ⟨x 0, hx 0, id, strictMono_id, tendsto_pi_nhds.2 fun i ↦ isEmptyElim i⟩
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  obtain ⟨φ, hφ, hφx⟩ := exists_strictMono_forall_tendsto (s := fun n ↦ s (e n))
    (fun n k ↦ x k (e n)) fun n ψ ↦ hs (e n) fun k ↦ hx (ψ k) (e n) trivial
  have : ∀ i, ∃ a ∈ s i, Tendsto (fun k ↦ x (φ k) i) atTop (𝓝 a) := by
    intro i
    obtain ⟨n, rfl⟩ := he i
    exact hφx n
  choose a has ha using this
  exact ⟨a, fun i _ ↦ has i, φ, hφ, tendsto_pi_nhds.2 ha⟩

/-- A countable product of sequentially compact spaces is sequentially compact. -/
instance seqCompactSpace_pi {ι : Type*} [Countable ι] {X : ι → Type*}
    [∀ i, TopologicalSpace (X i)] [∀ i, SeqCompactSpace (X i)] :
    SeqCompactSpace (∀ i, X i) :=
  ⟨pi_univ (α := X) univ ▸ isSeqCompact_univ_pi fun _ ↦ isSeqCompact_univ⟩

/-- A product `∀ n : ℕ, X n` of sequentially compact spaces is sequentially compact. -/
theorem seqCompactSpace_pi_nat {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
    [∀ n, SeqCompactSpace (X n)] : SeqCompactSpace (∀ n, X n) :=
  inferInstance

/-- The countable power `ℕ → X` of a sequentially compact space is sequentially compact. -/
theorem seqCompactSpace_nat_fun {X : Type*} [TopologicalSpace X] [SeqCompactSpace X] :
    SeqCompactSpace (ℕ → X) :=
  inferInstance

/-! ### Binary products -/

/-- A product of two sequentially compact sets is sequentially compact. -/
theorem IsSeqCompact.prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {s : Set X}
    {t : Set Y} (hs : IsSeqCompact s) (ht : IsSeqCompact t) :
    IsSeqCompact (s ×ˢ t) := by
  intro u hu
  obtain ⟨a, ha, φ, hφ, hua⟩ := hs fun n ↦ (hu n).1
  obtain ⟨b, hb, ψ, hψ, hub⟩ := ht fun n ↦ (hu (φ n)).2
  exact ⟨(a, b), ⟨ha, hb⟩, φ ∘ ψ, hφ.comp hψ,
    (hua.comp hψ.tendsto_atTop).prodMk_nhds hub⟩

/-- A product of two sequentially compact spaces is sequentially compact. -/
instance instSeqCompactSpaceProd {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SeqCompactSpace X] [SeqCompactSpace Y] :
    SeqCompactSpace (X × Y) :=
  ⟨univ_prod_univ (α := X) (β := Y) ▸ IsSeqCompact.prod isSeqCompact_univ isSeqCompact_univ⟩

end TopologyByExample

end

end _Consolidated_025

-- Source: TopologyByExample.Theorems.SiblingCompact
section _Consolidated_026

/-!
# Compact sets from pairs of siblings

Choose one nonidentity element at each vertex. The inverse products attached
to pairs of siblings meet any proper closed set in finitely many points,
since both coordinates have to be among its supporting branches. Thus these
products form a compact set missing the identity.

Each block varies on just one coordinate, so the rigidity criterion for
restricted products applies to this topology.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Spaces.Incidence.BoundedAxes

open Axes

variable (M : ℕ → Model)

/-- The inverse products supported by sibling pairs. -/
def bad (a : ∀ i, (M i).G) : Set (GroupOf M) :=
  (fun ij : ℕ × ℕ ↦ (put (M := M) ij.1 (a ij.1))⁻¹ * (put ij.2 (a ij.2))⁻¹) '' Tree.Bad

private theorem both_coords (a : ∀ i, (M i).G) (ha : ∀ i, a i ≠ 1) {i j : ℕ}
    (h : (i, j) ∈ Tree.Bad) :
    let x : GroupOf M := (put i (a i))⁻¹ * (put j (a j))⁻¹
    x.val i ≠ 1 ∧ x.val j ≠ 1 := by
  have hij := Tree.distinct h
  constructor
  · change ((put (M := M) i (a i)).val i)⁻¹ * ((put (M := M) j (a j)).val i)⁻¹ ≠ 1
    simp [put_other hij, ha i]
  · change ((put (M := M) i (a i)).val j)⁻¹ * ((put (M := M) j (a j)).val j)⁻¹ ≠ 1
    simp [put_other hij.symm, ha j]

/-- Each proper closed set meets the inverse products in a finite set. -/
theorem bad_compact (a : ∀ i, (M i).G) (ha : ∀ i, a i ≠ 1) :
    IsCompact (bad M a) := by
  apply compact_of_inter M
  intro B hb hn
  obtain ⟨S, hS, hs⟩ := (proper_closed M hb hn).1
  let f := fun ij : ℕ × ℕ ↦ (put (M := M) ij.1 (a ij.1))⁻¹ * (put ij.2 (a ij.2))⁻¹
  apply Set.Finite.isCompact
  apply (hS.pairs.image f).subset
  rintro x ⟨⟨⟨i, j⟩, h, rfl⟩, hx⟩
  obtain ⟨hi, hj⟩ := both_coords M a ha h
  refine ⟨(i, j), ⟨h, ?_, ?_⟩, rfl⟩
  · exact by_contra fun hi' ↦ hi (hs _ hx i hi')
  · exact by_contra fun hj' ↦ hj (hs _ hx j hj')

/-- The two coordinates are distinct, so cancellation is impossible. -/
theorem one_not_bad (a : ∀ i, (M i).G) (ha : ∀ i, a i ≠ 1) :
    1 ∉ bad M a := by
  rintro ⟨⟨i, j⟩, h, he⟩
  exact (both_coords M a ha h).1 (congrArg (fun x : GroupOf M ↦ x.val i) he)

/-- Each incidence block is supported on finitely many coordinates. -/
theorem closed_block (B : Set (GroupOf M)) (hb : B ∈ blocks M) : IsClosed B := by
  refine closed_of_limited M ?_ (closed_block_image M B hb)
  obtain ⟨x, i, a, rfl⟩ := hb
  refine ⟨_, Tree.small_finite (x.property.insert i), ?_⟩
  rintro y ⟨u, _, rfl⟩ j hj
  rw [line_coord (mem_range_self u) (fun he ↦ hj (.inl he))]
  exact by_contra fun he ↦ hj (.inr he)

/-- Distinct axis types force every homeomorphism to be a left translation. -/
theorem shift (distinct : ∀ i j, ((M i).X ≃ₜ (M j).X) → i = j)
    (e : GroupOf M ≃ₜ GroupOf M) : ∃ g, ∀ x, e x = g * x :=
  translations M distinct (fun _ hc hn ↦ (proper_closed M hc hn).2)
    (fun _ hc hn _ hs ↦ closed_of_limited M ((proper_closed M hc hn).1.mono hs))
    (closed_block M) e

end TopologyByExample.Spaces.Incidence.BoundedAxes

end

end _Consolidated_026

-- Source: TopologyByExample.Theorems.SigmaBasisProduct
section _Consolidated_027

/-!
# Sigma-locally finite bases of binary products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Products of spaces with sigma-locally finite bases have sigma-locally finite bases. -/
theorem sigmaLocallyFiniteBase_prod [SigmaLocallyFiniteBase X] [SigmaLocallyFiniteBase Y] :
    SigmaLocallyFiniteBase (X × Y) := by
  obtain ⟨B, hB, hbf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  obtain ⟨C, hC, hcf⟩ := SigmaLocallyFiniteBase.exists_basis (X := Y)
  let R (i j : ℕ) (p : B i × C j) := (p.1 : Set X) ×ˢ (p.2 : Set Y)
  refine ⟨⟨fun n ↦ range (R n.unpair.1 n.unpair.2), ?_, ?_⟩⟩
  · convert hB.prod hC using 1
    ext w
    constructor
    · intro hw
      obtain ⟨n, p, rfl⟩ := mem_iUnion.1 hw
      exact ⟨_, mem_iUnion.2 ⟨_, p.1.property⟩, _, mem_iUnion.2 ⟨_, p.2.property⟩, rfl⟩
    · rintro ⟨b, hb, c, hc, rfl⟩
      obtain ⟨i, hi⟩ := mem_iUnion.1 hb
      obtain ⟨j, hj⟩ := mem_iUnion.1 hc
      refine mem_iUnion.2 ⟨Nat.pair i j, ?_⟩
      rw [Nat.unpair_pair]
      exact ⟨(⟨b, hi⟩, ⟨c, hj⟩), rfl⟩
  · intro n
    apply LocallyFinite.on_range
    rintro ⟨x, y⟩
    obtain ⟨u, hu, huf⟩ := hbf n.unpair.1 x
    obtain ⟨v, hv, hvf⟩ := hcf n.unpair.2 y
    refine ⟨u ×ˢ v, prod_mem_nhds hu hv, (huf.prod hvf).subset ?_⟩
    rintro p ⟨z, hz, hzw⟩
    exact ⟨⟨z.1, hz.1, hzw.1⟩, ⟨z.2, hz.2, hzw.2⟩⟩

/-- A product of nonempty spaces has a sigma-locally finite base iff both factors do. -/
theorem sigmaLocallyFiniteBase_prod_iff [Nonempty X] [Nonempty Y] :
    SigmaLocallyFiniteBase (X × Y) ↔ SigmaLocallyFiniteBase X ∧ SigmaLocallyFiniteBase Y := by
  constructor
  · intro h
    exact ⟨sigmaLocallyFiniteBase_of_isInducing
      (isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing,
      sigmaLocallyFiniteBase_of_isInducing
        (isEmbedding_prodMkRight (Classical.arbitrary X)).isInducing⟩
  · rintro ⟨hX, hY⟩
    exact sigmaLocallyFiniteBase_prod

end TopologyByExample

end

end _Consolidated_027

-- Source: TopologyByExample.Theorems.SigmaCompactMetacompact
section _Consolidated_028

/-!
# Metacompactness from a countable closed compact cover

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- A countable cover by closed compact sets yields point-finite open refinements. -/
theorem metacompactSpace_of_closed_compact_cover {X : Type*} [TopologicalSpace X]
    (K : ℕ → Set X) (hKc : ∀ n, IsCompact (K n)) (hKclosed : ∀ n, IsClosed (K n))
    (hK : ⋃ n, K n = univ) : MetacompactSpace X := by
  classical
  refine ⟨fun U hUo hU ↦ ?_⟩
  have hc (n : ℕ) : ∃ c : Set (Set X), c ⊆ U ∧ c.Finite ∧ K n ⊆ ⋃₀ c := by
    obtain ⟨c, hcU, hcf, hcover⟩ := (hKc n).elim_finite_subcover_image (c := id) hUo
      (by simpa only [id, ← sUnion_eq_biUnion, hU] using (subset_univ (K n)))
    exact ⟨c, hcU, hcf, by simpa only [id, ← sUnion_eq_biUnion] using hcover⟩
  choose c hcU hcf hcK using hc
  let earlier (n : ℕ) : Set X := ⋃ i ∈ Finset.range n, K i
  have hclosed (n : ℕ) : IsClosed (earlier n) :=
    isClosed_biUnion_finset fun i _ ↦ hKclosed i
  let layer (n : ℕ) : Set (Set X) := (fun u ↦ u \ earlier n) '' c n
  have hlf (n : ℕ) : (layer n).Finite := (hcf n).image _
  let V : Set (Set X) := ⋃ n, layer n
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · intro v hv
    obtain ⟨n, u, hu, rfl⟩ := mem_iUnion.mp hv
    exact (hUo u (hcU n hu)).sdiff (hclosed n)
  · apply eq_univ_of_forall
    intro x
    have hex : ∃ n, x ∈ K n := iUnion_eq_univ_iff.mp hK x
    let n := Nat.find hex
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hcK n (Nat.find_spec hex))
    refine mem_sUnion.mpr ⟨u \ earlier n, mem_iUnion.mpr ⟨n, u, hu, rfl⟩, hxu, ?_⟩
    intro hx
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
    exact Nat.find_min hex (Finset.mem_range.mp hi) hxi
  · intro x
    obtain ⟨N, hxN⟩ := iUnion_eq_univ_iff.mp hK x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((finite_Iic N).biUnion fun n _ ↦ hlf n).subset
    rintro v ⟨⟨w, hw⟩, hxw, rfl⟩
    obtain ⟨n, u, hu, rfl⟩ := mem_iUnion.mp hw
    have hn : n ≤ N := by
      by_contra hn
      exact hxw.2 (mem_iUnion₂.mpr ⟨N, Finset.mem_range.mpr (lt_of_not_ge hn), hxN⟩)
    exact mem_iUnion₂.mpr ⟨n, hn, u, hu, rfl⟩
  · intro v hv
    obtain ⟨n, u, hu, rfl⟩ := mem_iUnion.mp hv
    exact ⟨u, hcU n hu, sdiff_subset⟩

/-- A Hausdorff sigma-compact space is metacompact. -/
theorem metacompactSpace_of_sigmaCompactSpace_of_t2Space {X : Type*} [TopologicalSpace X]
    [SigmaCompactSpace X] [T2Space X] : MetacompactSpace X :=
  metacompactSpace_of_closed_compact_cover (compactCovering X) (isCompact_compactCovering X)
    (fun n ↦ (isCompact_compactCovering X n).isClosed) (iUnion_compactCovering X)

end TopologyByExample

end

end _Consolidated_028

-- Source: TopologyByExample.Theorems.SigmaCompactSubmetrizable
section _Consolidated_029

/-!
# σ-compact submetrizable spaces have a countable network

Let `X` be σ-compact and let `f` be a continuous injection of `X` into a second countable
Hausdorff space `Y`. If `K` is compact and `U` is open in `X`, the image of `K \ U` is compact,
hence closed, and by injectivity its complement contains the image of `K ∩ U`. So the sets
`f ⁻¹' v ∩ K`, with `v` in a countable basis of `Y` and `K` in a countable compact cover of `X`,
form a countable network for `X`.

A σ-compact submetrizable space satisfies the hypothesis: the coarser metrizable topology is
σ-compact as well, hence second countable. So such a space has a countable network. It is
therefore hereditarily separable and hereditarily Lindelöf, it has countable tightness and the
countable chain condition, and it has at most continuum many open sets, so its weight is at
most the continuum. No separation axiom beyond submetrizability is used.

## Main statements

* `CountableNetwork.of_continuous_injective`: the network from a continuous injection.
* `CountableNetwork.of_sigmaCompactSpace_of_submetrizableSpace`: σ-compact submetrizable spaces.
* `CountableNetwork.mk_isOpen_le_continuum`, `CountableNetwork.weightAtMostContinuum`: a space
  with a countable network has at most continuum many open sets.
* `hereditarilySeparableSpace_of_sigmaCompactSpace_of_submetrizableSpace` and its companions:
  the consequences for σ-compact submetrizable spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

open Cardinals CompactHausdorff

universe u

variable {X : Type u} [TopologicalSpace X]

/-! ### Second countability of σ-compact pseudometrizable spaces -/

/-- A σ-compact pseudometrizable space is second countable. -/
theorem secondCountableTopology_of_pseudoMetrizableSpace_of_sigmaCompactSpace (Y : Type*)
    [TopologicalSpace Y] [PseudoMetrizableSpace Y] [SigmaCompactSpace Y] :
    SecondCountableTopology Y := by
  let : PseudoMetricSpace Y := pseudoMetrizableSpacePseudoMetric Y
  exact EMetric.secondCountable_of_sigmaCompact Y

/-! ### Countable networks from continuous injections -/

/-- A σ-compact space with a continuous injection into a second countable Hausdorff space has a
countable network. -/
theorem CountableNetwork.of_continuous_injective {Y : Type*} [TopologicalSpace Y] [T2Space Y]
    [SecondCountableTopology Y] [SigmaCompactSpace X] {f : X → Y} (hf : Continuous f)
    (hinj : Function.Injective f) : CountableNetwork X := by
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis Y
  refine ⟨⟨⋃ n, (fun v ↦ f ⁻¹' v ∩ compactCovering X n) '' b,
    countable_iUnion fun n ↦ hbc.image _, fun x U hU hxU ↦ ?_⟩⟩
  obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.1 (iUnion_compactCovering X) x
  have hcl : IsClosed (f '' (compactCovering X n ∩ Uᶜ)) :=
    (((isCompact_compactCovering X n).inter_right hU.isClosed_compl).image hf).isClosed
  have hxV : f x ∈ (f '' (compactCovering X n ∩ Uᶜ))ᶜ := by
    rintro ⟨y, hy, hyx⟩
    exact hy.2 (by rw [hinj hyx]; exact hxU)
  obtain ⟨v, hvb, hxv, hvV⟩ := hb.exists_subset_of_mem_open hxV hcl.isOpen_compl
  refine ⟨f ⁻¹' v ∩ compactCovering X n, mem_iUnion.2 ⟨n, mem_image_of_mem _ hvb⟩,
    ⟨hxv, hn⟩, fun y hy ↦ ?_⟩
  by_contra hyU
  exact hvV hy.1 (mem_image_of_mem f ⟨hy.2, hyU⟩)

/-- If a σ-compact topology `τ` is finer than a metrizable topology `t`, then `τ` has a
countable network: `t` is σ-compact too, hence second countable, and the identity is a
continuous injection from `τ` to `t`. -/
theorem CountableNetwork.of_le_metrizable {Z : Type*} {τ t : TopologicalSpace Z} (hle : τ ≤ t)
    (ht : @MetrizableSpace Z t) (hσ : @SigmaCompactSpace Z τ) : @CountableNetwork Z τ := by
  have hid : Continuous[τ, t] (id : Z → Z) := continuous_id_of_le hle
  have hσt : @SigmaCompactSpace Z t := by
    refine @SigmaCompactSpace.mk Z t ?_
    have := @isSigmaCompact_range Z Z τ t id hid hσ
    rwa [range_id] at this
  have hsc : @SecondCountableTopology Z t :=
    @secondCountableTopology_of_pseudoMetrizableSpace_of_sigmaCompactSpace Z t inferInstance hσt
  exact @CountableNetwork.of_continuous_injective Z τ Z t inferInstance hsc hσ id hid
    Function.injective_id

/-- A σ-compact submetrizable space has a countable network. -/
theorem CountableNetwork.of_sigmaCompactSpace_of_submetrizableSpace [SigmaCompactSpace X]
    [h : SubmetrizableSpace X] : CountableNetwork X :=
  let ⟨_, hle, ht⟩ := h.exists_metrizable_le
  CountableNetwork.of_le_metrizable hle ht inferInstance

/-! ### The number of open sets of a space with a countable network -/

/-- A space with a countable network has at most continuum many open sets: an open set is
determined by the members of the network that it contains. -/
theorem CountableNetwork.mk_isOpen_le_continuum [CountableNetwork X] :
    #{U : Set X | IsOpen U} ≤ 𝔠 := by
  obtain ⟨N, hNc, hN⟩ := CountableNetwork.out (X := X)
  let F : {U : Set X | IsOpen U} → Set N := fun U ↦ {A | (A : Set X) ⊆ U}
  have hsub : ∀ U V : {U : Set X | IsOpen U}, F U ⊆ F V → (U : Set X) ⊆ V := by
    intro U V h x hx
    obtain ⟨A, hAN, hxA, hAU⟩ := hN x U U.property hx
    exact h (a := ⟨A, hAN⟩) hAU hxA
  have hF : Function.Injective F := fun U V hUV ↦
    Subtype.ext ((hsub U V hUV.subset).antisymm (hsub V U hUV.superset))
  calc #{U : Set X | IsOpen U} ≤ #(Set N) := mk_le_of_injective hF
    _ = 2 ^ #N := mk_set
    _ ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero hNc.le_aleph0
    _ = 𝔠 := two_power_aleph0

/-- A space with a countable network has weight at most the continuum: the family of all its
open sets is a basis of at most that size. -/
theorem CountableNetwork.weightAtMostContinuum [CountableNetwork X] : WeightAtMostContinuum X :=
  ⟨⟨{U : Set X | IsOpen U}, isTopologicalBasis_opens, CountableNetwork.mk_isOpen_le_continuum⟩⟩

/-! ### Consequences for σ-compact submetrizable spaces -/

section SigmaCompactSubmetrizable

variable [SigmaCompactSpace X] [SubmetrizableSpace X]

/-- A σ-compact submetrizable space is hereditarily separable. -/
theorem hereditarilySeparableSpace_of_sigmaCompactSpace_of_submetrizableSpace :
    HereditarilySeparableSpace X :=
  have := CountableNetwork.of_sigmaCompactSpace_of_submetrizableSpace (X := X)
  CountableNetwork.hereditarilySeparable

/-- A σ-compact submetrizable space is hereditarily Lindelöf. -/
theorem hereditarilyLindelofSpace_of_sigmaCompactSpace_of_submetrizableSpace :
    HereditarilyLindelofSpace X :=
  have := CountableNetwork.of_sigmaCompactSpace_of_submetrizableSpace (X := X)
  CountableNetwork.hereditarilyLindelof

/-- A σ-compact submetrizable space is separable. -/
theorem separableSpace_of_sigmaCompactSpace_of_submetrizableSpace : SeparableSpace X :=
  have := hereditarilySeparableSpace_of_sigmaCompactSpace_of_submetrizableSpace (X := X)
  hereditarilySeparable_separable

/-- A σ-compact submetrizable space has countable tightness. -/
theorem countablyTightSpace_of_sigmaCompactSpace_of_submetrizableSpace :
    CountablyTightSpace X :=
  have := hereditarilySeparableSpace_of_sigmaCompactSpace_of_submetrizableSpace (X := X)
  hereditarilySeparable_countablyTight

/-- A σ-compact submetrizable space has weight at most the continuum. -/
theorem weightAtMostContinuum_of_sigmaCompactSpace_of_submetrizableSpace :
    WeightAtMostContinuum X :=
  have := CountableNetwork.of_sigmaCompactSpace_of_submetrizableSpace (X := X)
  CountableNetwork.weightAtMostContinuum

/-- A σ-compact submetrizable space has the countable chain condition: every family of pairwise
disjoint nonempty open sets is countable. -/
theorem countable_of_pairwiseDisjoint_of_sigmaCompactSpace_of_submetrizableSpace
    {S : Set (Set X)} (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) :
    S.Countable :=
  have := separableSpace_of_sigmaCompactSpace_of_submetrizableSpace (X := X)
  hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) fun s hs ↦ (hS s hs).2

end SigmaCompactSubmetrizable

end TopologyByExample

end

end _Consolidated_029

-- Source: TopologyByExample.Theorems.SmallSelection
section _Consolidated_030

/-!
# Selection properties below the bounding and dominating numbers

Every Lindelöf space smaller than the bounding number is Hurewicz, and every
Lindelöf space smaller than the dominating number is Menger. Countable
subcovers assign a natural-valued function to each point. An eventual bound,
or a function missed by domination, then chooses the required finite sets.
These are the lower-bound halves of the corresponding critical-cardinality
equalities; no converse or existence of a counterexample is assumed here.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

variable {X : Type}

/-- Every open cover of a Lindelöf space has an enumerated subcover. -/
theorem IsOpenCover.exists_enumeration [TopologicalSpace X] [LindelofSpace X]
    {𝒰 : Set (Set X)} (h𝒰 : IsOpenCover 𝒰) :
    ∃ U : ℕ → Set X, (∀ n, U n ∈ 𝒰) ∧ ∀ x, ∃ n, x ∈ U n := by
  let : Nonempty 𝒰 := h𝒰.nonempty.to_subtype
  obtain ⟨f, hf⟩ := isLindelof_univ.indexed_countable_subcover
    (fun U : 𝒰 ↦ U.val) (fun U ↦ h𝒰.isOpen U U.property) (by
      intro x _
      obtain ⟨U, hU, hx⟩ := h𝒰.covers x
      exact mem_iUnion.mpr ⟨⟨U, hU⟩, hx⟩)
  exact ⟨fun n ↦ (f n).val, fun n ↦ (f n).property,
    fun x ↦ mem_iUnion.mp (hf (mem_univ x))⟩

/-- An initial finite part of an enumerated cover. -/
def initialSelection (U : ℕ → Set X) (k : ℕ) : Finset (Set X) := by
  classical
  exact (Finset.range (k + 1)).image U

/-- Every selected member belongs to its source family. -/
theorem initialSelection_subset {𝒰 : Set (Set X)} {U : ℕ → Set X}
    (hU : ∀ n, U n ∈ 𝒰) (k : ℕ) : (↑(initialSelection U k) : Set (Set X)) ⊆ 𝒰 := by
  classical
  rintro V hV
  obtain ⟨n, _, rfl⟩ := Finset.mem_image.mp hV
  exact hU n

/-- A point covered before the cutoff belongs to the selected finite union. -/
theorem mem_sUnion_initialSelection {U : ℕ → Set X} {x : X} {j k : ℕ}
    (hjk : j ≤ k) (hx : x ∈ U j) : x ∈ ⋃₀ (↑(initialSelection U k) : Set (Set X)) := by
  classical
  exact ⟨U j, Finset.mem_image.mpr
    ⟨j, Finset.mem_range.mpr (Nat.lt_succ_of_le hjk), rfl⟩, hx⟩

variable [TopologicalSpace X] [LindelofSpace X]

/-- A Lindelöf space smaller than b is Hurewicz. -/
theorem hurewicz_of_cardinal_lt_boundingNumber (hX : #X < boundingNumber) : Hurewicz X := by
  classical
  intro 𝒰 h𝒰 hn
  choose U hU hc using fun n ↦ (h𝒰 n).exists_enumeration
  choose f hf using fun (x : X) (n : ℕ) ↦ hc n x
  have hsmall : #(range f) < boundingNumber := mk_range_le.trans_lt hX
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt hsmall
  let F : ℕ → Finset (Set X) := fun n ↦ initialSelection (U n) (g n)
  have hF : ∀ n, (↑(F n) : Set (Set X)) ⊆ 𝒰 n :=
    fun n ↦ initialSelection_subset (hU n) (g n)
  refine ⟨F, hF, gammaCovers_of_eventual_finite_selections h𝒰 hn F hF ?_⟩
  intro x
  filter_upwards [hg (f x) (mem_range_self x)] with n hn
  exact mem_sUnion_initialSelection hn (hf x n)

/-- A Lindelöf space smaller than d is Menger. -/
theorem menger_of_cardinal_lt_dominatingNumber (hX : #X < dominatingNumber) : Menger X := by
  classical
  intro 𝒰 h𝒰
  let : Nonempty X := (h𝒰 0).toIsCover.nonempty_type
  choose U hU hc using fun n ↦ (h𝒰 n).exists_enumeration
  choose f hf using fun (x : X) (n : ℕ) ↦ hc n x
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt (mk_range_le.trans_lt hX :
    #(range f) < dominatingNumber)
  let F : ℕ → Finset (Set X) := fun n ↦ initialSelection (U n) (g n)
  have hF : ∀ n, (↑(F n) : Set (Set X)) ⊆ 𝒰 n :=
    fun n ↦ initialSelection_subset (hU n) (g n)
  refine ⟨F, hF, isOpenCover_iUnion_selections h𝒰 F hF ?_⟩
  intro x
  have hex : ∃ n, f x n ≤ g n := by
    by_contra! h
    exact hg (f x) (mem_range_self x) (Eventually.of_forall (fun n ↦ (h n).le))
  obtain ⟨n, hn⟩ := hex
  obtain ⟨V, hV, hxV⟩ := mem_sUnion_initialSelection hn (hf x n)
  exact ⟨n, V, hV, hxV⟩

end TopologyByExample.SelectionPrinciples

end

end _Consolidated_030

-- Source: TopologyByExample.Theorems.ContinuousSelections
section _Consolidated_031

/-!
# Continuous-image characterizations of selection

An open cover of a zero-dimensional Lindelöf space has a countable clopen
refinement. The first member containing a point is a continuous natural-valued
selector. Applying this to a sequence of covers proves the converses to the
Baire-image bounds for Hurewicz and Menger spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

variable {X : Type} [TopologicalSpace X] [LindelofSpace X] [ZeroDimensionalSpace X]

/-- An open cover admits an enumerated clopen refinement, with source members recorded. -/
theorem IsOpenCover.exists_clopen_enumeration {𝒰 : Set (Set X)} (h𝒰 : IsOpenCover 𝒰) :
    ∃ U V : ℕ → Set X, (∀ n, U n ∈ 𝒰) ∧ (∀ n, IsClopen (V n) ∧ V n ⊆ U n) ∧
      ∀ x, ∃ n, x ∈ V n := by
  classical
  let I := {V : Set X // IsClopen V ∧ ∃ U ∈ 𝒰, V ⊆ U}
  have hx (x : X) : ∃ V : I, x ∈ V.val := by
    obtain ⟨U, hU, hxU⟩ := h𝒰.covers x
    obtain ⟨V, hV, hxV, hVU⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
      hxU (h𝒰.isOpen _ hU)
    exact ⟨⟨V, hV, U, hU, hVU⟩, hxV⟩
  let : Nonempty X := h𝒰.toIsCover.nonempty_type
  let : Nonempty I := ⟨(hx (Classical.choice ‹Nonempty X›)).choose⟩
  obtain ⟨e, he⟩ := isLindelof_univ.indexed_countable_subcover (fun V : I ↦ V.val)
    (fun V ↦ V.property.1.isOpen) (by
      intro x _
      obtain ⟨V, hV⟩ := hx x
      exact mem_iUnion.mpr ⟨V, hV⟩)
  choose U hU hVU using fun n ↦ (e n).property.2
  exact ⟨U, fun n ↦ (e n).val, hU, fun n ↦ ⟨(e n).property.1, hVU n⟩,
    fun x ↦ mem_iUnion.mp (he (mem_univ x))⟩

/-- The first index at which a point belongs to an enumerated cover. -/
def firstCoverIndex (V : ℕ → Set X) (hc : ∀ x, ∃ n, x ∈ V n) (x : X) : ℕ := by
  classical
  exact Nat.find (hc x)

omit [LindelofSpace X] [ZeroDimensionalSpace X] in
/-- The first clopen set containing a point depends continuously on the point. -/
theorem continuous_first_clopen_index {V : ℕ → Set X} (hV : ∀ n, IsClopen (V n))
    (hc : ∀ x, ∃ n, x ∈ V n) : Continuous (firstCoverIndex V hc) := by
  classical
  apply continuous_discrete_rng.mpr
  intro n
  have he : firstCoverIndex V hc ⁻¹' {n} = V n ∩ ⋂ k ∈ Finset.range n, (V k)ᶜ := by
    ext x
    simp only [firstCoverIndex, mem_preimage, mem_singleton_iff, Nat.find_eq_iff, mem_inter_iff,
      mem_iInter, Finset.mem_range, mem_compl_iff]
  rw [he]
  exact (hV n).isOpen.inter
    (isOpen_biInter_finset fun k _ ↦ (hV k).isClosed.isOpen_compl)

/-- A continuous index chooses a source-cover member containing each point. -/
theorem IsOpenCover.exists_continuous_selector {𝒰 : Set (Set X)} (h𝒰 : IsOpenCover 𝒰) :
    ∃ (U : ℕ → Set X) (f : X → ℕ), (∀ n, U n ∈ 𝒰) ∧ Continuous f ∧ ∀ x, x ∈ U (f x) := by
  classical
  obtain ⟨U, V, hU, hV, hc⟩ := h𝒰.exists_clopen_enumeration
  exact ⟨U, firstCoverIndex V hc, hU,
    continuous_first_clopen_index (fun n ↦ (hV n).1) hc,
    fun x ↦ (hV _).2 (Nat.find_spec (hc x))⟩

/-- Boundedness of every continuous Baire-space image implies Hurewicz selection. -/
theorem hurewicz_of_continuous_images_bounded
    (h : ∀ f : X → ℕ → ℕ, Continuous f → IsEventuallyBounded (range f)) : Hurewicz X := by
  classical
  intro 𝒰 h𝒰 hn
  choose U f hU hf hc using fun n ↦ (h𝒰 n).exists_continuous_selector
  have hcont : Continuous (fun x n ↦ f n x) := continuous_pi hf
  obtain ⟨g, hg⟩ := h (fun x n ↦ f n x) hcont
  let F (n : ℕ) := initialSelection (U n) (g n)
  have hF (n : ℕ) : (↑(F n) : Set (Set X)) ⊆ 𝒰 n := initialSelection_subset (hU n) _
  refine ⟨F, hF, gammaCovers_of_eventual_finite_selections h𝒰 hn F hF ?_⟩
  intro x
  filter_upwards [hg (fun n ↦ f n x) (mem_range_self x)] with n hn
  exact mem_sUnion_initialSelection hn (hc n x)

/-- The continuous-image boundedness characterization of Hurewicz selection. -/
theorem hurewicz_iff_continuous_images_bounded : Hurewicz X ↔
    ∀ f : X → ℕ → ℕ, Continuous f → IsEventuallyBounded (range f) :=
  ⟨fun h _ hf ↦ h.isEventuallyBounded_range hf, hurewicz_of_continuous_images_bounded⟩

/-- Nondomination of every continuous Baire-space image implies Menger selection. -/
theorem menger_of_continuous_images_not_dominating
    (h : ∀ f : X → ℕ → ℕ, Continuous f → ¬IsDominating (range f)) : Menger X := by
  classical
  intro 𝒰 h𝒰
  choose U f hU hf hc using fun n ↦ (h𝒰 n).exists_continuous_selector
  have hcont : Continuous (fun x n ↦ f n x) := continuous_pi hf
  have hex : ∃ g : ℕ → ℕ, ∀ x, ¬g ≤ᶠ[atTop] (fun n ↦ f n x) := by
    have hn := h (fun x n ↦ f n x) hcont
    simpa only [IsDominating, mem_range, forall_exists_index, forall_apply_eq_imp_iff,
      not_forall, not_exists, not_and] using hn
  obtain ⟨g, hg⟩ := hex
  let F (n : ℕ) := initialSelection (U n) (g n)
  have hF (n : ℕ) : (↑(F n) : Set (Set X)) ⊆ 𝒰 n := initialSelection_subset (hU n) _
  let : Nonempty X := (h𝒰 0).toIsCover.nonempty_type
  refine ⟨F, hF, isOpenCover_iUnion_selections h𝒰 F hF ?_⟩
  intro x
  have hex : ∃ n, f n x ≤ g n := by
    by_contra! h
    exact hg x (Eventually.of_forall fun n ↦ (h n).le)
  obtain ⟨n, hn⟩ := hex
  obtain ⟨V, hV, hxV⟩ := mem_sUnion_initialSelection hn (hc n x)
  exact ⟨n, V, hV, hxV⟩

/-- The continuous-image nondomination characterization of Menger selection. -/
theorem menger_iff_continuous_images_not_dominating : Menger X ↔
    ∀ f : X → ℕ → ℕ, Continuous f → ¬IsDominating (range f) :=
  ⟨fun h _ hf ↦ h.not_isDominating_range hf, menger_of_continuous_images_not_dominating⟩

end TopologyByExample.SelectionPrinciples

end

end _Consolidated_031

-- Source: TopologyByExample.Theorems.CriticalSelection
section _Consolidated_032

/-!
# The critical real cardinalities for Menger and Hurewicz selection

The least size of a real subspace which is not Hurewicz is the bounding number;
the least size of one which is not Menger is the dominating number. The lower
bounds use countable open subcovers. For the upper bounds, actual extremal
Baire-space families are embedded into the real Cantor set, and their inverse
coordinate maps contradict the continuous-image selection bounds.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

/-- A real copy of an unbounded Baire family is not Hurewicz. -/
theorem not_hurewicz_baireReal_image {F : Set (ℕ → ℕ)} (hF : IsUnbounded F) :
    ¬Hurewicz (baireReal '' F) := by
  intro h
  let e := isEmbedding_baireReal.homeomorphImage F
  have hc : Continuous (fun x : baireReal '' F ↦ (e.symm x).val) :=
    continuous_subtypeVal.comp e.symm.continuous
  have hr : range (fun x : baireReal '' F ↦ (e.symm x).val) = F := by
    change range (Subtype.val ∘ e.symm) = F
    rw [range_comp, e.symm.surjective.range_eq, image_univ, Subtype.range_coe_subtype,
      ofPred_mem_eq]
  have hb := h.isEventuallyBounded_range hc
  rw [hr] at hb
  exact hF hb

/-- A real copy of a dominating Baire family is not Menger. -/
theorem not_menger_baireReal_image {F : Set (ℕ → ℕ)} (hF : IsDominating F) :
    ¬Menger (baireReal '' F) := by
  intro h
  let e := isEmbedding_baireReal.homeomorphImage F
  have hc : Continuous (fun x : baireReal '' F ↦ (e.symm x).val) :=
    continuous_subtypeVal.comp e.symm.continuous
  have hr : range (fun x : baireReal '' F ↦ (e.symm x).val) = F := by
    change range (Subtype.val ∘ e.symm) = F
    rw [range_comp, e.symm.surjective.range_eq, image_univ, Subtype.range_coe_subtype,
      ofPred_mem_eq]
  apply h.not_isDominating_range hc
  rwa [hr]

/-- There is a real subspace of size b which is not Hurewicz. -/
theorem exists_real_not_hurewicz_cardinal_eq :
    ∃ S : Set ℝ, #S = boundingNumber ∧ ¬Hurewicz S := by
  obtain ⟨F, hF, hcard⟩ := exists_unbounded_cardinal_eq
  refine ⟨baireReal '' F, ?_, not_hurewicz_baireReal_image hF⟩
  exact (Cardinal.mk_congr (isEmbedding_baireReal.homeomorphImage F).toEquiv.symm).trans hcard

/-- There is a real subspace of size d which is not Menger. -/
theorem exists_real_not_menger_cardinal_eq :
    ∃ S : Set ℝ, #S = dominatingNumber ∧ ¬Menger S := by
  obtain ⟨F, hF, hcard⟩ := exists_dominating_cardinal_eq
  refine ⟨baireReal '' F, ?_, not_menger_baireReal_image hF⟩
  exact (Cardinal.mk_congr (isEmbedding_baireReal.homeomorphImage F).toEquiv.symm).trans hcard

/-- The critical cardinality of Hurewicz selection for real subspaces. -/
def nonHurewiczReal : Cardinal := sInf {κ | ∃ S : Set ℝ, ¬Hurewicz S ∧ #S = κ}

/-- The critical cardinality of Menger selection for real subspaces. -/
def nonMengerReal : Cardinal := sInf {κ | ∃ S : Set ℝ, ¬Menger S ∧ #S = κ}

/-- The least cardinality of a non-Hurewicz real subspace is b. -/
theorem nonHurewiczReal_eq_boundingNumber : nonHurewiczReal = boundingNumber := by
  unfold nonHurewiczReal
  obtain ⟨S, hcard, hS⟩ := exists_real_not_hurewicz_cardinal_eq
  apply le_antisymm
  · exact csInf_le' ⟨S, hS, hcard⟩
  · apply (le_csInf_iff_of_wellFoundedLT
      (s := {κ | ∃ T : Set ℝ, ¬Hurewicz T ∧ #T = κ}) ⟨_, S, hS, hcard⟩).mpr
    rintro κ ⟨T, hT, rfl⟩
    exact le_of_not_gt fun hlt ↦ hT (hurewicz_of_cardinal_lt_boundingNumber hlt)

/-- The least cardinality of a non-Menger real subspace is d. -/
theorem nonMengerReal_eq_dominatingNumber : nonMengerReal = dominatingNumber := by
  unfold nonMengerReal
  obtain ⟨S, hcard, hS⟩ := exists_real_not_menger_cardinal_eq
  apply le_antisymm
  · exact csInf_le' ⟨S, hS, hcard⟩
  · apply (le_csInf_iff_of_wellFoundedLT
      (s := {κ | ∃ T : Set ℝ, ¬Menger T ∧ #T = κ}) ⟨_, S, hS, hcard⟩).mpr
    rintro κ ⟨T, hT, rfl⟩
    exact le_of_not_gt fun hlt ↦ hT (menger_of_cardinal_lt_dominatingNumber hlt)

end TopologyByExample.SelectionPrinciples

end

end _Consolidated_032

-- Source: TopologyByExample.Theorems.SumCountablyMetacompact
section _Consolidated_033

/-!
# Countable metacompactness of disjoint sums

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample

private theorem refinement_on_open_embedding
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CountablyMetacompactSpace X] {e : X → Y} (he : IsOpenEmbedding e)
    (U : Set (Set Y)) (hUc : U.Countable) (hUo : ∀ u ∈ U, IsOpen u)
    (hU : ⋃₀ U = univ) :
    ∃ V : Set (Set Y), (∀ v ∈ V, IsOpen v) ∧ range e ⊆ ⋃₀ V ∧
      (∀ y, {v ∈ V | y ∈ v}.Finite) ∧ ∀ v ∈ V, ∃ u ∈ U, v ⊆ u := by
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := CountablyMetacompactSpace.pointFinite_refinement
    (preimage e '' U) (hUc.image _) (by
      rintro _ ⟨u, hu, rfl⟩
      exact (hUo u hu).preimage he.continuous) (by
      apply eq_univ_of_forall
      intro x
      obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hU ▸ mem_univ (e x))
      exact mem_sUnion.mpr ⟨e ⁻¹' u, mem_image_of_mem _ hu, hx⟩)
  refine ⟨image e '' V, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact he.isOpenMap v (hVo v hv)
  · rintro _ ⟨x, rfl⟩
    obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (hV ▸ mem_univ x)
    exact mem_sUnion.mpr ⟨e '' v, mem_image_of_mem _ hv, mem_image_of_mem _ hx⟩
  · intro y
    by_cases hy : y ∈ range e
    · obtain ⟨x, rfl⟩ := hy
      apply ((hVf x).image (fun v : V ↦ e '' (v : Set X))).subset
      rintro w ⟨⟨v, hv, rfl⟩, hx⟩
      exact ⟨⟨v, hv⟩, (he.injective.mem_set_image).mp hx, rfl⟩
    · have h : {v ∈ image e '' V | y ∈ v} = ∅ := by
        apply eq_empty_iff_forall_notMem.mpr
        rintro w ⟨⟨v, _, rfl⟩, x, _, rfl⟩
        exact hy (mem_range_self x)
      rw [h]
      exact finite_empty
  · rintro _ ⟨v, hv, rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv
    exact ⟨u, hu, image_subset_iff.mpr hvu⟩

/-- A disjoint sum is countably metacompact exactly when both summands are. -/
theorem countablyMetacompactSpace_sum_iff
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] :
    CountablyMetacompactSpace (X ⊕ Y) ↔
      CountablyMetacompactSpace X ∧ CountablyMetacompactSpace Y := by
  constructor
  · intro h
    exact ⟨(IsClosedEmbedding.inl (X := X) (Y := Y)).countablyMetacompactSpace,
      (IsClosedEmbedding.inr (X := X) (Y := Y)).countablyMetacompactSpace⟩
  · rintro ⟨hX, hY⟩
    refine ⟨fun U hUc hUo hU ↦ ?_⟩
    obtain ⟨V, hVo, hV, hVf, hVU⟩ :=
      refinement_on_open_embedding IsOpenEmbedding.inl U hUc hUo hU
    obtain ⟨W, hWo, hW, hWf, hWU⟩ :=
      refinement_on_open_embedding IsOpenEmbedding.inr U hUc hUo hU
    refine ⟨V ∪ W, ?_, ?_, ?_, ?_⟩
    · intro u hu
      exact hu.elim (hVo u) (hWo u)
    · apply eq_univ_of_forall
      intro z
      cases z with
      | inl x => exact sUnion_mono subset_union_left (hV (mem_range_self x))
      | inr y => exact sUnion_mono subset_union_right (hW (mem_range_self y))
    · intro z
      apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
      apply ((hVf z).union (hWf z)).subset
      rintro _ ⟨⟨u, hu⟩, hz, rfl⟩
      exact hu.elim (fun h ↦ Or.inl ⟨h, hz⟩) (fun h ↦ Or.inr ⟨h, hz⟩)
    · intro u hu
      exact hu.elim (hVU u) (hWU u)

end TopologyByExample

end

end _Consolidated_033

-- Source: TopologyByExample.Theorems.UltraconnectedMetacompact
section _Consolidated_034

/-!
# Shrinking point-finite covers and compactness of ultraconnected metacompact spaces

Every point-finite open cover of a normal space (with no `T₁` assumption) admits an open shrinking
whose closures refine the cover, and hence a closed shrinking. As a consequence, every nonempty
ultraconnected metacompact space has a focal point (a point whose only open neighbourhood is the
whole space), and every ultraconnected metacompact space is compact.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

section Shrinking

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

private structure PartialShrinking (U : ι → Set X) where
  dom : Set ι
  val : ι → Set X
  isOpen_val : ∀ i, IsOpen (val i)
  closure_subset : ∀ i ∈ dom, closure (val i) ⊆ U i
  eq_of_notMem : ∀ i, i ∉ dom → val i = U i
  iUnion_eq : ⋃ i, val i = univ

private instance (U : ι → Set X) : PartialOrder (PartialShrinking U) where
  le p q := p.dom ⊆ q.dom ∧ ∀ i ∈ p.dom, q.val i = p.val i
  le_refl p := ⟨Subset.rfl, fun _ _ ↦ rfl⟩
  le_trans p q r hpq hqr := ⟨hpq.1.trans hqr.1, fun i hi ↦ (hqr.2 i (hpq.1 hi)).trans (hpq.2 i hi)⟩
  le_antisymm p q hpq hqp := by
    have hdom : p.dom = q.dom := hpq.1.antisymm hqp.1
    have hval : p.val = q.val := by
      funext i
      by_cases hi : i ∈ p.dom
      · exact (hpq.2 i hi).symm
      · rw [p.eq_of_notMem i hi, q.eq_of_notMem i (hdom ▸ hi)]
    cases p; cases q
    simp only [PartialShrinking.mk.injEq]
    exact ⟨hdom, hval⟩

/-- Every point-finite open cover of a normal space admits an open shrinking whose closures refine
the cover. -/
theorem exists_open_shrinking_of_pointFinite [NormalSpace X]
    (U : ι → Set X) (hUo : ∀ i, IsOpen (U i)) (hU : ⋃ i, U i = univ)
    (hUf : ∀ x, {i | x ∈ U i}.Finite) :
    ∃ V : ι → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, closure (V i) ⊆ U i) ∧ ⋃ i, V i = univ := by
  classical
  have hchain : ∀ c : Set (PartialShrinking U), IsChain (· ≤ ·) c → BddAbove c := by
    intro c hc
    rcases c.eq_empty_or_nonempty with rfl | ⟨p₀, hp₀⟩
    · exact ⟨⟨∅, U, hUo, fun _ h ↦ h.elim, fun _ _ ↦ rfl, hU⟩, by simp⟩
    · let D : Set ι := ⋃ p ∈ c, p.dom
      let f : ι → Set X := fun i ↦ if h : ∃ p ∈ c, i ∈ p.dom then h.choose.val i else U i
      have hf_eq : ∀ p ∈ c, ∀ i ∈ p.dom, f i = p.val i := by
        intro p hp i hi
        have hex : ∃ q ∈ c, i ∈ q.dom := ⟨p, hp, hi⟩
        simp only [f, hex, ↓reduceDIte]
        rcases hc.total hex.choose_spec.1 hp with hle | hle
        · exact (hle.2 i hex.choose_spec.2).symm
        · exact hle.2 i hi
      let hbound : PartialShrinking U := {
        dom := D
        val := f
        isOpen_val := fun i ↦ by
          by_cases h : ∃ p ∈ c, i ∈ p.dom
          · simp only [f, h, ↓reduceDIte]
            exact h.choose.isOpen_val i
          · simp only [f, h, ↓reduceDIte]
            exact hUo i
        closure_subset := fun i hi ↦ by
          obtain ⟨p, hp, hip⟩ := mem_iUnion₂.mp hi
          rw [hf_eq p hp i hip]
          exact p.closure_subset i hip
        eq_of_notMem := fun i hi ↦ by
          have h : ¬ ∃ p ∈ c, i ∈ p.dom := fun ⟨p, hp, hip⟩ ↦ hi (mem_iUnion₂.mpr ⟨p, hp, hip⟩)
          simp only [f, h, ↓reduceDIte]
        iUnion_eq := by
          refine eq_univ_of_forall fun x ↦ ?_
          by_cases hnot : ∃ i, i ∉ D ∧ x ∈ U i
          · obtain ⟨i, hiD, hxi⟩ := hnot
            refine mem_iUnion.mpr ⟨i, ?_⟩
            have h : ¬ ∃ p ∈ c, i ∈ p.dom := fun ⟨p, hp, hip⟩ ↦ hiD (mem_iUnion₂.mpr ⟨p, hp, hip⟩)
            simpa only [f, h, ↓reduceDIte] using hxi
          · push Not at hnot
            have hsub : ∀ s : Finset ι, (∀ i ∈ s, i ∈ D) → ∃ p ∈ c, ∀ i ∈ s, i ∈ p.dom := by
              intro s
              induction s using Finset.induction with
              | empty => intro _; exact ⟨p₀, hp₀, by simp⟩
              | @insert a s ha ih =>
                intro hs
                obtain ⟨p, hp, hps⟩ := ih fun i hi ↦ hs i (Finset.mem_insert_of_mem hi)
                obtain ⟨q, hq, haq⟩ := mem_iUnion₂.mp (hs a (Finset.mem_insert_self a s))
                rcases hc.total hp hq with hle | hle
                · refine ⟨q, hq, fun i hi ↦ ?_⟩
                  rcases Finset.mem_insert.mp hi with rfl | his
                  · exact haq
                  · exact hle.1 (hps i his)
                · refine ⟨p, hp, fun i hi ↦ ?_⟩
                  rcases Finset.mem_insert.mp hi with rfl | his
                  · exact hle.1 haq
                  · exact hps i his
            obtain ⟨p, hp, hpx⟩ := hsub (hUf x).toFinset fun i hi ↦
              by_contra fun hiD ↦ hnot i hiD ((hUf x).mem_toFinset.mp hi)
            obtain ⟨i, hxi⟩ := mem_iUnion.mp (p.iUnion_eq.symm ▸ mem_univ x : x ∈ ⋃ i, p.val i)
            have hip : i ∈ p.dom := by
              by_contra hi'
              have hxU : x ∈ U i := (p.eq_of_notMem i hi') ▸ hxi
              exact hi' (hpx i ((hUf x).mem_toFinset.mpr hxU))
            exact mem_iUnion.mpr ⟨i, (hf_eq p hp i hip).symm ▸ hxi⟩
      }
      exact ⟨hbound, fun p hp ↦
        ⟨fun i hi ↦ mem_iUnion₂.mpr ⟨p, hp, hi⟩, fun i hi ↦ hf_eq p hp i hi⟩⟩
  obtain ⟨m, hm⟩ := zorn_le hchain
  have hdom : ∀ j, j ∈ m.dom := by
    intro j
    by_contra hj
    let W : Set X := ⋃ (i : ι) (_ : i ≠ j), m.val i
    have hWo : IsOpen W := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ m.isOpen_val i
    have hWsub : Wᶜ ⊆ U j := by
      intro x hx
      obtain ⟨i, hxi⟩ := mem_iUnion.mp (m.iUnion_eq.symm ▸ mem_univ x : x ∈ ⋃ i, m.val i)
      by_cases hij : i = j
      · subst hij
        exact (m.eq_of_notMem i hj) ▸ hxi
      · exact (hx (mem_iUnion₂.mpr ⟨i, hij, hxi⟩)).elim
    obtain ⟨V, hVo, hWV, hVcl⟩ := normal_exists_closure_subset hWo.isClosed_compl (hUo j) hWsub
    let m' : PartialShrinking U := {
      dom := insert j m.dom
      val := Function.update m.val j V
      isOpen_val := fun i ↦ by
        by_cases hij : i = j
        · subst hij; simpa using hVo
        · simpa [Function.update, hij] using m.isOpen_val i
      closure_subset := fun i hi ↦ by
        rcases mem_insert_iff.mp hi with rfl | him
        · simpa using hVcl
        · have hij : i ≠ j := fun h ↦ hj (h ▸ him)
          simpa [Function.update, hij] using m.closure_subset i him
      eq_of_notMem := fun i hi ↦ by
        have hij : i ≠ j := fun h ↦ hi (h ▸ mem_insert j m.dom)
        have him : i ∉ m.dom := fun h ↦ hi (mem_insert_of_mem j h)
        simpa [Function.update, hij] using m.eq_of_notMem i him
      iUnion_eq := by
        refine eq_univ_of_forall fun x ↦ ?_
        by_cases hxW : x ∈ W
        · obtain ⟨i, hij, hxi⟩ := mem_iUnion₂.mp hxW
          exact mem_iUnion.mpr ⟨i, by simpa [Function.update, hij] using hxi⟩
        · exact mem_iUnion.mpr ⟨j, by simpa using hWV hxW⟩
    }
    have hle : m ≤ m' := ⟨subset_insert j m.dom, fun i hi ↦ by
      have hij : i ≠ j := fun h ↦ hj (h ▸ hi)
      simp [m', Function.update, hij]⟩
    have hge : m' ≤ m := hm hle
    exact hj (hge.1 (mem_insert j m.dom))
  exact ⟨m.val, m.isOpen_val, fun i ↦ m.closure_subset i (hdom i), m.iUnion_eq⟩

/-- Every point-finite open cover of a normal space admits a closed shrinking. -/
theorem exists_closed_shrinking_of_pointFinite [NormalSpace X]
    (U : ι → Set X) (hUo : ∀ i, IsOpen (U i)) (hU : ⋃ i, U i = univ)
    (hUf : ∀ x, {i | x ∈ U i}.Finite) :
    ∃ F : ι → Set X, (∀ i, IsClosed (F i)) ∧ (∀ i, F i ⊆ U i) ∧ ⋃ i, F i = univ := by
  obtain ⟨V, -, hVcl, hVcov⟩ := exists_open_shrinking_of_pointFinite U hUo hU hUf
  refine ⟨fun i ↦ closure (V i), fun _ ↦ isClosed_closure, hVcl, ?_⟩
  exact eq_univ_of_subset (iUnion_mono fun i ↦ subset_closure) hVcov

end Shrinking

section UltraconnectedMetacompact

variable {X : Type*} [TopologicalSpace X]

/-- Every nonempty ultraconnected metacompact space has a focal point, i.e. a point whose only open
neighbourhood is the whole space. -/
theorem exists_focalPoint_of_ultraconnectedSpace_of_metacompactSpace
    [UltraconnectedSpace X] [MetacompactSpace X] [Nonempty X] :
    ∃ p : X, ∀ U : Set X, IsOpen U → p ∈ U → U = univ := by
  classical
  by_contra h
  push Not at h
  choose U hUo hxU hUne using h
  have hUcov : ⋃₀ range U = univ := by
    refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨U x, mem_range_self x, hxU x⟩
  obtain ⟨V, hVo, hVcov, hVf, hVU⟩ :=
    MetacompactSpace.pointFinite_refinement (range U) (forall_mem_range.mpr hUo) hUcov
  obtain ⟨F, hFc, hFV, hFcov⟩ := exists_closed_shrinking_of_pointFinite
    (fun v : V ↦ (v : Set X)) (fun v ↦ hVo v v.property) (by rwa [← sUnion_eq_iUnion]) hVf
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨v, hx₀v⟩ := mem_iUnion.mp (hFcov.symm ▸ mem_univ x₀ : x₀ ∈ ⋃ v : V, F v)
  have hvne : (v : Set X) ≠ univ := by
    obtain ⟨_, ⟨x, rfl⟩, hvx⟩ := hVU v v.property
    intro hveq
    exact hUne x (eq_univ_of_subset hvx hveq)
  have ⟨y, hyv⟩ : ∃ y, y ∉ (v : Set X) := by
    by_contra! hall
    exact hvne (eq_univ_of_forall hall)
  obtain ⟨z, hzx₀, hzy⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x₀ y
  have hzF : z ∈ F v := closure_minimal (singleton_subset_iff.mpr hx₀v) (hFc v) hzx₀
  have hzv : z ∉ (v : Set X) :=
    closure_minimal (singleton_subset_iff.mpr hyv) (hVo v v.property).isClosed_compl hzy
  exact hzv (hFV v hzF)

/-- Every ultraconnected metacompact space is compact. -/
theorem compactSpace_of_ultraconnectedSpace_of_metacompactSpace
    [UltraconnectedSpace X] [MetacompactSpace X] : CompactSpace X := by
  rcases isEmpty_or_nonempty X with hX | hX
  · infer_instance
  · obtain ⟨p, hp⟩ := exists_focalPoint_of_ultraconnectedSpace_of_metacompactSpace (X := X)
    refine ⟨isCompact_iff_finite_subcover.mpr fun {ι} U hUo hU ↦ ?_⟩
    obtain ⟨i, hpi⟩ := mem_iUnion.mp (hU (mem_univ p))
    refine ⟨{i}, fun x _ ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, ?_⟩⟩
    rw [hp (U i) (hUo i) hpi]
    exact mem_univ x

end UltraconnectedMetacompact

end TopologyByExample

end

end _Consolidated_034

-- Source: TopologyByExample.Theorems.UniformConeMetacompact
section _Consolidated_035

/-!
# Countable metacompactness of the uniform cone

Positive-height closed slabs are products with compact intervals. Together
with the apex, countably many such slabs cover the cone, so the countable
closed-cover theorem transfers countable metacompactness from the base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.UniformCone

variable {X : Type*} [TopologicalSpace X]

/-- Embed a closed positive-height cylinder in the cone. -/
def slabMap (δ : ℝ) (hδ : 0 < δ) (p : X × Icc δ 1) : UniformCone X :=
  of (p.1, ⟨p.2.val, hδ.trans_le p.2.property.1, p.2.property.2⟩)

/-- A slab has the product topology. -/
theorem isEmbedding_slabMap (δ : ℝ) (hδ : 0 < δ) :
    IsEmbedding (slabMap (X := X) δ hδ) := by
  have hsub : Icc δ 1 ⊆ Ioc (0 : ℝ) 1 := fun _ ht ↦ ⟨hδ.trans_le ht.1, ht.2⟩
  exact isOpenEmbedding_of.isEmbedding.comp
    ((IsEmbedding.id).prodMap (IsEmbedding.inclusion hsub))

omit [TopologicalSpace X] in
/-- The slab's image is the closed superlevel set of height. -/
theorem range_slabMap (δ : ℝ) (hδ : 0 < δ) :
    range (slabMap (X := X) δ hδ) = {z | δ ≤ height z} := by
  ext z
  constructor
  · rintro ⟨p, rfl⟩
    exact p.2.property.1
  · intro hz
    cases z with
    | none => exact False.elim (hδ.not_ge hz)
    | some p =>
      refine ⟨(p.1, ⟨p.2.val, hz, p.2.property.2⟩), ?_⟩
      rfl

/-- Every positive-height closed slab is closed. -/
theorem isClosed_range_slabMap (δ : ℝ) (hδ : 0 < δ) :
    IsClosed (range (slabMap (X := X) δ hδ)) := by
  rw [range_slabMap]
  exact isClosed_le continuous_const continuous_height

/-- The apex is closed regardless of the base's separation axioms. -/
theorem isClosed_singleton_apex : IsClosed ({apex} : Set (UniformCone X)) := by
  have he : ({apex} : Set (UniformCone X)) = height ⁻¹' {0} := by
    ext z
    cases z with
    | none =>
      change (none : UniformCone X) = apex ↔ (0 : ℝ) = 0
      simp [apex]
    | some p =>
      change (some p : UniformCone X) = apex ↔ p.2.val = 0
      simp [apex, ne_of_gt p.2.property.1]
  rw [he]
  exact isClosed_singleton.preimage continuous_height

/-- A countably metacompact base gives a countably metacompact uniform cone. -/
theorem countablyMetacompactSpace [CountablyMetacompactSpace X] :
    CountablyMetacompactSpace (UniformCone X) := by
  let δ (n : ℕ) : ℝ := 1 / (n + 1)
  have hδ (n) : 0 < δ n := by dsimp [δ]; positivity
  let C : ℕ → Set (UniformCone X)
    | 0 => {apex}
    | n + 1 => range (slabMap (X := X) (δ n) (hδ n))
  apply countablyMetacompactSpace_of_countable_closed_cover C
  · intro n
    cases n with
    | zero => exact isClosed_singleton_apex
    | succ n => exact isClosed_range_slabMap (δ n) (hδ n)
  · apply eq_univ_of_forall
    intro z
    cases z with
    | none => exact mem_iUnion.mpr ⟨0, rfl⟩
    | some p =>
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt p.2.property.1
      apply mem_iUnion.mpr
      refine ⟨n + 1, ?_⟩
      change of p ∈ range (slabMap (X := X) (δ n) (hδ n))
      rw [range_slabMap]
      exact hn.le
  · intro n
    cases n with
    | zero =>
      change CountablyMetacompactSpace ({apex} : Set (UniformCone X))
      infer_instance
    | succ n =>
      let : CountablyMetacompactSpace (X × Icc (δ n) 1) :=
        countablyMetacompactSpace_prod_compact
      exact (TopologyByExample.Homeomorph.countablyMetacompactSpace_iff
        (isEmbedding_slabMap (X := X) (δ n) (hδ n)).toHomeomorph).mp
        inferInstance

end TopologyByExample.UniformCone

end

end _Consolidated_035

-- Source: TopologyByExample.Theorems.UpperMetacompactness
section _Consolidated_036

/-!
# Countable metacompactness in linear upper topologies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- A countably metacompact linear upper topology is countably compact. -/
theorem countablyCompactSpace_of_upper_of_countablyMetacompact
    {X : Type*} [LinearOrder X] [TopologicalSpace X] [Topology.IsUpper X]
    [CountablyMetacompactSpace X] : CountablyCompactSpace X := by
  classical
  cases isEmpty_or_nonempty X with
  | inl h => infer_instance
  | inr h =>
    obtain ⟨p⟩ := h
    refine ⟨isCountablyCompact_iff_countable_open_cover'.2 fun U hUo hU ↦ ?_⟩
    obtain ⟨V, hVo, hV, hpf, href⟩ := CountablyMetacompactSpace.pointFinite_refinement
      (range U) (countable_range U) (forall_mem_range.2 hUo)
      (by rw [sUnion_range]; exact univ_subset_iff.1 hU)
    have hsub (v : V) : ∃ i, (v : Set X) ⊆ U i := by
      obtain ⟨_, ⟨i, rfl⟩, hi⟩ := href v v.property
      exact ⟨i, hi⟩
    choose f hf using hsub
    refine ⟨f '' {v : V | p ∈ (v : Set X)}, (hpf p).image f, fun x _ ↦ ?_⟩
    obtain ⟨v, hv, hmin⟩ := mem_sUnion.1 (hV ▸ mem_univ (min x p))
    have hupper := Topology.IsUpper.isUpperSet_of_isOpen (hVo v hv)
    exact mem_iUnion₂.2 ⟨f ⟨v, hv⟩, mem_image_of_mem f (hupper (min_le_right x p) hmin),
      hf ⟨v, hv⟩ (hupper (min_le_left x p) hmin)⟩

/-- A countably coinitial nonempty linear order with no least element
has a right order topology that fails countable metacompactness. -/
theorem RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial
    {X : Type*} [LinearOrder X] [Nonempty X] [NoMinOrder X]
    (h : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x) :
    ¬ CountablyMetacompactSpace (Topology.WithUpper X) := by
  intro hm
  exact RightOrderTopologies.not_countablyCompactSpace h
    countablyCompactSpace_of_upper_of_countablyMetacompact

end TopologyByExample

end

end _Consolidated_036
