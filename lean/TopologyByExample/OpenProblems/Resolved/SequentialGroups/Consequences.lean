/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Precompact
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Result

/-!
# Sequential precompact groups and their subspaces

The index-test dichotomy implies that every precompact sequential group
is Fréchet–Urysohn. This passes to all subspaces, and in the separable case
Malykhin's principle also gives metrizability.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

open QagtPartQ3

/-- Positive direction of TBE-OP-323. -/
public theorem op323 (h : StrongDichotomy) :
    HrusakShibakovCountablePrecompactSeqGroupFrechetZfc := by
  rintro G _ _ _ ⟨hp, ht⟩ hs
  exact h.frechet_of_precompact hp

/-- Positive direction of TBE-OP-471. -/
public theorem op471 (h : StrongDichotomy) :
    HrusakShibakovPrecompactSeqGroupOnIntFrechetZfc := by
  intro G _ _ _ hp ht hs
  exact h.frechet_of_precompact hp

/-- Negative direction of TBE-OP-1557. -/
public theorem op1557 (h : StrongDichotomy) :
    ¬ HrusakShibakovCompactSeqOrderGtOneInPseudocompactSeqGroup := by
  rintro ⟨K, G, _, _, _, e, _, _, _, hn, hg, ht, hp, hs, he⟩
  have : FrechetUrysohnSpace G := h.frechet_of_pseudocompact
  have : FrechetUrysohnSpace K := he.isInducing.frechetUrysohnSpace
  exact hn (fun A ↦ seqClosure_eq_closure A)

namespace StrongDichotomy

/-- TBE-OP-890 follows by the same argument. -/
public theorem op890 (h : StrongDichotomy) :
    ¬ HrusakShibakovCompactSeqOrderGtOneInCountablyCompactSeqGroup := by
  rintro ⟨K, G, tk, g, t, e, hk, hk', hsk, hn, hg, ht, hp, hs, he⟩
  exact op1557 h ⟨K, G, tk, g, t, e, hk, hk', hsk, hn, hg, ht, inferInstance, hs, he⟩

/-- TBE-OP-858 from the index-test dichotomy alone. -/
public theorem op858 (h : StrongDichotomy) :
    ArhangelskiiTkachenkoGroups1.At476CountablyCompactSequentialGroupFrechet := by
  intro G _ _ hg ht hc hs
  exact h.frechet_of_pseudocompact

/-- TBE-OP-1501, the normal case. -/
public theorem op1501 (h : StrongDichotomy) :
    ArhangelskiiTkachenkoGroups1.At476NormalCountablyCompactSequentialGroupFrechet := by
  intro G _ _ hg ht _ hc hs
  exact h.op858 G hg ht hc hs

/-- TBE-OP-868, the separable case. -/
public theorem op868 (h : StrongDichotomy) :
    ArhangelskiiTkachenkoGroups2.SeparableCountablyCompactSequentialGroupMetrizable := by
  intro G _ _ hg ht hsep hc hs
  have : FrechetUrysohnSpace G := h.frechet_of_pseudocompact
  exact h.dichotomy.malykhin.metrizable_of_separable

end StrongDichotomy

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
