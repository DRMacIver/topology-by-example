/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.CozeroMore
import all TopologyByExample.Theorems.CozeroMore
import all TopologyByExample.Theorems.CozeroComplements

/-!
# Cozero complements on ordinal spaces

At a boundary point outside a cozero set the open sets defining the complementary
zero set supply a countable cofinal sequence below the point. This allows induction
on the initial segments to show that the exterior is cozero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.OrdinalTopologySpace

variable {X : Type*} [TopologicalSpace X]

private theorem countable_union {S : Set X} (hs : S.Countable) (f : X → Set X)
    (hf : ∀ x ∈ S, IsCozero (f x)) : IsCozero (⋃ x ∈ S, f x) := by
  rw [← sUnion_image]
  exact isCozero_sUnion (hs.image f) (forall_mem_image.mpr hf)

section
variable [LinearOrder X] [WellFoundedLT X] [OrderTopology X]

private theorem initial_clopen (x : X) : IsClopen (Iic x) :=
  ⟨isClosed_Iic, (show IsLowerSet (Iic x) from fun _ _ h h' ↦ h.trans h').isOpen⟩

private theorem exterior_initial {U : Set X} (hu : IsCozero U) (x : X) :
    IsCozero ((closure U)ᶜ ∩ Iic x) := by
  let V := (closure U)ᶜ
  have hv : IsOpen V := isClosed_closure.isOpen_compl
  apply wellFounded_lt.induction x
  intro a ih
  by_cases hl : ∃ y, y < a
  · have step (W : Set X) (ho : IsOpen W) (ha : a ∈ W) (hd : W ⊆ V ∨ Disjoint W V) :
        IsCozero (V ∩ Iic a) := by
      obtain ⟨b, hb, hs⟩ := exists_Ioc_subset_of_mem_nhds (ho.mem_nhds ha) hl
      have hc : IsClopen (Ioc b a) := by
        rw [show Ioc b a = (Iic b)ᶜ ∩ Iic a by ext; simp]
        exact (initial_clopen b).compl.inter (initial_clopen a)
      rcases hd with h | h
      · have he : V ∩ Iic a = (V ∩ Iic b) ∪ Ioc b a := by
          have ht := hs.trans h
          ext y
          simp only [mem_inter_iff, mem_union, mem_Iic, mem_Ioc]
          grind
        rw [he]
        exact CozeroMore.union (ih b hb) (clopen_zero hc.compl)
      · have he : V ∩ Iic a = V ∩ Iic b := by
          have hd := disjoint_left.mp (h.mono_left hs)
          ext y
          simp only [mem_inter_iff, mem_Iic]
          grind
        exact he.symm ▸ ih b hb
    by_cases ha : a ∈ V
    · exact step V hv ha (.inl Subset.rfl)
    by_cases hU : a ∈ U
    · exact step U hu.isOpen hU (.inr (disjoint_left.mpr fun _ h hn ↦ hn (subset_closure h)))
    obtain ⟨W, ho, he⟩ := (CozeroMore.gdelta hu).eq_iInter_nat
    have ham : a ∈ ⋂ n, W n := he ▸ hU
    choose b hb hs using fun n ↦ exists_Ioc_subset_of_mem_nhds
      ((ho n).mem_nhds (mem_iInter.mp ham n)) hl
    have hcover : V ∩ Iic a = ⋃ y ∈ range b, V ∩ Iic y := by
      refine Subset.antisymm ?_ (iUnion₂_subset ?_)
      · rintro z ⟨hz, hza⟩
        have hzt : z < a := lt_of_le_of_ne hza fun h ↦ ha (h ▸ hz)
        have hao : IsOpen (Ioc z a) := isOpen_Ioi.inter (initial_clopen a).2
        obtain ⟨w, hw, hwu⟩ := mem_closure_iff.mp (not_not.mp ha) _ hao ⟨hzt, le_rfl⟩
        by_contra hn
        apply (show w ∈ Uᶜ from he.symm ▸ mem_iInter.mpr fun n ↦ hs n
          ⟨lt_trans (lt_of_not_ge fun h ↦ hn (mem_iUnion₂.mpr
            ⟨b n, mem_range_self n, hz, h⟩)) hw.1, hw.2⟩)
        exact hwu
      · rintro _ ⟨n, rfl⟩
        exact inter_subset_inter_right _ (Iic_subset_Iic.mpr (hb n).le)
    change IsCozero (V ∩ Iic a)
    rw [hcover]
    exact countable_union (countable_range b) _ (forall_mem_range.mpr fun n ↦ ih _ (hb n))
  · have hc : IsClopen (V ∩ Iic a) := by
      by_cases ha : a ∈ V
      · have hsub : Iic a ⊆ V := fun y hy ↦
          (le_antisymm hy (le_of_not_gt fun h ↦ hl ⟨y, h⟩)).symm ▸ ha
        rw [inter_eq_self_of_subset_right hsub]
        exact initial_clopen _
      · have he : V ∩ Iic a = ∅ := eq_empty_iff_forall_notMem.mpr fun y hy ↦
          ha ((le_antisymm hy.2 (le_of_not_gt fun h ↦ hl ⟨y, h⟩)) ▸ hy.1)
        rw [he]
        exact isClopen_empty
    exact clopen_zero hc.compl

private theorem exterior {U : Set X} (hu : IsCozero U) : IsCozero (closure U)ᶜ := by
  let V := (closure U)ᶜ
  by_cases hb : ∀ s : Set X, s.Countable → BddAbove s
  · obtain ⟨a, -⟩ := hb ∅ countable_empty
    have : Nonempty X := ⟨a⟩
    let := WellFoundedLT.toOrderBot X
    let := WellFoundedLT.conditionallyCompleteLinearOrderBot X
    by_cases h : BddAbove Uᶜ
    · obtain ⟨b, h⟩ := h
      have hs : V ⊆ Iic b := fun _ hy ↦ h (fun hz ↦ hy (subset_closure hz))
      change IsCozero V
      rw [← inter_eq_self_of_subset_left hs]
      exact exterior_initial hu b
    have hbound : BddAbove U := CozeroMore.bounded hb hu id fun K hk hs ↦
      CozeroMore.disjoint_bounded hb hk hu.isOpen.isClosed_compl
        (disjoint_left.mpr fun _ hx hy ↦ hy (hs hx)) h
    obtain ⟨b, h⟩ := hbound
    have hs : closure U ⊆ Iic b := closure_minimal h isClosed_Iic
    have he : V = (V ∩ Iic b) ∪ (Iic b)ᶜ := by unfold V; grind
    change IsCozero V
    rw [he]
    exact CozeroMore.union (exterior_initial hu b) (clopen_zero (initial_clopen b).compl.compl)
  push Not at hb
  obtain ⟨s, hs, h⟩ := hb
  have he : V = ⋃ y ∈ s, V ∩ Iic y := by
    refine Subset.antisymm (fun x hx ↦ ?_) (iUnion₂_subset fun _ _ ↦ inter_subset_left)
    obtain ⟨y, hy, hxy⟩ := not_bddAbove_iff.mp h x
    exact mem_iUnion₂.mpr ⟨y, hy, hx, hxy.le⟩
  change IsCozero V
  rw [he]
  exact countable_union hs _ fun x _ ↦ exterior_initial hu x

end

/-- The exterior of any cozero set in a well order is a cozero complement. -/
theorem cozeroComplemented [h : OrdinalTopologySpace X] : CozeroComplementedSpace X := by
  obtain ⟨o, hw, ht⟩ := h.out
  constructor
  intro U hu
  refine ⟨_, exterior hu, disjoint_left.mpr (fun _ h hn ↦ hn (subset_closure h)), fun x ↦ ?_⟩
  by_cases hx : x ∈ closure U
  · exact closure_mono subset_union_left hx
  exact subset_closure (.inr hx)

end TopologyByExample.OrdinalTopologySpace
