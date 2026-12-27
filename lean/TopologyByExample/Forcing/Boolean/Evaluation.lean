/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Name
public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily

/-!
# The evaluation function in the extension

On a ground set of names their evaluation is a function in the
extension. This also works for entries of a ground table. In particular
the table need not have been built from nice names or names for ground
objects.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V)
  {A T i σ x : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Name for the evaluation function restricted to the names in A. -/
def evaluation (ha : A ∈ V) : P.Name :=
  ⟨_, (exists_evalGraph_name P ha).choose_spec.1,
    (exists_evalGraph_name P ha).choose_spec.2.1⟩

theorem pair_mem_evaluation (ha : A ∈ V) (hg : IsGeneric P G) :
    ZFSet.pair σ x ∈ (P.evaluation ha).eval hg ↔ σ ∈ A ∧ IsName P.P σ ∧ val G σ = x := by
  refine ((exists_evalGraph_name P ha).choose_spec.2.2 hg.one_mem _).trans ?_
  constructor
  · rintro ⟨_, h, hn, e⟩
    obtain ⟨rfl, he⟩ := ZFSet.pair_inj.mp e
    exact ⟨h, hn, he.symm⟩
  rintro ⟨h, hn, rfl⟩
  exact ⟨_, h, hn, rfl⟩

theorem evaluation_func (ha : A ∈ V) (hg : IsGeneric P G) :
    IsFunction ((P.evaluation ha).eval hg) := by
  constructor
  · intro z hz
    obtain ⟨a, _, _, rfl⟩ :=
      ((exists_evalGraph_name P ha).choose_spec.2.2 hg.one_mem z).mp hz
    exact ⟨_, _, rfl⟩
  · intro a b c hb hc
    exact ((P.pair_mem_evaluation ha hg).mp hb).2.2.symm.trans
      ((P.pair_mem_evaluation ha hg).mp hc).2.2

theorem apply_evaluation (ha : A ∈ V) (hg : IsGeneric P G)
    (hs : σ ∈ A) (hn : IsName P.P σ) :
    apply ((P.evaluation ha).eval hg) σ = val G σ :=
  apply_eq_of_mem (P.evaluation_func ha hg) ((P.pair_mem_evaluation ha hg).mpr ⟨hs, hn, rfl⟩)

/-- Evaluation on a ground set of names is definable in any model
containing the extension. -/
theorem eval_def (hg : IsGeneric P G) {N : Set ZFSet.{u}} [TransitiveModel N]
    (h : genericExtension V P.P G ⊆ N) (ha : A ∈ V) :
    Definable2 N (fun σ x ↦ σ ∈ A ∧ IsName P.P σ ∧ val G σ = x) :=
  (Delta0Pred.pair_mem_const trans nonempty
    (h ((P.evaluation ha).eval_mem hg)) 0 1).toDefinable.of_iff fun _ _ ↦
      P.pair_mem_evaluation ha hg

/-- Name of a function evaluating every name occurring as a table entry. -/
def tableReader (ht : T ∈ V) : P.Name :=
  P.evaluation (powersetIn_mem (sUnion_mem (ran_mem ht)))

theorem read_table (ht : T ∈ V) (hg : IsGeneric P G)
    (hi : i ∈ V) (hn : IsName P.P (apply T i)) :
    apply ((P.tableReader ht).eval hg) (apply T i) = val G (apply T i) := by
  refine P.apply_evaluation _ hg ((mem_powersetIn (sUnion_mem (ran_mem ht))).mpr
    ⟨apply_mem ht hi, ?_⟩) hn
  intro x hx
  obtain ⟨b, hb, h⟩ := ZFSet.mem_sUnion.mp hx
  exact ZFSet.mem_sUnion.mpr ⟨b, (ZFSet.mem_sep.mp hb).1, h⟩

end TopologyByExample.Forcing.ForcingPoset
