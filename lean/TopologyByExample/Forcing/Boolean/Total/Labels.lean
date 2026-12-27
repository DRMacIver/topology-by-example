/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Label.Basic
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
import TopologyByExample.Forcing.Iteration.MixName

/-!
# Uniform totalization of names in a fixed pool

A name in the pool can be partial as a condition. A single total name in
the same pool agrees with it wherever it denotes a condition. Use the
existing mixing lemma with the singleton antichain consisting of the top.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcedPosetData

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (D : ForcedPosetData M P)
  {p σ : ZFSet.{u}}

/-- Names in the prescribed pool that are forced everywhere to belong to the iterand. -/
def totalLabels : GroundLabels M.carrier where
  X := ZFSet.sep (fun σ ↦ ZFSet.pair P.one σ ∈ twoStepP M P D) D.B
  one := D.qOne
  mem := sep_mem_of_definable (P := fun σ ↦ ZFSet.pair P.one σ ∈ twoStepP M P D)
    (((Delta0Pred.pair_mem_const trans nonempty (twoStepP_mem M P D) 0 1).spec
      P.one_mem).toDefinable) D.B_mem
  one_mem := ZFSet.mem_sep.mpr ⟨D.Q_one_mem_B, pair_one_mem_twoStepP P.one_mem_P⟩

theorem mem_totalLabels :
    σ ∈ D.totalLabels.X ↔ σ ∈ D.B ∧ ForcesMem P P.one σ D.qP := by
  change σ ∈ ZFSet.sep (fun x ↦ ZFSet.pair P.one x ∈ twoStepP M P D) D.B ↔ _
  rw [ZFSet.mem_sep, mem_twoStepP]
  exact ⟨fun h ↦ ⟨h.1, h.2.2.2⟩, fun h ↦ ⟨h.1, P.one_mem_P, h⟩⟩

theorem pair_of_total (hp : p ∈ P.P) (hσ : σ ∈ D.totalLabels.X) :
    ZFSet.pair p σ ∈ twoStepP M P D := by
  obtain ⟨ht, hf⟩ := D.mem_totalLabels.mp hσ
  exact mem_twoStepP.mpr ⟨hp, ht, hf.mono (P.le_one _ hp)⟩

/-- The same total replacement works under all first-stage conditions. -/
theorem exists_total (hσ : σ ∈ D.B) :
    ∃ τ ∈ D.totalLabels.X, ∀ p, ForcesMem P p σ D.qP → ForcesEq P p τ σ := by
  have ha : P.IsAntichain {P.one} := by
    refine ⟨fun _ h ↦ ?_, fun a ha b hb h ↦ ?_⟩
    · rw [ZFSet.mem_singleton] at h
      exact h.symm ▸ P.one_mem_P
    · exact (h ((ZFSet.mem_singleton.mp ha).trans (ZFSet.mem_singleton.mp hb).symm)).elim
  have hd : Definable2 M.carrier (fun _ τ ↦ τ = σ) :=
    DefinablePred.eq_const (trans D.B_mem hσ) 1
  obtain ⟨τ, ht, hf, he⟩ := CSIterMix.name D (singleton_mem P.one_mem) ha hd
    (fun _ _ _ _ a b ↦ a.trans b.symm)
  exact ⟨τ, D.mem_totalLabels.mpr ⟨ht, hf⟩, fun p hp ↦ he P.one
    (ZFSet.mem_singleton.mpr rfl) σ hσ rfl p hp.mem_P (P.le_one _ hp.mem_P) hp⟩

end TopologyByExample.Forcing.ForcedPosetData
