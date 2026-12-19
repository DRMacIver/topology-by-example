/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.Consolidated.GeneralLayer025
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CwManifoldAcyclic
import TopologyByExample.Theorems.FixedPointCovers

/-!
# Compactness obstructions for four frontier questions

The maximal cell argument rules out the homogeneous contractible CW complex.
The two-column principle supplies the missing direction for the large separable
compactum by forcing a copy of βℕ. For the two fixed point questions the common
step is countable compactness via closed specialisations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions.FrontierConsequences

open FrontierMined

/-- TBE-OP-4995 is excluded by noncontractibility of compact homogeneous CW complexes. -/
public theorem not_op4995 :
    ¬ CompactConnectedCwComplexesRowMUA3x034ContractibleAndNotSubsingletonAndHoH052892 := by
  rintro ⟨X, t, hc, _, hcontract, hcw, hhom, h⟩
  exact CWComplexes.cw_compact_homogeneous_not_contractible h hcontract

/-- The negative consistency direction of TBE-OP-4999, complementing the diamond example. -/
public theorem not_op4999 (h : CompactHausdorff.Cohen.Hypothesis) :
    ¬ CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0 := by
  rintro ⟨X, t, hlarge, hc, hd, hs, ht⟩
  have : ContainsBetaNat X := CompactHausdorff.Cohen.containsBetaNat h hlarge
  exact CompactHausdorff.containsBetaNat_t2_not_seqCompact hs

/-- TBE-OP-9350 contradicts countable compactness directly. -/
public theorem not_op9350 : ¬ Curated100Frontier9350 := by
  rintro ⟨X, t, hf, hlim, hn⟩
  exact hn (FixedPointProperty.countablyCompact_of_limitPointCompact hlim)

/-- TBE-OP-10585 also contradicts pseudocompactness. -/
public theorem not_op10585 : ¬ Curated100Frontier10585 := by
  rintro ⟨X, t, hf, hlim, hn⟩
  have : CountablyCompactSpace X := FixedPointProperty.countablyCompact_of_limitPointCompact hlim
  exact hn PseudocompactSpace.of_countablyCompactSpace

end TopologyByExample.OpenProblems.Solutions.FrontierConsequences
