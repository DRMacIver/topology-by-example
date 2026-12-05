/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.S.ramsey_colouring_equivalence: colourings of the infinite sets and separating families

This unnumbered claim of the chapter states an equivalence between two existence statements. The first says
that some two-colouring of the infinite subsets of `ω` has no infinite homogeneous set. The second says that
some family `C` of infinite subsets of `ω` separates every infinite `x` in the following sense: inside `[x]^ω`
there is a member outside `C` and a member inside `C`. The two statements are linked by identifying a
colouring with the family of sets it colours `1`, which the glossary records as `colouringSet`. The
statement is formalized directly as an equivalence of two propositions and does not mention `colouringSet`.

Conventions. A colouring is a total function `Set ℕ → Fin 2`; only its values on the infinite subsets of `ω`
are used. A homogeneous set is an infinite `H ⊆ ω` on whose infinite subsets the colouring is constant. The
infiniteness of `H` is written out explicitly, because the glossary's `IsHomogeneous` carries no size
condition (see the chapter 4 glossary), and without it every finite set would count as homogeneous. The
family `C` is a subset of `[ω]^ω`, written out explicitly for the same reason. No degenerate-case
hypothesis is added.

No claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 10.S.ramsey_colouring_equivalence. There is a two-colouring of the infinite subsets of `ω`
with no infinite homogeneous set if and only if there is a family `C` of infinite subsets of `ω` such that
every infinite `x ⊆ ω` has an infinite subset outside `C` and an infinite subset inside `C`. -/
theorem colouring_no_homogeneous_iff_separating_set :
    (∃ π : Set ℕ → Fin 2,
        ¬ ∃ H ∈ infSubsets (univ : Set ℕ), ∃ c : Fin 2, ∀ x ∈ infSubsets H, π x = c) ↔
      ∃ C ⊆ infSubsets (univ : Set ℕ), ∀ x ∈ infSubsets (univ : Set ℕ),
        ∃ y₀ ∈ infSubsets x, ∃ y₁ ∈ infSubsets x, y₀ ∉ C ∧ y₁ ∈ C := by
  classical
  constructor
  · rintro ⟨π, hπ⟩
    -- The family of infinite sets that the colouring sends to `1`.
    refine ⟨{x | x ∈ infSubsets (univ : Set ℕ) ∧ π x = 1}, fun x hx => hx.1, ?_⟩
    intro x hx
    -- An infinite subset of `x` is infinite and contained in `ω`.
    have hsub : ∀ y ∈ infSubsets x, y ∈ infSubsets (univ : Set ℕ) := fun y hy =>
      (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, ((mem_infSubsets_nat _ _).1 hy).2⟩
    -- If every infinite subset of `x` is sent to `1`, then `x` is homogeneous for `π`.
    have h0 : ∃ y₀ ∈ infSubsets x,
        y₀ ∉ {y | y ∈ infSubsets (univ : Set ℕ) ∧ π y = 1} := by
      by_contra hne
      simp only [not_exists, not_and, not_not] at hne
      exact hπ ⟨x, hx, 1, fun y hy => (hne y hy).2⟩
    -- If every infinite subset of `x` is sent to a value other than `1`, then `x` is homogeneous.
    have h1 : ∃ y₁ ∈ infSubsets x, y₁ ∈ {y | y ∈ infSubsets (univ : Set ℕ) ∧ π y = 1} := by
      by_contra hne
      simp only [not_exists, not_and] at hne
      have key : ∀ v : Fin 2, v ≠ 1 → v = 0 := by decide
      exact hπ ⟨x, hx, 0, fun y hy => key _ (fun h => hne y hy ⟨hsub y hy, h⟩)⟩
    obtain ⟨y₀, hy₀, hy₀C⟩ := h0
    obtain ⟨y₁, hy₁, hy₁C⟩ := h1
    exact ⟨y₀, hy₀, y₁, hy₁, hy₀C, hy₁C⟩
  · rintro ⟨C, -, hC⟩
    -- The colouring that sends the members of `C` to `1` and everything else to `0`.
    refine ⟨fun x => if x ∈ C then 1 else 0, ?_⟩
    rintro ⟨H, hH, c, hc⟩
    obtain ⟨y₀, hy₀, y₁, hy₁, hy₀C, hy₁C⟩ := hC H hH
    have e0 : (0 : Fin 2) = c := by
      rw [← hc y₀ hy₀]
      simp [hy₀C]
    have e1 : (1 : Fin 2) = c := by
      rw [← hc y₁ hy₁]
      simp [hy₁C]
    -- Both values `0` and `1` would have to equal `c`.
    exact (by decide : (0 : Fin 2) ≠ 1) (e0.trans e1.symm)

end Halbeisen
