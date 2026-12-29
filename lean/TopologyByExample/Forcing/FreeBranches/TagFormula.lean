/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.AntichainNames
public import TopologyByExample.Forcing.FreeBranches.TotalName
public import TopologyByExample.Forcing.Boolean.Uniform
public import TopologyByExample.Forcing.Boolean.CheckTerm
public import TopologyByExample.Forcing.Iteration.Iterand.Names
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.PointChains.Formula.Terms

/-!
# Formulas for interpreting tags

An index is used only when the forcing order it records forces it
to describe a thin relation. The ordinal and its finite subsets are
parameters so the formula also makes sense for arbitrary order codes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel TreePoset CaptureFormula FarRelationRows
open PointProduct.Single.Formula (term_fst term_snd)

/-- The assertion about the evaluated fields of one tag. -/
theorem uniform_namedTag : Uniform.{u} fun _ _ ρ ↦
    Tag (decodes (ρ 0)) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold Tag decodes Bound
  uform_auto [term_fst, term_snd]

/-- The assertion about an entire index in a generic extension. -/
theorem uniform_namedIndex : Uniform.{u} fun V _ ρ ↦
    ∃ S ∈ V, FreePoset.Thin V S ∧ Codes (decodes (ρ 0)) (ρ 1) (ρ 2) S (ρ 3) := by
  unfold Codes Tag decodes Bound
  uform_auto [term_fst, term_snd, FreePoset.uniform_thin]

/-- The name for the generic filter with the empty set as top. -/
theorem term_generic : Term.{u} fun _ _ ρ ↦ gDot (ρ 0) ∅ := by
  refine Term.of_mem (fun _ _ _ h ↦ Iterand.gDot_mem_of_mem (h 0)) ?_
  have h : Uniform.{u} fun _ _ ρ ↦
      ∃ p ∈ ρ 1, ρ 0 = ZFSet.pair (check ∅ p) p := by uform_auto [Term.checkName]
  exact h.of_iff fun _ _ _ _ ↦ mem_gDot.symm

/-- In the ground model, the index must work in all generic extensions. -/
@[expose] def ForcesIndex (V : Set ZFSet.{u}) (W F L i : ZFSet.{u}) : Prop :=
  uniform_namedIndex.Forced V W L ∅ (envCons (gDot W ∅) (envCons (check ∅ W)
    (envCons (check ∅ F) fun _ ↦ check ∅ i)))

theorem uniform_forcesIndex : Uniform.{u} fun V _ ρ ↦
    ForcesIndex V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold ForcesIndex
  refine uniform_namedIndex.forced_terms (.var 0) (.var 2) .empty
    (e := fun _ _ ρ ↦ envCons (gDot (ρ 0) ∅) (envCons (check ∅ (ρ 0))
      (envCons (check ∅ (ρ 1)) fun _ ↦ check ∅ (ρ 3)))) ?_
  rintro (_ | _ | _ | _)
  exacts [term_generic, .checkName .empty (.var 0), .checkName .empty (.var 1),
    .checkName .empty (.var 3)]

end TopologyByExample.Forcing.FreeBranches
