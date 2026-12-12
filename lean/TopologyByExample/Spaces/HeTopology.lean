/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HeParameters
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# The Scott topology on He's dcpo

We use the height calculation of Lemma 3.2 of Zhengmao He's
*A locally compact dcpo is not Scott sober* to obtain the candidate basic opens.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

open Topology TopologicalSpace

namespace TopologyByExample.HeDcpo

open He

instance : TopologicalSpace HeDcpo where
  IsOpen U := IsUpperSet U ∧ ∀ D : Set HeDcpo, D.Nonempty → DirectedOn (· ≤ ·) D →
    ∀ x, IsLUB D x → x ∈ U → (D ∩ U).Nonempty
  isOpen_univ := ⟨isUpperSet_univ, fun _ hn _ _ _ _ ↦ by simpa⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨hu.1.inter hv.1,fun D hn hd x hx h ↦ ?_⟩
    obtain ⟨y,hy,hyu⟩ := hu.2 D hn hd x hx h.1
    obtain ⟨z,hz,hzv⟩ := hv.2 D hn hd x hx h.2
    obtain ⟨w,hw,hyw,hzw⟩ := hd y hy z hz
    exact ⟨w,hw,hu.1 hyw hyu,hv.1 hzw hzv⟩
  isOpen_sUnion _ h := by
    constructor
    · rintro x y hxy ⟨U,hu,hx⟩
      exact ⟨U,hu,(h _ hu).1 hxy hx⟩
    · rintro D hn hd x hx ⟨U,hu,hxU⟩
      obtain ⟨y,hy,hyU⟩ := (h _ hu).2 D hn hd x hx hxU
      exact ⟨y,hy,U,hu,hyU⟩

theorem open_not_le (z : HeDcpo) : IsOpen {x | ¬x ≤ z} := by
  refine ⟨fun _ _ h hn hz ↦ hn (h.trans hz),fun D _ _ x hx hn ↦ ?_⟩
  by_contra h
  exact hn (hx.2 fun y hy ↦ by_contra fun hn' ↦ h ⟨y,hy,hn'⟩)

theorem spec_iff {x y : HeDcpo} : SpecLE x y ↔ x ≤ y := by
  rw [specLE_iff_forall_isOpen]
  exact ⟨fun h ↦ by_contra fun hn ↦ h _ (open_not_le y) hn (le_refl y),
    fun h _ ho hx ↦ ho.1 h hx⟩

instance : T0Space HeDcpo := by
  apply (t0Space_iff_or_notMem_closure _).mpr
  intro x y hne
  exact or_iff_not_imp_left.mpr fun h hy ↦
    hne (le_antisymm (spec_iff.mp (not_not.mp h)) (spec_iff.mp hy))

private theorem lub {D : Set HeDcpo} {x : HeDcpo} :
    IsSpecLUB D x ↔ IsLUB D x := by
  unfold IsSpecLUB IsLUB IsLeast
  simp only [spec_iff, upperBounds, lowerBounds, mem_ofPred_eq]

private theorem dir {D : Set HeDcpo} : DirectedOn SpecLE D ↔ DirectedOn (· ≤ ·) D := by
  simp only [DirectedOn, spec_iff]

instance : DSpace HeDcpo where
  t0 := inferInstance
  exists_lub_and_mem_closure D hn hd := by
    obtain ⟨x,hx,_⟩ := complete D hn (dir.mp hd)
    refine ⟨x,lub.mpr hx,mem_closure_iff.mpr fun U ho hu ↦ ?_⟩
    exact (ho.2 D hn (dir.mp hd) x hx hu).mono (inter_comm _ _).subset

instance : ScottTopologySpace HeDcpo where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro ho
      exact ⟨IsOpen.isSaturated ho, fun D hn hd x hx ↦ ho.2 D hn (dir.mp hd) x (lub.mp hx)⟩
    intro h
    exact ⟨fun x y hxy hx ↦ isSaturated_iff_forall_specLE.mp h.1 x hx y (spec_iff.mpr hxy),
      fun D hn hd x hx ↦ h.2 D hn (dir.mpr hd) x (lub.mpr hx)⟩

theorem open_height (t : ℚ) : IsOpen {x : HeDcpo | t < x.ht} := by
  refine ⟨fun _ _ h ht ↦ lt_of_lt_of_le ht (ht_mono h),fun D hn hd x hs hx ↦ ?_⟩
  obtain ⟨y,hy,h⟩ := complete D hn hd
  obtain rfl := hs.unique hy
  exact h t hx

/-- The points above a height threshold and below none of a finite list. -/
def W (t : ℚ) (F : Finset HeDcpo) := {x : HeDcpo | t < x.ht ∧ ∀ y ∈ F, ¬x ≤ y}

theorem open_W (t : ℚ) (F : Finset HeDcpo) : IsOpen (W t F) := by
  have he : W t F = {x : HeDcpo | t < x.ht} ∩ ⋂ y ∈ F, {x | ¬x ≤ y} := by
    ext; simp [W]
  rw [he]
  exact (open_height _).inter (isOpen_biInter_finset fun y _ ↦ open_not_le y)

end TopologyByExample.HeDcpo
