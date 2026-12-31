/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Euler.Ordered
public import TopologyByExample.Theorems.PL.Euler.OrderComplex
public import TopologyByExample.Theorems.SparseTwin030
public import TopologyByExample.Theorems.OrderRealizationCW
public import Mathlib.Algebra.Group.Int.Units

/-!
# Euler characteristic by counting chains from opposite ends

When each link has Euler characteristic two, its signed chain count
is minus one. This is the product of the counts strictly below and
strictly above the vertex, so the two integer counts are opposite.
Summing cancels the Euler characteristic against a second copy of
itself.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset Topology

namespace TopologyByExample.PL

open FiniteT0 CWComplexes

variable {P : Type*} [PartialOrder P] [Fintype P]

/-- If every vertex link of a finite order complex has signed count
minus one, the signed count of the complex itself is one. -/
theorem chainSum_eq_one_of_links
    (h : ∀ p : P, ∀ [Fintype ↥(Set.Iio p ∪ Set.Ioi p)],
      chainSum (· ≤ ·) (univ : Finset ↥(Set.Iio p ∪ Set.Ioi p)) = -1) :
    chainSum (· ≤ ·) (univ : Finset P) = 1 := by
  classical
  have he : 1 - chainSum (· ≤ ·) (univ : Finset P) =
      -(1 - chainSum (· ≤ ·) (univ : Finset P)) := by
    conv_lhs => rw [one_sub_chainSum_eq_sum_lower]
    conv_rhs => rw [one_sub_chainSum_eq_sum, ← sum_neg_distrib]
    refine sum_congr rfl fun p _ ↦ ?_
    have hc := h p
    rw [chainSum_Iio_union_Ioi] at hc
    have hc' : chainSum (· ≤ ·) (univ : Finset ↥(Set.Iio p)) =
        -chainSum (· ≤ ·) (univ : Finset ↥(Set.Ioi p)) := by
      apply Int.eq_of_mul_eq_one
      rw [mul_neg, hc, neg_neg]
    rw [← chainSum_univ_subtype (· ≤ ·) (· < p), ← chainSum_univ_subtype (· ≤ ·) (p < ·)]
    exact hc'
  omega

/-- The vanishing criterion in terms of rational singular homology. -/
theorem eulerCharacteristicZero_of_links
    (h : ∀ p : P, ∀ [Fintype ↥(Set.Iio p ∪ Set.Ioi p)],
      chainSum (· ≤ ·) (univ : Finset ↥(Set.Iio p ∪ Set.Ioi p)) = -1) :
    EulerCharacteristicZeroSpace (McCord.Realization P) := by
  have : CompactSpace (McCord.Realization P) := McCord.compactSpace_realization
  obtain ⟨z, hz⟩ := cw_compact_hasEuler_all (McCord.Realization P)
  apply (hz ℚ).zero_iff.mpr
  have hc := chainSum_eq_of_hasEuler (hz ℚ)
  rw [chainSum_eq_one_of_links h] at hc
  omega

end TopologyByExample.PL
