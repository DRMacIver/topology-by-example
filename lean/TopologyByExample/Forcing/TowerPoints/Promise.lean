/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.MartinAxiom.Approximation
public import TopologyByExample.Forcing.ProperIteration.Pic
import TopologyByExample.Forcing.Proper.Closed

/-!
# Finite promises for an indexed family

A condition consists of a finite set of natural numbers and a finite set
of indices. Each number added to the first set must belong to every member
of the family indexed by the second. Each index is a countable ordinal,
so that each condition is hereditarily countable even when the indexed
family is uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TowerPoints

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W c g : ZFSet.{u}}

/-- The family given by a table, evaluated by a filter. -/
def InSection (c g n α : ZFSet.{u}) : Prop :=
  ∃ q ∈ g, ZFSet.pair q (ZFSet.pair α n) ∈ c

/-- The order for adding a pseudointersection of the sections. -/
def promise (hW : W ∈ V) (hc : c ∈ V) (hg : g ∈ V) : ForcingPoset V :=
  finitePromisePoset (finSubsetsIn_mem omega_mem) (empty_mem_finSubsetsIn omega_mem)
    hW (E := InSection c g) (by unfold InSection; zfdef)

variable (hW : W ∈ V) (hc : c ∈ V) (hg : g ∈ V)

/-- The order comparing two pairs. -/
theorem promise_le {s F t G : ZFSet.{u}} :
    (promise hW hc hg).Le (ZFSet.pair s F) (ZFSet.pair t G) ↔
      s ∈ finSubsetsIn V ZFSet.omega ∧ F ∈ finSubsetsIn V W ∧
      t ∈ finSubsetsIn V ZFSet.omega ∧ G ∈ finSubsetsIn V W ∧
      t ⊆ s ∧ G ⊆ F ∧ ∀ n ∈ s, n ∉ t → ∀ α ∈ G, InSection c g n α :=
  finitePromisePoset_le_iff

/-- Conditions with the same finite set of numbers are centred. -/
theorem promise_centred : IsSigmaCentredIn V (promise hW hc hg) :=
  finitePromisePoset_isSigmaCentred isCountableIn_finSubsetsIn_omega

private theorem finite_hered {a b : ZFSet.{u}} (ha : a ∈ V) (hb : b ∈ finSubsetsIn V a)
    (hs : a ⊆ aleph1In V) : b ∈ heredCardLtIn V (aleph1In V) := by
  obtain ⟨hb, hba, hf⟩ := (mem_finSubsetsIn ha).mp hb
  exact mem_heredCardLtIn_of_subset aleph1In_mem isRegularCardinalIn_aleph1In omega_mem_aleph1In
    hb (fun _ hx ↦ ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In (hs (hba hx)))
    ⟨_, omega_mem_aleph1In, isCountableIn_of_isFiniteIn hb hf⟩

/-- For countable ordinals as indices this poset satisfies the isomorphism condition. -/
theorem promise_pic (hs : W ⊆ aleph1In V) : IsPicIn V (promise hW hc hg) := by
  refine isPicIn_of_countable (isProperIn_of_hasCCC _
    (isSigmaCentredIn_implies_hasCCC _ (promise_centred hW hc hg))) fun p hp ↦ ?_
  obtain ⟨s, hs', F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
  exact pair_mem_heredCardLtIn aleph1In_mem isRegularCardinalIn_aleph1In omega_mem_aleph1In
    (finite_hered omega_mem hs' omega_subset_aleph1In) (finite_hered hW hF hs)

end TopologyByExample.Forcing.TowerPoints
