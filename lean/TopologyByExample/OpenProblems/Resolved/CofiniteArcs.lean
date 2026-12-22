/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.Resolved.CompactComplementProfiles
import TopologyByExample.Theorems.DomainTheorySeedValues
import TopologyByExample.Theorems.CompleteGraphArcs
import TopologyByExample.Theorems.EdgeDispersion
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A complete graph on the cofinite natural numbers

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CofiniteArcs

open CompleteArcSpace FrontierMined

private theorem failure : ¬ WellFilteredSpace (CompleteArcSpace (CofiniteTopology ℕ)) := by
  have : T1Space (CompleteArcSpace (CofiniteTopology ℕ)) := t1_of_t1
  exact fun hw => DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
    (Solutions.CompactComplementProfiles.reflects_wellFiltered
      isClosedEmbedding_vertex.isEmbedding hw)

/-- TBE-OP-11090. The vertex subspace already witnesses failure of well-filteredness. -/
public theorem op11090 : Curated100Frontier11090 :=
  ⟨_, _, arcs_of_t1, CompleteArcSpace.hasCountableDispersionSet, failure⟩

/-- TBE-OP-11232. The same graph is locally arc connected. -/
public theorem op11232 : Curated100Frontier11232 :=
  ⟨_, _, CompleteArcSpace.hasCountableDispersionSet, local_arcs_of_t1, failure⟩

/-- TBE-OP-10595. Sobriety would imply well-filteredness. -/
public theorem op10595 : Curated100Frontier10595 := by
  obtain ⟨X, t, hd, ha, hw⟩ := op11232
  exact ⟨X, t, hd, ha, fun hs => hw (@wellFilteredSpace_of_soberSpace X t hs)⟩

assert_standard_axioms op10595
assert_standard_axioms op11090
assert_standard_axioms op11232

end TopologyByExample.OpenProblems.Resolved.CofiniteArcs
