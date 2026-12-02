/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScaleCodes

/-!
# Cardinality of the bounding-scale space

Strict eventual increase makes the scale injective. Its increasing-function
range codes remain injective, and adjoining the countable finite-support
set preserves the exact cardinality b.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- A strictly eventually increasing family on a linear order is injective. -/
theorem injective_of_strict_eventual_increase {J : Type*} [LinearOrder J]
    (f : J → ℕ → ℕ) (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) :
    Function.Injective f := by
  intro a b he
  rcases lt_trichotomy a b with hab | hab | hba
  · obtain ⟨n, hn⟩ := (hi a b hab).exists
    exact False.elim ((ne_of_lt hn) (congrFun he n))
  · exact hab
  · obtain ⟨n, hn⟩ := (hi b a hba).exists
    exact False.elim ((ne_of_lt hn) (congrFun he.symm n))

/-- Range coding preserves injectivity of a family of increasing functions. -/
theorem injective_scale_codes {J : Type*} (f : J → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a)) (hi : Function.Injective f) :
    Function.Injective (fun a ↦ rangeCode (f a)) := by
  intro a b h
  exact hi (rangeCode_injective_on_strictMono (hf a) (hf b) h)

/-- The scale plus every finite-support point has cardinality exactly b. -/
theorem cardinal_withFiniteSupport (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) :
    #(withFiniteSupport f) = boundingNumber := by
  have hc : #(range (fun a ↦ rangeCode (f a))) = boundingNumber :=
    (mk_range_eq _ (injective_scale_codes f hf
      (injective_of_strict_eventual_increase f hi))).trans cardinal_boundingIndex
  apply le_antisymm
  · calc
      #(withFiniteSupport f) ≤ #finiteSupport + #(range (fun a ↦ rangeCode (f a))) :=
        mk_union_le _ _
      _ ≤ ℵ₀ + boundingNumber := add_le_add
        (le_aleph0_iff_set_countable.mpr countable_finiteSupport) hc.le
      _ = boundingNumber := Cardinal.add_eq_right aleph0_lt_boundingNumber.le
        aleph0_lt_boundingNumber.le
  · rw [← hc]
    exact mk_le_mk_of_subset subset_union_right

end TopologyByExample.ScaleSets
