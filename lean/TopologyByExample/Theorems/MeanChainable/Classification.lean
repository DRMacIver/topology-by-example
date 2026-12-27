/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeanChainable.Arc
public import TopologyByExample.Theorems.MeanChainable.Local

/-!
# Every chainable continuum admitting a mean is an arc

This is Theorem 2 of M. Sobolewski, *Means on chainable continua*,
Proc. Amer. Math. Soc. 136 (2008), 3701–3707. We select a fold by maximizing
the sum of finitely many excursions. The obstruction on the folded square
uses edge parities at a fixed small scale.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.MeanChainable

/-- The arc is the only chainable metric continuum admitting a mean. -/
theorem Mean.arc {X : Type*} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
    (m : Mean X) (h : IntervalCharts X) : Nonempty (X ≃ₜ unitInterval) := by
  let := m.locallyConnected h
  exact h.arc

end TopologyByExample.MeanChainable
