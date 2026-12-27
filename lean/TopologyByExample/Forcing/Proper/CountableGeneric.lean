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
# Countable collections of dense sets for proper forcing

For each countable ground-model family of dense sets a generic filter
contains a condition generic over some countable set containing that
family. The countable set need not be fixed in advance.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Being generic over a variable set is definable in the ground model. -/
theorem definable2_isNGenericIn (P : ForcingPoset M) :
    Definable2 M (IsNGenericIn M P) := by
  refine (((pureDelta0_isNGeneric.toDefinablePred (M := M)).spec P.P_mem).spec
    P.le_mem).of_iff fun ρ _ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
  · intro h D hd hsub hden v hv
    obtain ⟨a, ha, ha', hc⟩ := h D hd ⟨hsub, hden⟩ v (ForcingPoset.Le.mem_left hv) hv
    exact ⟨a, ZFSet.mem_inter.mpr ⟨ha, ha'⟩, hc⟩
  rintro h D hd ⟨hsub, hden⟩ v _ hv
  obtain ⟨a, ha, hc⟩ := h D hd hsub hden v hv
  exact ⟨a, (ZFSet.mem_inter.mp ha).1, (ZFSet.mem_inter.mp ha).2, hc⟩

/-- A proper generic filter contains a master condition for some countable
set containing any prescribed countable set of parameters. -/
theorem proper_generic_countable (P : ForcingPoset M) (hP : IsProperIn M P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {X : ZFSet.{u}} (hX : X ∈ M)
    (hc : IsCountableIn M X) :
    ∃ N ∈ M, X ⊆ N ∧ IsCountableIn M N ∧ ∃ q ∈ G, IsNGenericIn M P N q := by
  have ht := TransitiveModel.trans (M := M)
  have hpar := TransitiveModel.insert_mem (TransitiveModel.powersetIn_mem P.P_mem)
    (TransitiveModel.insert_mem P.le_mem hX)
  obtain ⟨θ, hθ, hr, h1, hh⟩ := exists_regular_uncountable_cardinal_with hpar
  let H := heredCardLtIn M θ
  have hm : H ∈ M := heredCardLtIn_mem hθ
  have htr := heredCardLtIn_isTransitive hθ hr.1
  have hpow : TransitiveModel.powersetIn M P.P ∈ H := htr _ hh (ZFSet.mem_insert _ _)
  have hpH : P.P ∈ H :=
    htr _ hpow ((TransitiveModel.mem_powersetIn P.P_mem).mpr ⟨P.P_mem, fun _ h ↦ h⟩)
  have hlH : P.le ∈ H := htr _ hh (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hxH : X ⊆ H := fun _ hx ↦ htr _ hh
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hx))
  let Q (q : ZFSet.{u}) := ∃ N ∈ TransitiveModel.powersetIn M H,
    X ⊆ N ∧ IsCountableIn M N ∧ IsNGenericIn M P N q
  have hQ : Definable1 M Q := by
    have hx : DefinablePred M (fun ρ ↦ X ⊆ ρ 0) :=
      ((Delta0Pred.subset ht TransitiveModel.nonempty 0 1).spec hX).toDefinable
    exact (DefinablePred.bex_const ht (TransitiveModel.powersetIn_mem hm)
      (hx.and (definable1_isCountableIn.and (definable2_isNGenericIn P)))).of_iff fun _ _ ↦ Iff.rfl
  have hd : ∀ p ∈ P.P, P.Le p P.one → ∃ q ∈ P.P, P.Le q p ∧ Q q := by
    intro p hp _
    have hpm := ht P.P_mem hp
    have hY := TransitiveModel.insert_mem P.P_mem
      (TransitiveModel.insert_mem P.le_mem (TransitiveModel.insert_mem hpm hX))
    have hy : insert P.P (insert P.le (insert p X)) ⊆ H := by
      intro z hz
      simp only [ZFSet.mem_insert_iff] at hz
      rcases hz with rfl | rfl | rfl | h
      · exact hpH
      · exact hlH
      · exact htr _ hpH hp
      exact hxH h
    have hyc := isCountableIn_insert P.P_mem
      (TransitiveModel.insert_mem P.le_mem (TransitiveModel.insert_mem hpm hX))
      (isCountableIn_insert P.le_mem (TransitiveModel.insert_mem hpm hX)
        (isCountableIn_insert hpm hX hc))
    obtain ⟨N, hn, hyN, hEl⟩ := exists_countable_elemSubmodel hm hY hy hyc
    obtain ⟨q, hq, hqp, hqn⟩ := hP θ hθ hr h1 hpow N hEl (hyN (ZFSet.mem_insert _ _))
      (hyN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))) p hp
      (hyN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))))
    exact ⟨q, hq, hqp, N, (TransitiveModel.mem_powersetIn hm).mpr ⟨hn, hEl.2.2.1⟩,
      fun _ hx ↦ hyN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_insert_of_mem _ hx))), hEl.2.1, hqn⟩
  obtain ⟨q, hq, ⟨N, hn, hxn, hnc, hqn⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem hQ hd
  exact ⟨N, ((TransitiveModel.mem_powersetIn hm).mp hn).1, hxn, hnc, q, hq, hqn⟩

end TopologyByExample.Forcing
