/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.TensorCompact
public import TopologyByExample.Theorems.BanachCK.FiniteRank

/-!
# Banach-valued Miljutin and finite-rank isomorphisms

Vectorization transfers the scalar classifications to functions with
values in a fixed real Banach space. In particular all uncountable
compact metrizable domains give the same isomorphism type, and in
the countably infinite finite-rank case the model is the c₀ sum
of the coefficient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {K L : Type*} [TopologicalSpace K] [CompactSpace K] [TopologicalSpace L] [CompactSpace L]

/-- Miljutin's theorem with arbitrary Banach coefficients. -/
theorem nonempty_vector_equiv_of_uncountable [MetrizableSpace K] [MetrizableSpace L]
    (hK : ¬ Countable K) (hL : ¬ Countable L) : Nonempty (C(K, E) ≃L[ℝ] C(L, E)) :=
  (nonempty_continuousLinearEquiv_cc_of_uncountable hK hL).map (vectorizeEquiv E)

/-- Every compact metrizable domain gives a complemented copy in the
continuous functions on the ternary Cantor space. -/
theorem hasComplementedEmbedding_vector_of_compact_metrizable [MetrizableSpace K] [Nonempty K] :
    HasComplementedEmbedding ℝ C(K, E) C(ℕ → Fin 3, E) := by
  obtain ⟨c⟩ := hasComplementedEmbedding_of_compact_metrizable (K := K)
  exact ⟨vectorizeComplementedEmbedding E c⟩

variable (K) [FiniteCantorBendixsonRankSpace K]

/-- On a compact metrizable space of finite rank one obtains a linear c₀ model. -/
theorem nonempty_vector_equiv_c0_of_finiteRank [MetrizableSpace K] :
    Nonempty (C(K, E) ≃L[ℝ] C₀(WithDiscreteTopology K, E)) :=
  (nonempty_equiv_c0_of_finiteRank K).map (vectorizeEquivC0 E)

variable [T2Space K] [Countable K] [Infinite K]

/-- All countably infinite compact Hausdorff domains of finite rank give the
countable c₀ sum, even for nonseparable Banach coefficients. -/
theorem nonempty_vector_equiv_c0_nat_of_finiteRank : Nonempty (C(K, E) ≃L[ℝ] C₀(ℕ, E)) :=
  (nonempty_equiv_c0_nat_of_finiteRank K).map (vectorizeEquivC0 E)

/-- Continuous functions on these compacta are linearly isomorphic to
a countable c₀ sum of copies of themselves. -/
theorem nonempty_vector_equiv_selfC0_of_countable_finiteRank :
    Nonempty (C(K, E) ≃L[ℝ] C₀(ℕ, C(K, E))) := by
  obtain ⟨e⟩ := nonempty_vector_equiv_c0_nat_of_finiteRank E K
  exact ⟨(e.trans C0.squareEquiv.symm).trans (C0.mapEquiv e.symm)⟩

end TopologyByExample.BanachCK
