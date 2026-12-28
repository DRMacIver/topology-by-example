/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceCertificate
public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceTransport
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA

/-!
# Negative consistency results for two questions about compact spaces

The table principle certified by `Dow.consistent` yields a compact Hausdorff
space in which countably compact subsets are closed and which fails sequential
compactness. This gives the two applications of A. Dow's *Compact C-closed spaces
need not be sequential*, Theorem 3.1.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.Dow

/-- The negative side of Nyikos's question on sequential compactness. -/
theorem op0534 (h : DowHypothesis) :
    ¬PearlTopologyProceedings1.PearlC17CompactCountablyCompactSubsetsIsSeqCompact := by
  obtain ⟨X, t, hc, ht, ha, hn⟩ := example_of_table (hypothesis h)
  exact fun hp ↦ hn (hp X hc ht ha)

/-- The negative side of the Ismail–Nyikos criterion for sequentiality. -/
theorem op0779 (h : DowHypothesis) :
    ¬EncyclopediaAndHandbook.IsmailNyikosCountablyCompactClosedEquivSequentialZfc := by
  obtain ⟨X, t, hc, ht, ha, hn⟩ := example_of_table (hypothesis h)
  intro hp
  have : SequentialSpace X := hp X hc ht fun A hA ↦ (ha A hA).isClosed
  exact hn CompactHausdorff.seqCompactSpace_of_compactSpace_t2_sequentialSpace

end TopologyByExample.OpenProblems.Resolved.Dow
