/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Cardinals.GchBaseConsistency
public import TopologyByExample.OpenProblems.Resolved.MeasurableUniverse
public import TopologyByExample.OpenProblems.Resolved.MillerNoUniverse

/-!
# The generalized continuum hypothesis in a model without universes

The generalized continuum hypothesis is inherited by a Grothendieck universe of a transitive model.
Hence it holds in a countable transitive model without Grothendieck universes: either the
constructible model has no universe, or its least universe is such a model. So the generalized
continuum hypothesis is consistent with the nonexistence of inaccessible cardinals.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.GchNoUniverse

open Forcing LeastUniverse MillerNoUniverse Cardinals

section Absoluteness

variable {M : Set ZFSet.{u}} [TransitiveModel M] {U : ZFSet.{u}} (hU : U ∈ M)
  (h : IsUniverseIn M U) [TransitiveModel {x | x ∈ U}]
include hU h

theorem cardSuccIn_eq {κ : ZFSet.{u}} (hκ : κ ∈ U) :
    cardSuccIn {x | x ∈ U} κ = cardSuccIn M κ := by
  have h1 : cardSuccIn {x | x ∈ U} κ ∈ U := cardSuccIn_mem hκ
  have h2 : cardSuccIn {x | x ∈ U} κ ∈ M := mem_model hU h1
  have hκM : κ ∈ M := mem_model hU hκ
  have ho : (cardSuccIn {x | x ∈ U} κ).IsOrdinal := isOrdinal_cardSuccIn hκ
  have h3 : ¬ HasInjectionIn M (cardSuccIn {x | x ∈ U} κ) κ := fun h' ↦
    not_hasInjectionIn_cardSuccIn hκ ((hasInjectionIn_iff hU h h1 hκ).2 h')
  rcases ZFSet.IsOrdinal.mem_trichotomous ho (isOrdinal_cardSuccIn hκM)
    with h' | h' | h'
  · exact (h3 (hasInjectionIn_of_mem_cardSuccIn hκM h')).elim
  · exact h'
  · obtain ⟨f, hf, hi⟩ := hasInjectionIn_of_mem_cardSuccIn hκ h'
    exact (not_hasInjectionIn_cardSuccIn hκM ⟨f, mem_model hU hf, hi⟩).elim

theorem gchIn (H : GCHIn M) : GCHIn {x | x ∈ U} := by
  intro κ hκ hc hω
  have h1 : TransitiveModel.powersetIn {x | x ∈ U} κ ∈ U := TransitiveModel.powersetIn_mem hκ
  have h2 : cardSuccIn {x | x ∈ U} κ ∈ U := cardSuccIn_mem hκ
  refine (hasInjectionIn_iff hU h h1 h2).2 ?_
  rw [powersetIn_eq hU h hκ, cardSuccIn_eq hU h hκ]
  refine H κ (mem_model hU hκ) ⟨hc.1, fun α hα hi ↦ hc.2 α hα ?_⟩ hω
  exact (hasInjectionIn_iff hU h hκ (TransitiveModel.trans (M := {x | x ∈ U}) hκ hα)).2 hi

end Absoluteness

/-- Some countable transitive model without universes satisfies the generalized continuum
hypothesis. -/
theorem exists_model : ∃ M : CTM.{u}, GCHIn M.carrier ∧
    ¬∃ U ∈ M.carrier, IsUniverseIn M.carrier U := by
  obtain ⟨M, -, h1, -⟩ := exists_ctm_constructible.{u}
  by_cases h : ∃ U ∈ M.carrier, IsUniverseIn M.carrier U
  · obtain ⟨U, ⟨hU, hUu⟩, hmin⟩ := ZFSet.mem_wf.has_min
      {U | U ∈ M.carrier ∧ IsUniverseIn M.carrier U} h
    have := transitiveModel hU hUu
    refine ⟨⟨{x | x ∈ U}, M.countable.mono fun x hx ↦ TransitiveModel.trans hU hx⟩,
      gchIn hU hUu h1, ?_⟩
    rintro ⟨V, hV, hVu⟩
    exact hmin V ⟨TransitiveModel.trans hU hV, universe_of_universe hU hUu hV hVu⟩ hV
  · exact ⟨M, h1, h⟩

/-- The generalized continuum hypothesis is consistent with the nonexistence of Grothendieck
universes. -/
def gchNoUniverseConsistentWithZFC :
    ConsistentWithZFC (GCH.{0} ∧ ¬∃ U : ZFSet.{0}, IsUniverseIn Set.univ U) where
  sentence := .and gchSentence LeastUniverse.exists_sentence.choose
  isSentence := by
    change max gchSentence.freeBound _ = 0
    rw [isSentence_gchSentence, LeastUniverse.exists_sentence.choose_spec.1]
    rfl
  faithful := by
    refine and_congr satisfies_gchSentence_univ_iff ?_
    refine (LeastUniverse.exists_sentence.choose_spec.2 Set.univ
      (fun _ _ _ _ ↦ trivial) trivial).trans ?_
    simp only [Set.mem_univ, true_and]
  model := by
    obtain ⟨M, h1, h2⟩ := exists_model.{0}
    exact ⟨M, satisfies_gchSentence_iff.mpr h1, (LeastUniverse.exists_sentence.choose_spec.2
      M.carrier TransitiveModel.trans (TransitiveModel.empty_mem _)).mpr h2⟩

end TopologyByExample.OpenProblems.Resolved.GchNoUniverse
