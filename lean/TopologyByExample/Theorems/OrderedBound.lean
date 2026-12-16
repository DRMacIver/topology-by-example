/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Order.Interval.Set.OrdConnectedComponent
import Mathlib.Topology.ShrinkingLemma
public import TopologyByExample.Theorems.GoSpaceAndStronglyParacompact
public import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
import all TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Theorems.OrderedBound`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.OrderedDimension
section _Consolidated_001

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

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.OrderedBound
section _Consolidated_002

/-!
# Covering dimension of generalized ordered spaces

For either colour of a suitable two-colouring, any two disjoint closed sets
have disjoint open neighbourhoods covering that colour. Use this to build
partitions with empty intersection and shrink finite open covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GeneralizedOrderedSpace

variable {X : Type*} [TopologicalSpace X]

/-- Every disjoint closed pair has disjoint open neighbourhoods covering the given set. -/
def CanAvoid (S : Set X) : Prop :=
  ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ Disjoint U V ∧ S ⊆ U ∪ V

section Order

variable [LinearOrder X]

private def BetweenCuts (S : Set X) : Prop :=
  ∀ x y : X, x < y → ∃ P Q : Set X, IsOpen P ∧ IsOpen Q ∧ Disjoint P Q ∧
    S ⊆ P ∪ Q ∧ Iic x ⊆ P ∧ Ici y ⊆ Q

private theorem between_of_colour {S : Set X} (hl : ∀ x : X, IsOpen (Iio x))
    (hr : ∀ x : X, IsOpen (Ioi x))
    (h : ∀ x y : X, x < y → Ico x y ⊆ S → ∃ b ∈ Ico x y, Ioo b y = ∅) :
    BetweenCuts S := by
  intro x y hxy
  by_cases hs : Ioo x y ⊆ S
  · obtain ⟨b, hb, he⟩ : ∃ b ∈ Ico x y, Ioo b y = ∅ := by
      rcases (Ioo x y).eq_empty_or_nonempty with he | ⟨t, ht⟩
      · exact ⟨x, ⟨le_rfl, hxy⟩, he⟩
      obtain ⟨b, hb, he⟩ := h t y ht.2 fun _ hz ↦ hs ⟨ht.1.trans_le hz.1, hz.2⟩
      exact ⟨b, ⟨ht.1.le.trans hb.1, hb.2⟩, he⟩
    refine ⟨Iio y, Ioi b, hl y, hr b, disjoint_left.mpr fun z hz hz' ↦ ?_,
      fun z _ ↦ (lt_or_ge z y).imp_right (fun hy ↦ hb.2.trans_le hy),
      fun _ hz ↦ lt_of_le_of_lt hz hxy, fun _ hz ↦ lt_of_lt_of_le hb.2 hz⟩
    exact (show z ∈ (∅ : Set X) from he ▸ (show z ∈ Ioo b y from ⟨hz', hz⟩)).elim
  obtain ⟨t, ht, hn⟩ := not_subset.mp hs
  refine ⟨Iio t, Ioi t, hl t, hr t, disjoint_left.mpr fun _ h h' ↦ (not_lt.mpr h.le) h',
    fun z hz ↦ lt_or_gt_of_ne (fun he ↦ hn (he ▸ hz)), fun _ hz ↦ lt_of_le_of_lt hz ht.1,
    fun _ hz ↦ lt_of_lt_of_le ht.2 hz⟩

private theorem BetweenCuts.split {S : Set X} (h : BetweenCuts S) (C : Set X) :
    ∃ P Q : Set X, IsOpen P ∧ IsOpen Q ∧ Disjoint P Q ∧ S ⊆ P ∪ Q ∧
      (C.Nonempty → ∃ u ∈ C, ∀ z ∈ C, z < u → z ∈ P) ∧
      (C.Nonempty → ∃ v ∈ C, ∀ z ∈ C, v < z → z ∈ Q) := by
  by_cases hn : ∃ x ∈ C, ∃ y ∈ C, x < y
  · obtain ⟨x, hx, y, hy, hxy⟩ := hn
    obtain ⟨P, Q, hp, hq, hd, hs, ha, hb⟩ := h _ _ hxy
    exact ⟨P, Q, hp, hq, hd, hs, fun _ ↦ ⟨x, hx, fun _ _ hz ↦ ha hz.le⟩,
      fun _ ↦ ⟨y, hy, fun _ _ hz ↦ hb hz.le⟩⟩
  refine ⟨univ, ∅, isOpen_univ, isOpen_empty, disjoint_empty _, fun _ _ ↦ .inl trivial, ?_, ?_⟩
  · rintro ⟨x, hx⟩
    exact ⟨x, hx, fun _ _ _ ↦ trivial⟩
  rintro ⟨x, hx⟩
  exact ⟨x, hx, fun z hz hzx ↦ (hn ⟨x, hx, z, hz, hzx⟩).elim⟩

private def leftRed (A B : Set X) (x : X) : Prop :=
  ∃ a ∈ A, a ≤ x ∧ Icc a x ⊆ Bᶜ

omit [TopologicalSpace X] in
private theorem leftRed_gap {A B : Set X} {x y : X}
    (h : Set.uIcc x y ⊆ (A ∪ B)ᶜ) (hr : leftRed A B x) : leftRed A B y := by
  obtain ⟨a, ha, hax, hb⟩ := hr
  have hle : a ≤ y := le_of_not_gt fun hy ↦
    h (mem_uIcc_of_ge hy.le hax) (.inl ha)
  refine ⟨a, ha, hle, fun z hz ↦ ?_⟩
  rcases le_total z x with hzx | hzx
  · exact hb ⟨hz.1, hzx⟩
  exact fun h' ↦ h (mem_uIcc_of_le hzx hz.2) (.inr h')

omit [TopologicalSpace X] in
private theorem leftRed_near {A B V : Set X} {d : Prop}
    (hc : OrdConnected V) (hs : ∀ z ∈ V, z ∈ A ∪ B → (z ∈ A) = d)
    {a x : X} (ha : a ∈ A ∪ B) (hav : a ∈ V) (hx : x ∈ V) (hax : a ≤ x)
    (hd : Disjoint A B) : leftRed A B x = d := by
  apply propext
  constructor
  · rintro ⟨b, hb, hbx, h⟩
    rcases le_total a b with hab | hab
    · exact hs b (hc.out hav hx ⟨hab, hbx⟩) (.inl hb) ▸ hb
    exact hs a hav ha ▸ ha.resolve_right (h ⟨hab, hax⟩)
  intro he
  refine ⟨a, by rwa [hs a hav ha], hax, fun z hz h ↦ ?_⟩
  exact disjoint_left.mp hd (by rwa [hs z (hc.out hav hx hz) (.inr h)]) h

-- All exceptions on one side lie in a single gap, so one bound excludes all of them.
private theorem right_bound {a : X} {O W V : Set X} (hc : OrdConnected V)
    (ha : a ∉ O) (hl : ∀ x : X, IsOpen (Iio x))
    (P : Set X → Set X)
    (hp : ∀ C : Set X, C.Nonempty → ∃ u ∈ C, ∀ z ∈ C, z < u → z ∈ P C)
    (hb : ∀ x ∈ V, a ≤ x → x ∉ W →
      x ∈ O ∧ x ∉ P (ordConnectedComponent O x) ∧ ∀ y ∈ V, x ≤ y → y ∈ O) :
    ∀ᶠ x in 𝓝 a, x ∈ V → a ≤ x → x ∈ W := by
  by_cases he : ∃ x ∈ V, a ≤ x ∧ x ∉ W
  · obtain ⟨x, hx, hax, hw⟩ := he
    obtain ⟨ho, -, h⟩ := hb x hx hax hw
    obtain ⟨u, hu, hub⟩ := hp _ (nonempty_ordConnectedComponent.mpr ho)
    have hau : a < u := lt_of_not_ge fun hua ↦ ha (hu (mem_uIcc_of_ge hua hax))
    filter_upwards [(hl u).mem_nhds hau] with z hz hzv haz
    by_contra hn
    obtain ⟨-, hpz, h'⟩ := hb z hzv haz hn
    have hm : Set.uIcc x z ⊆ O := by
      intro t ht
      have htv := hc.uIcc_subset hx hzv ht
      exact (mem_uIcc.mp ht).elim (fun hm ↦ h t htv hm.1) (fun hm ↦ h' t htv hm.1)
    exact hpz (ordConnectedComponent_eq hm ▸ hub z hm hz)
  exact Eventually.of_forall fun x hx hax ↦ Classical.byContradiction fun h ↦ he ⟨x, hx, hax, h⟩

private theorem BetweenCuts.avoid {S : Set X} (h : BetweenCuts S)
    (hconv : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, OrdConnected V ∧ V ⊆ U)
    (hl : ∀ x : X, IsOpen (Iio x)) (hr : ∀ x : X, IsOpen (Ioi x)) : CanAvoid S := by
  classical
  intro A B ha hb hd
  let O := (A ∪ B)ᶜ
  let C := ordConnectedComponent O
  let L := leftRed A B
  let R := leftRed (X := Xᵒᵈ) A B
  choose P Q hp hq hpq hs hu hv using h.split
  let W (d : Prop) := {x : X | (x ∈ A ∪ B ∧ (x ∈ A) = d) ∨
    (x ∈ O ∧ (x ∈ P (C x) ∨ R x = d) ∧ (x ∈ Q (C x) ∨ L x = d))}
  have near (d : Prop) (a : X) (ha' : a ∈ A ∪ B) (he : (a ∈ A) = d) : a ∈ interior (W d) := by
    obtain ⟨V, hV, hc, hs'⟩ : ∃ V ∈ 𝓝 a, OrdConnected V ∧
        ∀ z ∈ V, z ∈ A ∪ B → (z ∈ A) = d := by
      by_cases hn : a ∈ A
      · obtain ⟨V, hV, hc, ht⟩ := hconv a _ (hb.isOpen_compl.mem_nhds
          (show a ∈ Bᶜ from disjoint_left.mp hd hn))
        exact ⟨V, hV, hc, fun _ hz hz' ↦
          (propext (iff_of_true (hz'.resolve_right (ht hz)) hn)).trans he⟩
      obtain ⟨V, hV, hc, ht⟩ := hconv a _ (ha.isOpen_compl.mem_nhds hn)
      exact ⟨V, hV, hc, fun _ hz _ ↦ (propext (iff_of_false (ht hz) hn)).trans he⟩
    have hav := mem_of_mem_nhds hV
    have hc' : OrdConnected (show Set Xᵒᵈ from V) :=
      ⟨fun _ hz _ hy _ hx ↦ hc.out hy hz ⟨hx.2, hx.1⟩⟩
    have hL (x y : X) (hx : x ∈ V) (hy : y ∈ V) (hf : y ∈ A ∪ B) (hyx : y ≤ x) :
        L x = d := leftRed_near hc hs' hf hy hx hyx hd
    have hR (x y : X) (hx : x ∈ V) (hy : y ∈ V) (hf : y ∈ A ∪ B) (hxy : x ≤ y) :
        R x = d := leftRed_near hc' hs' hf hy hx hxy hd
    have hb' (x : X) (hx : x ∈ V) (hn : x ∉ W d) : x ∈ O :=
      fun hm ↦ hn (.inl ⟨hm, hs' x hx hm⟩)
    have hi : ∀ᶠ x in 𝓝 a, x ∈ V → a ≤ x → x ∈ W d := by
      apply right_bound (O := O) hc (fun h ↦ h ha') hl P hu
      intro x hx hax hn
      have hlx := hL x a hx hav ha' hax
      exact ⟨hb' x hx hn, fun hm ↦ hn (.inr ⟨hb' x hx hn, .inl hm, .inr hlx⟩),
        fun y hy hxy hf ↦ hn (.inr ⟨hb' x hx hn, .inr (hR x y hx hy hf hxy), .inr hlx⟩)⟩
    have hj : ∀ᶠ x in 𝓝 a, x ∈ V → x ≤ a → x ∈ W d := by
      apply right_bound (X := Xᵒᵈ) (O := O) hc' (fun h ↦ h ha') hr Q hv
      intro x hx hxa hn
      have hrx := hR x a hx hav ha' hxa
      refine ⟨hb' x hx hn, fun hm ↦ hn (.inr ⟨hb' x hx hn, .inr hrx, .inl ?_⟩),
        fun y hy hyx hf ↦ hn (.inr ⟨hb' x hx hn, .inr hrx, .inr (hL x y hx hy hf hyx)⟩)⟩
      have e : ordConnectedComponent (α := Xᵒᵈ) O x = C x :=
        dual_ordConnectedComponent (s := O) (x := (show X from x))
      exact (congrArg (fun T : Set X ↦ (show X from x) ∈ Q T) e).mp hm
    apply mem_interior_iff_mem_nhds.mpr
    filter_upwards [hV, hi, hj] with x hx hx' hx''
    exact (le_total a x).elim (hx' hx) (hx'' hx)
  have gap (x : X) (hx : x ∈ O) (d : Prop)
      (hl' : x ∈ P (C x) ∨ R x = d) (hr' : x ∈ Q (C x) ∨ L x = d) :
      x ∈ interior (W d) := by
    obtain ⟨V, hV, hc, ht⟩ := hconv x _ ((ha.union hb).isOpen_compl.mem_nhds hx)
    have hP : ∀ᶠ y in 𝓝 x, y ∈ P (C x) ∨ R x = d :=
      hl'.elim (fun h ↦ Eventually.mono ((hp _).mem_nhds h) fun _ hy ↦ .inl hy)
        (fun h ↦ Eventually.of_forall fun _ ↦ .inr h)
    have hQ : ∀ᶠ y in 𝓝 x, y ∈ Q (C x) ∨ L x = d :=
      hr'.elim (fun h ↦ Eventually.mono ((hq _).mem_nhds h) fun _ hy ↦ .inl hy)
        (fun h ↦ Eventually.of_forall fun _ ↦ .inr h)
    apply mem_interior_iff_mem_nhds.mpr
    filter_upwards [hV, hP, hQ] with y hy hpy hqy
    have hm : Set.uIcc x y ⊆ O := (hc.uIcc_subset (mem_of_mem_nhds hV) hy).trans ht
    have he : C x = C y := ordConnectedComponent_eq hm
    have hl' : L x = L y := propext ⟨leftRed_gap hm, leftRed_gap (by rwa [uIcc_comm])⟩
    have hm' : Set.uIcc (OrderDual.toDual x) (OrderDual.toDual y) ⊆ O := by
      intro t ht
      rcases mem_uIcc.mp ht with h | h
      · exact hm (mem_uIcc_of_ge h.2 h.1)
      · exact hm (mem_uIcc_of_le h.2 h.1)
    have hm'' : Set.uIcc (OrderDual.toDual y) (OrderDual.toDual x) ⊆ O :=
      by rwa [uIcc_comm]
    have hr' : R x = R y :=
      propext ⟨leftRed_gap (X := Xᵒᵈ) hm', leftRed_gap (X := Xᵒᵈ) hm''⟩
    rw [he, hr'] at hpy
    rw [he, hl'] at hqy
    exact .inr ⟨ht hy, hpy, hqy⟩
  have hA : A ⊆ interior (W True) :=
    fun x hx ↦ near _ x (.inl hx) (propext (iff_true_intro hx))
  have hB : B ⊆ interior (W False) :=
    fun x hx ↦ near _ x (.inr hx) (propext (iff_false_intro (disjoint_left.mp hd.symm hx)))
  refine ⟨_, _, isOpen_interior, isOpen_interior, hA, hB,
    Disjoint.mono interior_subset interior_subset (disjoint_left.mpr ?_), ?_⟩
  · rintro x (⟨hx, he⟩ | ⟨hx, hlx, hrx⟩) (⟨hy, hf⟩ | ⟨hy, hly, hry⟩)
    · exact (he.symm.trans hf).mp trivial
    · exact hy hx
    · exact hx hy
    have hpx : x ∈ P (C x) := hlx.elim id fun he ↦
      hly.resolve_right fun hf ↦ (he.symm.trans hf).mp trivial
    exact disjoint_left.mp (hpq _) hpx (hrx.elim id fun he ↦
      hry.resolve_right fun hf ↦ (he.symm.trans hf).mp trivial)
  intro x hx
  by_cases ho : x ∈ A ∪ B
  · exact ho.imp (fun ha ↦ hA ha) (fun hb ↦ hB hb)
  obtain ⟨d, hw⟩ : ∃ d : Prop, x ∈ interior (W d) := by
    rcases hs (C x) hx with h | h
    · exact ⟨L x, gap _ ho _ (.inl h) (.inr rfl)⟩
    exact ⟨R x, gap _ ho _ (.inr rfl) (.inl h)⟩
  by_cases hd : d
  · exact .inl (eq_true hd ▸ hw)
  exact .inr (eq_false hd ▸ hw)

end Order

/-- Two colour classes, each avoidable by a partition between any disjoint closed sets. -/
theorem two_avoidable [h : GeneralizedOrderedSpace X] :
    ∃ S : Set X, CanAvoid S ∧ CanAvoid Sᶜ := by
  obtain ⟨o, ho⟩ := h.out
  obtain ⟨f, hf⟩ := two_colours X
  have aux (S : Set X) (hs : ∀ x ∈ S, ∀ y ∈ S, f x = f y) : CanAvoid S := by
    have hl := SatV1.isOpen_Iio_of_convex_nhds ho
    have hr := SatV1.isOpen_Ioi_of_convex_nhds ho
    exact (between_of_colour hl hr (fun x y hxy ht ↦ hf x y hxy
      (fun z hz ↦ hs z (ht hz) _ (ht ⟨le_rfl, hxy⟩)))).avoid ho hl hr
  exact ⟨{x | f x}, aux _ fun _ hx _ hy ↦ propext (iff_of_true hx hy),
    aux ({x | f x}ᶜ : Set X) fun _ hx _ hy ↦ propext (iff_of_false hx hy)⟩

private theorem CanAvoid.disjoint_cover {m : ℕ} {S : Set X} (h : CanAvoid S)
    {U : Fin m → Set X} (hu : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) :
    ∃ V : Fin m → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧
      S ⊆ (⋃ i, V i) ∧ ∀ x : X, {i : Fin m | x ∈ V i}.ncard ≤ 1 := by
  have : NormalSpace X := ⟨fun A B ha hb hd ↦ by
    obtain ⟨P, Q, hp, hq, ha', hb', hd', -⟩ := h A B ha hb hd
    exact ⟨P, Q, hp, hq, ha', hb', hd'⟩⟩
  obtain ⟨F, hf, hf', hs⟩ := exists_iUnion_eq_closed_subset hu (fun _ ↦ toFinite _) hc
  choose P Q hp hq ha hb hd hcov using fun i ↦ h (F i) (U i)ᶜ (hf' i) (hu i).isClosed_compl
    (disjoint_compl_right.mono_left (hs i))
  let V (i : Fin m) := P i ∩ ⋂ j ∈ Iio i, Q j
  have hh {x : X} {i j : Fin m} (hi : x ∈ V i) (hj : x ∈ V j) : ¬i < j :=
    fun hij ↦ disjoint_left.mp (hd i) hi.1 (mem_iInter₂.mp hj.2 i hij)
  refine ⟨V, fun i ↦ (hp i).inter ((toFinite (Iio i)).isOpen_biInter ?_),
    fun i _ hx ↦ Classical.byContradiction ?_, fun x hx ↦ ?_, fun x ↦ ?_⟩
  · exact fun _ hi ↦ hq _
  · exact fun hn ↦ disjoint_left.mp (hd i) hx.1 (hb i hn)
  · obtain ⟨j, hj⟩ := mem_iUnion.mp (show x ∈ ⋃ i, F i by rw [hf]; trivial)
    obtain ⟨i, hi, hmin⟩ := wellFounded_lt.has_min {i : Fin m | x ∈ P i} ⟨j, ha j hj⟩
    exact mem_iUnion.mpr ⟨i, hi, mem_iInter₂.mpr fun k hk ↦
      (hcov k hx).resolve_left fun h' ↦ hmin _ h' hk⟩
  exact ncard_le_one_iff_subsingleton.mpr fun _ hi _ hj ↦ le_antisymm
    (le_of_not_gt (hh hj hi)) (le_of_not_gt (hh hi hj))

/-- Every finite open cover of a generalized ordered space shrinks to multiplicity at most two. -/
theorem dimAtMostOne [GeneralizedOrderedSpace X] : DimAtMostOneSpace X := by
  obtain ⟨S, hs, ht⟩ := two_avoidable (X := X)
  constructor
  intro m U hu hc
  obtain ⟨V, hv, hv', hS, h₁⟩ := hs.disjoint_cover hu hc
  obtain ⟨W, hw, hw', hT, h₂⟩ := ht.disjoint_cover hu hc
  refine ⟨fun i ↦ V i ∪ W i, fun i ↦ (hv i).union (hw i), fun i ↦ union_subset (hv' i) (hw' i),
    eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · by_cases hx : x ∈ S
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hS hx)
      exact mem_iUnion.mpr ⟨i, .inl hi⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hT hx)
    exact mem_iUnion.mpr ⟨i, .inr hi⟩
  exact (ncard_union_le {i | x ∈ V i} {i | x ∈ W i}).trans (Nat.add_le_add (h₁ x) (h₂ x))

/-- Generalized ordered spaces are weakly infinite-dimensional. -/
theorem weaklyInfiniteDimensional [GeneralizedOrderedSpace X] :
    WeaklyInfiniteDimensionalSpace X := by
  obtain ⟨S, hs, ht⟩ := two_avoidable (X := X)
  constructor
  intro A B h
  let T (n : ℕ) := if n = 0 then S else Sᶜ
  have ha (n : ℕ) : CanAvoid (T n) := by
    unfold T
    split <;> assumption
  choose U V hu hv hf hg hd hc using fun n ↦
    ha n (A n) (B n) (h n).1 (h n).2.1 (h n).2.2
  refine ⟨fun n ↦ (U n ∪ V n)ᶜ, fun n ↦ ⟨((hu n).union (hv n)).isClosed_compl, U n, V n,
    hu n, hv n, hd n, hf n, hg n, (compl_compl _).symm⟩, eq_empty_iff_forall_notMem.mpr ?_⟩
  intro x hx
  exact mem_iInter.mp hx 1 (hc 1 fun hx' ↦ mem_iInter.mp hx 0 (hc 0 hx'))

end TopologyByExample.GeneralizedOrderedSpace

end
end _Consolidated_002
