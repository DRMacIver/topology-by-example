/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.AlternatingMixed
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.AlternatingPartition
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.AlternatingReals
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.PreservingCCC
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.PreservingReals
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.PreservingPartition
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Random

/-!
# Four assignments for each pattern without uncountable Q-sets

The constructors for a given power and tree entry use one of three routes. A
tree-preserving recipe pairs with an alternating iteration. For Sacks forcing we
use a diamond ground. For the two random cases we attach a random extension
to an earlier construction with a tree, and use full or restricted Martin's
axiom on the other side.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

/-- All four combinations without uncountable Q-sets are forced strictly. -/
@[expose] def Four (x : Pattern) : Prop :=
  ∀ power sh, UniformlyPresented.{u} (x.ordinary power sh)

/-- Join recipes with and without a tree. -/
theorem Four.of_cases {x : Pattern}
    (hT : ∀ power, UniformlyPresented.{u} (x.ordinary power false))
    (hS : ∀ power, UniformlyPresented.{u} (x.ordinary power true)) : x.Four.{u} := by
  rintro power (_ | _)
  · exact hT power
  · exact hS power

/-- Pair a tree-preserving recipe with one alternating with the tree poset. -/
theorem Four.of_recipes {x : Pattern} (hT : x.Preserving.{u}) (hS : x.Alternating.{u}) :
    x.Four.{u} :=
  Four.of_cases hT.both hS.both

/-- The fifteen cells with four ordinary assignments in the thirteen-property table. -/
@[expose] def ordinaryPatterns : List Pattern :=
  [largeB false true false, largeB false false true, splitBD false true true,
   splitBD false false true, largeB true true false, largeB true false false,
   largeB true false true, splitBD true true true, splitBD true true false,
   splitBD true false true, splitBD true false false, smallD true false,
   smallD true true, smallD false false, smallD false true]

/-- Sixty assignments. Each witnessing poset works for every generic. -/
theorem four_of_mem : ∀ x ∈ ordinaryPatterns, x.Four.{u} := by
  simp only [ordinaryPatterns, List.forall_mem_cons]
  exact ⟨Four.of_recipes preserving_predictions alternating_mathias_cohen,
    Four.of_recipes preserving_mathias alternating_mathias,
    Four.of_recipes preserving_canjar alternating_filterMiller_cohen,
    Four.of_recipes preserving_filterMiller alternating_filterMiller,
    Four.of_recipes preserving_hechler alternating_hechler,
    Four.of_cases (preserving_hechler.raised.random rfl).both random_martin,
    Four.of_recipes preserving_laver alternating_laver,
    Four.of_recipes preserving_fsRandom alternating_narrow,
    Four.of_recipes preserving_cohen alternating_cohen,
    Four.of_cases (preserving_cohen.raised.random rfl).both random_keeping,
    Four.of_recipes preserving_miller alternating_miller,
    Four.of_recipes preserving_promises_wide alternating_promises_wide,
    Four.of_recipes preserving_random alternating_wide,
    Four.of_recipes preserving_promises alternating_promises,
    Four.of_cases raised_sacks.both alternating_sacks.both, by simp⟩

end TopologyByExample.Forcing.UniverseProfile.Pattern
