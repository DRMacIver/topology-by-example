/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.Sorted.Axiom
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Sorted.Stages

/-!
# Countable forcing under the sorted forcing axiom

Every countable poset has a sorting by singleton classes and has countable traces.
Thus the forcing axiom for sorted orders with countable traces makes the covering
number of the meagre ideal large.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Sorted

open TransitiveModel

theorem exists_isSorted_of_countable {N : Set ZFSet.{u}} [TransitiveModel N]
    (Q : ForcingPoset N) (hc : IsCountableIn N Q.P) :
    ∃ C Cl Bd, IsSorted N Q.P Q.le C Cl Bd := by
  obtain ⟨e, he, hi⟩ := hc
  let c := ZFSet.pairSep (fun n p ↦ ZFSet.pair p n ∈ e) ZFSet.omega Q.P
  have h : c ∈ N := pairSep_mem (by tvdef) omega_mem Q.P_mem
  refine exists_isSorted_of_linked h (fun p hp ↦ ?_) ?_
  · have hn := apply_mem_codomain hi.1 hp
    exact ⟨_, hn, pair_mem_pairSep.mpr ⟨hn, hp, pair_apply_mem_of_isFunc hi.1 hp⟩⟩
  intro n hn p hp q hq h₁ h₂
  obtain rfl := hi.2 p hp q hq n hn (pair_mem_pairSep.mp h₁).2.2
    (pair_mem_pairSep.mp h₂).2.2
  exact ⟨p, hp, Q.le_refl p hp, Q.le_refl p hp⟩

theorem not_meagreCovering {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
    (hhit : B.SchedulesNames (SomeSet WithSort) ZFSet.omega)
    (hG : IsGeneric (B.poset B.index_top) G) : ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier :=
  not_meagreCoveringEqAleph1In_of_countable_forcing fun Q hQ ↦ hasFiltersFor hhit hG
    (hasInjectionIn_trans Q.P_mem omega_mem aleph1In_mem hQ
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
    (fun _ _ _ _ ↦ ⟨Q.P, Q.P_mem, fun _ h ↦ h, hQ, fun p hp ↦ ⟨p, hp, fun _ _ ↦ Iff.rfl⟩⟩)
    (exists_isSorted_of_countable Q hQ)

end TopologyByExample.Forcing.Sorted
