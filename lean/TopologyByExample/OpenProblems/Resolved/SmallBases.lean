/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.Theorems.SpreadClosedCovers
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.Separation
import Mathlib.Topology.Algebra.Group.Basic

/-!
# Bounds for weight under the continuum partition principle

A bound on the cardinality of a basis also controls density. We apply these
bounds to regular and semiregular spaces, including topological groups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.SmallBases

open TopologicalSpace

open FrontierMined Cardinal

/-- The negative direction for TBE-OP-2547, with raw weight. -/
theorem rudin (hp : ContinuumPartition) :
    ¬ PearlTopologyProceedings2.RudinC3RegularHereditarilyLindelofWeightGtC := by
  rintro ⟨X, t, hr, ht, hl, h⟩
  obtain ⟨B, hb, hc⟩ := (ContinuumPartition.regular (X := X) hp).out
  exact h.not_ge ((csInf_le (OrderBot.bddBelow _)
    (show #B ∈ {κ : Cardinal.{0} | ∃ A : Set (Set X), IsTopologicalBasis A ∧ #A = κ}
      from ⟨B, hb, rfl⟩)).trans hc)

/-- The negative direction for TBE-OP-8057. -/
theorem perfect (hp : ContinuumPartition) : ¬ Curated100Frontier8057 := by
  rintro ⟨X, t, hl, hn, h⟩
  have : HereditarilyLindelofSpace X :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  exact h (ContinuumPartition.regular hp)

/-- The negative direction for TBE-OP-8164. -/
theorem fullyNormal (hp : ContinuumPartition) : ¬ Curated100Frontier8164 := by
  rintro ⟨X, t, ⟨hn, ht⟩, hl, h⟩
  exact h (ContinuumPartition.regular hp)

/-- The negative direction for TBE-OP-9001. -/
theorem semiregular (hp : ContinuumPartition) : ¬ Curated100Frontier9001 := by
  rintro ⟨X, t, hl, hs, h⟩
  have : CountableSpread X := countableSpread_of_hereditarilyLindelof
  exact h (ContinuumPartition.semiregular hp)

/-- The negative direction for TBE-OP-9485. -/
theorem group (hp : ContinuumPartition) : ¬ Curated100Frontier9485 := by
  rintro ⟨X, t, hg, hl, h⟩
  obtain ⟨g, ht⟩ := hg.out
  exact h (ContinuumPartition.regular hp)

/-- The negative direction for TBE-OP-9492. -/
theorem zero (hp : ContinuumPartition) : ¬ Curated100Frontier9492 := by
  rintro ⟨X, t, hl, hz, h⟩
  exact h (ContinuumPartition.regular hp)

/-- The negative direction for TBE-OP-11332. -/
theorem dimensional (hp : ContinuumPartition) : ¬ RankedTriple0340 := by
  rintro ⟨X, t, hd, hc, h⟩
  exact h (ContinuumPartition.spread_dimensional hp)

/-- The negative direction for TBE-OP-11358. -/
theorem density (hp : ContinuumPartition) : ¬ RankedTriple0477 := by
  rintro ⟨X, t, hc, h, hs⟩
  obtain ⟨B, hb, hm⟩ := (ContinuumPartition.semiregular (X := X) hp).out
  exact h ((Cardinals.density_le_weight X).trans
    ((Cardinals.weight_le_of_isTopologicalBasis hb).trans (max_le aleph0_le_continuum hm)))

end TopologyByExample.OpenProblems.Resolved.SmallBases
