/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiamondScatteredQuotient
import Mathlib.Tactic.TypeStar

/-!
# Local clopen bases and quasicomponents after one or two collapses

The points outside the collapsed sets retain clopen neighbourhood bases.
A clopen separation obstruction locates the failure of such a basis at
the collapsed point in the first quotient and gives one quasicomponent
of size two in the second.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set

namespace TopologyByExample.Conj3ScatteredNormalZD

variable {X : Type*} [TopologicalSpace X] {A B : Set X}

/-- A closed set inseparable from the collapsed set witnesses a specific
neighbourhood in which no clopen neighbourhood of the collapsed point fits. -/
public theorem no_clopen_at_collapseOne (hb : IsClosed B) (hd : Disjoint A B)
    (hn : ¬ ∃ C : Set X, IsClopen C ∧ A ⊆ C ∧ Disjoint C B) :
    ∃ U : Set (CollapseOne X A), IsOpen U ∧ .pt ∈ U ∧
      ¬ ∃ C, IsClopen C ∧ .pt ∈ C ∧ C ⊆ U := by
  refine ⟨(collapseOneMap A '' B)ᶜ, ?_, ?_, ?_⟩
  · rw [isOpen_collapseOne_iff, preimage_compl,
      preimage_image_collapseOneMap_of_disjoint hd.symm]
    exact hb.isOpen_compl
  · rintro ⟨b, h, e⟩
    exact disjoint_left.mp hd (collapseOneMap_eq_pt_iff.mp e) h
  · rintro ⟨C, hc, hp, hs⟩
    apply hn
    refine ⟨_, hc.preimage (continuous_collapseOneMap A), ?_, disjoint_left.mpr ?_⟩
    · intro a ha
      rwa [mem_preimage, collapseOneMap_eq_pt_iff.mpr ha]
    · exact fun b h hb' ↦ hs h (mem_image_of_mem _ hb')

variable [ZeroDimensionalSpace X]

/-- Points outside a single closed set retain clopen neighbourhood bases
on collapsing that set. -/
public theorem clopen_off_collapseOne (ha : IsClosed A) (z : {x // x ∉ A})
    {U : Set (CollapseOne X A)} (ho : IsOpen U) (hz : .of z ∈ U) :
    ∃ C : Set (CollapseOne X A), IsClopen C ∧ .of z ∈ C ∧ C ⊆ U := by
  have h : collapseOneMap A z.val = .of z := collapseOneMap_eq_of_iff.mpr rfl
  have he : z.val ∈ collapseOneMap A ⁻¹' U \ A := ⟨by rwa [mem_preimage, h], z.property⟩
  obtain ⟨C, ⟨hc, hm⟩, hs⟩ :=
    (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp
      (inferInstance : ZeroDimensionalSpace X) z.val).mem_iff.mp
        (((isOpen_collapseOne_iff.mp ho).sdiff ha).mem_nhds he)
  exact ⟨_, ⟨isClosed_image_collapseOneMap ha hc.isClosed,
    isOpen_image_collapseOneMap_of_disjoint hc.isOpen
      (disjoint_left.mpr fun _ h' ↦ (hs h').2)⟩,
    ⟨_, hm, h⟩, image_subset_iff.mpr fun _ hc' ↦ (hs hc').1⟩

/-- Points outside two disjoint closed sets retain clopen neighbourhood
bases on collapsing the two sets separately. -/
public theorem clopen_off_collapseTwo (ha : IsClosed A) (hb : IsClosed B)
    (hd : Disjoint A B) (z : {x // x ∉ A ∧ x ∉ B}) {U : Set (CollapseTwo X A B)}
    (ho : IsOpen U) (hz : .of z ∈ U) :
    ∃ C : Set (CollapseTwo X A B), IsClopen C ∧ .of z ∈ C ∧ C ⊆ U := by
  have h : collapseTwoMap A B z.val = .of z := collapseTwoMap_eq_of_iff.mpr rfl
  have he : z.val ∈ collapseTwoMap A B ⁻¹' U \ (A ∪ B) :=
    ⟨by rwa [mem_preimage, h], not_or.mpr z.property⟩
  obtain ⟨C, ⟨hc, hm⟩, hs⟩ :=
    (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp
      (inferInstance : ZeroDimensionalSpace X) z.val).mem_iff.mp
        (((isOpen_collapseTwo_iff.mp ho).sdiff (ha.union hb)).mem_nhds he)
  have hda : Disjoint C A := disjoint_left.mpr fun _ hx hy ↦ (hs hx).2 (.inl hy)
  have hdb : Disjoint C B := disjoint_left.mpr fun _ hx hy ↦ (hs hx).2 (.inr hy)
  have hsat := preimage_image_collapseTwoMap_of_saturated hd (.inr hda) (.inr hdb)
  refine ⟨collapseTwoMap A B '' C, ⟨?_, ?_⟩, ⟨_, hm, h⟩,
    image_subset_iff.mpr fun _ hc' ↦ (hs hc').1⟩
  · rw [isClosed_collapseTwo_iff, hsat]
    exact hc.isClosed
  · rw [isOpen_collapseTwo_iff, hsat]
    exact hc.isOpen

/-- The quasicomponent of the first collapsed point is precisely the
pair of collapsed points if no clopen separates the original sets. -/
public theorem quasicomponent_collapseTwo (ha : IsClosed A) (hb : IsClosed B)
    (hd : Disjoint A B) (hn : ¬ ∃ C : Set X, IsClopen C ∧ A ⊆ C ∧ Disjoint C B) :
    {y : CollapseTwo X A B | ∀ U : Set (CollapseTwo X A B), IsClopen U → .ptA ∈ U → y ∈ U} =
      {.ptA, .ptB} := by
  ext y
  constructor
  · intro hy
    cases y with
    | ptA => exact .inl rfl
    | ptB => exact .inr rfl
    | of z =>
      have ho : IsOpen ({CollapseTwo.ptA} : Set (CollapseTwo X A B))ᶜ := by
        rw [isOpen_collapseTwo_iff, preimage_compl]
        simpa [preimage, collapseTwoMap_eq_ptA_iff] using ha.isOpen_compl
      obtain ⟨C, hc, he, hs⟩ := clopen_off_collapseTwo ha hb hd z ho (by simp)
      exact (hy Cᶜ hc.compl (fun h ↦ hs h rfl) he).elim
  · rintro (rfl | h) U hu hx
    · exact hx
    change y = .ptB at h
    subst y
    by_contra hy
    apply hn
    refine ⟨_, hu.preimage (continuous_collapseTwoMap A B), ?_, disjoint_left.mpr ?_⟩
    · intro a h
      rwa [mem_preimage, collapseTwoMap_eq_ptA_iff.mpr h]
    · intro b h e
      rw [mem_preimage, (collapseTwoMap_eq_ptB_iff hd).mpr e] at h
      exact hy h

/-- Outside the two collapsed points each quasicomponent is a singleton. -/
public theorem singleton_quasicomponent_collapseTwo [T1Space X]
    (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B)
    (z : {x // x ∉ A ∧ x ∉ B}) :
    {y : CollapseTwo X A B | ∀ U : Set (CollapseTwo X A B), IsClopen U → .of z ∈ U → y ∈ U} =
      {.of z} := by
  ext y
  constructor
  · intro hy
    by_contra hn
    have ho : IsOpen ({y} : Set (CollapseTwo X A B))ᶜ := by
      rw [isOpen_collapseTwo_iff, preimage_compl]
      rw [isOpen_compl_iff]
      cases y with
      | ptA => simpa [preimage, collapseTwoMap_eq_ptA_iff] using ha
      | ptB => simpa [preimage, collapseTwoMap_eq_ptB_iff hd] using hb
      | of w => simp [preimage, collapseTwoMap_eq_of_iff]
    obtain ⟨C, hc, he, hs⟩ := clopen_off_collapseTwo ha hb hd z ho (fun h ↦ hn (Eq.symm h))
    exact hs (hy _ hc he) rfl
  · rintro rfl U _ h
    exact h

end TopologyByExample.Conj3ScatteredNormalZD
