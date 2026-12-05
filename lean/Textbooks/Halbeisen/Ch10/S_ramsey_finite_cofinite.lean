/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10
import Halbeisen.Ch04.S_infinite_colouring_no_homogeneous

/-!
# Halbeisen 10.S.ramsey_finite_cofinite: finite and cofinite families have the Ramsey property

The item makes three claims about families of infinite subsets of `ω`, using Chapter 4's Ramsey property
`HasRamseyProperty`. Every finite family `𝒜 ⊆ [ω]^ω` has the Ramsey property; so does every cofinite one, meaning
that `[ω]^ω \ 𝒜` is finite; and there is some family `𝒜 ⊆ [ω]^ω` without the Ramsey property. The book points for
the last claim to Chapter 6 and Related Result 45, but no proof is given in this item, and the statement here is
the bare existence claim. The proofs are these. A finite family misses some infinite set, obtained by removing
one chosen point from each member; the cofinite case reduces to the finite one applied to the complement; and the
existence claim takes as the family the sets that the two-colouring of Chapter 4 sends to `1`. The item has no deferred parts. Each claim is its own theorem, stated over `Set ℕ` with the
glossary's `infSubsets`, so every family is a family of infinite subsets of `ω`, as the book requires.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- In `Fin 2`, a value other than `1` is `0`. -/
private theorem fin2_eq_zero_of_ne_one {u : Fin 2} (h : u ≠ 1) : u = 0 := by
  fin_cases u <;> simp_all

/-- For a finite family `𝒜` of infinite sets, there is an infinite `h ⊆ ω` none of whose infinite subsets
lies in `𝒜`. Pick a point of each member, and let `h` be the complement of the finite set of picked points. -/
private theorem exists_infSubsets_disjoint_of_finite (𝒜 : Set (Set ℕ)) (h𝒜 : 𝒜 ⊆ infSubsets (univ : Set ℕ))
    (hfin : 𝒜.Finite) : ∃ h ∈ infSubsets (univ : Set ℕ), infSubsets h ∩ 𝒜 = ∅ := by
  have hne : ∀ A ∈ 𝒜, A.Nonempty := fun A hA => ((mem_infSubsets_nat univ A).1 (h𝒜 hA)).2.nonempty
  choose! f hf using hne
  have hFfin : (f '' 𝒜).Finite := hfin.image f
  refine ⟨(f '' 𝒜)ᶜ, (mem_infSubsets_nat univ _).2 ⟨subset_univ _, hFfin.infinite_compl⟩, ?_⟩
  refine eq_empty_iff_forall_notMem.2 ?_
  rintro x ⟨hx, hxA⟩
  rw [mem_infSubsets_nat] at hx
  exact (hx.1 (hf x hxA)) ⟨x, hxA, rfl⟩

/-- Halbeisen 10.S.ramsey_finite_cofinite. A finite family of infinite subsets of `ω` has the Ramsey property. -/
theorem ramsey_property_of_finite (𝒜 : Set (Set ℕ)) (h𝒜 : 𝒜 ⊆ infSubsets (univ : Set ℕ))
    (hfin : 𝒜.Finite) : HasRamseyProperty 𝒜 := by
  obtain ⟨h, hh, hdisj⟩ := exists_infSubsets_disjoint_of_finite 𝒜 h𝒜 hfin
  exact (hasRamseyProperty_iff 𝒜).2 ⟨h, hh, Or.inr hdisj⟩

/-- Halbeisen 10.S.ramsey_finite_cofinite. A cofinite family of infinite subsets of `ω`, meaning one whose
complement inside `[ω]^ω` is finite, has the Ramsey property. -/
theorem ramsey_property_of_cofinite (𝒜 : Set (Set ℕ)) (h𝒜 : 𝒜 ⊆ infSubsets (univ : Set ℕ))
    (hcofin : (infSubsets (univ : Set ℕ) \ 𝒜).Finite) : HasRamseyProperty 𝒜 := by
  -- the argument only looks at the complement of `𝒜`, so the inclusion hypothesis is not needed
  have _hinc : 𝒜 ⊆ infSubsets (univ : Set ℕ) := h𝒜
  obtain ⟨h, hh, hdisj⟩ :=
    exists_infSubsets_disjoint_of_finite (infSubsets (univ : Set ℕ) \ 𝒜) sdiff_subset hcofin
  refine (hasRamseyProperty_iff 𝒜).2 ⟨h, hh, Or.inl ?_⟩
  intro x hx
  by_contra hxA
  have hxU : x ∈ infSubsets (univ : Set ℕ) :=
    (mem_infSubsets_nat univ x).2 ⟨subset_univ _, ((mem_infSubsets_nat h x).1 hx).2⟩
  have hmem : x ∈ infSubsets h ∩ (infSubsets (univ : Set ℕ) \ 𝒜) := ⟨hx, ⟨hxU, hxA⟩⟩
  rw [hdisj] at hmem
  exact hmem

/-- Halbeisen 10.S.ramsey_finite_cofinite. Not every family of infinite subsets of `ω` has the Ramsey property. -/
theorem exists_not_ramsey_property :
    ∃ 𝒜 : Set (Set ℕ), 𝒜 ⊆ infSubsets (univ : Set ℕ) ∧ ¬ HasRamseyProperty 𝒜 := by
  -- the family of infinite sets that the Chapter 4 colouring sends to `1`; a homogeneous set for it
  -- would give a homogeneous set for the colouring
  obtain ⟨π, hπ⟩ := exists_colouring_no_infinite_homogeneous
  refine ⟨{x | x ∈ infSubsets (univ : Set ℕ) ∧ π x = 1}, fun x hx => hx.1, ?_⟩
  rintro ⟨h, hh, c, hc⟩
  have hhinf : h.Infinite := ((mem_infSubsets_nat univ h).1 hh).2
  refine hπ h hhinf ⟨c, fun x hx' => ?_⟩
  have hcx := hc x hx'
  have hxU : x ∈ infSubsets (univ : Set ℕ) :=
    (mem_infSubsets_nat univ x).2 ⟨subset_univ _, ((mem_infSubsets_nat h x).1 hx').2⟩
  by_cases hc1 : c = 1
  · rw [hc1] at hcx
    rw [hc1]
    exact ((ramseyColouring_eq_one_iff _ x).1 hcx).2
  · have hc0 : c = 0 := by
      revert hc1
      fin_cases c <;> simp
    rw [hc0] at hcx
    have hnot := (ramseyColouring_eq_zero_iff _ x).1 hcx
    have hpi : π x ≠ 1 := fun h1 => hnot ⟨hxU, h1⟩
    rw [hc0]
    exact fin2_eq_zero_of_ne_one hpi

end Halbeisen
