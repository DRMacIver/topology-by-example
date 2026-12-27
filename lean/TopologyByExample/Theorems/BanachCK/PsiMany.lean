/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.PsiFamilies
import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Analysis.Real.Cardinality

/-!
# Large families of pairwise non-isomorphic continuous function spaces

At any infinite cardinal κ at most the continuum with two to the power κ
strictly larger than the continuum, choose as many function spaces as
there are subsets of κ, all from compactified Ψ-spaces at size κ. In a
suitable well-order none of them is a quotient of an earlier one. In
particular, at κ equal to the continuum this works in ZFC.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set
open Cardinal hiding univ

namespace TopologyByExample

/-- Choose along a well-order, avoiding a uniformly small set of forbidden
successors of each previous choice. This permits singular cardinals. -/
theorem SetTheory.exists_avoiding_successors {X I : Type} [LinearOrder I] [WellFoundedLT I]
    {μ : Cardinal.{0}} (hu : ℵ₀ ≤ μ) (hμ : μ < #X) (hi : ∀ i : I, #(Iio i) < #X)
    (bad : X → Set X) (hb : ∀ x, #(bad x) ≤ μ) :
    ∃ f : I → X, ∀ i j : I, i < j → f j ∉ bad (f i) := by
  classical
  have next (j : I) (g : Iio j → X) : ∃ x, ∀ i : Iio j, x ∉ bad (g i) := by
    have h : #(⋃ i, bad (g i)) < #X :=
      (mk_iUnion_le _).trans_lt (Cardinal.mul_lt_of_lt (hu.trans hμ.le) (hi j)
        ((ciSup_le' fun i ↦ hb (g i)).trans_lt hμ))
    by_contra! hn
    have h' : (⋃ i, bad (g i)) = univ := eq_univ_of_forall fun x ↦ mem_iUnion.mpr (hn x)
    rw [h', mk_univ] at h
    exact lt_irrefl _ h
  choose step hstep using next
  let f : I → X := wellFounded_lt.fix fun j old ↦ step j (fun i ↦ old i.val i.property)
  have h (j : I) : f j = step j (fun i ↦ f i.val) := wellFounded_lt.fix_eq _ j
  refine ⟨f, fun i j hij ↦ ?_⟩
  rw [h j]
  exact hstep j (fun k ↦ f k.val) ⟨i, hij⟩

namespace PsiSpace

variable {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (hc : κ ≤ 𝔠) (hp : 𝔠 < 2 ^ κ)

include hκ hc hp in
/-- At size κ choose a well-ordered family in which a bounded linear
surjection cannot map an earlier space onto a later space. -/
theorem exists_no_surjective_later {I : Type} [LinearOrder I] [WellFoundedLT I]
    (hi : ∀ i : I, #(Iio i) < 2 ^ κ) :
    ∃ A : I → Set (Set ℕ), (∀ i, CardinalCharacteristics.IsAlmostDisjointFamily (A i)) ∧
      (∀ i, #(A i) = κ) ∧ ∀ i j : I, i < j →
        ∀ T : C(OnePoint (PsiSpace (A i)), ℝ) →L[ℝ] C(OnePoint (PsiSpace (A j)), ℝ),
          ¬ Function.Surjective T := by
  obtain ⟨D, hd, B, hb, hs, hm⟩ := exists_ad_subfamilies hκ hc
  let bad (x : Set κ.out) : Set (Set κ.out) :=
    {y | ∃ T : C(OnePoint (PsiSpace (B x)), ℝ) →L[ℝ] C(OnePoint (PsiSpace (B y)), ℝ),
      Function.Surjective T}
  have hbad (x : Set κ.out) : #(bad x) ≤ 𝔠 :=
    mk_le_continuum_of_surjective_onePoint hd (hd.of_subset (hs x))
      (fun y : bad x ↦ hs y.val) (hb.comp Subtype.val_injective) (fun y ↦ y.property)
  have he : #(Set κ.out) = 2 ^ κ := by rw [mk_set, mk_out]
  obtain ⟨f, hf⟩ := SetTheory.exists_avoiding_successors aleph0_le_continuum
    (hp.trans_eq he.symm) (fun i ↦ (hi i).trans_eq he.symm) bad hbad
  exact ⟨B ∘ f, fun i ↦ hd.of_subset (hs (f i)), fun i ↦ hm (f i),
    fun i j hij T ht ↦ hf i j hij ⟨T, ht⟩⟩

include hκ hc hp in
/-- Any set of size two to the power κ indexes pairwise non-isomorphic
function spaces of compactified almost disjoint families of size κ. -/
theorem exists_pairwise_nonisomorphic {I : Type} (hI : #I = 2 ^ κ) :
    ∃ A : I → Set (Set ℕ), (∀ i, CardinalCharacteristics.IsAlmostDisjointFamily (A i)) ∧
      (∀ i, #(A i) = κ) ∧ Pairwise fun i j ↦
        ¬ Nonempty (C(OnePoint (PsiSpace (A i)), ℝ) ≃L[ℝ] C(OnePoint (PsiSpace (A j)), ℝ)) := by
  obtain ⟨_, _, ho⟩ := exists_ord_eq_type_lt I
  have hi (i : I) : #(Iio i) < 2 ^ κ := (mk_Iio_lt i ho).trans_eq hI
  obtain ⟨A, ha, hm, hs⟩ := exists_no_surjective_later hκ hc hp hi
  refine ⟨A, ha, hm, fun i j hij ↦ ?_⟩
  rintro ⟨e⟩
  rcases hij.lt_or_gt with h | h
  · exact hs i j h e.toContinuousLinearMap e.surjective
  exact hs j i h e.symm.toContinuousLinearMap e.symm.surjective

/-- In ZFC, two to the continuum many pairwise non-isomorphic examples
at the continuum. -/
theorem exists_pairwise_nonisomorphic_continuum :
    ∃ A : Set ℝ → Set (Set ℕ), (∀ i, CardinalCharacteristics.IsAlmostDisjointFamily (A i)) ∧
      (∀ i, #(A i) = 𝔠) ∧ Pairwise fun i j ↦
        ¬ Nonempty (C(OnePoint (PsiSpace (A i)), ℝ) ≃L[ℝ] C(OnePoint (PsiSpace (A j)), ℝ)) := by
  exact exists_pairwise_nonisomorphic aleph0_le_continuum le_rfl
    (Cardinal.cantor 𝔠) (by rw [mk_set, mk_real])

end PsiSpace

end TopologyByExample
