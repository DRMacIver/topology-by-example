/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.High
public import TopologyByExample.Forcing.Symmetric.Rows.Unions
public import TopologyByExample.Forcing.Symmetric.Forces
public import TopologyByExample.Forcing.Preservation.Choice
public import TopologyByExample.Forcing.Logic.ChoiceStatements
public import TopologyByExample.Forcing.Logic.CountableUnions

/-!
# Choice for reals without countable choice

Keep the same highly closed forcing and the same row action as in
`Symmetric.High`, but take finite supports. The ground well-ordering
of the reals still works. The unindexed family of new rows is infinite
and each of its countable subsets in the symmetric extension is finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Symmetric.High.FiniteSupport

open TransitiveModel

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] (κ : InfiniteCardinalIn M)

/-- Conditions have size at most κ. Only finitely many rows may be fixed. -/
def matrix : RowForcing M where
  __ := High.matrix κ
  supports := .finite M
  unused _ _ ha hb hs ht :=
    unused_row κ.bound (side_mem κ) (not_hasInjectionIn_cardSuccIn κ.mem) ha hb
      (κ.of_countable ha (isCountableIn_of_isFiniteIn ha hs)) ht

/-- The finite-support symmetric system for the high matrix forcing. -/
abbrev system := (matrix κ).system

theorem finite : (matrix κ).FiniteSupports := RowForcing.finiteSupports_of_finite rfl

end

variable {M : CTM.{u}} (κ : InfiniteCardinalIn M.carrier)
  {G : Set ZFSet.{u}} (hg : IsGeneric (forcing κ) G)

/-- The choice-free comparison supplied by closure, with the upper model bundled. -/
def agreement : Agreement M.carrier ((system κ).extend (M := M) hg).carrier :=
  High.agreement κ hg (system κ)

/-- This support system preserves the ground well-ordering of all reals. -/
def model : CTMOf RealChoiceIn :=
  ((system κ).extend (M := M) hg).withHypothesis (by
    exact (agreement κ hg).realChoice_of_wellOrderable
      (wellOrderableIn (powersetIn_mem omega_mem)))

/-- Countable unions of countable sets remain countable although
arbitrary countable families need not have choice functions. -/
theorem unions : CountableUnionsIn (model κ hg).carrier :=
  (finite κ).unions M.countable hg ((countablyClosed κ).sequences hg) omega_mem_aleph1In

theorem not_countableChoice : ¬ CountableChoiceIn (model κ hg).carrier :=
  (finite κ).not_countableChoice M.countable hg

theorem not_dependentChoice : ¬ DependentChoiceIn (model κ hg).carrier :=
  fun h ↦ not_countableChoice κ hg h.countableChoice

theorem not_choice : ¬ ChoiceIn (model κ hg).carrier :=
  (matrix κ).no_choice M.countable hg

theorem same_reals : powersetIn (model κ hg).carrier ZFSet.omega =
    powersetIn M.carrier ZFSet.omega :=
  (agreement κ hg).reals

/-- The signed assertion is forced by the top condition in the ground. -/
theorem forces_profile (κ : InfiniteCardinalIn M.carrier) :
    (system κ).Forces (forcing κ).one
      (CountableUnionsIn.statement.and (RealChoiceIn.statement.and
        (CountableChoiceIn.statement.not.and
          (DependentChoiceIn.statement.not.and ChoiceIn.statement.not)))) := by
  apply System.force_top M
  intro G hg
  exact ⟨unions κ hg, (model κ hg).holds, not_countableChoice κ hg,
    not_dependentChoice κ hg, not_choice κ hg⟩

/-- The example can keep all subsets of any prescribed ground set. -/
theorem exists_model {X : ZFSet.{u}} (hx : X ∈ M.carrier) :
    ∃ N : CTMOf.{u} RealChoiceIn, M.carrier ⊆ N.carrier ∧ ¬ CountableChoiceIn N.carrier ∧
      powersetIn N.carrier X = powersetIn M.carrier X := by
  obtain ⟨κ, hi⟩ := InfiniteCardinalIn.exists_above hx
  obtain ⟨G, hg, _⟩ := exists_generic_of_countable M.countable (forcing κ)
    (forcing κ).one_mem_P
  exact ⟨model κ hg, (agreement κ hg).subset, not_countableChoice κ hg,
    (agreement κ hg).short.powersetIn_eq (mem_cardSuccIn_of_isOrdinal κ.mem κ.card.1) hx hi⟩

end TopologyByExample.Forcing.Symmetric.High.FiniteSupport
