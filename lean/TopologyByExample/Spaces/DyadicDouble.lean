/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HigmanQuotients
public import TopologyByExample.Theorems.DoubleAspherical
public import TopologyByExample.Theorems.DoubleGenerators
public import TopologyByExample.Theorems.DoubleGroup
public import TopologyByExample.Theorems.DoubleHomology

/-!
# A double of Higman's group along a dyadic subgroup

The two open arms retract to copies of an acyclic classifying space.
Their intersection carries the homology of the circle tower. Amalgamation
preserves finite generation of the fundamental group, while the homology
of the intersection shifts up a degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.DyadicDouble

/-- The open double of the intermediate quotient over the full quotient. -/
abbrev Space := OpenDouble.Space f

theorem nonempty : Nonempty Space := ⟨OpenDouble.bridge f y⟩

attribute [local instance] base_path middle_path base_asph middle_asph base_acyclic middle_tf

theorem pathConnected : PathConnectedSpace Space := OpenDouble.pathConnected f

theorem path_connected : PathPreconnectedSpace Space := ⟨pathConnected.joined⟩

theorem localContractible : LocalHomotopy.LocalContractible Space :=
  OpenDouble.localContractible f base_local middle_local

theorem aspherical : AsphericalSpace Space :=
  OpenDouble.aspherical f base_local middle_local map_injective

/-- The two copies of the Higman group share the subgroup represented by the bridge. -/
theorem fundamentalGroup : Nonempty (FundamentalGroup Space (OpenDouble.bridge f y) ≃*
    Monoid.PushoutI (fun _ : Bool ↦ FundamentalGroup.map f y)) :=
  OpenDouble.fundamentalGroup f base_local middle_local y

private theorem group_properties :
    FinitelyGeneratedFundamentalGroupSpace Space ∧ TorsionFreeFundamentalGroupSpace Space := by
  have := pathConnected
  obtain ⟨e⟩ := base_group (f y)
  have := fg
  have : Group.FG (FundamentalGroup Base (f y)) :=
    Group.fg_of_surjective (f := e.toMonoidHom) e.surjective
  have : IsMulTorsionFree (FundamentalGroup Base (f y)) :=
    e.symm.injective.isMulTorsionFree e.symm.toMonoidHom
  exact OpenDouble.of_amalgam _ (map_injective y) _ fundamentalGroup.some

theorem finitelyGeneratedFundamentalGroup : FinitelyGeneratedFundamentalGroupSpace Space :=
  group_properties.1

theorem torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace Space :=
  group_properties.2

theorem trivialFirst : TrivialFirstHomologySpace Space := OpenDouble.trivialFirst f

theorem torsionFreeHomology : TorsionFreeHomologySpace Space := OpenDouble.torsionFreeHomology f

theorem infinite : ¬ FinitelyGeneratedHomologySpace Space :=
  OpenDouble.not_fgHomology f middle_infinite

/-- All homology in degrees at least two comes from the circle tower. -/
theorem shifted (n : ℕ) (hn : 1 ≤ n) :
    Nonempty (SingularHomology ℤ Space (n + 1) ≃ₗ[ℤ] SingularHomology ℤ CircleTower.Space n) :=
  ⟨(OpenDouble.homologyShift f ℤ base_acyclic.vanish n hn).trans (tower n).some⟩

end TopologyByExample.DyadicDouble
