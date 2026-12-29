/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.General
public import TopologyByExample.Forcing.PartitionLocalization.SplittingMiller
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.MixedRows.Classical
import TopologyByExample.Forcing.MixedRows.Pairs
import TopologyByExample.Forcing.MixedRows.Partitions
import TopologyByExample.Forcing.MixedRows.Splitting

/-!
# Ladder uniformisation with fourteen choices of cardinal characteristics

For each choice we obtain a compact dense system, both with and without
a Souslin tree, and for both sizes of the power set of the first
uncountable ordinal. The calculations for the even stages live in
`MixedRows` and also apply with a protected tree in place of uniformisation.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile SubOstaszewski

/-- **Miller forcing with ladder uniformisation**. -/
theorem exists_miller_ladder (power tree : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power tree true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier ∧ BoundedLocalizationIn N.carrier :=
  MixedRows.miller.ladder_with power tree

/-- **Laver forcing with ladder uniformisation**. -/
theorem exists_laver_ladder (power tree : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power tree true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier ∧ BoundedLocalizationIn N.carrier :=
  MixedRows.laver.ladder_with power tree

/-- **Mathias forcing with ladder uniformisation**. -/
theorem exists_mathias_ladder (power tree : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power tree false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier ∧ BoundedLocalizationIn N.carrier :=
  MixedRows.mathias.ladder_with power tree

/-- **Hechler forcing with ladder uniformisation**. -/
theorem exists_hechler_ladder (power tree : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power tree true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier :=
  MixedRows.hechler.ladder power tree

/-- **The model for `𝔰 = 𝔟 = ℵ₁ < cov(ℳ), non(ℳ)` with ladder uniformisation**. -/
theorem exists_narrow_ladder (power tree : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power tree true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier :=
  MixedRows.narrow.ladder power tree

/-- **Sacks forcing with ladder uniformisation**, with the slalom
property. -/
theorem exists_sacks_ladder (power tree : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power tree true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier ∧ SlalomPropertyIn N.carrier :=
  MixedRows.sacks.ladder_with power tree

/-- **Forcing with promises and ladder uniformisation**, with the slalom
property. -/
theorem exists_promise_ladder (power tree : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power tree true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier ∧ SlalomPropertyIn N.carrier :=
  MixedRows.promise.ladder_with power tree

/-- **Wide trees with ladder uniformisation**. -/
theorem exists_wide_ladder (power tree : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power tree true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier :=
  MixedRows.wide.ladder power tree

/-- **Cohen forcing with ladder uniformisation**. -/
theorem exists_cohen_ladder (power tree : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power tree true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier :=
  MixedRows.cohen.ladder power tree

/-- **Filter Miller forcing with ladder uniformisation**. -/
theorem exists_bigFamilies_ladder (power tree : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power tree false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier :=
  MixedRows.bigFamilies.ladder power tree

/-- **Mathias and Cohen forcing with ladder uniformisation**. -/
theorem exists_mathias_cohen_ladder (power tree : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power tree false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier :=
  MixedRows.mathias_cohen.ladder power tree

/-- **Filter Miller and Cohen forcing with ladder uniformisation**. -/
theorem exists_bigFamilies_cohen_ladder (power tree : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power tree false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier :=
  MixedRows.bigFamilies_cohen.ladder power tree

/-- **Forcing with promises, wide trees and ladder uniformisation**. -/
theorem exists_promise_wide_ladder (power tree : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power tree true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier :=
  MixedRows.promise_wide.ladder power tree

/-- **Ladder uniformisation with `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)`**, a countably compact
dense system, and localisation below one bound. -/
theorem exists_splitting_miller_ladder (power tree : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power tree true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier ∧ OneBoundLocalizationIn N.carrier :=
  MixedRows.splitting_miller.ladder_with power tree

end TopologyByExample.Forcing

assert_standard_axioms TopologyByExample.Forcing.exists_sacks_ladder
assert_standard_axioms TopologyByExample.Forcing.exists_splitting_miller_ladder
