/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Separation.Basic
public import TopologyByExample.Theorems.AlphaTriple.Basic
public import TopologyByExample.Spaces.WideDiscreteBounds
public import TopologyByExample.Theorems.HittingPrinciples

/-!
# A closure condition on families of row labels

Close every subfamily of size below the bounding number under double
orthogonality. In particular a proper family closed in this sense
cannot have a hitting subfamily of size below the bounding number.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation

/-- The double orthogonal of every subfamily of size below 𝔟 is still contained in I. -/
def ClosedBelowBounding (I : Set (Set ℕ)) : Prop :=
  ∀ G ⊆ I, #G < boundingNumber → orth (orth G) ⊆ I

variable {I J : Set (Set ℕ)}

/-- Each bipolar family has the closure property. -/
theorem closedBelowBounding_of_bipolar (h : Bipolar I) : ClosedBelowBounding I := by
  intro G hg _ A ha
  rw [← show orth (orth I) = I from h]
  exact fun B hb ↦ ha B fun C hc ↦ hb C (hg hc)

/-- In a closed family a small hitting subfamily forces fullness. -/
theorem ClosedBelowBounding.full (h : ClosedBelowBounding I) (hs : J ⊆ I)
    (hc : #J < boundingNumber) (hj : Hitting J) : I = Set.univ := by
  apply eq_univ_of_forall
  intro A
  apply h J hs hc
  intro B hb
  by_contra hn
  obtain ⟨C, hC, hi⟩ := hj B ((show (A ∩ B).Infinite from hn).mono inter_subset_right)
  exact hi (hb C hC)

/-- Every set outside the family has infinitely many points jointly escaping
any specified small subfamily. -/
theorem ClosedBelowBounding.escape (h : ClosedBelowBounding I) {A : Set ℕ} (ha : A ∉ I)
    (hs : J ⊆ I) (hc : #J < boundingNumber) :
    ∃ Z ⊆ A, Z.Infinite ∧ ∀ B ∈ J, (Z ∩ B).Finite := by
  have hn : ¬ ∀ B ∈ orth J, (A ∩ B).Finite := fun hh ↦ ha (h J hs hc hh)
  push Not at hn
  obtain ⟨B, hb, hi⟩ := hn
  exact ⟨A ∩ B, inter_subset_left, hi,
    fun C hC ↦ (hb C hC).subset (inter_subset_inter inter_subset_right Subset.rfl)⟩

end TopologyByExample.Alpha
