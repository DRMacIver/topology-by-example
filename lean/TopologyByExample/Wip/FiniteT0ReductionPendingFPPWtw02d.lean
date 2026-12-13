/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dPart00
public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dPart01
public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dPart02
public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dPart03
public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dPart04
public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dPart05
public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dPart06
public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dPart07
public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dPart08
public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dPart09
public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dPart10
public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dPart11
public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dPart12
public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dPart13
public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dPart14
public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dPart15
public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dPart16
public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dPart17
public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dPart18
public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dPart19
public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dPart20

/-!
# The fixed-point property of sample 02d4159672

The checked segments compose to a trace whose last domain is empty.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.PendingFPP.Case02d4159672

open MapSearch

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem initial :
    FixedPointLRAT.Problem.prune problem problem.incomparableState = Part00.first := by
  decide +kernel

private def probes : List (ℕ × ℕ) :=
  Part00.probes ++ Part01.probes ++ Part02.probes ++ Part03.probes ++ Part04.probes ++
    Part05.probes ++ Part06.probes ++ Part07.probes ++ Part08.probes ++ Part09.probes ++
    Part10.probes ++ Part11.probes ++ Part12.probes ++ Part13.probes ++ Part14.probes ++
    Part15.probes ++ Part16.probes ++ Part17.probes ++ Part18.probes ++ Part19.probes ++
    Part20.probes

set_option maxRecDepth 30000 in
private theorem final :
    FixedPointLRAT.Problem.reducedState problem probes = Part20.last := by
  unfold FixedPointLRAT.Problem.reducedState probes
  simp only [List.append_assoc]
  rw [initial]
  rw [FixedPointLRAT.Problem.pruneFrom_append, Part00.replay]
  change FixedPointLRAT.Problem.pruneFrom problem Part01.first _ = _
  rw [FixedPointLRAT.Problem.pruneFrom_append, Part01.replay]
  change FixedPointLRAT.Problem.pruneFrom problem Part02.first _ = _
  rw [FixedPointLRAT.Problem.pruneFrom_append, Part02.replay]
  change FixedPointLRAT.Problem.pruneFrom problem Part03.first _ = _
  rw [FixedPointLRAT.Problem.pruneFrom_append, Part03.replay]
  change FixedPointLRAT.Problem.pruneFrom problem Part04.first _ = _
  rw [FixedPointLRAT.Problem.pruneFrom_append, Part04.replay]
  change FixedPointLRAT.Problem.pruneFrom problem Part05.first _ = _
  rw [FixedPointLRAT.Problem.pruneFrom_append, Part05.replay]
  change FixedPointLRAT.Problem.pruneFrom problem Part06.first _ = _
  rw [FixedPointLRAT.Problem.pruneFrom_append, Part06.replay]
  change FixedPointLRAT.Problem.pruneFrom problem Part07.first _ = _
  rw [FixedPointLRAT.Problem.pruneFrom_append, Part07.replay]
  change FixedPointLRAT.Problem.pruneFrom problem Part08.first _ = _
  rw [FixedPointLRAT.Problem.pruneFrom_append, Part08.replay]
  change FixedPointLRAT.Problem.pruneFrom problem Part09.first _ = _
  rw [FixedPointLRAT.Problem.pruneFrom_append, Part09.replay]
  change FixedPointLRAT.Problem.pruneFrom problem Part10.first _ = _
  rw [FixedPointLRAT.Problem.pruneFrom_append, Part10.replay]
  change FixedPointLRAT.Problem.pruneFrom problem Part11.first _ = _
  rw [FixedPointLRAT.Problem.pruneFrom_append, Part11.replay]
  change FixedPointLRAT.Problem.pruneFrom problem Part12.first _ = _
  rw [FixedPointLRAT.Problem.pruneFrom_append, Part12.replay]
  change FixedPointLRAT.Problem.pruneFrom problem Part13.first _ = _
  rw [FixedPointLRAT.Problem.pruneFrom_append, Part13.replay]
  change FixedPointLRAT.Problem.pruneFrom problem Part14.first _ = _
  rw [FixedPointLRAT.Problem.pruneFrom_append, Part14.replay]
  change FixedPointLRAT.Problem.pruneFrom problem Part15.first _ = _
  rw [FixedPointLRAT.Problem.pruneFrom_append, Part15.replay]
  change FixedPointLRAT.Problem.pruneFrom problem Part16.first _ = _
  rw [FixedPointLRAT.Problem.pruneFrom_append, Part16.replay]
  change FixedPointLRAT.Problem.pruneFrom problem Part17.first _ = _
  rw [FixedPointLRAT.Problem.pruneFrom_append, Part17.replay]
  change FixedPointLRAT.Problem.pruneFrom problem Part18.first _ = _
  rw [FixedPointLRAT.Problem.pruneFrom_append, Part18.replay]
  change FixedPointLRAT.Problem.pruneFrom problem Part19.first _ = _
  rw [FixedPointLRAT.Problem.pruneFrom_append, Part19.replay]
  change FixedPointLRAT.Problem.pruneFrom problem Part20.first _ = _
  exact Part20.replay

set_option maxRecDepth 30000 in
private theorem empty_domain :
    blk problem.n (FixedPointLRAT.Problem.reducedState problem probes) 277 = 0 := by
  rw [final]
  decide +kernel

set_option maxRecDepth 30000 in
set_option maxHeartbeats 12000000 in
-- Check the order and its transpose on 296 points.
/-- Every order-preserving endomap of the historical WTW core has a fixed point. -/
theorem fpp : OrderFixedPointProperty code.Space :=
  FixedPointLRAT.orderFixedPointProperty_of_empty_prunedDomain
    (P := problem) (by decide +kernel) (by decide +kernel) (by decide +kernel) rfl
    probes ⟨277, by decide⟩ empty_domain

assert_standard_axioms fpp

end TopologyByExample.FinitePoset.PendingFPP.Case02d4159672
