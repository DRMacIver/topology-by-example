/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GoSpaceAndStronglyParacompact
public import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.GoSpaceMonotonicallyNormal

/-!
# A two-colouring of a linear order

When a point has a nearest earlier neighbour to its left, assign it the
opposite colour to that neighbour. On each colour class this provides
clopen cuts between any two distinct points of a generalized ordered space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GeneralizedOrderedSpace

variable {X : Type*}

section Colouring

variable [LinearOrder X]

/-- A two-colouring in which a monochromatic half-open interval has a last point. -/
theorem two_colours (X : Type*) [LinearOrder X] :
    ∃ f : X → Prop, ∀ x y : X, x < y →
      (∀ z ∈ Ico x y, f z = f x) → ∃ b ∈ Ico x y, Ioo b y = ∅ := by
  classical
  let wf := (WellOrderingRel.isWellOrder (α := X)).wf
  let f := wf.fix (C := fun _ ↦ Prop)
    (fun x recu ↦ ∀ p, ∀ h : WellOrderingRel p x, p < x →
      (∀ z ∈ Ioo p x, ¬WellOrderingRel z x) → ¬recu p h)
  have he (x : X) : f x ↔ ∀ p, WellOrderingRel p x → p < x →
      (∀ z ∈ Ioo p x, ¬WellOrderingRel z x) → ¬f p := by
    unfold f
    rw [WellFounded.fix_eq]
  refine ⟨f, fun x y hxy hm ↦ ?_⟩
  obtain ⟨b, hb, hfirst⟩ := SatV2.exists_wleast (nonempty_Ico.mpr hxy)
  refine ⟨b, hb, ?_⟩
  by_contra hne
  obtain ⟨c, hc, hc'⟩ := wf.has_min _ (ne_empty_iff_nonempty.mp hne)
  have hb' := hfirst c ⟨hb.1.trans hc.1.le, hc.2⟩ hc.1.ne'
  have heq : f c = f b := (hm c ⟨hb.1.trans hc.1.le, hc.2⟩).trans (hm b hb).symm
  have hbc : ¬f b := fun h ↦ (he c).mp (heq.symm ▸ h) b hb' hc.1
    (fun z hz ↦ hc' z ⟨hz.1, hz.2.trans hc.2⟩) h
  apply hbc
  rw [← heq, he]
  intro p hp hpc hl
  rcases lt_trichotomy p b with h | rfl | h
  · exact (hl b ⟨h, hc.1⟩ hb').elim
  · exact hbc
  exact (hc' p ⟨h, hpc.trans hc.2⟩ hp).elim

end Colouring

variable [TopologicalSpace X]

private def Cuts (X : Type*) [TopologicalSpace X] [LinearOrder X] : Prop :=
  ∀ x y : X, x < y → ∃ U : Set X, IsClopen U ∧ Iic x ⊆ U ∧ Ici y ⊆ Uᶜ

private theorem Cuts.dual [LinearOrder X] (h : Cuts X) : Cuts Xᵒᵈ := by
  intro x y hxy
  obtain ⟨U, hc, hs, ht⟩ := h y x hxy
  exact ⟨Uᶜ, hc.compl, ht, fun _ hx hn ↦ hn (hs hx)⟩

private theorem last_cuts [LinearOrder X] (hl : ∀ x : X, IsOpen (Iio x))
    (hr : ∀ x : X, IsOpen (Ioi x)) {S : Set X}
    (h : ∀ x ∈ S, ∀ y ∈ S, x < y → Ico x y ⊆ S → ∃ b ∈ Ico x y, Ioo b y = ∅) :
    Cuts S := by
  intro x y hxy
  have aux {b c : X} (hx : x.val < c) (hy : b < y.val)
      (he : ∀ z : S, ¬z.val < c ↔ b < z.val) : ∃ U : Set S, IsClopen U ∧
        Iic x ⊆ U ∧ Ici y ⊆ Uᶜ := by
    let U := (Subtype.val : S → X) ⁻¹' Iio c
    have hc : Uᶜ = Subtype.val ⁻¹' Ioi b := Set.ext he
    refine ⟨U, ⟨isOpen_compl_iff.mp (hc.symm ▸ (hr _).preimage continuous_subtypeVal),
      (hl _).preimage continuous_subtypeVal⟩, fun _ hz ↦ lt_of_le_of_lt hz hx,
      fun z hz ↦ (he z).mpr (hy.trans_le hz)⟩
  by_cases hs : Ico x.val y.val ⊆ S
  · obtain ⟨b, hb, he⟩ := h _ x.property _ y.property hxy hs
    refine aux (show x.val < y.val from hxy) hb.2 fun z ↦ ⟨fun hz ↦ hb.2.trans_le (le_of_not_gt hz),
      fun hz h' ↦ ?_⟩
    exact (show z.val ∈ (∅ : Set X) from he ▸ (show z.val ∈ Ioo b y.val from ⟨hz, h'⟩)).elim
  obtain ⟨c, hc, hs'⟩ := not_subset.mp hs
  have hx := hc.1.lt_of_ne (fun h ↦ hs' (h ▸ x.property))
  refine aux hx hc.2 fun z ↦ ⟨fun hz ↦ (le_of_not_gt hz).lt_of_ne ?_, fun hz ↦ hz.not_gt⟩
  exact fun h ↦ hs' (h.symm ▸ z.property)

private theorem lower [LinearOrder X] (h : Cuts X) (hl : ∀ x : X, IsOpen (Iio x))
    (hr : ∀ x : X, IsOpen (Ioi x)) {x : X} {V : Set X} (hv : V ∈ 𝓝 x) (hc : OrdConnected V) :
    ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ ∀ y ∈ U, y ≤ x → y ∈ V := by
  by_cases he : ∃ z ∈ V, z < x
  · obtain ⟨z, hz, hzx⟩ := he
    obtain ⟨U, hu, hs, ht⟩ := h z x hzx
    exact ⟨Uᶜ, hu.compl, ht le_rfl, fun y hy hyx ↦
      hc.out hz (mem_of_mem_nhds hv) ⟨(not_le.mp fun h ↦ hy (hs h)).le, hyx⟩⟩
  have ho : IsOpen (Ici x) := by
    refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
    rcases (show x ≤ y from hy).eq_or_lt with rfl | hy'
    · exact mem_of_superset hv fun z hz ↦ le_of_not_gt (fun h ↦ he ⟨z, hz, h⟩)
    exact mem_of_superset ((hr x).mem_nhds hy') Ioi_subset_Ici_self
  exact ⟨Ici x, ⟨isOpen_compl_iff.mp (by rw [compl_Ici]; exact hl _), ho⟩, le_rfl,
    fun _ hy hyx ↦ (le_antisymm hyx hy).symm ▸ mem_of_mem_nhds hv⟩

private theorem zero_of_cuts [LinearOrder X] (h : Cuts X)
    (hv : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, OrdConnected V ∧ V ⊆ U)
    (hl : ∀ x : X, IsOpen (Iio x)) (hr : ∀ x : X, IsOpen (Ioi x)) : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ho ↦ ho.isOpen) fun x U hx ho ↦ ?_
  obtain ⟨V, hV, hc, hs⟩ := hv x U (ho.mem_nhds hx)
  obtain ⟨A, ha, hxa, hA⟩ := lower h hl hr hV hc
  have hd : OrdConnected (show Set Xᵒᵈ from V) :=
    ⟨fun _ hu _ hw _ hy ↦ hc.out hw hu ⟨hy.2, hy.1⟩⟩
  obtain ⟨B, hb, hxb, hB⟩ := lower h.dual hr hl (x := OrderDual.toDual x) hV hd
  refine ⟨A ∩ B, ha.inter hb, ⟨hxa, hxb⟩, fun y hy ↦ hs ?_⟩
  exact (le_total y x).elim (hA y hy.1) (hB y hy.2)

/-- A generalized ordered space splits into two zero-dimensional subspaces. -/
theorem two_zero_dimensional [h : GeneralizedOrderedSpace X] :
    ∃ S : Set X, ZeroDimensionalSpace S ∧ ZeroDimensionalSpace (Sᶜ : Set X) := by
  obtain ⟨o, ho⟩ := h.out
  obtain ⟨f, hf⟩ := two_colours X
  have aux (S : Set X) (hs : ∀ x ∈ S, ∀ y ∈ S, f x = f y) : ZeroDimensionalSpace S := by
    have hl := SatV1.isOpen_Iio_of_convex_nhds ho
    have hr := SatV1.isOpen_Ioi_of_convex_nhds ho
    apply zero_of_cuts (last_cuts hl hr (fun x hx y _ hxy ht ↦
      hf x y hxy (fun z hz ↦ hs z (ht hz) _ hx))) _
      (fun x ↦ (hl x.val).preimage continuous_subtypeVal)
      (fun x ↦ (hr x.val).preimage continuous_subtypeVal)
    intro x U hu
    rw [IsInducing.subtypeVal.nhds_eq_comap] at hu
    obtain ⟨A, ha, ht⟩ := mem_comap.mp hu
    obtain ⟨V, hv, hc, hV⟩ := ho x.val _ ha
    exact ⟨_, continuous_subtypeVal.continuousAt.preimage_mem_nhds hv,
      ⟨fun _ hm _ hn _ hy ↦ hc.out hm hn hy⟩, (preimage_mono hV).trans ht⟩
  exact ⟨{x | f x}, aux _ fun _ hx _ hy ↦ propext (iff_of_true hx hy),
    aux ({x | f x}ᶜ : Set X) fun _ hx _ hy ↦ propext (iff_of_false hx hy)⟩

/-- In particular all generalized ordered spaces are countable-dimensional. -/
theorem countableDimensional [GeneralizedOrderedSpace X] : CountableDimensionalSpace X := by
  obtain ⟨S, hs, ht⟩ := two_zero_dimensional (X := X)
  refine ⟨fun n ↦ if n = 0 then S else Sᶜ, eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
  · by_cases hx : x ∈ S
    · exact mem_iUnion.mpr ⟨0, by simp [hx]⟩
    exact mem_iUnion.mpr ⟨1, by simp [hx]⟩
  change ZeroDimensionalSpace ↥(if n = 0 then S else Sᶜ)
  by_cases hn : n = 0
  · rw [ite_eq_left hn]
    exact hs
  rw [ite_eq_right hn]
  exact ht

end TopologyByExample.GeneralizedOrderedSpace
