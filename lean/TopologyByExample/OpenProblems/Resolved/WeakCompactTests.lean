/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.ForbiddenTriples.Separation
import TopologyByExample.Theorems.CoreCompactKThree
import TopologyByExample.Spaces.WeakHausdorffCopies

/-!
# Local compactness and compact Hausdorff tests

Countably many spaces attached along the same natural numbers give one
example for four questions. The example is locally compact and weak
Hausdorff. It fails the k₃ test for closed sets, has a nonclosed retract
and fails local relative compactness. In the opposite direction, the
k₃ test turns core-compactness into local compactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Resolved.WeakCompactTests

open WeakHausdorffCopies

private theorem kTwo : CompactTests.KTwoHausdorff Space :=
  Classical.byContradiction (ForbiddenTriples.f15_1 Space weakHausdorff)

private theorem locallyCompact : LocallyCompactSpace Space := by
  have := prespectral
  infer_instance

private theorem coreCompact : CoreCompactSpace Space := by
  have := locallyCompact
  exact coreCompactSpace_of_locallyCompactSpace

/-- TBE-OP-11302. Core-compactness and k₂-Hausdorffness allow failure of
local relative compactness. -/
public theorem neighbourhoods : RankedTriple0187 :=
  ⟨Space, inferInstance, coreCompact, kTwo, not_locallyRelativelyCompact⟩

/-- TBE-OP-11392. A core-compact weak Hausdorff space can fail the k₃ test. -/
public theorem weak : RankedTriple0595 :=
  ⟨Space, inferInstance, coreCompact, not_kThree, weakHausdorff⟩

/-- TBE-OP-11412. A locally compact k₂-Hausdorff space can fail the k₃ test. -/
public theorem compactTests : RankedTriple0657 :=
  ⟨Space, inferInstance, kTwo, not_kThree, locallyCompact⟩

/-- TBE-OP-11459. A core-compact k₂-Hausdorff space can have a nonclosed retract. -/
public theorem retract : RankedTriple0826 :=
  ⟨Space, inferInstance, not_closedRetracts, coreCompact, kTwo⟩

/-- TBE-OP-11498. Every core-compact k₃-space is locally compact. -/
public theorem core : ¬ RankedTriple0995 := by
  rintro ⟨X, t, hc, hk, hn⟩
  exact hn CompactTests.locallyCompactSpace_of_coreCompact_kThree

end TopologyByExample.OpenProblems.Resolved.WeakCompactTests
