/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Basic
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Cardinals.CountableFunctions
import TopologyByExample.Forcing.Cardinals.Powerset
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Coding families of fewer than continuum many reals

Under the cardinal bound in the splitting columns condition, the collection of all
sets of reals of cardinality strictly below the continuum has size at most continuum.
Cover this collection by the families of sets of size at most `α` for ordinals `α`
below the cardinal of the reals. Each such family can be coded by subsets of `α × ω`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S Y α : ZFSet.{u}}

/-- Every smaller-than-continuum family of reals has at most continuum many subsets. -/
def SmallPowers (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ A ∈ M, A ⊆ powersetIn M ZFSet.omega → ¬ HasInjectionIn M (powersetIn M ZFSet.omega) A →
    Small M (powersetIn M A)

/-- The power bound applies equally to any set injecting into a small family of reals. -/
theorem SmallPowers.apply (h : SmallPowers M) (hY : Y ∈ M) (hi : Small M Y)
    (hn : ¬ HasInjectionIn M (powersetIn M ZFSet.omega) Y) :
    Small M (powersetIn M Y) := by
  obtain ⟨f, hf, hfi⟩ := hi
  have hR := powersetIn_mem (M := M) omega_mem
  have hr := ran_mem hf
  have hs := ran_subset_of_isFunc hfi.1
  have he : HasInjectionIn M Y (ran f) :=
    hasInjectionIn_of_isInjection_restrict hf hfi hY (fun _ h ↦ h) hr hs fun _ hy ↦
      ⟨_, apply_mem_ran_of_isFunc hfi.1 hy, pair_apply_mem_of_isFunc hfi.1 hy⟩
  exact hasInjectionIn_trans (powersetIn_mem hY) (powersetIn_mem hr) hR
    (hasInjectionIn_powersetIn_of_hasInjectionIn hY hr he)
    (h _ hr hs fun h ↦ hn (hasInjectionIn_trans hR hr hY h
      (hasInjectionIn_ran_of_func hY hf hfi.1)))

/-- For any ordinal below the cardinal of the reals, families of reals indexed by
that ordinal inject into the reals. -/
theorem SmallPowers.families (h : SmallPowers M)
    (hα : α ∈ cardIn M (powersetIn M ZFSet.omega)) :
    Small M (funsIn M α (powersetIn M ZFSet.omega)) := by
  have hR := powersetIn_mem (M := M) omega_mem
  have hc := cardIn_mem hR
  have ha := trans hc hα
  have hw := hasInjectionIn_self_powersetIn (M := M) omega_mem
  have haR := hasInjectionIn_trans ha hc hR
    (hasInjectionIn_of_subset ha ((isOrdinal_cardIn hR).isTransitive _ hα))
    (hasInjectionIn_cardIn_rev hR)
  have hp := prod_mem ha omega_mem
  have hpR := hasInjectionIn_prod_of_infinite hR hw ha omega_mem haR hw
  refine hasInjectionIn_trans (funsIn_mem ha hR) (powersetIn_mem hp) hR
    (hasInjectionIn_funsIn_powersetIn ha omega_mem) (h.apply hp hpR ?_)
  intro hin
  by_cases hi : HasInjectionIn M ZFSet.omega α
  · exact (isCardinalIn_cardIn hR).2 α hα (hasInjectionIn_trans hc hR ha
      (hasInjectionIn_cardIn_rev hR) (hasInjectionIn_trans hR hp ha hin
        (hasInjectionIn_prod_of_infinite ha hi ha omega_mem (hasInjectionIn_refl ha) hi)))
  · obtain ⟨n, hn, h⟩ := exists_mem_hasInjectionIn_of_not_hasInjectionIn omega_mem
      isOrdinal_omega ha hi
    have hω : ZFSet.omega.{u} ∈ M := omega_mem
    have hc' : IsCountableIn M α := hasInjectionIn_trans ha (trans hω hn) hω h
      (hasInjectionIn_of_subset (trans hω hn) (isOrdinal_omega.isTransitive _ hn))
    exact not_hasInjectionIn_powersetIn hω (hasInjectionIn_trans hR hp hω hin
      (isCountableIn_prod ha hω hc' isCountableIn_omega))

/-- A collection of sets of reals, each of cardinality less than continuum,
is itself of cardinality at most continuum. -/
theorem SmallPowers.collections (h : SmallPowers M) (hS : S ∈ M)
    (hs : ∀ A ∈ S, A ⊆ powersetIn M ZFSet.omega)
    (hn : ∀ A ∈ S, ¬ HasInjectionIn M (powersetIn M ZFSet.omega) A) : Small M S := by
  have hR := powersetIn_mem (M := M) omega_mem
  have hc := cardIn_mem hR
  have hw := hasInjectionIn_self_powersetIn (M := M) omega_mem
  have hd := definable_hasInjectionIn (V := M)
  refine hasInjectionIn_trans hS (prod_mem hc hR) hR
    (hasInjectionIn_prod_of_cover (R := fun α A ↦ HasInjectionIn M A α)
      hS hc hR (by zfdef [hd]) ?_ ?_)
    (hasInjectionIn_prod_of_infinite hR hw hc hR (hasInjectionIn_cardIn_rev hR)
      (hasInjectionIn_refl hR))
  · intro A hA
    exact exists_mem_hasInjectionIn_of_not_hasInjectionIn hc (isOrdinal_cardIn hR)
      (trans hS hA) fun hi ↦ hn A hA
        (hasInjectionIn_trans hR hc (trans hS hA) (hasInjectionIn_cardIn hR) hi)
  · intro α hα
    have ha := trans hc hα
    have hT : ZFSet.sep (fun A ↦ HasInjectionIn M A α) S ∈ M := by in_model
    have hi := insert_mem hR hR
    refine hasInjectionIn_trans hT (funsIn_mem ha hi) hR
      (hasInjectionIn_subsets_funsIn hT hR ha (fun _ h ↦ hs _ (ZFSet.mem_sep.mp h).1)
        (fun _ h ↦ (ZFSet.mem_sep.mp h).2)) ?_
    exact hasInjectionIn_trans (funsIn_mem ha hi) (funsIn_mem ha hR) hR
      (hasInjectionIn_funsIn_of_codomain ha hi hR
        (hasInjectionIn_insert_of_infinite hR hw hR hR (hasInjectionIn_refl hR)))
      (h.families hα)

end TopologyByExample.Forcing.Internal
