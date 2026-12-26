/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Trim

/-!
# Families of prefix requirements

A small family of comparisons can include one test for each currently active vertex or
one for each ordered pair of these vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

variable {X I : Type u} [LinearOrder X] {κ : Cardinal.{u}}

/-- A conjunction of fewer than κ prefix tests. -/
def Requirements (κ : Cardinal.{u}) (P : Set (Entry X) → Prop) : Prop :=
  ∃ S : Set (Set (Entry X) → Prop), #S < κ ∧ (∀ p ∈ S, Test p) ∧
    ∀ A, P A ↔ ∀ p ∈ S, p A

theorem Test.requirements {P : Set (Entry X) → Prop} (h : Test P) (hκ : ℵ₀ ≤ κ) :
    Requirements κ P := by
  refine ⟨{P}, ?_, ?_, fun A ↦ ?_⟩
  · rw [mk_singleton]
    exact one_lt_aleph0.trans_le hκ
  · simp [h]
  · simp

theorem Requirements.and {P Q : Set (Entry X) → Prop} (h : Requirements κ P)
    (hκ : ℵ₀ ≤ κ) (h' : Requirements κ Q) : Requirements κ (fun A ↦ P A ∧ Q A) := by
  obtain ⟨S, hS, hs, h⟩ := h
  obtain ⟨R, hR, hr, h'⟩ := h'
  refine ⟨S ∪ R, (mk_union_le _ _).trans_lt (add_lt_of_lt hκ hS hR),
    fun p hp ↦ hp.elim (hs p) (hr p), fun A ↦ ?_⟩
  simp only [h A, h' A]
  exact ⟨fun ⟨h₁, h₂⟩ p hp ↦ hp.elim (h₁ p) (h₂ p),
    fun H ↦ ⟨fun p hp ↦ H p (.inl hp), fun p hp ↦ H p (.inr hp)⟩⟩

theorem Requirements.all (hI : #I < κ) (P : I → Set (Entry X) → Prop)
    (h : ∀ i, Test (P i)) : Requirements κ (fun A ↦ ∀ i, P i A) := by
  refine ⟨range P, mk_range_le.trans_lt hI, forall_mem_range.2 h, fun A ↦ ?_⟩
  constructor
  · rintro g _ ⟨i, rfl⟩
    exact g i
  exact fun g i ↦ g _ (mem_range_self i)

end TopologyByExample.CofinalitySpectrum
