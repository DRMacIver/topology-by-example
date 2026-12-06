/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.21: pieces of non-isomorphic ultrafilters that are separated by a bijection

Item 11.21 says that, for two non-isomorphic ultrafilters `U` and `V` on `ω` and a bijection `f₀` of `ω`, every
`x₀ ∈ U` and `y₀ ∈ V` contain subsets `x₁ ∈ U` and `y₁ ∈ V` whose `f₀`-image of `y₁` is disjoint from `x₁`. The
ultrafilters are `Ultrafilter ℕ`, isomorphism is the glossary predicate `IsomorphicUltrafilters`, and the
bijection is `Function.Bijective f₀`. The statement is one theorem with no extra hypotheses; no degenerate case
needed a hypothesis. The item cites Fact 11.19 (the image of an ultrafilter is an ultrafilter) only in its proof,
which is built into the glossary type `imageUltrafilter`, so no Cited proposition is taken as a hypothesis. The
proof works in two steps. First, non-isomorphism forces some `x̄ ∈ U` that contains no `f₀`-image of a set in
`V`: otherwise every member of `U` contains such an image, so `U` is contained in the image `f₀(V)`, and two
ultrafilters with one contained in the other are equal, which would make `U` and `V` isomorphic. Second, the
preimage `u := f₀⁻¹[x̄]` is not in `V`, so its complement `ȳ` is in `V`, and `f₀[ȳ]` misses `x̄`. Intersecting
`x̄` with `x₀` and `ȳ` with `y₀` gives the required sets.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Step one of 11.21: some member of `U` includes no `f₀`-image of a member of `V`. -/
private lemma exists_member_no_image_subset (U V : Ultrafilter ℕ) (hUV : ¬ IsomorphicUltrafilters U V)
    (f₀ : ℕ → ℕ) (hf₀ : Function.Bijective f₀) :
    ∃ xb : Set ℕ, xb ∈ U ∧ ∀ y ∈ V, ¬ (f₀ '' y ⊆ xb) := by
  by_contra h
  push Not at h
  apply hUV
  unfold IsomorphicUltrafilters
  refine ⟨f₀, hf₀, ?_⟩
  refine (Ultrafilter.eq_of_le ?_).symm
  rw [Filter.le_def]
  intro x hx
  obtain ⟨y, hy, hyx⟩ := h x hx
  exact (mem_imageUltrafilter_iff f₀ V x).mpr ⟨y, hy, hyx⟩

/-- Halbeisen 11.21. If `U` and `V` are non-isomorphic ultrafilters on `ω` and `f₀` is a bijection of `ω`,
then any `x₀ ∈ U` and `y₀ ∈ V` contain sets `x₁ ∈ U` and `y₁ ∈ V` with `f₀[y₁] ∩ x₁ = ∅`. -/
theorem exists_subsets_image_disjoint_of_not_isomorphicUltrafilters
    (U V : Ultrafilter ℕ) (hUV : ¬ IsomorphicUltrafilters U V)
    (f₀ : ℕ → ℕ) (hf₀ : Function.Bijective f₀)
    (x₀ : Set ℕ) (hx₀ : x₀ ∈ U) (y₀ : Set ℕ) (hy₀ : y₀ ∈ V) :
    ∃ x₁ y₁ : Set ℕ, x₁ ⊆ x₀ ∧ y₁ ⊆ y₀ ∧ x₁ ∈ U ∧ y₁ ∈ V ∧ (f₀ '' y₁) ∩ x₁ = ∅ := by
  obtain ⟨xb, hxb, hnot⟩ := exists_member_no_image_subset U V hUV f₀ hf₀
  have huV : f₀ ⁻¹' xb ∉ V := fun hu => hnot _ hu (Set.image_preimage_subset f₀ xb)
  have hy : (f₀ ⁻¹' xb)ᶜ ∈ V := Ultrafilter.compl_mem_iff_notMem.mpr huV
  refine ⟨xb ∩ x₀, (f₀ ⁻¹' xb)ᶜ ∩ y₀, Set.inter_subset_right, Set.inter_subset_right,
    Filter.inter_mem hxb hx₀, Filter.inter_mem hy hy₀, ?_⟩
  rw [Set.eq_empty_iff_forall_notMem]
  rintro a ⟨⟨b, hb, rfl⟩, ha⟩
  exact hb.1 ha.1

end Halbeisen
