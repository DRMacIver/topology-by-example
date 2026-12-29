/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.AllIndices
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.PointChains.Formula.Terms

/-!
# Uniform definition of the preparation

The countable systems of records and the ordering relation can each
be specified by one formula, independent of the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel TreePoset CaptureFormula FarRelationRows
open PointProduct.Single.Formula (term_fst term_snd)

/-- The order preparing every ccc preorder on the first uncountable ordinal. -/
@[expose] def allOrders (V : Set ZFSet.{u}) [TransitiveModel V] : ForcingPoset V :=
  prep family_mem

private theorem term_records : Term.{u} fun V _ _ ↦ records (family V) (aleph1In V) := by
  refine Term.of_mem (fun _ _ _ _ ↦ records_mem family_mem aleph1In_mem) ?_
  have h : Uniform.{u} fun V _ ρ ↦
      ρ 0 ∈ ZFSet.prod (family V) (ZFSet.prod (ZFSet.sUnion (family V)) (aleph1In V)) ∧
        fst (snd (ρ 0)) ∈ fst (ρ 0) := by uform_auto [term_family, term_fst, term_snd]
  exact h.of_iff fun _ _ _ _ ↦ by rw [records, ZFSet.mem_sep, marks]

private theorem term_systems : Term.{u} fun V _ _ ↦ (allOrders V).P := by
  refine Term.of_mem (fun V _ _ _ ↦ (allOrders V).P_mem) ?_
  have h : Uniform.{u} fun V _ ρ ↦
      ρ 0 ∈ cntSubsetsIn V (records (family V) (aleph1In V)) ∧ Coherent (ρ 0) := by
    unfold Coherent ord
    uform_auto [term_records, term_fst, term_snd]
  exact h.of_iff fun _ _ _ _ ↦ ZFSet.mem_sep.symm

private theorem term_order : Term.{u} fun V _ _ ↦ (allOrders V).le := by
  refine Term.of_mem (fun V _ _ _ ↦ (allOrders V).le_mem) ?_
  have h : Uniform.{u} fun V _ ρ ↦ ∃ q ∈ (allOrders V).P, ∃ p ∈ (allOrders V).P,
      ρ 0 = ZFSet.pair q p ∧ Extends (family V) q p := by
    unfold Extends Active Old
    uform_auto [term_systems, term_family, term_fst, term_snd]
  exact h.of_iff fun _ _ _ _ ↦ ZFSet.mem_pairSep.symm

/-- Both the carrier and the comparison relation are given by uniform formulas. -/
theorem uniform_allOrders : Uniform.{u} fun V _ ρ ↦
    ρ 0 = (allOrders V).P ∧ ρ 1 = (allOrders V).le := by
  uform_auto [term_systems, term_order]

end TopologyByExample.Forcing.FreeBranches
