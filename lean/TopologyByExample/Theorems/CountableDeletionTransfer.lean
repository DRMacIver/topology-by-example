/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import Mathlib.Order.CompletePartialOrder
public import TopologyByExample.Spaces.CountableDeletion
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# Rigidity and dispersion sets under countable deletion

Take a regular space `Y` in which every nonempty open set is uncountable, and refine its topology by
allowing countable sets to be deleted from open sets. In the refinement countable sets are closed,
so a convergent sequence is eventually constant. The closure of an open set of the refinement is
its closure in `Y`, and the interior in the refinement of a closed set of `Y` is its interior in
`Y`; hence the regular open sets of the two topologies coincide. A homeomorphism of the refinement
permutes those regular open sets, which form a base of the regular space `Y`, so it is a
homeomorphism of `Y`. A rigid `Y` therefore has a rigid refinement.

If moreover `Y` is completely regular and Hausdorff, every preconnected subset of `Y` with two
points has only uncountable nonempty relatively open sets, so it stays preconnected in the
refinement.
Hence the refinement has a countable dispersion set only if `Y` has one.

The refinement is `TopologyByExample.CountableDeletion`. The declarations are in the namespace
`TopologyByExample.CountableDeletionTransfer`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.CountableDeletionTransfer

open CountableDeletion

/-- In a completely regular `T₁` preconnected space with two distinct points, every nonempty open
set is uncountable. -/
theorem notCountableOfPreconnected {Z : Type*} [TopologicalSpace Z] [CompletelyRegularSpace Z]
    [T1Space Z] [PreconnectedSpace Z] {a b : Z} (hab : a ≠ b) {U : Set Z} (hU : IsOpen U)
    (hne : U.Nonempty) : ¬ U.Countable := by
  intro hc
  obtain ⟨z, hz⟩ := hne
  obtain ⟨w, hwz⟩ : ∃ w, w ≠ z := by
    by_cases h : a = z
    · exact ⟨b, fun h' ↦ hab (h.trans h'.symm)⟩
    · exact ⟨a, h⟩
  have hK : IsClosed (Uᶜ ∪ {w}) := hU.isClosed_compl.union isClosed_singleton
  have hzK : z ∉ Uᶜ ∪ {w} := fun h ↦ h.elim (fun h' ↦ h' hz) (fun h' ↦ hwz.symm h')
  obtain ⟨f, hf, hfz, hfK⟩ := CompletelyRegularSpace.completely_regular z _ hK hzK
  have hw1 : f w = 1 := hfK (Or.inr rfl)
  have hpre : IsPreconnected (range fun y ↦ (f y : ℝ)) :=
    isPreconnected_range (continuous_subtypeVal.comp hf)
  have hsub : Ioo (0 : ℝ) 1 ⊆ (fun y ↦ (f y : ℝ)) '' U := by
    intro t ht
    obtain ⟨y, hy⟩ := hpre.Icc_subset (a := 0) (b := 1) ⟨z, by simp [hfz]⟩ ⟨w, by simp [hw1]⟩
      (Ioo_subset_Icc_self ht)
    refine ⟨y, ?_, hy⟩
    by_contra hyU
    have hy1 : f y = 1 := hfK (Or.inl hyU)
    simp only [hy1, Set.Icc.coe_one] at hy
    exact ht.2.ne hy.symm
  have hle := Cardinal.le_aleph0_iff_set_countable.2 ((hc.image _).mono hsub)
  rw [Cardinal.mk_Ioo_real zero_lt_one] at hle
  exact absurd hle (not_le.2 Cardinal.aleph0_lt_continuum)

variable {Y : Type} [TopologicalSpace Y]

/-- A convergent sequence of the refinement is eventually equal to its limit. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace (CountableDeletion Y) := by
  refine ⟨fun u x hu ↦ ?_⟩
  have hS : IsClosed (range u \ {x}) := isClosedOfCountable ((countable_range u).mono sdiff_subset)
  have hev := hu.eventually (hS.isOpen_compl.mem_nhds fun h ↦ h.2 rfl)
  filter_upwards [hev] with n hn
  by_contra hne
  exact hn ⟨mem_range_self n, hne⟩

/-- The closure in the refinement of a refined open set is its closure in `Y`. -/
theorem closureEq (hunc : ∀ U : Set Y, IsOpen U → U.Nonempty → ¬ U.Countable)
    {O : Set (CountableDeletion Y)} (hO : IsOpen O) :
    closure O = out ⁻¹' closure (mk ⁻¹' O) := by
  ext z
  constructor
  · intro hz
    exact closure_minimal (fun x hx ↦ show out x ∈ closure (mk ⁻¹' O) from subset_closure hx)
      (isClosed_closure.preimage continuousOut) hz
  · intro hz
    refine mem_closure_iff.2 fun o ho hzo ↦ ?_
    obtain ⟨V, hV, hzV, C, hC, hVo⟩ := isOpenIff.1 ho z hzo
    obtain ⟨y, hyV, hyO⟩ := mem_closure_iff.1 (show out z ∈ closure (mk ⁻¹' O) from hz) V hV hzV
    obtain ⟨W, hW, hyW, E, hE, hWO⟩ := isOpenIff.1 hO (mk y) hyO
    have hnc := hunc (V ∩ W) (hV.inter hW) ⟨y, hyV, hyW⟩
    obtain ⟨v, hvVW, hvCE⟩ : ∃ v ∈ V ∩ W, v ∉ C ∪ E := by
      by_contra h
      push Not at h
      exact hnc ((hC.union hE).mono h)
    exact ⟨mk v, hVo (mk v) hvVW.1 fun h ↦ hvCE (Or.inl h),
      hWO (mk v) hvVW.2 fun h ↦ hvCE (Or.inr h)⟩

/-- The interior in the refinement of a closed set of `Y` is its interior in `Y`. -/
theorem interiorEq (hunc : ∀ U : Set Y, IsOpen U → U.Nonempty → ¬ U.Countable)
    {F : Set Y} (hF : IsClosed F) :
    interior (out ⁻¹' F : Set (CountableDeletion Y)) = out ⁻¹' interior F := by
  ext z
  constructor
  · intro hz
    obtain ⟨t, htF, ht, hzt⟩ := mem_interior.1 hz
    obtain ⟨V, hV, hzV, C, hC, hVt⟩ := isOpenIff.1 ht z hzt
    have hVF : V ⊆ F := by
      intro v hv
      by_contra hvF
      have hnc := hunc (V ∩ Fᶜ) (hV.inter hF.isOpen_compl) ⟨v, hv, hvF⟩
      obtain ⟨w, hwVF, hwC⟩ : ∃ w ∈ V ∩ Fᶜ, w ∉ C := by
        by_contra h
        push Not at h
        exact hnc (hC.mono h)
      exact hwVF.2 (htF (hVt (mk w) hwVF.1 hwC))
    exact show out z ∈ interior F from mem_interior.2 ⟨V, hVF, hV, hzV⟩
  · intro hz
    exact interior_maximal (preimage_mono interior_subset) (isOpen_interior.preimage continuousOut)
      hz

/-- A refined regular open set is a regular open set of `Y`. -/
theorem regOpen (hunc : ∀ U : Set Y, IsOpen U → U.Nonempty → ¬ U.Countable)
    {O : Set (CountableDeletion Y)} (hO : IsOpen O) :
    interior (closure O) = out ⁻¹' interior (closure (mk ⁻¹' O)) := by
  rw [closureEq hunc hO, interiorEq hunc isClosed_closure]

/-- A homeomorphism of the refinement is continuous for the topology of `Y`. -/
theorem continuousOfHomeomorph [RegularSpace Y]
    (hunc : ∀ U : Set Y, IsOpen U → U.Nonempty → ¬ U.Countable)
    (h : CountableDeletion Y ≃ₜ CountableDeletion Y) : Continuous fun y : Y ↦ out (h (mk y)) := by
  refine continuous_def.2 fun U hU ↦ isOpen_iff_forall_mem_open.2 fun x hx ↦ ?_
  obtain ⟨F, ⟨hFn, hFc⟩, hFU⟩ := (closed_nhds_basis (out (h (mk x)))).mem_iff.1 (hU.mem_nhds hx)
  set R : Set Y := interior (closure (interior F))
  have hRU : R ⊆ U := interior_subset.trans ((closure_minimal interior_subset hFc).trans hFU)
  have hxR : out (h (mk x)) ∈ R :=
    interior_maximal subset_closure isOpen_interior (mem_interior_iff_mem_nhds.2 hFn)
  have hO : IsOpen (out ⁻¹' interior F : Set (CountableDeletion Y)) :=
    isOpen_interior.preimage continuousOut
  have key : h ⁻¹' interior (closure (out ⁻¹' interior F)) =
      interior (closure (h ⁻¹' (out ⁻¹' interior F))) := by
    rw [h.preimage_interior, h.preimage_closure]
  rw [regOpen hunc hO, regOpen hunc (hO.preimage h.continuous)] at key
  have e : (mk ⁻¹' (out ⁻¹' interior F) : Set Y) = interior F := rfl
  rw [e] at key
  set G : Set Y := interior (closure (mk ⁻¹' (h ⁻¹' (out ⁻¹' interior F))))
  refine ⟨G, fun y hy ↦ ?_, isOpen_interior, ?_⟩
  · have hy' : mk y ∈ out ⁻¹' G := hy
    rw [← key] at hy'
    exact hRU hy'
  · have hx' : mk x ∈ h ⁻¹' (out ⁻¹' R) := hxR
    rw [key] at hx'
    exact hx'

/-- The refinement of a rigid regular space whose nonempty open sets are uncountable is rigid. -/
theorem rigidSpace [RegularSpace Y] [RigidSpace Y]
    (hunc : ∀ U : Set Y, IsOpen U → U.Nonempty → ¬ U.Countable) :
    RigidSpace (CountableDeletion Y) := by
  refine ⟨fun h ↦ ?_⟩
  let g : Y ≃ₜ Y :=
    { toFun := fun y ↦ out (h (mk y))
      invFun := fun y ↦ out (h.symm (mk y))
      left_inv := fun y ↦ h.symm_apply_apply (mk y)
      right_inv := fun y ↦ h.apply_symm_apply (mk y)
      continuous_toFun := continuousOfHomeomorph hunc h
      continuous_invFun := continuousOfHomeomorph hunc h.symm }
  have hg := RigidSpace.out g
  ext x
  exact congrArg (fun f : Y ≃ₜ Y ↦ f x) hg

/-- A preconnected set of `Y` with two points stays preconnected in the refinement. -/
theorem isPreconnectedOut [CompletelyRegularSpace Y] [T1Space Y] {s : Set Y}
    (hs : IsPreconnected s) {a b : Y} (ha : a ∈ s) (hb : b ∈ s) (hab : a ≠ b) :
    IsPreconnected (range fun z : CountableDeletion s ↦ mk (out z).val) := by
  have : PreconnectedSpace s := isPreconnected_iff_preconnectedSpace.1 hs
  have hunc : ∀ U : Set s, IsOpen U → U.Nonempty → ¬ U.Countable := fun _ hU hne ↦
    notCountableOfPreconnected (a := ⟨a, ha⟩) (b := ⟨b, hb⟩) (fun h ↦ hab (congrArg Subtype.val h))
      hU hne
  have : PreconnectedSpace (CountableDeletion s) := CountableDeletion.preconnectedSpace hunc
  refine isPreconnected_range (continuous_def.2 fun O hO ↦ isOpenIff.2 fun z hz ↦ ?_)
  obtain ⟨V, hV, hzV, C, hC, hVO⟩ := isOpenIff.1 hO (mk (out z).val) hz
  exact ⟨Subtype.val ⁻¹' V, hV.preimage continuous_subtypeVal, hzV, Subtype.val ⁻¹' C,
    hC.preimage Subtype.val_injective, fun y hy hyC ↦ hVO (mk (out y).val) hy hyC⟩

/-- A countable dispersion set of the refinement is one of `Y`. -/
theorem hasCountableDispersionSetOfRefinement [CompletelyRegularSpace Y] [T1Space Y]
    (h : HasCountableDispersionSet (CountableDeletion Y)) : HasCountableDispersionSet Y := by
  obtain ⟨D, hDc, hDtd⟩ := h.exists_set
  refine ⟨mk ⁻¹' D, hDc.preimage fun _ _ h ↦ h, fun s hs hsc a ha b hb ↦ ?_⟩
  by_contra hab
  have hsub : (range fun z : CountableDeletion s ↦ mk (out z).val) ⊆ Dᶜ := by
    rintro _ ⟨z, rfl⟩
    exact hs (out z).property
  exact hab (hDtd _ hsub (isPreconnectedOut hsc ha hb hab) ⟨mk ⟨a, ha⟩, rfl⟩ ⟨mk ⟨b, hb⟩, rfl⟩)

end TopologyByExample.CountableDeletionTransfer
