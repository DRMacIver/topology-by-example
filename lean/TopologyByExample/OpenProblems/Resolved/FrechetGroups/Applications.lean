/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Certificate
public import TopologyByExample.OpenProblems.Resolved.Malykhin.IdealBridge
public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Embeddings
public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Sequences
public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Products
public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Result

/-!
# Fréchet group consequences in the ideal model

Metrizability of countable Fréchet groups controls separable subspaces
and countable families of sequences. For countable products, the terms
of a sequence of approximations use just countably many coordinates
and points in each factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open TopologyByExample.Forcing.Malykhin

namespace TopologyByExample.OpenProblems.Resolved.IdealModel

/-- Every countable Hausdorff Fréchet group in this model is metrizable. -/
public theorem metrizable (h : Hypothesis) : FrechetGroups.Malykhin :=
  (external_dichotomy h.1).dichotomy.malykhin

/-- The double arrow does not have the proposed embedding. -/
public theorem op656 (h : Hypothesis) :
    ¬ ArhangelskiiTkachenkoGroups1.At471FirstCountableCompactEmbedsInFrechetGroup :=
  FrechetGroups.op656 (metrizable h)

/-- Separable countably compact Fréchet groups are metrizable. -/
public theorem op663 (h : Hypothesis) :
    ArhangelskiiTkachenkoGroups2.SeparableCountablyCompactFrechetUrysohnGroupMetrizable :=
  FrechetGroups.op663 (metrizable h)

/-- The square is Fréchet. -/
public theorem op678 (h : Hypothesis) :
    PearlTopologyProceedings1.PearlL09CountablyCompactFrechetGroupSquare :=
  FrechetGroups.op678 (metrizable h)

/-- There is no Hausdorff Fréchet group witnessing failure of α₃. -/
public theorem op679 (h : Hypothesis) :
    ¬ PearlTopologyProceedings1.PearlL15FrechetGroupNotAlphaThreeZfc :=
  FrechetGroups.op679 (metrizable h)

/-- The countable Raikov-complete groups in question are metrizable. -/
public theorem op1120 (h : Hypothesis) :
    ArhangelskiiTkachenkoGroups1.At361CountableRaikovCompleteFrechetGroupMetrizable :=
  FrechetGroups.op1120 (metrizable h)

/-- The countable power is Fréchet. -/
public theorem op1155 (h : Hypothesis) :
    PearlTopologyProceedings1.PearlL10AllFinitePowersFrechetGroupOmegaPower :=
  FrechetGroups.op1155 (metrizable h)

/-- Countably compact Fréchet groups have the α₁ property. -/
public theorem op1571 (h : Hypothesis) :
    RecentProgress2.ShakhmatovCountablyCompactFrechetGroupIsAlpha1 :=
  FrechetGroups.op1571 (metrizable h)

end TopologyByExample.OpenProblems.Resolved.IdealModel
