/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.PsiDiagonal
public import TopologyByExample.Theorems.BanachCK.PowerObstruction

/-!
# Distinguishing every finite power of a function space

For uncountable Luzin families on pairs, the diagonal result for operators
prevents a surjection from any finite power to a higher power. This covers
both functions vanishing at infinity and continuous functions on the
one-point compactification. The hypothesis giving a small example holds
in the extension adding ω₂ Cohen reals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set
open scoped Cardinal ZeroAtInfty

namespace TopologyByExample.PsiSpace

open BanachCK BaireBranches

section

variable {A : Set (Set ℕ)} {j : A → ℕ → Bool}
  (hs : IsLuzinOnPairs (range j)) (hj : Function.Injective j)
  (he : ∀ a : A, branch (binary (j a)) = a.val) (hu : ¬Countable A)
  (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)

include hs hj he hu in
/-- A bounded linear surjection cannot increase the number of factors. -/
theorem card_le_of_surjective_power_of_luzinOnPairs [T2Space (PsiSpace A)]
    {I J : Type*} [Fintype I] [Fintype J]
    (T : (I → C₀(PsiSpace A, ℝ)) →L[ℝ] (J → C₀(PsiSpace A, ℝ))) (ht : Function.Surjective T) :
    Fintype.card J ≤ Fintype.card I :=
  card_le_of_surjective_power (fun a : A ↦ C0.eval (point a)) hu
    (fun a ↦ ⟨branchIndicator a, branchIndicator_self a⟩)
    (diagonal_of_luzinOnPairs hs hj he) T ht

include hs hj he hu hA in
/-- Distinguish finite powers of the continuous functions on the compactification. -/
theorem card_le_of_surjective_onePoint_power_of_luzinOnPairs
    {I J : Type*} [Fintype I] [Fintype J]
    (T : (I → C(OnePoint (PsiSpace A), ℝ)) →L[ℝ] (J → C(OnePoint (PsiSpace A), ℝ)))
    (ht : Function.Surjective T) : Fintype.card J ≤ Fintype.card I := by
  have : T2Space (PsiSpace A) := t2Space hA.2
  have : Uncountable A := ⟨hu⟩
  obtain ⟨a⟩ := (inferInstance : Infinite A).nonempty
  obtain ⟨e⟩ := nonempty_onePoint_equiv hA.2 a (hA.1 _ a.property)
  let d := ContinuousLinearEquiv.piCongrRight (fun _ : I ↦ e.symm)
  let r := ContinuousLinearEquiv.piCongrRight (fun _ : J ↦ e)
  exact card_le_of_surjective_power_of_luzinOnPairs hs hj he hu
    (r.toContinuousLinearMap.comp (T.comp d.toContinuousLinearMap))
    (r.surjective.comp (ht.comp d.surjective))

include hs hj he hu hA in
/-- The two-factor case, in the ordinary binary product notation. -/
theorem not_surjective_onePoint_square_of_luzinOnPairs
    (T : C(OnePoint (PsiSpace A), ℝ) →L[ℝ]
      (C(OnePoint (PsiSpace A), ℝ) × C(OnePoint (PsiSpace A), ℝ))) :
    ¬ Function.Surjective T := by
  intro ht
  let d := ContinuousLinearEquiv.funUnique Unit ℝ C(OnePoint (PsiSpace A), ℝ)
  let r := (ContinuousLinearEquiv.finTwoArrow ℝ C(OnePoint (PsiSpace A), ℝ)).symm
  have h := card_le_of_surjective_onePoint_power_of_luzinOnPairs hs hj he hu hA
    (r.toContinuousLinearMap.comp (T.comp d.toContinuousLinearMap))
    (r.surjective.comp (ht.comp d.surjective))
  simp at h

end

/-- A small Luzin set on pairs gives an almost disjoint family whose
function space admits no surjection from a finite power to a higher one. -/
theorem exists_small_distinct_powers (h : ExistsSmallLuzinOnPairs) :
    ∃ A : Set (Set ℕ), CardinalCharacteristics.IsAlmostDisjointFamily A ∧ ¬Countable A ∧
      #A < 𝔠 ∧ (∀ m n : ℕ, ∀ T : (Fin m → C(OnePoint (PsiSpace A), ℝ)) →L[ℝ]
        (Fin n → C(OnePoint (PsiSpace A), ℝ)), Function.Surjective T → n ≤ m) ∧
      ∀ T : C(OnePoint (PsiSpace A), ℝ) →L[ℝ]
        (C(OnePoint (PsiSpace A), ℝ) × C(OnePoint (PsiSpace A), ℝ)),
        ¬ Function.Surjective T := by
  obtain ⟨s, hS, hu, hc⟩ := h
  let A := (fun x ↦ branch (binary x)) '' s
  have hA : CardinalCharacteristics.IsAlmostDisjointFamily A := by
    constructor
    · rintro _ ⟨x, -, rfl⟩
      exact branch_infinite _
    rintro _ ⟨x, -, rfl⟩ _ ⟨y, -, rfl⟩ hn
    exact branch_ad fun h ↦ hn (congrArg branch h)
  choose j hj he using fun a : A ↦ (show ∃ x ∈ s, branch (binary x) = a.val from a.property)
  have hi : Function.Injective j := fun a b h ↦ Subtype.ext
    ((he a).symm.trans ((congrArg (fun x ↦ branch (binary x)) h).trans (he b)))
  have hr : range j = s := by
    refine subset_antisymm (range_subset_iff.mpr hj) fun x hx ↦ ?_
    let a : A := ⟨_, ⟨x, hx, rfl⟩⟩
    exact ⟨a, binary_branch_injective (he a)⟩
  have hu' : ¬Countable A := fun _ ↦ hu (hr ▸ countable_range j)
  have hs : IsLuzinOnPairs (range j) := hr.symm ▸ hS
  refine ⟨A, hA, hu', Cardinal.mk_image_le.trans_lt hc, fun m n T ht ↦ ?_,
    not_surjective_onePoint_square_of_luzinOnPairs hs hi he hu' hA⟩
  simpa only [Fintype.card_fin] using
    card_le_of_surjective_onePoint_power_of_luzinOnPairs hs hi he hu' hA T ht

end TopologyByExample.PsiSpace
