/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer008
import TopologyByExample.Spaces.SequentialFan
import TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CoreCompactStrongFan
import TopologyByExample.Theorems.CpFanAlpha

/-!
# Embeddings of the sequential fan into countably compact spaces

A regular countably compact space of countable tightness has countable fan tightness,
which passes to subspaces. The sequential fan is countably tight but does not have
countable fan tightness. This is Remark 2 of A. V. Arhangel'skii and A. Bella,
*Countable fan-tightness versus countable tightness*.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open Set Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.CountablyCompactTightness

open PearlTopologyProceedings2 Solutions

/-- TBE-OP-3391. The sequential fan has no such embedding. -/
public theorem op3391 : ¬ ArhangelskiiS23RegularEmbedsCountablyCompactSameTightness := by
  intro h
  have hs : CountablyTightSpace TopologyByExample.SequentialFan :=
    CompactHausdorff.sequential_countablyTight
  have ht : topTightness TopologyByExample.SequentialFan ≤ ℵ₀ :=
    TbeOp4634.topTightness_le_aleph0_iff.mpr hs
  obtain ⟨Y, _, e, hr, _, hc, he, hi⟩ :=
    h TopologyByExample.SequentialFan inferInstance inferInstance
  have hy : CountablyTightSpace Y := TbeOp4634.topTightness_le_aleph0_iff.mp
    ((le_max_left _ _).trans_eq (he.trans (max_eq_right ht)))
  have hf : FanTightness .fin Y :=
    FanTightness.of_strong FanTightness.strong_of_regular_countablyCompact
  exact Alpha.sequentialFan (FanTightness.alphaFour (FanTightness.of_isEmbedding hi hf))

end TopologyByExample.OpenProblems.Resolved.CountablyCompactTightness
