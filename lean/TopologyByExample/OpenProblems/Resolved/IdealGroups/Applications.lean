/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Classification
public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Square
public import TopologyByExample.OpenProblems.Resolved.Malykhin.Certificate
public import TopologyByExample.OpenProblems.Resolved.Malykhin.IdealBridge

/-!
# Consequences of classification in the ideal model

The three questions have a common positive example under CH. In the
ideal model every countable sequential Hausdorff group has sequential
square and the non-Fréchet ones admit no vD-network.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open TopologyByExample.Forcing.Malykhin

namespace TopologyByExample.OpenProblems.Resolved.IdealModel

open QagtPartQ3

/-- Even a non-Fréchet countable sequential group has sequential square. -/
public theorem op239 (h : Hypothesis) :
    ¬ HrusakShibakovCountableNonFrechetSeqGroupNonSeqSquare :=
  IdealGroups.op239 fun _ _ _ _ _ _ _ ↦ IdealGroups.classification (external_dichotomy h.1)

/-- No vD-network in the countable non-Fréchet sequential case. -/
public theorem op1559 (h : Hypothesis) :
    ¬ HrusakShibakovCountableNonFrechetSeqGroupVDNetwork := by
  rintro ⟨G, _, _, D, hc, hg, ht, hs, hn, hd⟩
  exact IdealGroups.no_network (external_dichotomy h.1) (fun _ ↦ hn inferInstance) hd

/-- In particular there is no strict vD-network in the same case. -/
public theorem op1558 (h : Hypothesis) :
    ¬ HrusakShibakovCountableNonFrechetSeqGroupStrictVDNetwork := by
  rintro ⟨G, _, _, D, hc, hg, ht, hs, hn, hd⟩
  exact op1559 h ⟨G, _, _, D, hc, hg, ht, hs, hn, IdealGroups.of_strict hd⟩

end TopologyByExample.OpenProblems.Resolved.IdealModel
