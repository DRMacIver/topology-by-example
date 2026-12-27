/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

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
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily
import TopologyByExample.Forcing.LaverHitting.Names
import TopologyByExample.Forcing.QSetIteration.Truth

/-!
# Maximum principle for arbitrary existential forcing statements

First use collection on the domain of conditions forcing a specific
witness. Then mix along a maximal antichain. The mixing argument follows
`NoNewReals.MixName`, written by Claude under the direction of David R.
MacIver, with no prior restriction to a set of names for the witnesses.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.StageChoice

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {ν : ℕ → ZFSet.{u}}

/-- A forced existential statement has a single name witnessing it below the
largest condition. The matrix is an arbitrary first-order formula. -/
theorem maximum {φ : ZFFormula} (hm : ∀ i, ν i ∈ M.carrier)
    (hn : ∀ i, IsName P.P (ν i)) (he : Forces P (.ex φ) P.one ν) :
    ∃ σ ∈ M.carrier, IsName P.P σ ∧ Forces P φ P.one (envCons σ ν) := by
  let R (p σ : ZFSet.{u}) := IsName P.P σ ∧ Forces P φ p (envCons σ ν)
  have hr : Definable2 M.carrier R := by
    have hd := definable_forces_cons M P φ hm
    unfold R
    zfdef [hd, definable1_isName P.P_mem]
  let D := ZFSet.sep (fun p ↦ ∃ σ ∈ M.carrier, R p σ) P.P
  have hd : D ∈ M.carrier := sep_mem_of_definable (by zfdef [hr]) P.P_mem
  obtain ⟨B, hb, hs⟩ := collection_of_definable hr hd fun _ h ↦ (ZFSet.mem_sep.mp h).2
  let A := ZFSet.sep (IsName P.P) B
  have ha : A ∈ M.carrier := sep_mem_of_definable (definable1_isName P.P_mem) hb
  have han : ∀ σ ∈ A, IsName P.P σ := fun _ h ↦ (ZFSet.mem_sep.mp h).2
  rw [Forces] at he
  obtain ⟨E, μ, hE, hac, hspec, hp, hμ, hμn⟩ :=
    mixName_exists M P P.one_mem_P ha han hr fun p hple hpo ↦ by
      obtain ⟨q, hq, hqp, σ, hσ, hσn, hf⟩ := he.2 p hple hpo
      obtain ⟨τ, hτ, hτr⟩ := hs q (ZFSet.mem_sep.mpr ⟨hq, σ, hσ, hσn, hf⟩)
      exact ⟨q, hq, hqp, τ, ZFSet.mem_sep.mpr ⟨hτ, hτr.1⟩, hτr⟩
  have mem {σ} (h : σ ∈ M.carrier) (i : ℕ) : envCons σ ν i ∈ M.carrier := by
    cases i
    exacts [h, hm _]
  have name {σ} (h : IsName P.P σ) (i : ℕ) : IsName P.P (envCons σ ν i) := by
    cases i
    exacts [h, hn _]
  refine ⟨μ, hμ, hμn, (forces_iff_forall_generic M P φ P.one_mem_P (mem hμ)
    (name hμn)).mpr fun G hG htop ↦ ?_⟩
  obtain ⟨p, hpg, hpe⟩ := LaverHitting.generic_meets hG htop hE hac.1 hp
  obtain ⟨-, τ, hτ, ⟨hτn, hf⟩, heq⟩ := hspec p hpe
  have hτm := trans ha hτ
  have hev := (truth_eq hG hμ hτm hμn hτn).mpr ⟨p, hpg, heq⟩
  have eq : val G ∘ envCons μ ν = val G ∘ envCons τ ν := by
    funext i
    cases i
    exacts [hev, rfl]
  rw [eq]
  exact (truth_lemma hG φ (mem hτm) (name hτn)).mpr ⟨p, hpg, hf⟩

end TopologyByExample.Forcing.StageChoice
