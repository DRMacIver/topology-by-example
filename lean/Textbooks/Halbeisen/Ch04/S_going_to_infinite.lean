/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.going_to_infinite: colourings of pairs with infinitely many colours

The passage opens the discussion of colourings with infinitely many colours and with infinitely many
elements in the homogeneous sets. Its one definite claim is the case of pairs coloured with infinitely
many colours: there is a colouring of the 2-element subsets of `ω` such that no infinite set is homogeneous
for it, and no infinite set is almost homogeneous for it. This is formalized as
`exists_colouring_pairs_no_infinite_homogeneous`, with the colouring a total function `Finset ℕ → ℕ`
(the colours are the natural numbers) and the notions `IsHomogeneous` and `IsAlmostHomogeneous` of the
chapter glossary.

Not formalized, as the item's deferred parts record. The remark that the Canonical Ramsey Theorem gives
further infinite sets homogeneous in a broader sense is a pointer to a result not discussed in the book
(no formal content). The statement for colourings of infinite subsets of `ω` with two colours, which the
passage introduces with an example, is the next item, 4.S.infinite_colouring_no_homogeneous, and is not
stated here. The remaining text is motivation.

No degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- The colouring of finite sets of naturals by the sum of the powers of two of their elements. It is
injective on all finite sets, so distinct pairs receive distinct colours. -/
private def binaryColour (x : Finset ℕ) : ℕ :=
  ∑ i ∈ x, 2 ^ i

/-- Distinct finite sets have distinct binary colours. -/
private theorem binaryColour_injective : Function.Injective binaryColour :=
  Finset.geomSum_injective (le_refl 2)

/-- No infinite set of naturals is homogeneous for the binary colouring of pairs. -/
private theorem not_isHomogeneous_binaryColour (H : Set ℕ) (hH : H.Infinite) :
    ¬ IsHomogeneous binaryColour 2 H := by
  rintro ⟨c, hc⟩
  obtain ⟨a, haH, ha0⟩ := hH.exists_gt 0
  obtain ⟨b, hbH, hab⟩ := hH.exists_gt a
  obtain ⟨d, hdH, hbd⟩ := hH.exists_gt b
  have hne₁ : a ≠ b := ne_of_lt hab
  have hne₂ : a ≠ d := ne_of_lt (lt_trans hab hbd)
  have hne₃ : b ≠ d := ne_of_lt hbd
  have hx : ({a, b} : Finset ℕ) ∈ finSubsets H 2 := by
    simp only [finSubsets, Set.mem_ofPred_eq]
    refine ⟨?_, Finset.card_pair_eq_two_iff.mpr hne₁⟩
    simp [Set.insert_subset_iff, haH, hbH]
  have hy : ({a, d} : Finset ℕ) ∈ finSubsets H 2 := by
    simp only [finSubsets, Set.mem_ofPred_eq]
    refine ⟨?_, Finset.card_pair_eq_two_iff.mpr hne₂⟩
    simp [Set.insert_subset_iff, haH, hdH]
  have h1 : binaryColour {a, b} = c := hc _ hx
  have h2 : binaryColour {a, d} = c := hc _ hy
  have h3 : ({a, b} : Finset ℕ) = {a, d} := binaryColour_injective (h1.trans h2.symm)
  have hb_mem : b ∈ ({a, d} : Finset ℕ) := h3 ▸ Finset.mem_insert_of_mem (Finset.mem_singleton_self b)
  simp only [Finset.mem_insert, Finset.mem_singleton] at hb_mem
  rcases hb_mem with h | h
  · exact hne₁ h.symm
  · exact hne₃ h

/-- Halbeisen 4.S.going_to_infinite. There is a colouring of the 2-element subsets of `ω` with infinitely
many colours such that no infinite set is homogeneous for it and no infinite set is almost homogeneous for
it. -/
theorem exists_colouring_pairs_no_infinite_homogeneous :
    ∃ π : Finset ℕ → ℕ,
      (∀ H : Set ℕ, H.Infinite → ¬ IsHomogeneous π 2 H) ∧
      ∀ H : Set ℕ, H.Infinite → ¬ IsAlmostHomogeneous π 2 H := by
  refine ⟨binaryColour, fun H hH => not_isHomogeneous_binaryColour H hH, ?_⟩
  rintro H hH ⟨-, K, hK, hhom⟩
  exact not_isHomogeneous_binaryColour (H \ K) (hH.sdiff hK) hhom

end Halbeisen
