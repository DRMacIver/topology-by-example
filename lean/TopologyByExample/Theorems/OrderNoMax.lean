/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesSmallStrata

/-!
# Moving a gap to the end of an order

A noncompact linearly ordered space with both endpoints has a gap. Interchanging
the two sides of this gap gives a compatible order without a maximum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X]

private theorem exists_gap [o : LinearOrder X] [OrderTopology X]
    (hn : ¬ CompactSpace X) (a b : X) (ha : ∀ x, a ≤ x) (hb : ∀ x, x ≤ b) :
    ∃ s : Set X, ¬ ∃ x, IsLUB s x := by
  by_contra! h
  let _ : SupSet X := ⟨fun s ↦ Classical.choose (h s)⟩
  let L : CompleteLattice X := completeLatticeOfSup X fun s ↦ Classical.choose_spec (h s)
  let _ : CompleteLattice X := L
  let _ : ConditionallyCompleteLinearOrder X :=
    { L.toConditionallyCompleteLattice with
      toOrd := o.toOrd
      le_total := o.le_total
      toDecidableLE := o.toDecidableLE
      toDecidableEq := o.toDecidableEq
      toDecidableLT := o.toDecidableLT
      csSup_of_not_bddAbove := fun _ hs ↦ absurd ⟨b, fun x _ ↦ hb x⟩ hs
      csInf_of_not_bddBelow := fun _ hs ↦ absurd ⟨a, fun x _ ↦ ha x⟩ hs
      compare_eq_compareOfLessAndEq := o.compare_eq_compareOfLessAndEq }
  have he : Icc a b = univ := eq_univ_of_forall fun x ↦ ⟨ha x, hb x⟩
  exact hn ⟨he ▸ (isCompact_Icc (a := a) (b := b))⟩

/-- Every noncompact linearly orderable space has a compatible order with no maximum. -/
theorem exists_order_noMax_of_noncompact (hn : ¬ CompactSpace X)
    (hX : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder ∧ (∀ x : X, ∃ y : X, o.lt x y) := by
  classical
  obtain ⟨o, ht⟩ := hX
  by_cases hmax : ∃ b : X, ∀ x, x ≤ b
  case neg =>
    push Not at hmax
    exact ⟨o, ht, hmax⟩
  by_cases hmin : ∃ a : X, ∀ x, a ≤ x
  case neg =>
    push Not at hmin
    exact ⟨inferInstanceAs (LinearOrder Xᵒᵈ), inferInstanceAs (OrderTopology Xᵒᵈ), hmin⟩
  obtain ⟨a, ha⟩ := hmin
  obtain ⟨b, hb⟩ := hmax
  obtain ⟨s, hs⟩ := exists_gap hn a b ha hb
  let U := upperBounds s
  have hlt : ∀ x ∈ U, ∃ y ∈ U, y < x := by
    intro x hx
    by_contra! h
    exact hs ⟨x, hx, fun y hy ↦ h y hy⟩
  have hgt : ∀ x ∈ Uᶜ, ∃ y ∈ Uᶜ, x < y := by
    intro x hx
    have h : ∃ y ∈ s, x < y := by
      by_contra! he
      exact hx fun y hy ↦ he y hy
    obtain ⟨y, hy, hxy⟩ := h
    exact ⟨y, fun hu ↦ hs ⟨y, hu, fun z hz ↦ hz hy⟩, hxy⟩
  have hu : IsOpen U := by
    rw [isOpen_iff_mem_nhds]
    intro x hx
    obtain ⟨y, hy, h⟩ := hlt x hx
    exact Filter.mem_of_superset (Ioi_mem_nhds h) fun z hz t ht' ↦ (hy ht').trans (le_of_lt hz)
  have hl : IsOpen Uᶜ := by
    rw [isOpen_iff_mem_nhds]
    intro x hx
    obtain ⟨y, hy, h⟩ := hgt x hx
    exact Filter.mem_of_superset (Iio_mem_nhds h) fun z hz hz' ↦
      hy fun _ hw ↦ (hz' hw).trans (le_of_lt hz)
  have : OrdConnected U := ⟨fun _ hx _ _ _ hz _ hw ↦ (hx hw).trans hz.1⟩
  have : OrdConnected (Uᶜ : Set X) := ⟨fun _ _ _ hy _ hz hu' ↦
    hy fun _ hw ↦ (hu' hw).trans hz.2⟩
  have hb' : b ∈ U := fun x _ ↦ hb x
  have ha' : a ∈ Uᶜ := fun h ↦ hs ⟨a, h, fun x _ ↦ ha x⟩
  let e : U ⊕ (Uᶜ : Set X) ≃ X := Equiv.Set.sumCompl U
  let f := e.toHomeomorphOfContinuousOpen
    (continuous_subtypeVal.sumElim continuous_subtypeVal)
    (hu.isOpenMap_subtypeVal.sumElim hl.isOpenMap_subtypeVal)
  obtain ⟨ord, hord, hno⟩ := sum_linearlyOrderable_noMax
    (A := U) (B := (Uᶜ : Set X))
    (inferInstanceAs (LinearOrder U)) inferInstance (inferInstanceAs (LinearOrder (Uᶜ : Set X)))
    inferInstance ⟨⟨a, ha'⟩⟩ (fun x ↦ by
      obtain ⟨y, hy, h⟩ := hgt x x.property
      exact ⟨⟨y, hy⟩, h⟩)
    (.inl ⟨⟨⟨b, hb'⟩, fun x ↦ hb x⟩, ⟨⟨a, ha'⟩, fun x ↦ ha x⟩⟩)
  let _ := ord
  refine ⟨LinearOrder.lift' f.symm f.symm.injective, ?_, fun x ↦ ?_⟩
  · exact orderTopology_lift_of_homeomorph f.symm ord hord
  · obtain ⟨y, hy⟩ := hno (f.symm x)
    refine ⟨f y, ?_⟩
    change ord.lt (f.symm x) (f.symm (f y))
    rw [f.symm_apply_apply]
    exact hy

end TopologyByExample.PolishSpaces
