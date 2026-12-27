/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Data.Set.Countable

/-!
# Countability of roots of unity in an integral domain

In an integral domain each positive exponent gives a finite set of
roots of unity. This applies to spectra of unitary operators as well
as to multipliers of periodic orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

/-- In an integral domain only countably many elements have finite
multiplicative order. -/
theorem countable_setOf_isOfFinOrder (R : Type*) [CommRing R] [IsDomain R] :
    {z : R | IsOfFinOrder z}.Countable := by
  classical
  refine (countable_iUnion fun n : ℕ ↦
    (Polynomial.nthRootsFinset n (1 : R)).finite_toSet.countable).mono ?_
  intro z hz
  obtain ⟨n, hn, he⟩ := IsOfFinOrder.exists_pow_eq_one hz
  exact mem_iUnion.mpr ⟨n, (Polynomial.mem_nthRootsFinset hn _).mpr he⟩

end TopologyByExample
