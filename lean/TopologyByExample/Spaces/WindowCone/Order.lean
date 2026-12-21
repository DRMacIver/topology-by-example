/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Order.PiLex

/-!
# An order on the countable ordinals with small sets of initial segments

Order the finite-to-one coherent functions lexicographically, using zero for
a missing entry and positive naturals for present entries. At each countable
level there are only countably many restrictions. In a monotone sequence of
length ω₁ the restrictions at any fixed level must eventually stabilize.
The eventual values would give a finite-to-one map from ω₁ into ℕ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.WindowCone

open OmegaOne

/-- The indices of the open intervals, ordered by their coherent functions. -/
def Label := OmegaOne

/-- The underlying ordinal of a label. -/
def index : Label ≃ OmegaOne := Equiv.refl _

/-- Extend each finite-to-one function by zero after adding one to its values. -/
def code (a i : OmegaOne) : ℕ := if i < a then coherentSeq a i + 1 else 0

private theorem code_ne {a b : OmegaOne} (h : a < b) : code a a ≠ code b a := by
  simp [code, h]

/-- A label is recovered from its first zero. -/
theorem injective : Injective (fun a ↦ toLex (code (index a))) := by
  intro a b hab
  have e : code (index a) = code (index b) := toLex.injective hab
  apply index.injective
  rcases lt_trichotomy (index a) (index b) with h | h | h
  · exact (code_ne h (congrFun e _)).elim
  · exact h
  · exact (code_ne h (congrFun e.symm _)).elim

instance : LinearOrder Label := LinearOrder.lift' _ injective

/-- Restrict the code to the entries below a countable ordinal. -/
def initial (μ : OmegaOne) (a : Label) (i : Iio μ) : ℕ := code (index a) i

private theorem above_countable (μ : OmegaOne) :
    (initial μ '' {a | μ < index a}).Countable := by
  let graph (f : Iio μ → ℕ) := {p : Iio μ × ℕ |
    p.2 = f p.1 ∧ f p.1 ≠ code μ p.1}
  have : Countable (Iio μ) := (countable_Iio μ).to_subtype
  refine MapsTo.countable_of_injOn (f := graph) ?_ ?_ Countable.ofPred_finite
  · rintro _ ⟨a, ha, rfl⟩
    have hfin := (finite_coherentSeq_ne (show μ < index a from ha)).preimage
      (show Injective (Subtype.val : Iio μ → OmegaOne) from Subtype.val_injective).injOn
    apply (hfin.image (fun i : Iio μ ↦ (i, initial μ a i))).subset
    rintro ⟨i,n⟩ ⟨he, hn⟩
    change n = initial μ a i at he
    subst n
    refine ⟨i, ⟨i.property, fun e ↦ hn ?_⟩, rfl⟩
    have hi : (i : OmegaOne) < μ := i.property
    simp [initial, code, hi, hi.trans (show μ < index a from ha), e]
  · intro f _ g _ e
    funext i
    by_cases h : f i = code μ i
    · by_contra hn
      have h' : (i,g i) ∈ graph f := e.symm ▸ (show (i,g i) ∈ graph g from
        ⟨rfl, fun hh ↦ hn (h.trans hh.symm)⟩)
      exact h'.2 h
    · have h' : (i,f i) ∈ graph g := e ▸ (show (i,f i) ∈ graph f from ⟨rfl, h⟩)
      exact h'.1

/-- At each countable level, only countably many restrictions occur. -/
theorem initial_countable (μ : OmegaOne) : (range (initial μ)).Countable := by
  apply ((above_countable μ).union ((countable_Iic μ).image (initial μ ∘ index.symm))).mono
  rintro _ ⟨a, rfl⟩
  rcases lt_or_ge μ (index a) with h | h
  · exact Or.inl ⟨a,h,rfl⟩
  · exact Or.inr ⟨index a, h, by simp⟩

end TopologyByExample.WindowCone
