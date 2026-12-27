/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Curry
public import TopologyByExample.Theorems.BanachCK.TensorFunctor

/-!
# Products and operators on functions vanishing at infinity

An isomorphism for scalar functions in each factor induces an isomorphism
for functions on the product, with arbitrary Banach coefficients. The
same construction preserves complemented embeddings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

variable {X Y Z W E F : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z] [TopologicalSpace W]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Postcomposition by an isomorphism of coefficient spaces. -/
def postcomposeEquiv (e : E ≃L[ℝ] F) : C₀(X, E) ≃L[ℝ] C₀(X, F) :=
  ContinuousLinearEquiv.ofContinuousLinearMap
    (postcompose e.toContinuousLinearMap) (postcompose e.symm.toContinuousLinearMap)
    (ContinuousLinearMap.ext fun f ↦ ZeroAtInftyContinuousMap.ext fun x ↦ e.apply_symm_apply (f x))
    (ContinuousLinearMap.ext fun f ↦ ZeroAtInftyContinuousMap.ext fun x ↦ e.symm_apply_apply (f x))

/-- The coefficient isomorphism acts pointwise. -/
@[simp] theorem postcomposeEquiv_apply (e : E ≃L[ℝ] F) (f : C₀(X, E)) (x : X) :
    postcomposeEquiv e f x = e (f x) := rfl

/-- Postcomposition by a complemented embedding of the coefficient spaces. -/
def postcomposeComplementedEmbedding (c : ComplementedEmbedding ℝ E F) :
    ComplementedEmbedding ℝ C₀(X, E) C₀(X, F) where
  embed := postcompose c.embed
  proj := postcompose c.proj
  proj_comp_embed :=
    ContinuousLinearMap.ext fun f ↦ ZeroAtInftyContinuousMap.ext fun x ↦ c.proj_embed (f x)

variable (E) [CompleteSpace E]

/-- Scalar isomorphisms in the two variables induce a vector-valued
isomorphism on a product. -/
def prodCongr (e : C₀(X, ℝ) ≃L[ℝ] C₀(Y, ℝ)) (d : C₀(Z, ℝ) ≃L[ℝ] C₀(W, ℝ)) :
    C₀(X × Z, E) ≃L[ℝ] C₀(Y × W, E) :=
  ((curryIsometry.toContinuousLinearEquiv.trans (vectorizeEquiv C₀(Z, E) e)).trans
    (postcomposeEquiv (vectorizeEquiv E d))).trans curryIsometry.symm.toContinuousLinearEquiv

/-- Scalar complemented embeddings in the two variables induce a
vector-valued complemented embedding on a product. -/
def prodComplementedEmbedding (c : ComplementedEmbedding ℝ C₀(X, ℝ) C₀(Y, ℝ))
    (b : ComplementedEmbedding ℝ C₀(Z, ℝ) C₀(W, ℝ)) :
    ComplementedEmbedding ℝ C₀(X × Z, E) C₀(Y × W, E) :=
  (((ComplementedEmbedding.ofEquiv curryIsometry.toContinuousLinearEquiv).trans
    (vectorizeComplementedEmbedding C₀(Z, E) c)).trans
    (postcomposeComplementedEmbedding (vectorizeComplementedEmbedding E b))).trans
    (.ofEquiv curryIsometry.symm.toContinuousLinearEquiv)

end TopologyByExample.BanachCK.C0
