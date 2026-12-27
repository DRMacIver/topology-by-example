/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Cellularity

/-!
# Cellularity and bounded linear maps of compact function spaces

A bounded linear embedding C(K,E) → C(L,F) with nonzero E and
separable F forces c(K) ≤ c(L). An injection alone gives the weaker
bound by d(L). An important special case excludes uncountable copies
of c₀ whenever the target domain and coefficients are separable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Topology TopologicalSpace
open scoped Cardinal ZeroAtInfty

namespace TopologyByExample.BanachCK

open Cardinals

universe u

variable {K L : Type u} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [TopologicalSpace L] [CompactSpace L] {E F : Type*}
  [NormedAddCommGroup E] [NormedSpace ℝ E] [Nontrivial E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [SeparableSpace F]

/-- A bounded linear embedding compares the cellularities of compact domains. -/
theorem cellularity_le_of_isEmbedding {T : C(K, E) →L[ℝ] C(L, F)} (h : IsEmbedding T) :
    cellularity K ≤ cellularity L := by
  let i := (vectorCompactEquivZeroAtInfty (K := K) E).symm.toLinearIsometry
  let j := (vectorCompactEquivZeroAtInfty (K := L) F).toLinearIsometry
  have he := j.isometry.isEmbedding.comp (h.comp i.isometry.isEmbedding)
  exact C0.cellularity_le_of_isEmbedding
    (T := j.toContinuousLinearMap.comp (T.comp i.toContinuousLinearMap)) he

/-- The weaker bound using only injectivity. -/
theorem cellularity_le_density_of_injective {T : C(K, E) →L[ℝ] C(L, F)} (h : Injective T) :
    cellularity K ≤ density L := by
  let i := (vectorCompactEquivZeroAtInfty (K := K) E).symm.toLinearIsometry
  let j := (vectorCompactEquivZeroAtInfty (K := L) F).toLinearIsometry
  exact C0.cellularity_le_density_of_injective
    (T := j.toContinuousLinearMap.comp (T.comp i.toContinuousLinearMap))
    (j.injective.comp (h.comp i.injective))

/-- Linear isomorphism with nonzero separable coefficients preserves cellularity. -/
theorem cellularity_eq_of_equiv [SeparableSpace E] [Nontrivial F] [T2Space L]
    (e : C(K, E) ≃L[ℝ] C(L, F)) : cellularity K = cellularity L :=
  le_antisymm (cellularity_le_of_isEmbedding (T := e.toContinuousLinearMap)
    e.toHomeomorph.isEmbedding) (cellularity_le_of_isEmbedding (T := e.symm.toContinuousLinearMap)
      e.symm.toHomeomorph.isEmbedding)

/-- The countable chain condition is also a linear isomorphism invariant. -/
theorem countableChainCondition_iff_of_equiv [SeparableSpace E] [Nontrivial F] [T2Space L]
    (e : C(K, E) ≃L[ℝ] C(L, F)) :
    (∀ U : Set (Set K), (∀ A ∈ U, IsOpen A ∧ A.Nonempty) → U.PairwiseDisjoint id → U.Countable) ↔
    (∀ V : Set (Set L), (∀ A ∈ V, IsOpen A ∧ A.Nonempty) →
      V.PairwiseDisjoint id → V.Countable) := by
  rw [← cellularity_eq_aleph0_iff, ← cellularity_eq_aleph0_iff, cellularity_eq_of_equiv e]

/-- An injection of c₀(I) into functions on a separable compactum forces I to be countable. -/
theorem countable_of_injective_c0 {I : Type*} [TopologicalSpace I] [DiscreteTopology I]
    [SeparableSpace L] {T : C₀(I, ℝ) →L[ℝ] C(L, F)} (h : Injective T) : Countable I := by
  let j := (vectorCompactEquivZeroAtInfty (K := L) F).toLinearIsometry
  exact C0.countable_of_injective (T := j.toContinuousLinearMap.comp T)
    (j.injective.comp h)

end TopologyByExample.BanachCK
