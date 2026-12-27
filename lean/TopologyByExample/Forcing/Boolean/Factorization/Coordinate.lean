/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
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
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily

/-!
# The second coordinate in the intermediate model

The graph that evaluates the second name of a pair is definable in the
first extension. The evaluation graph of the ground pool suffices, so no
unbounded valuation predicate in the extension is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TwoStep

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (D : ForcedPosetData M P)
  (G : Set ZFSet.{u})

open Classical in
/-- Read the second name of a pair from the ground pool, with default `∅` off the product. -/
def readPair (s : ZFSet.{u}) : ZFSet.{u} :=
  if h : ∃ σ ∈ D.B, ∃ p ∈ P.P, s = ZFSet.pair p σ then val G h.choose else ∅

variable {D G} {p σ : ZFSet.{u}}

theorem readPair_eq (hp : p ∈ P.P) (hσ : σ ∈ D.B) :
    readPair D G (ZFSet.pair p σ) = val G σ := by
  have h : ∃ τ ∈ D.B, ∃ q ∈ P.P, ZFSet.pair p σ = ZFSet.pair q τ :=
    ⟨σ, hσ, p, hp, rfl⟩
  rw [readPair, dite_eq_left h]
  obtain ⟨_, _, he⟩ := h.choose_spec.2
  exact congrArg (val G) (ZFSet.pair_inj.mp he).2.symm

theorem readPair_of_mem (hs : ZFSet.pair p σ ∈ twoStepP M P D) :
    readPair D G (ZFSet.pair p σ) = val G σ :=
  readPair_eq (mem_twoStepP.mp hs).1 (mem_twoStepP.mp hs).2.1

theorem readPair_definable (D : ForcedPosetData M P) (hG : IsGeneric P G) :
    Definable2 (M.extend P hG).carrier (fun s t ↦ t = readPair D G s) := by
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  obtain ⟨E, he, hen, hv⟩ := exists_evalGraph_name P D.B_mem
  have hm : val G E ∈ (M.extend P hG).carrier := ⟨E, he, hen, rfl⟩
  have hd := Delta0Pred.bex_const trans (hsub P.P_mem) (Delta0Pred.isPair trans nonempty 0 1 2)
  have hw := Delta0Pred.bex_const trans (hsub D.B_mem)
    (hd.and (Delta0Pred.pair_mem_const trans nonempty hm 0 2))
  have hz := (Delta0Pred.bex_const trans (hsub D.B_mem) hd).not.and
    (Delta0Pred.eq_const (empty_mem _) 1)
  refine (hw.or hz).toDefinable.of_iff fun ρ _ ↦ ?_
  change ((∃ τ ∈ D.B, (∃ p ∈ P.P, ρ 0 = ZFSet.pair p τ) ∧
      ZFSet.pair τ (ρ 1) ∈ val G E) ∨
    (¬∃ τ ∈ D.B, ∃ p ∈ P.P, ρ 0 = ZFSet.pair p τ) ∧ ρ 1 = ∅) ↔ ρ 1 = readPair D G (ρ 0)
  constructor
  · rintro (⟨τ, ht, ⟨p, hp, he⟩, hmem⟩ | ⟨hn, hz⟩)
    · rw [he, readPair_eq hp ht]
      obtain ⟨τ', -, -, he'⟩ := (hv hG.one_mem _).mp hmem
      obtain ⟨rfl, he''⟩ := ZFSet.pair_inj.mp he'
      exact he''
    · rw [readPair, dite_eq_right hn]
      exact hz
  · intro ht
    by_cases h : ∃ τ ∈ D.B, ∃ p ∈ P.P, ρ 0 = ZFSet.pair p τ
    · obtain ⟨τ, hτ, p, hp, he⟩ := h
      rw [he, readPair_eq hp hτ] at ht
      exact .inl ⟨τ, hτ, ⟨p, hp, he⟩, (hv hG.one_mem _).mpr
        ⟨τ, hτ, D.B_names _ hτ, by rw [ht]⟩⟩
    · rw [readPair, dite_eq_right h] at ht
      exact .inr ⟨h, ht⟩

end TopologyByExample.Forcing.TwoStep
