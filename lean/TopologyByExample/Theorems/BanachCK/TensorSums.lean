/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.CompactCurry
public import TopologyByExample.Theorems.BanachCK.TensorCompact

/-!
# Isomorphisms with sums of spaces of continuous functions

Flatten a family of scalar functions, vectorize the isomorphism and
then curry. This lifts isomorphisms between c₀ sums with arbitrary
index sets. It also permits carrying an additional product factor
on the domains.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {K L X I J : Type*} [TopologicalSpace K] [CompactSpace K] [TopologicalSpace L] [CompactSpace L]
  [TopologicalSpace X] [TopologicalSpace I] [TopologicalSpace J]

/-- Vectorize a scalar isomorphism onto a family of functions on a compact domain. -/
def vectorizeSumEquiv (e : C(K, ℝ) ≃L[ℝ] C₀(I, C(L, ℝ))) :
    C(K, E) ≃L[ℝ] C₀(I, C(L, E)) :=
  let a := (C0.curryCompactIsometry (X := I) (K := L) (E := ℝ)).toContinuousLinearEquiv
  let b := (C0.curryCompactIsometry (X := I) (K := L) (E := E)).toContinuousLinearEquiv
  (vectorizeEquivC0 E (e.trans a.symm)).trans b

/-- Vectorize isomorphisms between families of functions, allowing different
index spaces and different compact domains. -/
def vectorizeSumsEquiv (e : C₀(I, C(K, ℝ)) ≃L[ℝ] C₀(J, C(L, ℝ))) :
    C₀(I, C(K, E)) ≃L[ℝ] C₀(J, C(L, E)) := by
  let a := (C0.curryCompactIsometry (X := I) (K := K) (E := ℝ)).toContinuousLinearEquiv
  let b := (C0.curryCompactIsometry (X := J) (K := L) (E := ℝ)).toContinuousLinearEquiv
  let c := (C0.curryCompactIsometry (X := I) (K := K) (E := E)).toContinuousLinearEquiv
  let d := (C0.curryCompactIsometry (X := J) (K := L) (E := E)).toContinuousLinearEquiv
  exact (c.symm.trans (C0.vectorizeEquiv E ((a.trans e).trans b.symm))).trans d

/-- A sum decomposition for scalar functions passes to the product with
any auxiliary space. -/
def vectorizeProdSumEquiv (e : C(K, ℝ) ≃L[ℝ] C₀(I, C(L, ℝ))) :
    C₀(K × X, E) ≃L[ℝ] C₀(I, C₀(L × X, E)) :=
  let a := (C0.compactCurryIsometry (K := K) (X := X) (E := E)).toContinuousLinearEquiv
  let b := (C0.compactCurryIsometry (K := L) (X := X) (E := E)).toContinuousLinearEquiv
  (a.trans (vectorizeSumEquiv C₀(X, E) e)).trans (C0.postcomposeEquiv b.symm)

/-- Compact-domain form of the product decomposition. -/
def vectorizeCompactProdSumEquiv [CompactSpace X] (e : C(K, ℝ) ≃L[ℝ] C₀(I, C(L, ℝ))) :
    C(K × X, E) ≃L[ℝ] C₀(I, C(L × X, E)) :=
  let a := (curryIsometry (K := K) (L := X) (E := E)).toContinuousLinearEquiv
  let b := (curryIsometry (K := L) (L := X) (E := E)).toContinuousLinearEquiv
  (a.trans (vectorizeSumEquiv C(X, E) e)).trans (C0.postcomposeEquiv b.symm)

end TopologyByExample.BanachCK
