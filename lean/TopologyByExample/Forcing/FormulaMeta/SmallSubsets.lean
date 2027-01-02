/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Formula.Membership
public import TopologyByExample.Forcing.Capture.Frame.Formula.Terms
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.FormulaMeta.Lib
public import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# Uniform terms for countable and finite subsets

An iterand with promises often uses both operations several times, including
under a bound variable. Register the operations so `uform_auto` can compose them
with any uniform term.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FormulaMeta

open TransitiveModel TreePoset CaptureFormula

variable {Δ : Set ZFSet.{u} → Prop}

variable {t : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- A uniform term for finite subsets in the model. -/
@[zf_term] theorem term_finSubsetsIn (ht : TermOver Δ t) :
    TermOver Δ fun V _ ρ ↦ finSubsetsIn V (t V ρ) := by
  have h : TermOver Δ fun V _ ρ ↦ finSubsetsIn V (ρ 0) := by
    refine TermOver.of_mem (fun _ _ _ h ↦ finSubsetsIn_mem (h 0)) ?_
    have hp : UniformOver Δ fun V _ ρ ↦ ρ 0 ⊆ ρ 1 ∧ IsFiniteIn V (ρ 0) := by uform_auto
    exact hp.of_iff fun _ _ _ h ↦ (and_iff_right (h 0)).symm.trans (mem_finSubsetsIn (h 1)).symm
  exact h.substitute (.last ht)

/-- A uniform term for countable subsets in the model. -/
@[zf_term] theorem term_cntSubsetsIn (ht : TermOver Δ t) :
    TermOver Δ fun V _ ρ ↦ cntSubsetsIn V (t V ρ) := by
  have h : TermOver Δ fun V _ ρ ↦ cntSubsetsIn V (ρ 0) := by
    refine TermOver.of_mem (fun _ _ _ h ↦ cntSubsetsIn_mem (h 0)) ?_
    have hp : UniformOver Δ fun V _ ρ ↦ ρ 0 ⊆ ρ 1 ∧ IsCountableIn V (ρ 0) := by uform_auto
    exact hp.of_iff fun _ _ _ h ↦ (and_iff_right (h 0)).symm.trans (mem_cntSubsetsIn (h 1)).symm
  exact h.substitute (.last ht)

/-- A bijection can be quantified over the model. -/
@[zf_formula] theorem u_hasBijectionIn :
    UniformOver Δ fun V _ ρ ↦ HasBijectionIn V (ρ 0) (ρ 1) := by
  unfold HasBijectionIn IsBijection IsSurjection
  uform_auto

end TopologyByExample.Forcing.FormulaMeta
