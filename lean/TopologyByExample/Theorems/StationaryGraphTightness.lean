/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StationaryGraphQuotients
public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.SetTheory.Cardinal.Cofinality.Basic
import all TopologyByExample.Spaces.StationaryGraphQuotients
import all TopologyByExample.Theorems.StationaryOrdinal

/-!
# Obstructions in an uncollapsed stationary fibre

Pressing down gives a point approached by earlier points of the same fibre.
Its uncountable cofinality rules out countable tightness and a countable
intersection of open sets isolating it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.StationaryGraph

open Conj3ScatteredNormalZD StationaryOrdinal

private theorem approach (t : unitInterval) :
    ∃ x : Base, height frame x = t ∧ ∀ a < idx frame x,
      ∃ y : Base, height frame y = t ∧ a < idx frame y ∧ idx frame y < idx frame x := by
  classical
  by_contra hn
  have step (p : frame.levels) : ∃ a < p.val, frame.color p = t →
      ∀ y : Base, height frame y = t → a < idx frame y → ¬idx frame y < p.val := by
    by_cases ht : frame.color p = t
    · have h := not_forall.mp (fun h ↦ hn ⟨⟨p⟩,ht,h⟩)
      obtain ⟨a,ha⟩ := h
      simp only [not_forall, not_exists, not_and] at ha
      exact ⟨a,ha.choose,fun _ ↦ ha.choose_spec⟩
    obtain ⟨a,ha⟩ := frame.below p
    exact ⟨a,ha,fun h ↦ (ht h).elim⟩
  choose cut hcut hs using step
  obtain ⟨b,_,hb⟩ := frame.press t cut (fun _ ↦ 0) (fun x _ ↦ hcut x)
  obtain ⟨u,hu,ht,_,_⟩ := hb b
  obtain ⟨v,hv,ht',he,_⟩ := hb u.val
  exact hs v ht' ⟨u⟩ ht (he.symm ▸ hu) hv

private theorem cut_bound {ι : Type} [Countable ι] (x : Base) (l : ι → Index)
    (hl : ∀ n, l n < idx frame x) :
    ∃ a < idx frame x, ∀ n, l n ≤ a := by
  let f (n : ι) : Iio (idx frame x) := ⟨_,hl n⟩
  have hn : ¬IsCofinal (range f) := by
    intro h
    have hc := Order.cof_le h
    have hw : Order.cof (Iio (idx frame x)) = width := x.level.property
    rw [hw] at hc
    exact (aleph0_le_continuum.trans_lt (Order.lt_succ continuum)).not_ge
      (hc.trans (countable_range f).le_aleph0)
  unfold IsCofinal at hn
  push Not at hn
  obtain ⟨a,hh⟩ := hn
  exact ⟨a.val,a.property,fun n ↦ (hh _ (mem_range_self n)).le⟩

private theorem obstruction {Y : Type*} [TopologicalSpace Y] [T1Space Y]
    (q : Base → Y) (hq : Continuous q) (t : unitInterval)
    (hinj : ∀ x : Base, height frame x = t → ∀ y, q y = q x → y = x)
    (hop : ∀ U : Set Base, IsOpen U → ∃ V : Set Y, IsOpen V ∧
      ∀ z : Base, height frame z = t → (q z ∈ V ↔ z ∈ U)) :
    ¬PerfectlyNormalSpace Y ∧ ¬CountablyTightSpace Y := by
  obtain ⟨x,ht,hx⟩ := approach t
  constructor
  · intro h
    obtain ⟨U,ho,he⟩ := (isClosed_singleton (x := q x)).isGδ.eq_iInter_nat
    have hm (n : ℕ) : q x ∈ U n := mem_iInter.mp (he ▸ mem_singleton _) n
    choose l hl V _ hv hs using fun n ↦ (ho n).preimage hq x (hm n)
    obtain ⟨a,ha,hal⟩ := cut_bound x l hl
    obtain ⟨y,hyt,hay,hyx⟩ := hx a ha
    have hy : q y ∈ ({q x} : Set Y) := by
      rw [he]
      exact mem_iInter.mpr fun n ↦
        hs n ⟨(hal n).trans_lt hay,hyx.le,(hyt.trans ht.symm).symm ▸ hv n⟩
    exact hyx.ne (congrArg (idx frame) (hinj x ht y hy))
  intro h
  let S := {y : Base | height frame y = t ∧ idx frame y < idx frame x}
  have hm : q x ∈ closure (q '' S) := by
    refine mem_closure_iff.mpr fun U hu hxu ↦ ?_
    obtain ⟨a,ha,V,_,hv,hs⟩ := hu.preimage hq x hxu
    obtain ⟨y,hyt,hay,hyx⟩ := hx a ha
    exact ⟨q y,hs ⟨hay,hyx.le,(hyt.trans ht.symm).symm ▸ hv⟩,y,⟨hyt,hyx⟩,rfl⟩
  obtain ⟨C,hc,hcount,hcl⟩ := CountablyTightSpace.out _ _ hm
  have hin : InjOn q S := fun y _ z hz ↦ hinj z hz.1 y
  let A := S ∩ q ⁻¹' C
  have hc' : A.Countable := MapsTo.countable_of_injOn (f := q) (fun _ hm ↦ hm.2)
    (hin.mono inter_subset_left) hcount
  have := hc'.to_subtype
  obtain ⟨a,ha,hbound⟩ := cut_bound x (fun y : A ↦ idx frame y.val) (fun y ↦ y.property.1.2)
  obtain ⟨V,hv,hh⟩ := hop (box frame a (idx frame x) univ) (isOpen_box _ _ isOpen_univ)
  obtain ⟨w,hw,hwc⟩ := mem_closure_iff.mp hcl V hv ((hh x ht).mpr ⟨ha,le_rfl,trivial⟩)
  obtain ⟨y,hy,rfl⟩ := hc hwc
  exact (hbound ⟨y,hy,hwc⟩).not_gt ((hh y hy.1).mp hw).1

private theorem single_obstruction :
    ¬PerfectlyNormalSpace SpaceTS ∧ ¬CountablyTightSpace SpaceTS := by
  apply obstruction _ (continuous_collapseOneMap (fibre 0)) 1
  · intro x hx y hy
    have he : collapseOneMap (fibre 0) x = .of ⟨x,disjoint_right.mp disj hx⟩ :=
      collapseOneMap_eq_of_iff.mpr rfl
    exact collapseOneMap_eq_of_iff.mp (hy.trans he)
  intro U hu
  refine ⟨_,isOpen_image_collapseOneMap_of_disjoint (hu.sdiff (closed_fibre 0))
    disjoint_sdiff_left,?_⟩
  intro z hz
  have he : collapseOneMap (fibre 0) z = .of ⟨z,disjoint_right.mp disj hz⟩ :=
    collapseOneMap_eq_of_iff.mpr rfl
  constructor
  · rintro ⟨w,hw,hwe⟩
    exact (show w = z from collapseOneMap_eq_of_iff.mp (hwe.trans he)) ▸ hw.1
  exact fun h ↦ ⟨z,⟨h,disjoint_right.mp disj hz⟩,rfl⟩

private theorem double_obstruction :
    ¬PerfectlyNormalSpace SpaceNotTS ∧ ¬CountablyTightSpace SpaceNotTS := by
  let t : unitInterval := ⟨1/2,by norm_num,by norm_num⟩
  have h0 : t ≠ 0 := fun h ↦ (by norm_num : (1:ℝ)/2 ≠ 0) (congrArg Subtype.val h)
  have h1 : t ≠ 1 := fun h ↦ (by norm_num : (1:ℝ)/2 ≠ 1) (congrArg Subtype.val h)
  have he (x : Base) (hx : height frame x = t) :
      collapseTwoMap (fibre 0) (fibre 1) x =
        .of ⟨x,fun h ↦ h0 (hx.symm.trans h),fun h ↦ h1 (hx.symm.trans h)⟩ :=
    collapseTwoMap_eq_of_iff.mpr rfl
  apply obstruction _ (continuous_collapseTwoMap (fibre 0) (fibre 1)) t
  · exact fun x hx _ hy ↦ collapseTwoMap_eq_of_iff.mp (hy.trans (he x hx))
  intro U hu
  refine ⟨_,isOpen_image_collapseTwoMap_of_saturated disj
    (hu.sdiff ((closed_fibre 0).union (closed_fibre 1)))
    (.inr (disjoint_sdiff_left.mono_right subset_union_left))
    (.inr (disjoint_sdiff_left.mono_right subset_union_right)),?_⟩
  intro z hz
  constructor
  · rintro ⟨w,hw,hwe⟩
    exact (show w = z from collapseTwoMap_eq_of_iff.mp (hwe.trans (he z hz))) ▸ hw.1
  exact fun h ↦ ⟨z,⟨h,fun e ↦ e.elim (fun h ↦ h0 (hz.symm.trans h))
    (fun h ↦ h1 (hz.symm.trans h))⟩,rfl⟩

/-- The single-fibre quotient is not perfectly normal. -/
theorem SpaceTS.not_perfectlyNormalSpace : ¬PerfectlyNormalSpace SpaceTS := single_obstruction.1

/-- The single-fibre quotient is not countably tight. -/
theorem SpaceTS.not_countablyTightSpace : ¬CountablyTightSpace SpaceTS := single_obstruction.2

/-- The double-fibre quotient is not perfectly normal. -/
theorem SpaceNotTS.not_perfectlyNormalSpace : ¬PerfectlyNormalSpace SpaceNotTS :=
  double_obstruction.1

/-- The double-fibre quotient is not countably tight. -/
theorem SpaceNotTS.not_countablyTightSpace : ¬CountablyTightSpace SpaceNotTS :=
  double_obstruction.2

end TopologyByExample.StationaryGraph
