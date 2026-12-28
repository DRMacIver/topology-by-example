/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Resolved.MeasurableUniverse
import TopologyByExample.Theorems.NoetherianBase.LocallyBounded

/-!
# Noetherian bases in the absence of inaccessible cardinals

Apply the theorem of Soukup and Szentmiklóssy used for TBE-OP-2267. A model with no
Grothendieck universes has no inaccessible cardinal, so the size condition is automatic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.NoetherianBases

/-- The negative consistency direction of TBE-OP-0728. -/
public theorem no_counterexample
    (h : ¬ ∃ U : ZFSet.{0}, LeastUniverse.IsUniverseIn Set.univ U) :
    ¬ PearlTopologyProceedings1.PearlA17RegularSpaceWithoutNoetherianBaseZfc := by
  rintro ⟨X, t, hr, ht, hn⟩
  exact hn (NoetherianBase.below_inaccessible X
    (fun _ hk ↦ (h ⟨_, MeasurableUniverse.isUniverse hk⟩).elim))

end TopologyByExample.OpenProblems.Resolved.NoetherianBases
