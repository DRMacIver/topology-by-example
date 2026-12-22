/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SharedInterval.LowerStrips
public import TopologyByExample.Spaces.SharedInterval.FortProperties
import TopologyByExample.Theorems.BouquetClassical

/-!
# Properties of the descending chain with a shared interval

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.SharedInterval.Lower

/-- The original points and the interval copies are distinguished by their open sets. -/
theorem t0 : T0Space Lower := by
  have : T0Space (WithLowerSet ℕ) := by
    apply (t0Space_iff_inseparable _).mpr
    intro a b h
    have hab := Topology.IsLowerSet.specializes_iff_le.mp h.specializes
    have hba := Topology.IsLowerSet.specializes_iff_le.mp h.symm.specializes
    exact Nat.le_antisymm hab hba
  exact SharedInterval.t0 _

/-- Every original point has a private interval. -/
theorem semiregular : SemiregularSpace Lower := semiregular_univ _

/-- The common interval connects each expanded neighbourhood. -/
theorem locallyConnected : LocallyConnectedSpace Lower := SharedInterval.locallyConnected _

/-- Collapse the private intervals and contract to a point of the common interval. -/
theorem contractible : ContractibleSpace Lower := SharedInterval.contractible _

/-- Every open neighbourhood meets an interval in a nonempty open set. -/
theorem noIsolated : ¬HasIsolatedPoint Lower := SharedInterval.noIsolated _

/-- The intervals form a dense Baire subspace. -/
theorem baire : BaireSpace Lower := SharedInterval.baire _

/-- There are only countably many intervals. -/
theorem size : #Lower ≤ 𝔠 := by
  have : Countable (WithLowerSet ℕ) := inferInstanceAs (Countable ℕ)
  exact size_univ (mk_le_aleph0.trans aleph0_le_continuum)

/-- The old points are countable and the strips are countable-dimensional. -/
theorem countableDimensional : CountableDimensionalSpace Lower := by
  have : Countable (WithLowerSet ℕ) := inferInstanceAs (Countable ℕ)
  exact SharedInterval.countableDimensional _ countableDimensionalSpace_of_countable

end TopologyByExample.SharedInterval.Lower
