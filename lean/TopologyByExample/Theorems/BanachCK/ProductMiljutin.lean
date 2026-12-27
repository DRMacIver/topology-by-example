/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.TensorSums
public import TopologyByExample.Theorems.BanachCK.CompactProduct
public import TopologyByExample.Theorems.BanachCK.TensorMiljutin
public import TopologyByExample.Theorems.BanachCK.TensorPower

/-!
# Miljutin isomorphisms with additional factors

The second factor need not be metrizable. In the first variable we
can replace one uncountable compact metrizable space by another and
absorb a countable c₀ sum. Countably infinite compacta of finite
Cantor–Bendixson rank instead give an explicit c₀ sum of the spaces
of functions on the second factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {K L : Type*} [TopologicalSpace K] [CompactSpace K] [TopologicalSpace L] [CompactSpace L]
  (X : Type*) [TopologicalSpace X]

section

variable [MetrizableSpace K] (hK : ¬ Countable K)

include hK

/-- Vector-valued continuous functions on an uncountable compact metrizable
space absorb their own c₀ sum. -/
theorem nonempty_vector_equiv_selfC0_of_uncountable :
    Nonempty (C(K, E) ≃L[ℝ] C₀(ℕ, C(K, E))) :=
  (nonempty_equiv_selfC0_of_uncountable hK).map (vectorizeSumEquiv E)

/-- All nonempty finite powers of these function spaces are isomorphic. -/
theorem nonempty_vector_power_of_uncountable (I : Type*) [Finite I] [Nonempty I] :
    Nonempty ((I → C(K, E)) ≃L[ℝ] C(K, E)) := by
  obtain ⟨e⟩ := nonempty_vector_equiv_selfC0_of_uncountable E hK
  exact nonempty_power_equiv_of_square (doubleSelf e).symm I

/-- A first factor as above suffices for self-similarity on a product,
even with an arbitrary second factor. -/
theorem nonempty_vector_c0_prod_equiv_selfC0_of_uncountable :
    Nonempty (C₀(K × X, E) ≃L[ℝ] C₀(ℕ, C₀(K × X, E))) :=
  (nonempty_equiv_selfC0_of_uncountable hK).map (vectorizeProdSumEquiv E)

variable [CompactSpace X]

/-- The compact product absorbs a countable c₀ sum. -/
theorem nonempty_vector_prod_equiv_selfC0_of_uncountable :
    Nonempty (C(K × X, E) ≃L[ℝ] C₀(ℕ, C(K × X, E))) :=
  (nonempty_equiv_selfC0_of_uncountable hK).map (vectorizeCompactProdSumEquiv E)

/-- Miljutin's theorem persists on taking a product with a fixed compact factor. -/
theorem nonempty_vector_prod_equiv_of_uncountable [MetrizableSpace L] (hL : ¬ Countable L) :
    Nonempty (C(K × X, E) ≃L[ℝ] C(L × X, E)) := by
  obtain ⟨e⟩ := nonempty_continuousLinearEquiv_cc_of_uncountable hK hL
  exact ⟨prodCongr E e (ContinuousLinearEquiv.refl ℝ C(X, ℝ))⟩

end

variable (K) [T2Space K] [FiniteCantorBendixsonRankSpace K] [Countable K] [Infinite K]

/-- A countably infinite finite-rank first factor gives a c₀ sum for
functions vanishing at infinity on the product. -/
theorem nonempty_vector_c0_prod_equiv_c0_of_finiteRank :
    Nonempty (C₀(K × X, E) ≃L[ℝ] C₀(ℕ, C₀(X, E))) := by
  obtain ⟨e⟩ := nonempty_vector_equiv_c0_nat_of_finiteRank C₀(X, E) K
  exact ⟨C0.compactCurryIsometry.toContinuousLinearEquiv.trans e⟩

/-- A countably infinite finite-rank first factor gives a c₀ sum on a
compact product. -/
theorem nonempty_vector_prod_equiv_c0_of_finiteRank [CompactSpace X] :
    Nonempty (C(K × X, E) ≃L[ℝ] C₀(ℕ, C(X, E))) := by
  obtain ⟨e⟩ := nonempty_vector_equiv_c0_nat_of_finiteRank C(X, E) K
  exact ⟨(curryIsometry (K := K) (L := X) (E := E)).toContinuousLinearEquiv.trans e⟩

end TopologyByExample.BanachCK
