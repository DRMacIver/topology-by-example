/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cardinals.Powerset
public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.Cohen.Inclusion
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Counting countable subsets inside a model of CH

A family of size at most the first uncountable cardinal still has at most that
many countable subsets. The enumerations used for this bound belong to the model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
The reduction to the general cardinal bounds was written by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A B f x y : ZFSet.{u}}

/-- A value of a total internal function occurs in its graph. -/
theorem graph (hf : ZFSet.IsFunc A B f) (hx : x ∈ A) : ZFSet.pair x (apply f x) ∈ f :=
  pair_apply_mem_of_isFunc hf hx

/-- Membership in the range of a total function. -/
theorem range_iff (hf : ZFSet.IsFunc A B f) :
    y ∈ ran f ↔ ∃ x ∈ A, apply f x = y := by
  rw [mem_ran_iff (isFunction_of_isFunc hf), dom_eq_of_isFunc hf]
  exact exists_congr fun _ ↦ and_congr_right fun _ ↦ eq_comm

/-- Cardinality bound for the set of internal sequences from a small set. -/
theorem smallIn_sequences (h : SmallIn M A) (ha : A ∈ M) (hCH : CHIn M) :
    SmallIn M (funsIn M ZFSet.omega A) :=
  hasInjectionIn_funsIn_omega_of_inj_aleph1 hCH ha h

/-- The binary relation saying that the second argument enumerates the first. -/
theorem definable_range : Definable2 M (fun S g ↦ ran g = S) := by
  zfdef

/-- In a model of CH a set of size at most ℵ₁ has at most ℵ₁ countable subsets. -/
theorem smallIn_countable_subsets (h : SmallIn M A) (ha : A ∈ M) (hCH : CHIn M) :
    SmallIn M (cntSubsetsIn M A) :=
  size_countable_subsets 0 hCH ha h

end TopologyByExample.Forcing.CohenSymmetry
