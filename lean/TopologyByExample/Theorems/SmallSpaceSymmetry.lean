/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Symmetry of spaces with at most three points

A homeomorphism of a space with at most three points that fixes a point and is not the identity
exchanges the other two. A door space with a focal point contracts to each of its points while
fixing that point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.SmallSpaces

universe u

variable {X : Type u} [TopologicalSpace X]

/-- With at most three points, nontrivial point stabilizers force homogeneity. -/
theorem homogeneous_of_stabilizers (hc : ¬ 4 ≤ #X)
    (h : ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) :
    HomogeneousSpace X := by
  classical
  refine ⟨fun x y ↦ ?_⟩
  have cover (a b c d : X) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : d = a ∨ d = b ∨ d = c := by
    by_contra! hd
    apply hc
    have hi : Function.Injective ![a, b, c, d] := by
      intro i j hij
      fin_cases i <;> fin_cases j <;> simp_all
    simpa using mk_le_of_injective (α := ULift.{u} (Fin 4)) (f := ![a, b, c, d] ∘ ULift.down)
      (hi.comp ULift.down_injective)
  have move (a : X) : ∃ (e : X ≃ₜ X) (w : X), e a = a ∧ e w ≠ w ∧ w ≠ a ∧ e w ≠ a := by
    obtain ⟨e, ha, he⟩ := h a
    obtain ⟨w, hw⟩ : ∃ w, e w ≠ w := by
      by_contra! hw
      exact he (Homeomorph.ext hw)
    have hwa : w ≠ a := fun hh ↦ hw (hh ▸ ha)
    exact ⟨e, w, ha, hw, hwa, fun hh ↦ hwa (e.injective (hh.trans ha.symm))⟩
  by_cases hxy : x = y
  · exact ⟨Homeomorph.refl X, hxy⟩
  obtain ⟨z, hzx, hzy⟩ : ∃ z, z ≠ x ∧ z ≠ y := by
    obtain ⟨e, w, -, hw, hwx, hex⟩ := move x
    by_cases hh : w = y
    · exact ⟨e w, hex, hh ▸ hw⟩
    · exact ⟨w, hwx, hh⟩
  obtain ⟨e, w, hz, hw, hwz, hez⟩ := move z
  have c (d : X) := cover z w (e w) d hwz.symm hez.symm hw.symm
  rcases c x with h1 | h1 | h1
  · exact absurd h1.symm hzx
  · rcases c y with h2 | h2 | h2
    · exact absurd h2.symm hzy
    · exact absurd (h1.trans h2.symm) hxy
    · exact ⟨e, by rw [h1, h2]⟩
  · rcases c y with h2 | h2 | h2
    · exact absurd h2.symm hzy
    · exact ⟨e.symm, by rw [h1, h2, e.symm_apply_apply]⟩
    · exact absurd (h1.trans h2.symm) hxy

/-- A door space with a focal point contracts to each of its points, relative to that point. -/
theorem pointedContractions [hd : DoorSpace X] [hf : HasFocalPoint X]
    (x : X) : (ContinuousMap.id X).HomotopicRel (ContinuousMap.const X x) {x} := by
  classical
  obtain ⟨p, hp⟩ := hf.out
  have hU {U : Set X} (hU : IsOpen U) (h : p ∈ U) : U = Set.univ :=
    eq_univ_of_forall fun y ↦ (hp y).mem_open hU h
  have hx : IsOpen {x} ∨ x = p := by
    refine (hd.out {x}).imp id fun h ↦ ?_
    exact ((hp x).mem_closed h rfl).symm
  let F : unitInterval × X → X := fun q ↦
    if q.2 = x then x else if (q.1 : ℝ) < 1 / 2 then q.2 else if (q.1 : ℝ) = 1 / 2 then p else x
  have hF : Continuous F := by
    refine continuous_def.mpr fun U ho ↦ ?_
    by_cases hpU : p ∈ U
    · rw [hU ho hpU]; exact isOpen_univ
    have h1 : IsOpen {q : unitInterval × X | (q.1 : ℝ) < 1 / 2 ∧ q.2 ∈ U} :=
      (isOpen_lt (continuous_subtypeVal.comp continuous_fst) continuous_const).inter
        (ho.preimage continuous_snd)
    by_cases hxU : x ∈ U
    · have hxo : IsOpen {x} := hx.resolve_right fun h ↦ hpU (h ▸ hxU)
      have h2 : IsOpen {q : unitInterval × X | 1 / 2 < (q.1 : ℝ)} :=
        isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_fst)
      convert (h1.union h2).union (hxo.preimage (continuous_snd (X := unitInterval))) using 1
      ext ⟨t, y⟩
      simp only [F, mem_preimage, mem_union, mem_ofPred_eq, mem_singleton_iff]
      rcases lt_trichotomy (t : ℝ) (1 / 2) with h | h | h <;> by_cases hy : y = x <;>
        simp_all [not_lt.mpr, ne_of_gt, le_of_lt]
    · convert h1 using 1
      ext ⟨t, y⟩
      simp only [F, mem_preimage, mem_ofPred_eq]
      rcases lt_trichotomy (t : ℝ) (1 / 2) with h | h | h <;> by_cases hy : y = x <;>
        simp_all [not_lt.mpr, ne_of_gt, le_of_lt]
  refine ⟨⟨⟨⟨F, hF⟩, fun y ↦ ?_, fun y ↦ ?_⟩, fun t y hy ↦ ?_⟩⟩
  · by_cases hy : y = x <;> simp [F, hy]
  · by_cases hy : y = x <;> norm_num [F, hy]
  · rw [mem_singleton_iff.mp hy]; simp [F]
end TopologyByExample.SmallSpaces
