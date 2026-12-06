/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.1: compact closures and pointwise bounds

The statement says that the closure of a set `A` of functions `ℕ → ℕ` is compact exactly when some single
function bounds every member of `A` pointwise. Compactness is the book's notion for subsets of the Baire
space, `IsBaireCompact` (covers by basic open sets), and the pointwise order is Lean's order on `ℕ → ℕ`.

The proof follows the book's two directions. If the closure is compact, each coordinate projection maps it
to a compact subset of `ℕ`, which is finite and so bounded; these bounds form the function `f₀`. This is the
book's observation that each set of values `{g(n) : g ∈ A}` must be finite, obtained from compactness
directly rather than through the finitely branching tree. Conversely, if `A` lies below `f₀`, the closure
lies in the box `{f | f ≤ f₀}`, which is a product of finite sets and hence compact, and a closed subset of a
compact set is compact.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- A compact subset of the Baire space is bounded pointwise by a single function: each coordinate
projection maps it to a compact subset of `ℕ`, which is bounded above. -/
private theorem exists_bound_of_isCompact {K : Set (ℕ → ℕ)} (hK : IsCompact K) :
    ∃ f₀ : ℕ → ℕ, K ⊆ {f | f ≤ f₀} := by
  have hb : ∀ n : ℕ, ∃ b : ℕ, ∀ g ∈ K, g n ≤ b := fun n => by
    obtain ⟨b, hb⟩ := hK.bddAbove_image (continuous_apply n).continuousOn
    exact ⟨b, fun g hg => hb ⟨g, hg, rfl⟩⟩
  choose f₀ hf₀ using hb
  exact ⟨f₀, fun g hg => Pi.le_def.2 fun n => hf₀ n g hg⟩

/-- The set of functions bounded pointwise by `f₀` is a product of finite intervals, hence compact. -/
private theorem isCompact_le_bound (f₀ : ℕ → ℕ) : IsCompact {f : ℕ → ℕ | f ≤ f₀} := by
  have h : {f : ℕ → ℕ | f ≤ f₀} = Set.pi Set.univ fun n => Set.Iic (f₀ n) := by
    ext f
    simp [Pi.le_def]
  rw [h]
  exact isCompact_univ_pi fun n => (Set.finite_Iic (f₀ n)).isCompact

/-- Halbeisen 29.1. The closure of a set `A` of functions in the Baire space is compact if and only if
there is one function `f₀` with `f ≤ f₀` pointwise for every `f ∈ A`. -/
theorem isBaireCompact_closure_iff_bounded (A : Set (ℕ → ℕ)) :
    IsBaireCompact (closure A) ↔ ∃ f₀ : ℕ → ℕ, A ⊆ {f | f ≤ f₀} := by
  constructor
  · intro h
    obtain ⟨f₀, hf⟩ := exists_bound_of_isCompact (isCompact_of_isBaireCompact h)
    exact ⟨f₀, (subset_closure).trans hf⟩
  · rintro ⟨f₀, hA⟩
    apply isBaireCompact_of_isCompact
    exact (isCompact_le_bound f₀).of_isClosed_subset isClosed_closure
      (closure_minimal hA (isCompact_le_bound f₀).isClosed)

end Halbeisen
