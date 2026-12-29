/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Escape.Catch
import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.SouslinFree.Countable.GenericTables
import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep

/-!
# Coding over a family with compatible signs preserves escapes

A countable cover of finite promises with compatible signs within
each class suffices for the two-sided coding forcing. Only two-element
rows are used in the proof, at the step of finding reliable decisions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionForcing PPointLimit PartitionTight RowHitting TrivialInPowerRows
open LaverHitting (choices)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {p T Y N θ E H q : ZFSet.{u}}

namespace CreatureQSet.Params

/-- **Two-sided coding preserves escapes** if finite promises can be covered
by countably many classes with pairwise consistent signs at all late levels. -/
theorem poset_keepsEscape_levels {D : Params M} (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V)
    (hs : D.SignCover V Y) : KeepsEscape V (D.poset hMV hT hY) := by
  let Q := D.poset hMV hT hY
  by_cases hcount : IsCountableIn V Q.P
  · exact (rowPreserving_of_countable (Q := Q) hcount).keepsEscape
  by_cases hv : D.Valid V
  swap
  · exact (hcount (isCountableIn_of_subset Q.P_mem (singleton_mem (hMV D.full_mem))
      (fun _ h ↦ ZFSet.mem_singleton.mpr (eq_full_of_not_valid hMV hv h))
      (isCountableIn_singleton (hMV D.full_mem)))).elim
  have hinj := hasInjectionIn_trans omega_mem aleph1In_mem Q.P_mem
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
    (hasInjectionIn_aleph1_of_not_isCountableIn Q.P_mem hcount)
  intro c₀ c₁ hc
  by_cases hne : MeetsSet (c₀ ∪ c₁) ZFSet.omega
  swap
  · intro _ _ _ _ _ _ _ _ h
    exact (hne h).elim
  by_cases hE : c₀ ∪ c₁ ∈ V
  swap
  · intro _ _ _ _ hN _ _ hEN
    exact (hE (trans hN.1 hEN)).elim
  obtain ⟨π, hπ, h⟩ := exists_hit_param hv hMV hT hY hs hc hE
  refine (ProperIteration.rowPreservingOn_of_param (Q := Q) (e := c₀ ∪ c₁) (r := ∅) hinj hπ
    ?_).rowPreservingFor
  intro θ N hm hπN hCN _ _ _ H hH _ hit p hpN hp
  obtain ⟨q, hq, h⟩ := exists_hitting hv hMV hT hY hm hCN hE hne hH hpN
    ((mem_conds_of_valid hMV hv).mp hp).2 (h θ N hm hπN H hit)
  exact ⟨q, hq, generic_of_tables hm hCN hne hq.mem_left h⟩

/-- The full set of levels is allowed. -/
theorem poset_keepsEscape {D : Params M} (hMV : M ⊆ V) (hY : Y ∈ V) (hs : D.SignCover V Y) :
    KeepsEscape V (D.poset hMV omega_mem hY) :=
  poset_keepsEscape_levels hMV omega_mem hY hs

end CreatureQSet.Params

end TopologyByExample.Forcing
