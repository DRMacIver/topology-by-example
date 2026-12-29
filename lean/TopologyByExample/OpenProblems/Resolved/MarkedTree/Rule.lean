/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Bridge
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.OpenProblems.Resolved.MarkedTree.System
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Theorems.TowerPerfectlyNormal

/-!
# The marked tree principle and hereditary paracompactness

The small normal compactness property gives the pseudointersection bound used
in the construction of a completely normal Corson compactum which fails to be
hereditarily paracompact.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

open UniverseProperty

/-- The marked tree principle together with `C` refutes `Hp`. -/
theorem not_Hp_of_markedTree (h : MarkedTreePrinciple) (hc : C) : ¬ Hp := by
  obtain ⟨X, _, hx, ht, hn, hs, hp⟩ := MarkedTree.exists_counterexample h
    (aleph_one_lt_pseudoIntersectionNumber_of_lt_towerNumber (C_iff.mp hc))
  exact fun hu ↦ hp (hu X hx ht hn hs)

/-- The internal statement of the marked tree principle in the universe of all sets
also suffices. -/
theorem not_Hp_of_markedTreeIn (h : Forcing.MarkedTreeIn (Set.univ : Set ZFSet.{0})) (hc : C) :
    ¬ Hp :=
  not_Hp_of_markedTree (Forcing.markedTreeIn_univ_iff.mp h) hc

assert_standard_axioms not_Hp_of_markedTreeIn
assert_standard_axioms TopologyByExample.Forcing.markedTreeIn_univ_iff

end TopologyByExample.UniversePrinciple
