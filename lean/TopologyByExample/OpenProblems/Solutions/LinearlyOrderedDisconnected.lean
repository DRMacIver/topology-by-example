/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Theorems.OrderConnectedIntervals

/-!
# Linearly orderable spaces with an arc or a connected interval: four catalogue rows

A rigid linearly ordered space is totally path disconnected, and a linearly ordered space that is
meagre in itself is totally separated. This refutes

* TBE-OP-8322 (linearly orderable, rigid, not totally path disconnected);
* TBE-OP-9622, TBE-OP-9424, TBE-OP-9910 (linearly orderable, not of second category, not totally
  separated / totally disconnected / totally path disconnected).

The arguments are standard facts about ordered spaces; nothing here is claimed as new.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.LinearlyOrderedDisconnected

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-8322 fails: a rigid linearly ordered space is totally path disconnected. -/
theorem disproved8322 : ¬ Curated100Frontier8322 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, hn⟩
  let : LinearOrder X := o
  have : OrderTopology X := ho
  exact hn totallyPathDisconnectedSpace_of_rigidSpace

/-- TBE-OP-9622 fails: a linearly ordered space that is meagre in itself is totally
separated. -/
theorem disproved9622 : ¬ Curated100Frontier9622 := by
  rintro ⟨X, _, ⟨o, ho⟩, hm, hn⟩
  let : LinearOrder X := o
  have : OrderTopology X := ho
  exact hn (totallySeparatedSpace_of_isMeagre_univ (not_not.1 hm))

/-- TBE-OP-9424 fails: a linearly ordered space that is meagre in itself is totally
disconnected. -/
theorem disproved9424 : ¬ Curated100Frontier9424 := by
  rintro ⟨X, _, ⟨o, ho⟩, hm, hn⟩
  let : LinearOrder X := o
  have : OrderTopology X := ho
  have := totallySeparatedSpace_of_isMeagre_univ (not_not.1 hm)
  exact hn inferInstance

/-- TBE-OP-9910 fails: a linearly ordered space that is meagre in itself is totally path
disconnected. -/
theorem disproved9910 : ¬ Curated100Frontier9910 := by
  rintro ⟨X, _, ⟨o, ho⟩, hm, hn⟩
  let : LinearOrder X := o
  have : OrderTopology X := ho
  have := totallySeparatedSpace_of_isMeagre_univ (not_not.1 hm)
  exact hn inferInstance

end TopologyByExample.OpenProblems.Solutions.LinearlyOrderedDisconnected
