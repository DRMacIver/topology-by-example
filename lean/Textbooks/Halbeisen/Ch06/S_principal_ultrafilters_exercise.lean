/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch06

/-!
# Halbeisen 6.S.principal_ultrafilters_exercise: principal ultrafilters and principal prime ideals over ω

The exercise asks the reader to show two things about the principal objects over ω. First, every principal
ultrafilter over ω is the principal filter `F_{a}` of a singleton `{a}` for some natural number `a`. Second,
every principal prime ideal over ω is the ideal `I_{ω∖{a}}` for some `a`. Both are stated about the glossary
notions: ultrafilters and principal filters on the Boolean algebra `Set ℕ`, and prime and principal ideals of
that algebra, with `principalFilterOver {a}` and `principalIdealOver {a}` as the objects `F_{{a}}` and
`I_{ω∖{a}}`. The glossary's `principalFilterOver` and `principalIdealOver` require a non-empty set in general,
but here the set is the singleton `{a}`, so that requirement holds and nothing is added. No degenerate-case
hypothesis is added. Nothing in the item is deferred and nothing is cited.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 6.S.principal_ultrafilters_exercise. Every principal ultrafilter over ω is the principal
filter of some singleton `{a}` with `a` a natural number. -/
theorem exists_principalFilterOver_singleton_of_principal_ultrafilter (F : Set (Set ℕ))
    (hU : IsBooleanUltrafilter F) (hP : IsPrincipalBooleanFilter F) :
    ∃ a : ℕ, F = principalFilterOver ({a} : Set ℕ) := by
  obtain ⟨-, u, hu⟩ := hP
  -- The generator `u` lies in `F`, and it is not empty, since the empty set is not in `F`.
  have hbot : (⊥ : Set ℕ) ∉ F := hU.1.2.1
  rcases Set.eq_empty_or_nonempty u with h0 | ⟨a, ha⟩
  · exfalso
    apply hbot
    rw [hu, h0]
    exact (le_refl (⊥ : Set ℕ) : (⊥ : Set ℕ) ≤ ⊥)
  -- The complement of `{a}` is not in `F`, since `u ⊆ {a}ᶜ` would exclude `a` from `u`.
  have hac : ({a} : Set ℕ)ᶜ ∉ F := by
    intro h
    rw [hu] at h
    have h' : u ≤ ({a} : Set ℕ)ᶜ := h
    exact h' ha (Set.mem_singleton a)
  -- Hence `{a}` lies in `F` by the ultrafilter property, so `u ⊆ {a}`, and `u = {a}`.
  have hsa : ({a} : Set ℕ) ∈ F := (hU.2 {a}).resolve_right hac
  rw [hu] at hsa
  have hle : u ≤ ({a} : Set ℕ) := hsa
  have hueq : u = ({a} : Set ℕ) := le_antisymm hle (Set.singleton_subset_iff.2 ha)
  refine ⟨a, ?_⟩
  rw [hu, hueq]
  rfl

/-- Halbeisen 6.S.principal_ultrafilters_exercise. Every principal prime ideal over ω is the principal ideal
`I_{ω∖{a}}` of some singleton `{a}` with `a` a natural number. -/
theorem exists_principalIdealOver_singleton_of_principal_prime_ideal (I : Set (Set ℕ))
    (hI : IsPrincipalBooleanIdeal I) (hP : IsPrimeBooleanIdeal I) :
    ∃ a : ℕ, I = principalIdealOver ({a} : Set ℕ) := by
  obtain ⟨hI0, u, hu⟩ := hI
  have htop : (⊤ : Set ℕ) ∉ I := hI0.2.2.1
  -- The generator `u` is not the whole of `ω`, since `ω` is not in `I`.
  have hu_ne : u ≠ ⊤ := by
    rintro rfl
    apply htop
    rw [hu]
    exact (le_top : (⊤ : Set ℕ) ≤ ⊤)
  -- Pick a point `a` outside `u`.
  have hcomp : (uᶜ : Set ℕ).Nonempty := Set.nonempty_compl.2 (by simpa using hu_ne)
  obtain ⟨a, ha⟩ := hcomp
  -- Primality applied to `{a}`: `{a}` cannot lie in `I`, as `a` is not in `u`, so `{a}ᶜ` does.
  rcases hP.2 ({a} : Set ℕ) with h1 | h2
  · exfalso
    rw [hu] at h1
    have h1' : ({a} : Set ℕ) ≤ u := h1
    exact ha (Set.singleton_subset_iff.1 h1')
  have hsub : ({a} : Set ℕ)ᶜ ≤ u := by
    rw [hu] at h2
    exact h2
  -- Conversely `u ⊆ {a}ᶜ`, since `a` is not in `u`; so `u = {a}ᶜ`.
  have hle2 : u ≤ ({a} : Set ℕ)ᶜ := by
    intro x hx hxa
    have hxa' : x = a := Set.mem_singleton_iff.1 hxa
    rw [hxa'] at hx
    exact ha hx
  have hueq : u = ({a} : Set ℕ)ᶜ := le_antisymm hle2 hsub
  refine ⟨a, ?_⟩
  have key : principalIdealOver ({a} : Set ℕ) = {v | v ≤ ({a} : Set ℕ)ᶜ} := by
    ext v
    rw [principalIdealOver, mem_dualOf]
    exact Set.subset_compl_comm
  rw [key, hu, hueq]

end Halbeisen
