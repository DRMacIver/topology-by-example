/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderRealizationFaceIso
public import TopologyByExample.Theorems.OrderRealizationLowerLift
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Order.Group.End
import Mathlib.Order.Interval.Set.OrderIso

/-!
# The order of orbits of faces

Take a subgroup of the automorphism group of a finite order. Orbit
projection on its original vertices need not uniquely lift a chain
once the largest vertex is fixed. On passing to the order of nonempty
faces it does. Two vertices in one orbit have equal numbers of
predecessors, so a face contains at most one vertex in each orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.McCord.Realization.Face

variable {P : Type*} [PartialOrder P]

@[simp] theorem relabel_one (A : Face P) : relabel 1 A = A := relabel_refl _

theorem relabel_mul (g h : P ≃o P) (A : Face P) :
    relabel (g * h) A = relabel g (relabel h A) :=
  relabel_trans h g A

/-- The principal lower set of a face orbit, represented before quotienting. -/
def hull (G : Subgroup (P ≃o P)) (A : Face P) : Set (Face P) :=
  {B | ∃ g ∈ G, B ≤ relabel g A}

/-- A face orbit is specified by the lower set of all subfaces of its translates. -/
@[ext] structure Orbit (G : Subgroup (P ≃o P)) where
  /-- All subfaces of faces belonging to the orbit. -/
  ideal : Set (Face P)
  exists_eq : ∃ A, hull G A = ideal

namespace Orbit

variable (G : Subgroup (P ≃o P))

instance : PartialOrder (Orbit G) := PartialOrder.lift ideal fun _ _ ↦ Orbit.ext

open Classical in
instance [Fintype P] : Fintype (Orbit G) := Fintype.ofInjective ideal fun _ _ ↦ Orbit.ext

/-- Orbit projection is monotone. -/
def π : Face P →o Orbit G where
  toFun A := ⟨hull G A, A, rfl⟩
  monotone' := by
    intro A B h C hc
    obtain ⟨g, hg, he⟩ := hc
    exact ⟨g, hg, he.trans ((iso g).monotone h)⟩

theorem onto : Function.Surjective (π G) := by
  rintro ⟨s, A, rfl⟩
  exact ⟨A, rfl⟩

theorem le_iff (A B : Face P) : π G A ≤ π G B ↔ ∃ g ∈ G, A ≤ relabel g B := by
  constructor
  · exact fun h ↦ h (show A ∈ hull G A from ⟨1, G.one_mem, by simp⟩)
  · rintro ⟨g, hg, h⟩ C ⟨u, hu, hc⟩
    refine ⟨u * g, G.mul_mem hu hg, ?_⟩
    rw [relabel_mul]
    exact hc.trans ((iso u).monotone h)

theorem π_relabel {g : P ≃o P} (hg : g ∈ G) (A : Face P) : π G (relabel g A) = π G A := by
  refine le_antisymm ((le_iff G _ _).mpr ⟨g, hg, le_rfl⟩)
    ((le_iff G _ _).mpr ⟨g⁻¹, G.inv_mem hg, ?_⟩)
  rw [← relabel_mul, inv_mul_cancel, relabel_one]

variable [Finite P]

theorem eq_iff (A B : Face P) : π G A = π G B ↔ ∃ g ∈ G, A = relabel g B := by
  constructor
  · intro h
    obtain ⟨g, hg, hab⟩ := (le_iff G _ _).mp h.le
    obtain ⟨u, _, hba⟩ := (le_iff G _ _).mp h.ge
    refine ⟨g, hg, Face.ext (Set.eq_of_subset_of_ncard_le (Face.le_iff.mp hab) ?_)⟩
    change (g '' B.vertices).ncard ≤ _
    have h' := Set.ncard_le_ncard (Face.le_iff.mp hba)
    change B.vertices.ncard ≤ (u '' A.vertices).ncard at h'
    rw [Set.ncard_image_of_injective _ u.injective] at h'
    rwa [Set.ncard_image_of_injective _ g.injective]
  · rintro ⟨g, hg, rfl⟩
    exact π_relabel G hg _

private theorem rigid (g : P ≃o P) (B : Face P) {i : P} (hi : i ∈ B.vertices)
    (hj : g i ∈ B.vertices) : g i = i := by
  have he : (Iic (g i)).ncard = (Iic i).ncard := by
    rw [← g.image_Iic, Set.ncard_image_of_injective _ g.injective]
  by_contra hn
  rcases B.comparable hj hi with h | h
  · exact he.not_lt (Set.ncard_lt_ncard (Set.Iic_ssubset_Iic.mpr (h.lt_of_ne hn)))
  · exact he.symm.not_lt (Set.ncard_lt_ncard
      (Set.Iic_ssubset_Iic.mpr (h.lt_of_ne (Ne.symm hn))))

/-- No two subfaces of the same face can represent the same orbit. -/
theorem inj {A B C : Face P} (ha : A ≤ C) (hb : B ≤ C) (he : π G A = π G B) : A = B := by
  obtain ⟨g, -, rfl⟩ := (eq_iff G _ _).mp he
  have e (i) (hi : i ∈ B.vertices) : g i = i :=
    rigid g C (Face.le_iff.mp hb hi) (Face.le_iff.mp ha ((mem_relabel g B i).mpr hi))
  apply Face.ext
  ext i
  constructor
  · rintro ⟨j, hj, rfl⟩
    rwa [e j hj]
  · intro hi
    exact ⟨i, hi, e i hi⟩

/-- A subface orbit lifts uniquely to any representative of a containing orbit. -/
theorem lowerLifts : LowerLifts (π G) := by
  intro B q hq
  obtain ⟨A, rfl⟩ := onto G q
  obtain ⟨g, hg, h⟩ := (le_iff G _ _).mp hq
  have h' : relabel g⁻¹ A ≤ B := by
    have he : relabel g⁻¹ A ≤ relabel g⁻¹ (relabel g B) := (iso g⁻¹).monotone h
    rwa [← relabel_mul, inv_mul_cancel, relabel_one] at he
  have hπ := π_relabel G (G.inv_mem hg) A
  exact ⟨_, ⟨h', hπ⟩, fun _ hw ↦ inj G hw.1 h' (hw.2.trans hπ.symm)⟩

end Orbit

end TopologyByExample.McCord.Realization.Face
