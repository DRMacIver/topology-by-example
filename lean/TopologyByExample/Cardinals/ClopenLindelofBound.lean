/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.DiscreteQuotients
public import TopologyByExample.Cardinals.LindelofQuotient
import Mathlib.Tactic.TypeStar

/-!
# Lindelöf degree and clopen algebras

An uncountable Lindelöf degree in a locally Lindelöf para-Lindelöf
space forces a large clopen algebra.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace Cardinals

/-- The fibres of a discrete quotient realising the Lindelöf degree can be
combined arbitrarily into clopen sets. -/
theorem two_pow_lindelofDegree_le_clopenCount [LocallyLindelofSpace X] [ParaLindelofSpace X]
    (h : ℵ₀ < lindelofDegree X) : 2 ^ lindelofDegree X ≤ clopenCount X := by
  obtain ⟨D, f, hf, hs, _, he⟩ := exists_discrete_quotient (X := X)
  rw [he] at h ⊢
  have hd : ℵ₀ ≤ #D := le_of_not_ge fun e ↦ h.not_ge (max_le le_rfl e)
  rw [max_eq_right hd]
  exact two_pow_le_clopenCount hf hs

/-- Outside the Lindelöf case, arbitrary unions of partition pieces give the full power set. -/
theorem two_pow_lindelofDegree_le_clopenCount_of_not_lindelof
    [LocallyLindelofSpace X] [ParaLindelofSpace X] (h : ¬ LindelofSpace X) :
    2 ^ lindelofDegree X ≤ clopenCount X :=
  two_pow_lindelofDegree_le_clopenCount ((aleph0_le_lindelofDegree X).lt_of_ne fun he ↦
    h (lindelofDegree_eq_aleph0_iff.mp he.symm))

/-- With the infinite floor the clopen count always dominates the degree under these hypotheses. -/
theorem lindelofDegree_le_clopenCount (X : Type*) [TopologicalSpace X]
    [LocallyLindelofSpace X] [ParaLindelofSpace X] :
    lindelofDegree X ≤ clopenCount X := by
  by_cases h : LindelofSpace X
  · rw [lindelofDegree_eq_aleph0_iff.mpr h]
    exact aleph0_le_clopenCount _
  exact (cantor _).le.trans (two_pow_lindelofDegree_le_clopenCount_of_not_lindelof h)

end Cardinals

open Cardinals

/-- Countability of the clopen algebra suffices to shrink a partition into
Lindelöf pieces to a finite one. -/
theorem CountablyManyClopenSets.lindelof_of_local_para [CountablyManyClopenSets X]
    [LocallyLindelofSpace X] [ParaLindelofSpace X] : LindelofSpace X := by
  obtain ⟨D, f, hf, hs, _, he⟩ := exists_discrete_quotient (X := X)
  have := finite_of_surjective hf hs
  exact lindelofDegree_eq_aleph0_iff.mp (he.trans (max_eq_left mk_le_aleph0))

end TopologyByExample
