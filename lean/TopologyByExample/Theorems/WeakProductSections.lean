/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductBasic

/-!
# Splitting a weak product over any partition of its coordinates

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {I : Type} {X : I → Type} {b : ∀ i, X i} (S : Set I)

/-- A weak product on just the indicated coordinates. -/
abbrev Part (b : ∀ i, X i) (S : Set I) := Space (fun i : S ↦ b i.val)

/-- Restrict a finite-support tuple to the indicated coordinates. -/
def portion (x : Space b) : Part b S :=
  ⟨fun i ↦ x.val i.val, (supp_finite x).preimage Subtype.val_injective.injOn⟩

open Classical in
/-- Assemble independently specified tuples on the two parts. -/
def joinParts (z : Part b S × Part b Sᶜ) : Space b :=
  ⟨fun i ↦ if hi : i ∈ S then z.1.val ⟨i, hi⟩ else z.2.val ⟨i, hi⟩, by
    refine (((supp_finite z.1).image Subtype.val).union
      ((supp_finite z.2).image Subtype.val)).subset ?_
    intro i hi
    by_cases h : i ∈ S
    · exact Or.inl ⟨⟨i, h⟩, fun he ↦ hi ((dite_eq_left h).trans he), rfl⟩
    exact Or.inr ⟨⟨i, h⟩, fun he ↦ hi ((dite_eq_right h).trans he), rfl⟩⟩

variable [∀ i, TopologicalSpace (X i)]

theorem portion_continuous : Continuous (portion (b := b) S) :=
  (continuous_project S).subtype_mk _

theorem joinParts_continuous : Continuous (joinParts (b := b) S) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  by_cases h : i ∈ S
  · simp only [dite_eq_left h]
    exact (continuous_coord (b := fun i : S ↦ b i.val) ⟨i, h⟩).comp continuous_fst
  simp only [dite_eq_right h]
  exact (continuous_coord (b := fun i : ↥(Sᶜ) ↦ b i.val) ⟨i, h⟩).comp continuous_snd

/-- The two parts of a partition give a product decomposition. -/
def separateParts (b : ∀ i, X i) : Space b ≃ₜ Part b S × Part b Sᶜ where
  toFun x := (portion S x, portion Sᶜ x)
  invFun := joinParts S
  left_inv x := by
    apply Subtype.ext
    funext i
    by_cases h : i ∈ S
    · exact dite_eq_left h
    exact dite_eq_right h
  right_inv _ :=
    Prod.ext (Subtype.ext (funext fun i ↦ dite_eq_left i.property))
      (Subtype.ext (funext fun i ↦ dite_eq_right i.property))
  continuous_toFun := (portion_continuous S).prodMk (portion_continuous Sᶜ)
  continuous_invFun := joinParts_continuous S

end TopologyByExample.WeakProduct
