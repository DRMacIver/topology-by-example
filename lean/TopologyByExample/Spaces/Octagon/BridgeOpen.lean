/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Bridge

/-!
# Open subsets of a double mapping cylinder

The initial side is covered by the initial end and a half-open cylinder.
The overlap of the two sides is an open cylinder.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Bridge

variable {A X Y : Type} [TopologicalSpace A] [TopologicalSpace X] [TopologicalSpace Y]
  {f : C(A, X)} {g : C(A, Y)}

theorem line_injective {t : I} (ht : t ≠ 0) (hs : t ≠ 1) :
    Injective (line f g t) := by
  intro a b h
  simpa [line, ht, hs] using h

theorem line_eq_left {t : I} {a : A} {x : X} :
    line f g t a = left x ↔ t = 0 ∧ f a = x := by
  constructor
  · intro h
    have ht : t = 0 := (height_line _ _).symm.trans (congrArg height h)
    subst t
    simpa using h
  rintro ⟨rfl, rfl⟩
  exact line_zero _ _ _

theorem line_eq_right {t : I} {a : A} {y : Y} :
    line f g t a = right y ↔ t = 1 ∧ g a = y := by
  constructor
  · intro h
    have ht : t = 1 := (height_line _ _).symm.trans (congrArg height h)
    subst t
    simpa using h
  rintro ⟨rfl, rfl⟩
  exact line_one _ _ _

theorem isOpen_iff (S : Set (Bridge f g)) :
    IsOpen S ↔ IsOpen (first f g ⁻¹' S) ∧ IsOpen (last f g ⁻¹' S) ∧ IsOpen (tube f g ⁻¹' S) := by
  rw [← (quotient f g).isOpen_preimage, isOpen_sum_iff, isOpen_sum_iff]
  rfl

variable (f g)

/-- The open side containing the initial end. -/
def U : Set (Bridge f g) := {z | height z < 1}

/-- The open side containing the final end. -/
def V : Set (Bridge f g) := {z | 0 < height z}

theorem openU : IsOpen (U f g) := isOpen_lt height.continuous continuous_const
theorem openV : IsOpen (V f g) := isOpen_lt continuous_const height.continuous

theorem cover : U f g ∪ V f g = univ := by
  refine eq_univ_of_forall fun z ↦ ?_
  exact (lt_or_ge (height z) 1).imp_right (zero_lt_one.trans_le ·)

theorem left_mem (x : X) : left x ∈ U f g := (zero_lt_one : (0 : I) < 1)
theorem right_mem (y : Y) : right y ∈ V f g := (zero_lt_one : (0 : I) < 1)
theorem mid_mem (t : Ioo (0 : I) 1) (a : A) : mid t a ∈ U f g ∩ V f g :=
  ⟨t.property.2, t.property.1⟩

/-- Inclusion of the initial end into its open side. -/
def start : C(X, U f g) :=
  ⟨fun x ↦ ⟨left x, left_mem _ _ _⟩, (first f g).continuous.subtype_mk _⟩

/-- The half-open cylinder inside the initial side. -/
def partialTube : C(Iio (1 : I) × A, U f g) :=
  ⟨fun p ↦ ⟨line f g p.1 p.2, show height (line f g p.1 p.2) < 1 by
    rw [height_line]; exact p.1.property⟩, ((tube f g).continuous.comp
      (continuous_fst.subtypeVal.prodMk continuous_snd)).subtype_mk _⟩

/-- Parametrization of the initial side by the end and the half-open cylinder. -/
def onU : X ⊕ Iio (1 : I) × A → U f g :=
  Sum.elim (start f g) (partialTube f g)

theorem onU_quotient : IsQuotientMap (onU f g) := by
  refine ⟨.of_isOpen_preimage_iff_isOpen fun S ↦ ⟨?_, fun h ↦ h.preimage
    ((start f g).continuous.sumElim (partialTube f g).continuous)⟩, ?_⟩
  · intro h
    obtain ⟨hx, ht⟩ := isOpen_sum_iff.mp h
    suffices IsOpen ((↑) '' S : Set (Bridge f g)) by
      simpa only [preimage_image_eq _ Subtype.val_injective] using
        this.preimage (continuous_subtypeVal (p := (· ∈ U f g)))
    refine (isOpen_iff _).mpr ⟨?_, ?_, ?_⟩
    · convert hx using 1
      ext x
      exact Subtype.val_injective.mem_set_image (s := S) (a := start f g x)
    · have : last f g ⁻¹' ((↑) '' S) = ∅ := by
        apply eq_empty_of_forall_notMem
        rintro y ⟨z, -, he⟩
        have hm : height z.val < 1 := z.property
        rw [he, last_apply, height_right] at hm
        exact lt_irrefl _ hm
      rw [this]
      exact isOpen_empty
    · let e : Iio (1 : I) × A → I × A := Prod.map Subtype.val id
      have he : IsOpenMap e :=
        isOpen_Iio.isOpenMap_subtypeVal.prodMap IsOpenMap.id
      convert he _ ht using 1
      ext ⟨t, a⟩
      constructor
      · rintro ⟨z, hz, h⟩
        have ht : t < 1 := by
          have hm : height z.val < 1 := z.property
          rwa [h, tube_apply, height_line] at hm
        refine ⟨(⟨t, ht⟩, a), ?_, rfl⟩
        change onU f g (.inr (⟨t, ht⟩, a)) ∈ S
        rwa [show onU f g (.inr (⟨t, ht⟩, a)) = z from Subtype.ext h.symm]
      rintro ⟨p, hp, hp'⟩
      rw [← hp']
      exact ⟨partialTube f g p, hp, rfl⟩
  rintro ⟨z, hz⟩
  cases z with
  | left x => exact ⟨.inl x, rfl⟩
  | right y => exact (lt_irrefl (1 : I) hz).elim
  | mid t a =>
    exact ⟨.inr (⟨t.val, t.property.2⟩, a), Subtype.ext (line_mid _ _ _ _)⟩


/-- The open cylinder. -/
def inside : C(Ioo (0 : I) 1 × A, Bridge f g) :=
  ⟨fun p ↦ mid p.1 p.2, ((tube f g).continuous.comp
    (continuous_fst.subtypeVal.prodMk continuous_snd)).congr fun _ ↦ line_mid _ _ _ _⟩

theorem inside_open : IsOpenEmbedding (inside f g) := by
  refine .of_continuous_injective_isOpenMap (inside f g).continuous ?_ ?_
  · rintro ⟨t, a⟩ ⟨s, b⟩ h
    obtain ⟨rfl, rfl⟩ := mid.inj h
    rfl
  intro S hS
  refine (isOpen_iff _).mpr ⟨?_, ?_, ?_⟩
  · have h : first f g ⁻¹' (inside f g '' S) = ∅ := by
      exact eq_empty_of_forall_notMem fun _ ⟨_, _, h⟩ ↦ nomatch h
    rw [h]
    exact isOpen_empty
  · have h : last f g ⁻¹' (inside f g '' S) = ∅ := by
      exact eq_empty_of_forall_notMem fun _ ⟨_, _, h⟩ ↦ nomatch h
    rw [h]
    exact isOpen_empty
  let e : Ioo (0 : I) 1 × A → I × A := Prod.map Subtype.val id
  have he : IsOpenMap e := isOpen_Ioo.isOpenMap_subtypeVal.prodMap IsOpenMap.id
  convert he S hS using 1
  ext ⟨t, a⟩
  constructor
  · rintro ⟨⟨s, b⟩, hs, h⟩
    change mid s b = line f g t a at h
    obtain rfl : s.val = t := (congrArg height h).trans (height_line _ _)
    rw [line_mid] at h
    obtain rfl := (mid.inj h).2
    exact ⟨(s, b), hs, rfl⟩
  rintro ⟨⟨s, b⟩, hs, he⟩
  rw [← he]
  exact ⟨(s, b), hs, (line_mid f g s b).symm⟩

theorem inside_range : range (inside f g) = U f g ∩ V f g := by
  ext z
  constructor
  · rintro ⟨⟨t, a⟩, rfl⟩
    exact mid_mem f g t a
  rintro ⟨hu, hv⟩
  cases z with
  | left x => exact (lt_irrefl (0 : I) hv).elim
  | right y => exact (lt_irrefl (1 : I) hu).elim
  | mid t a => exact ⟨(t, a), rfl⟩

/-- Product coordinates throughout the overlap. -/
def overlap : Ioo (0 : I) 1 × A ≃ₜ ↥(U f g ∩ V f g) :=
  (inside_open f g).toIsEmbedding.toHomeomorph.trans (Homeomorph.setCongr (inside_range f g))

theorem overlap_apply (t : Ioo (0 : I) 1) (a : A) :
    (overlap f g (t, a)).val = mid t a := rfl

end TopologyByExample.CWOctagon.Bridge
