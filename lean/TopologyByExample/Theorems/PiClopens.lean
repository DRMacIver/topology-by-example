/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteProperties
public import Mathlib.Analysis.Real.Cardinality

/-!
# Separating fibres by clopen sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem split_fibres [StronglyZeroDimensionalSpace X] (f : C(X, ℝ)) {x y : X}
    (h : f x ≠ f y) : ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ y ∈ Uᶜ := by
  have hz (a : X) : ZeroSets.IsZeroSet {z | f z = f a} :=
    ⟨fun z ↦ f z - f a, f.continuous.sub continuous_const, by ext; simp [sub_eq_zero]⟩
  obtain ⟨U, hu, hx, hy⟩ := StronglyZeroDimensionalSpace.out _ _ (hz x) (hz y)
    (disjoint_left.mpr fun _ ha hb ↦ h (Eq.trans (Eq.symm ha) hb))
  exact ⟨U, hu, hx rfl, hy rfl⟩

/-- Clopen separation of fibres gives total separation. -/
theorem totallySeparated_of_functional_strong [FunctionallyHausdorffSpace X]
    [StronglyZeroDimensionalSpace X] : TotallySeparatedSpace X := by
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  intro x y h
  obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp inferInstance x y h
  exact split_fibres f hf

/-- All real functions are constant if clopens are trivial and separate disjoint zero sets. -/
theorem stronglyConnected_of_strong_zero [PreconnectedSpace X]
    [StronglyZeroDimensionalSpace X] : StronglyConnectedSpace X := by
  refine ⟨fun f x y ↦ ?_⟩
  by_contra h
  obtain ⟨U, hu, hx, hy⟩ := split_fibres f h
  exact hy ((hu.eq_univ ⟨x, hx⟩).symm ▸ mem_univ y)

/-- Disjoint point closures in an ultranormal space give a nontrivial clopen. -/
theorem ultraconnected_of_ultranormal [PreconnectedSpace X] [UltranormalSpace X] :
    UltraconnectedSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra h
  obtain ⟨U, hu, hx, hy⟩ := UltranormalSpace.out _ _ isClosed_closure isClosed_closure
    (Set.disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp h))
  have he := hu.eq_univ ⟨x, hx (subset_closure rfl)⟩
  exact hy (subset_closure (mem_singleton y)) (he.symm ▸ mem_univ y)

/-- A missing ratio gives a clopen separator of disjoint zero sets. -/
theorem strong_zero_of_small (h : #X < 𝔠) : StronglyZeroDimensionalSpace X := by
  refine ⟨fun A B ⟨f, hf, hA⟩ ⟨g, hg, hB⟩ hd ↦ ?_⟩
  subst A B
  obtain ⟨t, ht, hm⟩ : ∃ t ∈ Ioo (0 : ℝ) 1, t ∉ range (fun x ↦ |f x| / |g x|) := by
    by_contra! hn
    choose u hu using fun t : Ioo (0 : ℝ) 1 ↦ hn t t.property
    have hi : Function.Injective u := fun a b e ↦ Subtype.ext
      ((hu a).symm.trans ((congrArg (fun x ↦ |f x| / |g x|) e).trans (hu b)))
    have hl := lift_mk_le_lift_mk_of_injective hi
    rw [mk_Ioo_real zero_lt_one, lift_continuum, lift_uzero] at hl
    exact h.not_ge hl
  have ne (x : X) : |f x| ≠ t * |g x| := by
    intro he
    by_cases hz : g x = 0
    · exact disjoint_left.mp hd (show x ∈ f ⁻¹' {0} from by simpa [hz] using he) hz
    exact hm ⟨x, (div_eq_iff (abs_ne_zero.mpr hz)).mpr he⟩
  refine ⟨{x | |f x| < t * |g x|}, ⟨?_, isOpen_lt hf.abs (continuous_const.mul hg.abs)⟩, ?_, ?_⟩
  · have he : {x | |f x| < t * |g x|} = {x | |f x| ≤ t * |g x|} := by
      ext x
      simp only [mem_ofPred_eq]
      exact ⟨le_of_lt, fun hle ↦ lt_of_le_of_ne hle (ne x)⟩
    rw [he]
    exact isClosed_le hf.abs (continuous_const.mul hg.abs)
  · intro x hx
    exact lt_of_le_of_ne (by rw [show f x = 0 from hx, abs_zero]
                             exact mul_nonneg ht.1.le (abs_nonneg _)) (ne x)
  · intro x hx
    change ¬ |f x| < t * |g x|
    rw [show g x = 0 from hx, abs_zero, mul_zero]
    exact not_lt.mpr (abs_nonneg _)

end TopologyByExample
