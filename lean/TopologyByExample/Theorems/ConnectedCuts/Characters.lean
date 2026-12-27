/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.PolishMoments

/-!
# A family of continuous characters that cannot be split

On the product of discrete coefficient rows every cofinite set of
nonzero-vector evaluations separates points. Nevertheless no two
complementary subfamilies can both separate points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Moment

/-- The character given by evaluating the series at a nonzero vector. -/
def character (i : Coordinate) : Series →+ Scalar where
  toFun b := evaluate b i.val
  map_zero' := congrFun (map_zero evaluate) _
  map_add' a b := congrFun (map_add evaluate a b) _

theorem character_continuous (i : Coordinate) : Continuous (character i) :=
  (continuous_apply i.val).comp continuous_evaluate

theorem character_apply (i : Coordinate) (b : Series) :
    character i b = (seriesEquiv b).val i := rfl

/-- Separation by the subfamily indexed by I. -/
def Distinguishes (I : Set Coordinate) : Prop :=
  ∀ ⦃a b : Series⦄, a ≠ b → ∃ i ∈ I, character i a ≠ character i b

theorem cofinite_distinguishes {I : Set Coordinate} (h : Iᶜ.Finite) :
    Distinguishes I := by
  intro a b hn
  by_contra! he
  have hs : support (seriesEquiv (a - b)).val ⊆ Iᶜ := by
    intro i hi hm
    apply hi
    change character i (a - b) = 0
    rw [map_sub, he i hm, sub_self]
  have hz := space_finFree (seriesEquiv (a - b)).property (h.subset hs)
  apply hn
  apply sub_eq_zero.mp
  apply seriesEquiv.injective
  rw [map_zero]
  exact Subtype.ext hz

theorem not_split (I : Set Coordinate) : ¬ (Distinguishes I ∧ Distinguishes Iᶜ) := by
  classical
  rintro ⟨h, h'⟩
  obtain ⟨f, hf, hn, c, hc⟩ := monochromatic (fun i ↦ decide (i ∈ I))
  obtain ⟨b, he⟩ := seriesEquiv.surjective ⟨f, hf⟩
  have he' : (seriesEquiv b).val = f := congrArg Subtype.val he
  have hb : b ≠ 0 := fun e ↦ hn (by rw [← he', e, map_zero]; rfl)
  obtain ⟨i, hi, hi'⟩ := h hb
  obtain ⟨j, hj, hj'⟩ := h' hb
  rw [map_zero, character_apply, he'] at hi' hj'
  have hi'' := hc i hi'
  have hj'' := hc j hj'
  simp only [hi, decide_true] at hi''
  simp only [show j ∉ I from hj, decide_false] at hj''
  exact (by decide : true ≠ false) (hi''.trans hj''.symm)

/-- A Polish group with a countable family of continuous binary characters
separating points after any finite deletion, without a separating split. -/
theorem character_example :
    PolishSpace Series ∧ IsTopologicalAddGroup Series ∧ Countable Coordinate ∧
    (∀ i, Continuous (character i)) ∧
    (∀ I : Set Coordinate, Iᶜ.Finite → Distinguishes I) ∧
    ∀ I : Set Coordinate, ¬ (Distinguishes I ∧ Distinguishes Iᶜ) :=
  ⟨series_polish, series_group, inferInstance, character_continuous,
    fun _ h ↦ cofinite_distinguishes h, not_split⟩

end Moment

end TopologyByExample.ConnectedCuts.Boolean
