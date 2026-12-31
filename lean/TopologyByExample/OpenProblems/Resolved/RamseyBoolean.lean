/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Spaces.AlphaTwoGroup

/-!
# Negative answers under 𝔭 = 𝔠 to Shakhmatov's Questions 3.15(ii)(a) and (b)

The countable Fréchet Boolean group has the iterated-limit Ramsey
property. Every sequence converging to zero misses some whole row
of the basis, so the sequence formulation of α₂ fails.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Filter Topology
open TopologyByExample.Alpha.RamseyGroup
open TopologyByExample.CardinalCharacteristics
open TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.OpenProblems.Resolved.RamseyBoolean

private theorem fails (h : pseudoIntersectionNumber = Cardinal.continuum) :
    ¬IsAlpha2Space (Carrier h) := by
  intro ha
  obtain ⟨v, hv, hh⟩ := ha 0 (spike h) fun n ↦
    ⟨spike_tends h n, infinite_range_of_injective (spike_injective h n)⟩
  obtain ⟨n, hn⟩ := misses_sequence h hv
  obtain ⟨x, hx, hx'⟩ := (hh n).nonempty
  exact disjoint_left.mp hn hx' hx

/-- TBE-OP-3291. When 𝔭 = 𝔠, a Fréchet Hausdorff group with the Ramsey
property can fail the α₂ property. -/
public theorem frechet_not_two_of_p (h : pseudoIntersectionNumber = Cardinal.continuum) :
    ¬ShakhmatovFrechetRamseyGroupIsAlpha2 := by
  intro ha
  exact fails h (ha (Multiplicative (Carrier h)) inferInstance inferInstance
    (frechet h) (ramsey h))

/-- TBE-OP-3294. The same group works without requiring the Fréchet property. -/
public theorem not_two_of_p (h : pseudoIntersectionNumber = Cardinal.continuum) :
    ¬ShakhmatovRamseyGroupIsAlpha2 := by
  intro ha
  exact fails h (ha (Multiplicative (Carrier h)) inferInstance inferInstance (ramsey h))

private theorem p_of_ch (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    pseudoIntersectionNumber = Cardinal.continuum :=
  (pseudoIntersectionNumber_eq_aleph_one_of_ch h).trans h.symm

/-- TBE-OP-3291 specialized to CH for the consistency argument. -/
public theorem frechet_not_two (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ShakhmatovFrechetRamseyGroupIsAlpha2 :=
  frechet_not_two_of_p (p_of_ch h)

/-- TBE-OP-3294 specialized to CH for the consistency argument. -/
public theorem not_two (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ShakhmatovRamseyGroupIsAlpha2 :=
  not_two_of_p (p_of_ch h)

end TopologyByExample.OpenProblems.Resolved.RamseyBoolean
