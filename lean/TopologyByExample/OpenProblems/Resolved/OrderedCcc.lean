/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
import TopologyByExample.Theorems.GoSpaceDispersion

/-!
# Ordered spaces with the countable chain condition under Martin's axiom

Under MA(ℵ₁), a linearly ordered space satisfying the countable chain condition
has a countable dense set. This meets every nontrivial connected subset, since
such a subset contains a nonempty open interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined

/-- The negative consistency direction of TBE-OP-10084. -/
public theorem not_op10084_of_ma (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ Curated100Frontier10084 := by
  rintro ⟨X, t, hc, ho, hs⟩
  exact hs (CompactHausdorff.maAlephOne_compact_t2_linearlyOrderable_ccc_separable h ho hc)

/-- The negative consistency direction of TBE-OP-9905. -/
public theorem not_op9905_of_ma (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ Curated100Frontier9905 := by
  rintro ⟨X, t, hc, ho, hd⟩
  have := generalizedOrdered_of_orderable ho
  have := CompactHausdorff.maAlephOne_compact_t2_linearlyOrderable_ccc_separable h ho hc
  exact hd hasCountableDispersionSet_of_separable_goSpace

end TopologyByExample.OpenProblems.Resolved
