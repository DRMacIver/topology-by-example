/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.Realization
import TopologyByExample.Theorems.LeafBundle024
public import TopologyByExample.Spaces.SeifertOrder.Aspherical

/-!
# The aspherical eighty-vertex order complex

The comparison with the upper set topology detects asphericity.
The open vertex stars give Euclidean neighbourhoods. Homogeneity follows
by moving points inside charts and using connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Topology TopologyByExample.McCord

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

/-- The order complex is aspherical. -/
theorem aspherical : AsphericalSpace Space :=
  compare.asphericalSpace_iff.mpr ((Homeomorph.asphericalSpace_iff upper).mpr sphere_aspherical)

/-- The homeomorphism group acts transitively on the order complex. -/
theorem homogeneous : HomogeneousSpace Space := by
  have := pathConnected
  have := cw.t2
  exact LocalModels.homogeneous fixed

/-- The fundamental group at any basepoint has the two-generator braid presentation. -/
def fundamentalGroup (x : Space) : FundamentalGroup Space x ≃* braid.Group :=
  (compare.fundamentalGroupEquiv x).trans
    ((Homeomorph.fundamentalGroupMulEquiv upper _).trans
      ((FundamentalGroup.fundamentalGroupMulEquivOfPathConnected _ _).trans presentation))

/-- The full twist generates an infinite cyclic subgroup. -/
theorem infinite : ¬ FiniteFundamentalGroupSpace Space := by
  intro h
  obtain ⟨x⟩ := pathConnected.nonempty
  have := h.out x
  have : Infinite (FundamentalGroup Space x) :=
    Infinite.of_injective (fun n : ℤ ↦ (fundamentalGroup x).symm (fibre ^ n))
      ((fundamentalGroup x).symm.injective.comp
        (injective_zpow_iff_not_isOfFinOrder.mpr fibre_infinite))
  exact not_finite (FundamentalGroup Space x)

end TopologyByExample.FinitePoset.SmallOrders.Seifert
