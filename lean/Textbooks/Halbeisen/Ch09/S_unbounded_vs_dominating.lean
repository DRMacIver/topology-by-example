/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.unbounded_vs_dominating: unbounded and dominating families

The remark compares the two kinds of family of functions `ω → ω` introduced in the chapter. An unbounded family
need not be dominating, because eventual domination is not a linear ordering; conversely, every dominating family
is unbounded. The first part is stated as an existence claim, since the item gives no particular witness. The
second part holds for an arbitrary family. Both use `IsUnboundedFamily` and `IsDominatingFamily` from the chapter
glossary, which in turn use the eventual strict domination `EventuallyLT`. No degenerate-case hypothesis is added,
and no claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 9.S.unbounded_vs_dominating. There is a family of functions `ω → ω` that is unbounded but not
dominating. -/
theorem exists_unbounded_family_not_dominating :
    ∃ B : Set (ℕ → ℕ), IsUnboundedFamily B ∧ ¬ IsDominatingFamily B := by
  -- The witness is the set of functions that vanish infinitely often. The zero function is not
  -- eventually dominated by any of them, so the family is not dominating. Given `f`, the function that
  -- agrees with `f` on even inputs and vanishes on odd inputs is in the family and is not eventually
  -- below `f`.
  refine ⟨{g | ∀ n : ℕ, ∃ k, n ≤ k ∧ g k = 0}, ?_, ?_⟩
  · intro f
    refine ⟨fun k => if Even k then f k else 0, ?_, ?_⟩
    · intro n
      have hodd : ¬ Even (2 * n + 1) := by
        rw [Nat.even_add_one, not_not]
        exact even_two_mul n
      refine ⟨2 * n + 1, by omega, ?_⟩
      simp [hodd]
    · unfold EventuallyLT
      rintro ⟨n1, h1⟩
      have h2 : Even (2 * n1) := even_two_mul n1
      have h3 := h1 (2 * n1) (by omega)
      simp [h2] at h3
  · intro hD
    obtain ⟨g, hg, hfg⟩ := hD (fun _ => 0)
    have hg' : ∀ n : ℕ, ∃ k, n ≤ k ∧ g k = 0 := hg
    unfold EventuallyLT at hfg
    obtain ⟨n0, h0⟩ := hfg
    obtain ⟨k, hk, hgk⟩ := hg' n0
    have h4 := h0 k hk
    dsimp only at h4
    rw [hgk] at h4
    exact lt_irrefl _ h4

/-- Halbeisen 9.S.unbounded_vs_dominating. Every dominating family of functions `ω → ω` is unbounded. -/
theorem isUnboundedFamily_of_isDominatingFamily {D : Set (ℕ → ℕ)} (hD : IsDominatingFamily D) :
    IsUnboundedFamily D := by
  -- Apply domination to `f`: some `g ∈ D` eventually exceeds `f`. Then `g` is not eventually below `f`,
  -- since both relations at a large enough index would force `f k < g k < f k`.
  intro f
  obtain ⟨g, hg, hfg⟩ := hD f
  refine ⟨g, hg, ?_⟩
  unfold EventuallyLT at hfg ⊢
  rintro ⟨n1, h1⟩
  obtain ⟨n0, h0⟩ := hfg
  have hk := h0 (max n0 n1) (le_max_left _ _)
  have hk' := h1 (max n0 n1) (le_max_right _ _)
  exact lt_asymm hk hk'

end Halbeisen
