/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Weighted.Partners
public import TopologyByExample.Forcing.HitSystems.Weighted.Schedule
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Countably compact dense systems with Borel's conjecture and an uncountable Q-set

The common schedule alternates the tasks giving the Q-set with Laver forcing,
and optionally Mathias forcing and the destruction of Souslin trees. Each of
these iterands preserves weighted hits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel ProperIteration UniverseProfile

/-- Borel's conjecture and an uncountable Q-set with a countably compact dense system,
unseparated steps and failure of small hitting subfamilies. The first parameter specifies
whether the splitting number is small, the second whether Souslin's hypothesis holds. -/
theorem exists_qSet_borel_compactDenseSystem (small sh : Bool) :
    ∃ N : CTM.{u}, (withQSet small true true false true true false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ UnseparatedStepsIn N.carrier ∧
      ¬ SmallHittingSubfamiliesIn N.carrier ∧ ExistsCompactDenseSystemIn N.carrier :=
  exists_qSet_borel_of_supplies small sh (Φ := Keeps)
    (P := fun N ↦ ExistsCompactDenseSystemIn N.carrier)
    (fun _ ↦ supplies_laver_keeps) (fun _ _ ↦ supplies_mathias_keeps)
    (fun _ _ ↦ supplies_smallTree_keeps) supplies_fullDescribed_keeps
    fun hd hp hs hG ↦ existsCompactDenseSystemIn_of_supplies hd hp hs hG

assert_standard_axioms exists_qSet_borel_compactDenseSystem


end TopologyByExample.Forcing.SubOstaszewski.Weighted
