/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CodedRightRay

/-!
# Zero-dimensional subspaces of the coded right rays

At a condensation point, the closure of a relative neighbourhood contains all nearby
condensation points for the ordinary real codes. Each such point other than the top
is therefore earliest in some ordinary basic neighbourhood in a zero-dimensional subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.CodedRightRay

private theorem clopen_basic {A : Set Space} {U : Set A} (hu : IsClopen U)
    {x : A} (hx : x ∈ U) :
    ∃ B : countableBasis ℝ, code x.val ∈ B.val ∧
      ∀ y : A, Condensation A y.val → code y.val ∈ B.val → y ∈ U := by
  obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp hu.isOpen
  obtain ⟨a, W, hw, hx', -, hs⟩ := hv x.val (show x ∈ Subtype.val ⁻¹' V by rwa [he])
  obtain ⟨B, hb, hx'', hsub⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open hx' hw
  refine ⟨⟨B, hb⟩, hx'', fun y hy hy' ↦ ?_⟩
  by_contra hn
  obtain ⟨D, hd, he'⟩ := isOpen_induced_iff.mp hu.isClosed.isOpen_compl
  obtain ⟨b, Z, hz, hy'', -, ht⟩ := hd y.val (show y ∈ Subtype.val ⁻¹' D by rwa [he'])
  refine hy (W ∩ Z) (hw.inter hz) ⟨hsub hy', hy''⟩
    (((countable_compl_tail a).union (countable_compl_tail b)).mono ?_)
  rintro z ⟨hzA, hzW, hzZ⟩
  by_cases hza : z ∈ tail a
  · right
    intro hzb
    have h₁ : (⟨z, hzA⟩ : A) ∈ Subtype.val ⁻¹' V := hs ⟨hza, hzW⟩
    have h₂ : (⟨z, hzA⟩ : A) ∈ Subtype.val ⁻¹' D := ht ⟨hzb, hzZ⟩
    rw [he] at h₁
    rw [he'] at h₂
    exact h₂ h₁
  exact .inl hza

/-- Every zero-dimensional subspace is countable. -/
theorem countable_of_zeroDimensional (A : Set Space) [ZeroDimensionalSpace A] :
    A.Countable := by
  let T := {x : A | x.val ≠ tip ∧ Condensation A x.val}
  have bound (x : T) : ∃ B : countableBasis ℝ, code x.val.val ∈ B.val ∧
      ∀ y : T, code y.val.val ∈ B.val → x.val.val.idx ≤ y.val.val.idx := by
    obtain ⟨U, hu, hx, hsub⟩ :=
      (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp
        (inferInstance : ZeroDimensionalSpace A)).exists_subset_of_mem_open
        (show x.val ∈ Subtype.val ⁻¹' tail x.val.val.idx from .inr le_rfl)
        ((open_tail _).preimage continuous_subtypeVal)
    obtain ⟨B, hB, hBU⟩ := clopen_basic hu hx
    exact ⟨B, hB, fun y hy ↦ (hsub (hBU y.val y.property.2 hy)).resolve_left y.property.1⟩
  choose B hx hmin using bound
  have : Countable (countableBasis ℝ) := (countable_countableBasis ℝ).to_subtype
  have hi : Function.Injective B := by
    intro x y h
    apply Subtype.ext
    apply Subtype.ext
    apply idx_injective
    exact le_antisymm (hmin x y (h.symm ▸ hx y)) (hmin y x (h ▸ hx x))
  have : Countable T := hi.countable
  refine (((countable_exceptions A).insert tip).union
    (countable_range fun x : T ↦ x.val.val)).mono fun x hx' ↦ ?_
  by_cases h : x = tip
  · exact .inl (.inl h)
  by_cases hc : Condensation A x
  · exact .inr ⟨⟨⟨x, hx'⟩, h, hc⟩, rfl⟩
  exact .inl (.inr ⟨hx', hc⟩)

/-- There is no countable cover by zero-dimensional subspaces. -/
theorem not_countableDimensional : ¬CountableDimensionalSpace Space := by
  rintro ⟨A, he, ha⟩
  apply not_countable_univ (α := Space)
  rw [← he]
  exact countable_iUnion fun n ↦ @countable_of_zeroDimensional (A n) (ha n)

end TopologyByExample.CodedRightRay
