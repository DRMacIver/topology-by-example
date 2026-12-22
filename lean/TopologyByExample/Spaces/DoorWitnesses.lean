/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DoorSymmetry
public import TopologyByExample.Operators.GapTransfers
public import TopologyByExample.Spaces.DeterminedClassWitnesses
public import TopologyByExample.Theorems.ParticularPointTopologies
public import TopologyByExample.Theorems.ExcludedPointTopologies

/-!
# Small door spaces with a trivial point stabiliser

The sums of a point with the particular point topology and with the excluded point topology on
three points have a homeomorphism group of order two. An ordinary point is fixed by the identity
only.

Sums with large discrete spaces give almost discrete spaces above a measurable cardinal.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.DoorSpace

/-- If the points other than `x` are of different kinds, then the identity is the only
homeomorphism fixing `x`. -/
theorem eq_refl_of_kinds {X : Type*} [TopologicalSpace X] {x : X}
    (h : ∀ y z, y ≠ x → z ≠ x → SameKind y z → y = z) (e : X ≃ₜ X) (he : e x = x) :
    e = Homeomorph.refl X := by
  refine Homeomorph.ext fun y ↦ ?_
  by_cases hy : y = x
  · rw [hy, he]; rfl
  · exact (h y (e y) hy (fun h ↦ hy (e.injective (h.trans he.symm))) (sameKind_apply e y)).symm

private theorem isOpen_inl {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {x : X} :
    IsOpen ({.inl x} : Set (X ⊕ Y)) ↔ IsOpen ({x} : Set X) := by
  rw [(IsOpenEmbedding.inl (X := X) (Y := Y)).isOpen_iff_image_isOpen, image_singleton]

private theorem isClosed_inl {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {x : X} :
    IsClosed ({.inl x} : Set (X ⊕ Y)) ↔ IsClosed ({x} : Set X) := by
  rw [(IsClosedEmbedding.inl (X := X) (Y := Y)).isClosed_iff_image_isClosed, image_singleton]

private theorem isClopen_inr {X : Type*} [TopologicalSpace X] (u : Unit) :
    IsClopen ({.inr u} : Set (X ⊕ Unit)) := by
  rw [← image_singleton]
  exact ⟨IsClosedEmbedding.inr.isClosedMap _ (isClosed_discrete _),
    isOpenMap_inr _ (isOpen_discrete _)⟩

/-- Suppose that a space `X` consists of two points of one kind and a point whose singleton is
neither open and closed nor of that kind. Then the sum with a point has a trivial stabiliser. -/
private theorem trivial_stabilizer {X : Type*} [TopologicalSpace X] {p a b : X}
    (hX : ∀ x, x = p ∨ x = a ∨ x = b) (hk : ¬ SameKind p b) (hp : ¬ IsClopen ({p} : Set X))
    (hb : ¬ IsClopen ({b} : Set X)) :
    ¬ ∀ z : X ⊕ Unit, ∃ e : (X ⊕ Unit) ≃ₜ (X ⊕ Unit), e z = z ∧ e ≠ Homeomorph.refl _ := by
  intro h
  obtain ⟨e, he, hne⟩ := h (.inl a)
  have hc (x : X) (hx : ¬ IsClopen ({x} : Set X)) (u : Unit) :
      ¬ SameKind (.inl x : X ⊕ Unit) (.inr u) := fun hs ↦
    hx ⟨isClosed_inl.mp (hs.2.mpr (isClopen_inr u).1), isOpen_inl.mp (hs.1.mpr (isClopen_inr u).2)⟩
  have hk' : ¬ SameKind (.inl p : X ⊕ Unit) (.inl b) := fun hs ↦
    hk ⟨isOpen_inl.symm.trans (hs.1.trans isOpen_inl),
      isClosed_inl.symm.trans (hs.2.trans isClosed_inl)⟩
  refine hne (eq_refl_of_kinds (fun y z hy hz hs ↦ ?_) e he)
  rcases y with y | ⟨⟩ <;> rcases z with z | ⟨⟩
  · rcases hX y with rfl | rfl | rfl <;> rcases hX z with rfl | rfl | rfl
    all_goals first
      | rfl | exact (hy rfl).elim | exact (hz rfl).elim | exact (hk' hs).elim
      | exact (hk' hs.symm).elim
  · rcases hX y with rfl | rfl | rfl
    exacts [(hc _ hp _ hs).elim, (hy rfl).elim, (hc _ hb _ hs).elim]
  · rcases hX z with rfl | rfl | rfl
    exacts [(hc _ hp _ hs.symm).elim, (hz rfl).elim, (hc _ hb _ hs.symm).elim]
  · rfl

/-- In the sum of a point and the particular point topology on three points, an ordinary point is
fixed by the identity only. -/
theorem particular_sum_trivial_stabilizer :
    ¬ ∀ z : ClosedExtension Bool ⊕ Unit, ∃ e : (ClosedExtension Bool ⊕ Unit) ≃ₜ _,
      e z = z ∧ e ≠ Homeomorph.refl _ := by
  have ho : IsOpen ({.point} : Set (ClosedExtension Bool)) :=
    (ClosedExtension.isOpen_iff_of_point_mem rfl).mpr (isOpen_discrete _)
  have hb : ¬ IsOpen ({.some true} : Set (ClosedExtension Bool)) := fun h ↦
    ClosedExtension.point_ne_some true ((ClosedExtension.isOpen_iff.mp h).2 ⟨_, rfl⟩)
  refine trivial_stabilizer (p := .point) (a := .some false) (b := .some true) (fun x ↦ ?_)
    (fun h ↦ hb (h.1.mp ho)) (fun h ↦ ?_) fun h ↦ hb h.2
  · cases x with
    | point => exact .inl rfl
    | coe x => cases x; exacts [.inr (.inl rfl), .inr (.inr rfl)]
  · exact (ClosedExtension.isOpen_iff.mp h.1.isOpen_compl).2
      ⟨.some true, ClosedExtension.some_ne_point true⟩ rfl

/-- In the sum of a point and the excluded point topology on three points, an ordinary point is
fixed by the identity only. -/
theorem excluded_sum_trivial_stabilizer :
    ¬ ∀ z : OpenExtension Bool ⊕ Unit, ∃ e : (OpenExtension Bool ⊕ Unit) ≃ₜ _,
      e z = z ∧ e ≠ Homeomorph.refl _ := by
  have key {s : Set (OpenExtension Bool)} (h : IsOpen s) (hp : .point ∈ s) : s = univ :=
    (OpenExtension.isOpen_iff.mp h).2 hp
  have ho : IsOpen ({.some true} : Set (OpenExtension Bool)) :=
    OpenExtension.isOpen_iff.mpr ⟨isOpen_discrete _, fun h ↦ (OpenExtension.point_ne_some _ h).elim⟩
  have hp : ¬ IsOpen ({.point} : Set (OpenExtension Bool)) := fun h ↦
    OpenExtension.some_ne_point true ((key h rfl).ge (mem_univ (OpenExtension.some true)))
  refine trivial_stabilizer (p := .point) (a := .some false) (b := .some true) (fun x ↦ ?_)
    (fun h ↦ hp (h.1.mpr ho)) (fun h ↦ hp h.2) fun h ↦ ?_
  · cases x with
    | point => exact .inl rfl
    | coe x => cases x; exacts [.inr (.inl rfl), .inr (.inr rfl)]
  · exact (key h.1.isOpen_compl (OpenExtension.point_ne_some true)).ge
      (mem_univ (OpenExtension.some true)) rfl

end TopologyByExample.DoorSpace

namespace TopologyByExample.BelowMeasurable

open TopologicalSpace

/-- If a measurable cardinal exists, the sum of an almost discrete space with a sufficiently large
discrete space is almost discrete and above the measurable cardinal. It is metrizable or locally
finite if the given space is. -/
theorem exists_almostDiscrete (h : ∃ A : Type, MeasurableSize A) (Y : Type)
    [TopologicalSpace Y] [AlmostDiscreteSpace Y] :
    ∃ A : Type, AlmostDiscreteSpace (Y ⊕ WithTopology A ⊥) ∧
      ¬ BelowMeasurable (Y ⊕ WithTopology A ⊥) ∧
      (MetrizableSpace Y → MetrizableSpace (Y ⊕ WithTopology A ⊥)) ∧
      (LocallyFiniteSpace Y → LocallyFiniteSpace (Y ⊕ WithTopology A ⊥)) := by
  obtain ⟨A, hA⟩ := h
  refine ⟨A, GapTransfers.almostDiscreteSpace_sum_of_left, fun hb ↦ hA.not_below ?_,
    fun _ ↦ inferInstance, fun hY ↦ ⟨?_⟩⟩
  · refine of_injective (f := fun a ↦ (.inr ((WithTopology.equiv A ⊥).symm a) :
      Y ⊕ WithTopology A ⊥)) (Sum.inr_injective.comp (WithTopology.equiv A ⊥).symm.injective) hb
  · rintro (y | a)
    · obtain ⟨s, hs, hf⟩ := hY.out y
      exact ⟨Sum.inl '' s, isOpenMap_inl.image_mem_nhds hs, hf.image _⟩
    · exact ⟨Sum.inr '' {a}, isOpenMap_inr.image_mem_nhds ((isOpen_discrete {a}).mem_nhds rfl),
        (finite_singleton a).image _⟩

end TopologyByExample.BelowMeasurable
