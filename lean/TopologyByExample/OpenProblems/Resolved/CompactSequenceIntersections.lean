/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.CompactSequenceTests
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.TinyBundle015
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Six applications of sequential tests for compactness

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

namespace TopologyByExample.OpenProblems.Resolved.CompactSequenceIntersections

open FrontierMined CompactSequenceTests

/-- TBE-OP-10301. -/
public theorem op10301 : ¬ Curated100Frontier10301 := by
  rintro ⟨X, _, _, _, hn⟩
  exact hn seqCompact_of_countablyCompact_hp

/-- TBE-OP-11035. -/
public theorem op11035 : ¬ Curated100Frontier11035 := by
  rintro ⟨X, _, _, _, hn⟩
  exact hn coherent_hp

/-- TBE-OP-10244. -/
public theorem op10244 : ¬ Curated100Frontier10244 := by
  rintro ⟨X, _, _, _, hn⟩
  exact hn coherent_hl

/-- TBE-OP-9573. -/
public theorem op9573 : ¬ Curated100Frontier9573 := by
  rintro ⟨X, _, _, hn, hs⟩
  exact hn (anticompact_hp hs)

/-- TBE-OP-10048. -/
public theorem op10048 : ¬ Curated100Frontier10048 := by
  rintro ⟨X, _, _, hs, hn⟩
  have := anticompact_hp hs
  exact hn anticompact_wellFilteredSpace

/-- TBE-OP-7979. -/
public theorem op7979 : ¬ Curated100Frontier7979 := by
  rintro ⟨X, _, _, _, hn⟩
  have := anticompact_hp (X := X)
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence
  have := uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace (X := X)
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  exact hn kcSpace_of_anticompactSpace_of_t1Space

assert_standard_axioms op10301
assert_standard_axioms op11035
assert_standard_axioms op10244
assert_standard_axioms op9573
assert_standard_axioms op10048
assert_standard_axioms op7979

end TopologyByExample.OpenProblems.Resolved.CompactSequenceIntersections
