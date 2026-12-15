/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EventualBounds
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The size of unbounded subfamilies

The cardinal 𝔟* of Eda, Kada and Yuasa measures how far one must thin an
arbitrary unbounded family in the eventual domination order to obtain a small
unbounded subfamily. It lies between the bounding and dominating numbers.

## References

* K. Eda, M. Kada and Y. Yuasa, *The tightness about sequential fans and
  combinatorial properties*, Definition 1.2 and Theorem 1.4(1),
  https://doi.org/10.2969/jmsj/04910181.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.Cardinals.Standard

open CardinalCharacteristics Filter

/-- The least cardinal λ such that each unbounded family of functions on the naturals
has an unbounded subfamily of cardinality at most λ. -/
def boundingStar : Cardinal.{0} :=
  sInf {κ | ∀ F : Set (ℕ → ℕ), IsUnbounded F → ∃ G ⊆ F, IsUnbounded G ∧ #G ≤ κ}

theorem boundingStar_le {κ : Cardinal.{0}} (h : ∀ F : Set (ℕ → ℕ), IsUnbounded F →
    ∃ G ⊆ F, IsUnbounded G ∧ #G ≤ κ) : boundingStar ≤ κ :=
  csInf_le' h

theorem exists_unbounded_subset {F : Set (ℕ → ℕ)} (h : IsUnbounded F) :
    ∃ G ⊆ F, IsUnbounded G ∧ #G ≤ boundingStar := by
  have he : boundingStar ∈ {κ | ∀ U : Set (ℕ → ℕ), IsUnbounded U →
      ∃ G ⊆ U, IsUnbounded G ∧ #G ≤ κ} :=
    csInf_mem ⟨_, fun U hu ↦ ⟨U, Subset.rfl, hu, mk_set_le U⟩⟩
  exact he F h

theorem boundingNumber_le_boundingStar : boundingNumber ≤ boundingStar := by
  obtain ⟨_, _, hu, hb⟩ := exists_unbounded_subset isUnbounded_univ
  exact hu.boundingNumber_le.trans hb

theorem aleph_one_le_boundingStar : ℵ₁ ≤ boundingStar :=
  aleph_one_le_boundingNumber.trans boundingNumber_le_boundingStar

theorem boundingStar_le_dominatingNumber : boundingStar ≤ dominatingNumber := by
  apply boundingStar_le
  intro F hf
  obtain ⟨D, hd, he⟩ := exists_dominating_cardinal_eq
  have hex (d : D) : ∃ f ∈ F, ¬ f ≤ᶠ[atTop] d.val := by
    by_contra! hn
    exact hf ⟨d.val, hn⟩
  choose f hf' hn using hex
  refine ⟨range f, range_subset_iff.mpr hf', ?_, mk_range_le.trans_eq he⟩
  rintro ⟨g, h⟩
  obtain ⟨d, hD, hg⟩ := hd g
  exact hn ⟨d, hD⟩ ((h _ (mem_range_self (⟨d, hD⟩ : D))).trans hg)

assert_standard_axioms aleph_one_le_boundingStar
assert_standard_axioms boundingStar_le_dominatingNumber

end TopologyByExample.Cardinals.Standard
