/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Analysis.Real.Cardinality

/-!
# Uncountable chains obstruct countable dimension

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- A zero-dimensional piece of a T₀ space contains no two distinct comparable points. -/
theorem not_countableDimensional_of_spec_chain {X I : Type*}
    [TopologicalSpace X] [T0Space X] [LinearOrder I] [Uncountable I]
    (f : I → X) (hf : Function.Injective f) (hm : ∀ i j, i ≤ j → SpecLE (f i) (f j)) :
    ¬ CountableDimensionalSpace X := by
  intro h
  obtain ⟨Z, hc, hz⟩ := h.out
  have hmem (i) : ∃ n, f i ∈ Z n := mem_iUnion.mp (hc.symm ▸ mem_univ _)
  choose n hn using hmem
  have eq (i j : I) (hij : i ≤ j) (he : n i = n j) : i = j := by
    have : ZeroDimensionalSpace (Z (n j)) := hz _
    let x : Z (n j) := ⟨f i, he ▸ hn i⟩
    let y : Z (n j) := ⟨f j, hn j⟩
    have hs : y ⤳ x :=
      IsInducing.subtypeVal.specializes_iff.mp (specLE_iff_specializes.mp (hm i j hij))
    exact hf (congrArg Subtype.val hs.eq.symm)
  have hi : Function.Injective n := by
    intro i j he
    rcases le_total i j with h | h
    · exact eq i j h he
    exact (eq j i h he.symm).symm
  exact not_countable hi.countable

/-- Lower rational cuts, coded by natural numbers, form an uncountable inclusion chain. -/
theorem real_cuts_nat :
    ∃ c : ℝ → Set ℕ, Function.Injective c ∧ Monotone c := by
  obtain ⟨f, hf⟩ := exists_surjective_nat ℚ
  let c := fun x : ℝ ↦ {n | (f n : ℝ) < x}
  have neg (x y : ℝ) (hxy : x < y) : c x ≠ c y := by
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hxy
    obtain ⟨n, rfl⟩ := hf q
    intro he
    have : n ∈ c x := he.symm ▸ (show n ∈ c y from hq')
    exact hq.not_gt this
  exact ⟨c, fun x y h ↦ le_antisymm (le_of_not_gt fun k ↦ neg _ _ k h.symm)
    (le_of_not_gt fun k ↦ neg _ _ k h), fun _ _ h _ hn ↦ lt_of_lt_of_le hn h⟩

namespace PowerNatScottSpace

/-- The Scott power set has an uncountable specialization chain. -/
theorem not_countableDimensional : ¬ CountableDimensionalSpace PowerNatScottSpace := by
  obtain ⟨c, hc, hm⟩ := real_cuts_nat
  exact not_countableDimensional_of_spec_chain (fun x ↦ (⟨c x⟩ : PowerNatScottSpace))
    (fun _ _ h ↦ hc (congrArg val h)) (fun _ _ h ↦ specLE_iff.mpr (hm h))

/-- No finite set of required members singles out a subset of the naturals. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint PowerNatScottSpace := by
  rintro ⟨A, ho⟩
  obtain ⟨F, _, h⟩ := ho A rfl
  have he : (⟨F⟩ : PowerNatScottSpace) = ⟨univ⟩ :=
    (show (⟨F⟩ : PowerNatScottSpace) = A from h _ (Subset.refl _)).trans
      (show A = (⟨univ⟩ : PowerNatScottSpace) from Eq.symm (h _ (subset_univ _)))
  have heq : (F : Set ℕ) = univ := congrArg val he
  exact Set.infinite_univ (α := ℕ) (heq ▸ F.finite_toSet)

end PowerNatScottSpace
end TopologyByExample
