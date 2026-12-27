/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.TensorProduct
public import TopologyByExample.Theorems.BanachCK.TensorCompact

/-!
# Products of compact spaces in the isomorphism theory of C(K)

Products preserve isomorphism and complemented embeddability of
the corresponding spaces of continuous functions, even after
passage to arbitrary real Banach coefficients.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK

variable {K L M N : Type*} [TopologicalSpace K] [CompactSpace K] [TopologicalSpace L]
  [CompactSpace L] [TopologicalSpace M] [CompactSpace M] [TopologicalSpace N] [CompactSpace N]

/-- Regard an isomorphism on compact domains as one on C₀. -/
def toC0Equiv (e : C(K, ℝ) ≃L[ℝ] C(L, ℝ)) : C₀(K, ℝ) ≃L[ℝ] C₀(L, ℝ) :=
  (compactEquivZeroAtInfty.symm.toContinuousLinearEquiv.trans e).trans
    compactEquivZeroAtInfty.toContinuousLinearEquiv

/-- Regard a complemented embedding on compact domains as one on C₀. -/
def toC0ComplementedEmbedding (c : ComplementedEmbedding ℝ C(K, ℝ) C(L, ℝ)) :
    ComplementedEmbedding ℝ C₀(K, ℝ) C₀(L, ℝ) :=
  ((ComplementedEmbedding.ofEquiv compactEquivZeroAtInfty.symm.toContinuousLinearEquiv).trans
    c).trans (.ofEquiv compactEquivZeroAtInfty.toContinuousLinearEquiv)

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- Scalar isomorphisms in the two factors induce a vector-valued
isomorphism on the product. -/
def prodCongr (e : C(K, ℝ) ≃L[ℝ] C(L, ℝ)) (d : C(M, ℝ) ≃L[ℝ] C(N, ℝ)) :
    C(K × M, E) ≃L[ℝ] C(L × N, E) :=
  ((vectorCompactEquivZeroAtInfty E).toContinuousLinearEquiv.trans
    (C0.prodCongr E (toC0Equiv e) (toC0Equiv d))).trans
    (vectorCompactEquivZeroAtInfty E).symm.toContinuousLinearEquiv

/-- Scalar complemented embeddings in the two factors give a complemented
embedding on the product for arbitrary Banach coefficients. -/
def prodComplementedEmbedding (c : ComplementedEmbedding ℝ C(K, ℝ) C(L, ℝ))
    (b : ComplementedEmbedding ℝ C(M, ℝ) C(N, ℝ)) :
    ComplementedEmbedding ℝ C(K × M, E) C(L × N, E) :=
  ((ComplementedEmbedding.ofEquiv (vectorCompactEquivZeroAtInfty E).toContinuousLinearEquiv).trans
    (C0.prodComplementedEmbedding E (toC0ComplementedEmbedding c)
      (toC0ComplementedEmbedding b))).trans
    (.ofEquiv (vectorCompactEquivZeroAtInfty E).symm.toContinuousLinearEquiv)

end TopologyByExample.BanachCK
