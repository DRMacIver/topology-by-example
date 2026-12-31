/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.Resolved.MeasurableUniverse

/-!
# Two weak compactness implications in the absence of inaccessible cardinals

Both implications quantify over uncountable regular strong limit cardinals. Each such cardinal
would yield a Grothendieck universe. In a model without universes the two implications therefore
hold vacuously. Their conclusions at an actual inaccessible cardinal remain in question.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.NoInaccessibles

open PorterWoodsMonkSetTheory

/-- The positive consistency direction of TBE-OP-1283 by absence of the hypothesized cardinal. -/
public theorem products (h : ¬ ∃ U : ZFSet.{0}, LeastUniverse.IsUniverseIn Set.univ U) :
    RegularStrongLimitProductiveThetaCCIsWeaklyCompact := by
  intro I _ _
  dsimp only
  intro hθ hr hs
  exact (h ⟨_, MeasurableUniverse.isUniverse
    (κ := Cardinal.mk I) ⟨hθ, hr.le_cof_ord, fun _ h ↦ hs _ h⟩⟩).elim

/-- The positive consistency direction of TBE-OP-1714 by absence of the hypothesized cardinal. -/
public theorem pairs (h : ¬ ∃ U : ZFSet.{0}, LeastUniverse.IsUniverseIn Set.univ U) :
    RegularStrongLimitNonSurjectivePairColoringIsWeaklyCompact := by
  intro I _ _
  dsimp only
  intro hθ hr hs
  exact (h ⟨_, MeasurableUniverse.isUniverse
    (κ := Cardinal.mk I) ⟨hθ, hr.le_cof_ord, fun _ h ↦ hs _ h⟩⟩).elim

end TopologyByExample.OpenProblems.Resolved.NoInaccessibles
