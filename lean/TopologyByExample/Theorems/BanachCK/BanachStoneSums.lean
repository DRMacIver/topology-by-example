/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.BanachStoneMetric
public import TopologyByExample.Theorems.BanachCK.CompactCurry
public import TopologyByExample.Theorems.BanachCK.FiniteRank

/-!
# Isometry obstructions for c₀ sums

Real continuous functions on a compact space cannot be isometric to
a c₀ sum of copies of C(L) indexed by an infinite set when L is
nonempty. This applies even when a Banach space isomorphism exists.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set TopologicalSpace
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK

variable {K L : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [TopologicalSpace L] [CompactSpace L] [T2Space L]
  {I : Type*} [TopologicalSpace I] [DiscreteTopology I] [Infinite I]

/-- A compact C(K) space cannot be isometric to C₀ on a noncompact domain. -/
theorem not_isometryEquiv_zeroAtInfty {X : Type*} [TopologicalSpace X] [T2Space X]
    [WeaklyLocallyCompactSpace X] (hn : ¬ CompactSpace X) :
    ¬ Nonempty (C(K, ℝ) ≃ᵢ C₀(X, ℝ)) := by
  rw [nonempty_isometryEquiv_zeroAtInfty_iff_homeomorph]
  exact fun ⟨e⟩ ↦ hn (e.surjective.compactSpace e.continuous)

/-- No real C(K) is isometric to c₀ on an infinite index set. -/
theorem not_isometryEquiv_c0 : ¬ Nonempty (C(K, ℝ) ≃ᵢ C₀(I, ℝ)) :=
  not_isometryEquiv_zeroAtInfty fun _ ↦ infinite_univ (α := I) isCompact_univ.finite_of_discrete

/-- No real C(K) is isometric to an infinite c₀ sum of copies of a
nonzero C(L). -/
theorem not_isometryEquiv_c0_sum [Nonempty L] :
    ¬ Nonempty (C(K, ℝ) ≃ᵢ C₀(I, C(L, ℝ))) := by
  rintro ⟨T⟩
  have hn : ¬ CompactSpace (I × L) := by
    intro hc
    obtain ⟨l⟩ := ‹Nonempty L›
    have h : Surjective (Prod.fst : I × L → I) := fun i ↦ ⟨(i, l), rfl⟩
    have := h.compactSpace continuous_fst
    exact infinite_univ (α := I) isCompact_univ.finite_of_discrete
  exact not_isometryEquiv_zeroAtInfty (K := K) hn
    ⟨T.trans (C0.curryCompactIsometry (X := I) (K := L) (E := ℝ)).symm.toIsometryEquiv⟩

/-- On uncountable compact metrizable domains a countable c₀ sum of
copies is isomorphic to the function space but cannot be isometric to it. -/
theorem equiv_not_isometry_selfC0_of_uncountable [MetrizableSpace K] (hK : ¬ Countable K) :
    Nonempty (C(K, ℝ) ≃L[ℝ] C₀(ℕ, C(K, ℝ))) ∧ ¬ Nonempty (C(K, ℝ) ≃ᵢ C₀(ℕ, C(K, ℝ))) := by
  have : Nonempty K := by
    by_contra! h
    exact hK inferInstance
  exact ⟨nonempty_equiv_selfC0_of_uncountable hK, not_isometryEquiv_c0_sum⟩

variable (K) [Countable K] [Infinite K] [FiniteCantorBendixsonRankSpace K]

/-- The finite-rank c₀ isomorphism cannot be made isometric. -/
theorem equiv_not_isometry_c0_of_countable_finiteRank :
    Nonempty (C(K, ℝ) ≃L[ℝ] C₀(ℕ, ℝ)) ∧ ¬ Nonempty (C(K, ℝ) ≃ᵢ C₀(ℕ, ℝ)) :=
  ⟨nonempty_equiv_c0_nat_of_finiteRank K, not_isometryEquiv_c0⟩

/-- The countable self-sum isomorphism likewise cannot be made isometric. -/
theorem equiv_not_isometry_selfC0_of_countable_finiteRank :
    Nonempty (C(K, ℝ) ≃L[ℝ] C₀(ℕ, C(K, ℝ))) ∧ ¬ Nonempty (C(K, ℝ) ≃ᵢ C₀(ℕ, C(K, ℝ))) :=
  ⟨nonempty_equiv_selfC0_of_countable_finiteRank K, not_isometryEquiv_c0_sum⟩

end TopologyByExample.BanachCK
