/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.S.c0_dense_infinite: the eventually constant functions are dense

The item makes two claims about the Baire space `ℕ → ℕ`: the set `C_0` of eventually constant functions is
dense in it, and every dense subset of it is infinite. Denseness is the glossary's `IsDenseSet` (a set meets
every nonempty open set). The set `C_0` is a named object of the book that the glossary does not contain; it is
given here as a local definition, following the book's description of which functions are eventually constant.
The book introduces `C_0` in the neighbouring item 22.S.eventually_constant_c0, which has no file yet; when that
item is formalised, its definition should move there and this file should import it. Nothing in this item is
deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 22.S.eventually_constant_c0 (local definition). The set `C_0` of functions `ω → ω` that are
eventually constant: `f ∈ C_0` when some `n` makes `f` take a single value on all `i ≥ n`. -/
def eventuallyConstantFns : Set (ℕ → ℕ) :=
  {f | ∃ n : ℕ, ∀ i j : ℕ, n ≤ i → n ≤ j → f i = f j}

/-- Halbeisen 22.S.c0_dense_infinite. The set `C_0` of eventually constant functions is dense in the Baire
space `ω^ω`, meaning that it meets every nonempty open subset of `ω^ω`. -/
theorem eventuallyConstantFns_isDense : IsDenseSet eventuallyConstantFns := by
  rw [isDenseSet_iff, dense_iff_inter_open]
  rintro U hU ⟨x, hx⟩
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hU x hx
  -- Cut `x` off after a bound `n` on the finite set of coordinates `I`, and continue with zeros.
  set n : ℕ := I.sup id + 1 with hn
  have hlt : ∀ i ∈ I, i < n := fun i hi => Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
  refine ⟨fun i => if i < n then x i else 0, ?_, ?_⟩
  · apply hsub
    intro i hi
    have hi' : (if i < n then x i else 0) = x i := by simp [hlt i hi]
    show (if i < n then x i else 0) ∈ u i
    rw [hi']
    exact (hu i hi).2
  · refine ⟨n, fun i j hi hj => ?_⟩
    simp [not_lt.mpr hi, not_lt.mpr hj]

/-- Halbeisen 22.S.c0_dense_infinite. Every dense subset of the Baire space `ω^ω` is infinite. -/
theorem infinite_of_isDense {A : Set (ℕ → ℕ)} (hA : IsDenseSet A) : A.Infinite := by
  rw [isDenseSet_iff] at hA
  intro hfin
  -- A finite subset of a T1 space is closed, so being dense it is the whole space, which is infinite.
  have hcl : IsClosed A := hfin.isClosed
  have hAu : A = Set.univ := by
    rw [← hcl.closure_eq, hA.closure_eq]
  exact Set.infinite_univ (hAu ▸ hfin)

end Halbeisen
