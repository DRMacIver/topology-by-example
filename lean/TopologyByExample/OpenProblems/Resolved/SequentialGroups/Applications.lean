/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Applications
public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Corollaries
public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Consequences

/-!
# Sequential groups in the ideal model

The ideal dichotomy makes precompact sequential groups Fréchet–Urysohn.
The bound on the bounding number also excludes sequential order two,
without any precompactness assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open TopologyByExample.Forcing.Malykhin

namespace TopologyByExample.OpenProblems.Resolved.IdealModel

/-- Every countable precompact sequential Hausdorff group is Fréchet–Urysohn. -/
public theorem op323 (h : Hypothesis) :
    QagtPartQ3.HrusakShibakovCountablePrecompactSeqGroupFrechetZfc :=
  FrechetGroups.op323 (external_dichotomy h.1)

/-- This applies in particular to the integers. -/
public theorem op471 (h : Hypothesis) :
    QagtPartQ3.HrusakShibakovPrecompactSeqGroupOnIntFrechetZfc :=
  FrechetGroups.op471 (external_dichotomy h.1)

/-- No Hausdorff group has sequential order two. -/
public theorem op483 (h : Hypothesis) :
    ¬ TopologicalGroups.ShibakovZfcGroupSequentialOrderTwo :=
  FrechetGroups.op483 (external_dichotomy h.1) h.2.1

/-- Countably compact sequential Hausdorff groups are Fréchet–Urysohn. -/
public theorem op858 (h : Hypothesis) :
    ArhangelskiiTkachenkoGroups1.At476CountablyCompactSequentialGroupFrechet :=
  (external_dichotomy h.1).op858

/-- In the separable case the group is metrizable. -/
public theorem op868 (h : Hypothesis) :
    ArhangelskiiTkachenkoGroups2.SeparableCountablyCompactSequentialGroupMetrizable :=
  (external_dichotomy h.1).op868

/-- The proposed compactum does not embed in a countably compact sequential group. -/
public theorem op890 (h : Hypothesis) :
    ¬ QagtPartQ3.HrusakShibakovCompactSeqOrderGtOneInCountablyCompactSeqGroup :=
  (external_dichotomy h.1).op890

/-- The Fréchet conclusion in the normal case. -/
public theorem op1501 (h : Hypothesis) :
    ArhangelskiiTkachenkoGroups1.At476NormalCountablyCompactSequentialGroupFrechet :=
  (external_dichotomy h.1).op1501

/-- Even a pseudocompact sequential host is impossible. -/
public theorem op1557 (h : Hypothesis) :
    ¬ QagtPartQ3.HrusakShibakovCompactSeqOrderGtOneInPseudocompactSeqGroup :=
  FrechetGroups.op1557 (external_dichotomy h.1)

/-- Totally bounded groups cannot realize all positive countable sequential orders. -/
public theorem op1998 (h : Hypothesis) :
    ¬ RecentProgress2.ShakhmatovTotallyBoundedGroupEveryCountableSequentialOrder :=
  FrechetGroups.op1998 (external_dichotomy h.1) h.2.1

/-- Pseudocompact groups cannot realize all positive countable sequential orders. -/
public theorem op2427 (h : Hypothesis) :
    ¬ RecentProgress2.ShakhmatovPseudocompactGroupEveryCountableSequentialOrder :=
  FrechetGroups.op2427 (external_dichotomy h.1) h.2.1

end TopologyByExample.OpenProblems.Resolved.IdealModel
