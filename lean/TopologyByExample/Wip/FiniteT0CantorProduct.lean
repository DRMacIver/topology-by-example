/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PolishSpacesZeroDimChar
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cantor space as a product of finite discrete spaces

No basic cylinder can isolate a point when infinitely many nontrivial coordinates
are available. Brouwer's characterization therefore identifies such a countable
product of nonempty finite discrete spaces with Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.FinitePoset

open Set

/-- A product with infinitely many nontrivial factors has no isolated point. -/
theorem no_isolated_of_infinite_factors {ι : Type*} (X : ι → Type*)
    [∀ i, TopologicalSpace (X i)] (h : Infinite {i // Nontrivial (X i)}) :
    ¬ HasIsolatedPoint (∀ i, X i) := by
  classical
  rintro ⟨f, hf⟩
  obtain ⟨s, u, hu, hs⟩ := isOpen_pi_iff.mp hf f rfl
  have hi : {i | Nontrivial (X i)}.Infinite := Set.infinite_coe_iff.mp h
  obtain ⟨i, hnt, hi⟩ := hi.exists_notMem_finset s
  have : Nontrivial (X i) := hnt
  obtain ⟨x, hx⟩ := exists_ne (f i)
  have he : Function.update f i x = f := hs fun j hj ↦ by
    rw [Function.update_of_ne (ne_of_mem_of_not_mem hj hi)]
    exact (hu j hj).2
  exact hx (by simpa using congrFun he i)

/-- A countable product of nonempty finite discrete spaces is Cantor space if
infinitely many of the factors are nontrivial. -/
theorem cantorProduct (X : ℕ → Type) [∀ i, TopologicalSpace (X i)] [∀ i, DiscreteTopology (X i)]
    [∀ i, Nonempty (X i)] [∀ i, Finite (X i)] (h : Infinite {i // Nontrivial (X i)}) :
    Nonempty ((∀ i, X i) ≃ₜ (ℕ → Bool)) :=
  PolishSpaces.nonempty_homeomorph_cantorSet_of_compact_zeroDimensional_noIsolatedPoint
    (no_isolated_of_infinite_factors X h)

assert_standard_axioms cantorProduct

end TopologyByExample.FinitePoset
