/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EarringTorus.Geometry
public import TopologyByExample.Spaces.EarringTorus.Negative
public import TopologyByExample.Spaces.HigmanAsphericalRealization
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SparseTwin031

/-!
# A semilocally contractible space with no simply connected neighbourhood at the pinch

Attach the earring torus along an essential loop of the aspherical Higman complex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace

namespace TopologyByExample.EarringTorus

open CWComplexes

theorem essential : ∃ x : HigmanAsphericalRealization.Space, ∃ a : Path x x,
    ¬a.Homotopic (Path.refl x) := by
  by_contra! h
  have : SimplyConnectedSpace HigmanAsphericalRealization.Space :=
    simply_connected_iff_loops_nullhomotopic.mpr ⟨HigmanAsphericalRealization.pathConnected, h⟩
  exact HigmanAsphericalRealization.nonabelian simplyConnected_abelianFundamentalGroup

/-- Choose an essential loop on the four-block complex. -/
def higmanLoop : Path essential.choose essential.choose := essential.choose_spec.choose

/-- The pinched earring over an essential loop on the four-block complex. -/
abbrev Example := Space higmanLoop

namespace Example

attribute [local instance] HigmanAsphericalRealization.cw HigmanAsphericalRealization.compact
  HigmanAsphericalRealization.pathConnected
local instance : T2Space HigmanAsphericalRealization.Space := HigmanAsphericalRealization.cw.t2

theorem compact : CompactSpace Example := inferInstance

theorem metrizable : MetrizableSpace Example := EarringTorus.metrizable higmanLoop

theorem locallyConnected : LocallyConnectedSpace Example :=
  EarringTorus.locallyConnected higmanLoop

theorem finiteDimensional : FiniteDimensionalSpace Example :=
  EarringTorus.finiteDimensional higmanLoop

theorem fg : FinitelyGeneratedFundamentalGroupSpace Example := EarringTorus.fg higmanLoop

theorem pathConnected : PathConnectedSpace Example :=
  pathConnectedSpace_of_homotopyEquiv (equiv higmanLoop)

theorem acyclic : AcyclicSpace Example :=
  (acyclicSpace_iff_of_homotopyEquiv (equiv higmanLoop)).mpr HigmanAsphericalRealization.acyclic

theorem aspherical : AsphericalSpace Example :=
  (asphericalSpace_iff_of_homotopyEquiv (equiv higmanLoop)).mpr HigmanAsphericalRealization.asph

theorem semiContractible : LocalHomotopy.SemiContractible Example :=
  EarringTorus.semiContractible higmanLoop

theorem not_weak : ¬LocalHomotopy.WeakLocalSimple Example :=
  EarringTorus.not_weak higmanLoop essential.choose_spec.choose_spec

end Example

end TopologyByExample.EarringTorus
