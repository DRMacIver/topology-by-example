/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Spaces.SparseIntervals

/-!
# Countable compactness below the continuum

In the random-real model a dominating family of size ℵ₁ gives a countably
compact space of cardinality strictly below the continuum with a sequence
having no convergent subsequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved

/-- The positive consistency direction of TBE-OP-10161. -/
public theorem op10161_of_random (h : continuum.{0} = aleph 2 ∧
    CardinalCharacteristics.dominatingNumber = aleph 1 ∧
    CardinalCharacteristics.boundingNumber = aleph 1 ∧
    CardinalCharacteristics.splittingNumber = aleph 1 ∧
    TopologyByExample.towerNumber = aleph 1) :
    FrontierMined.Curated100Frontier10161 := by
  obtain ⟨X, t, he, hc, hn⟩ := SparseIntervals.exists_example h.2.1
  have hh : aleph (1 : Ordinal.{0}) < aleph 2 := aleph_lt_aleph.mpr one_lt_two
  exact ⟨X, t, he.trans_lt (hh.trans_eq h.1.symm),
    hc, hn⟩

end TopologyByExample.OpenProblems.Resolved
