/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EarringTorus.Geometry
public import TopologyByExample.Spaces.EarringTorus.LoopOrbits
public import TopologyByExample.Spaces.EarringTorus.Negative
public import TopologyByExample.Spaces.HigmanAsphericalRealization
import TopologyByExample.Spaces.BeadHigman
import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.OrderRealizationSupport
import TopologyByExample.Theorems.OrderRealizationEdges
import TopologyByExample.Theorems.OrderRealizationLoop
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SparseTwin031

/-!
# A semilocally contractible space with no simply connected neighbourhood at the pinch

Attach the earring torus along an essential loop of the aspherical Higman complex.
Choosing the loop along edges gives finitely many homeomorphism orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace

namespace TopologyByExample.EarringTorus

open CWComplexes FinitePoset.HigmanAspherical McCord.Realization

attribute [local instance] HigmanAsphericalRealization.cw HigmanAsphericalRealization.compact
  HigmanAsphericalRealization.pathConnected
local instance : T2Space HigmanAsphericalRealization.Space := HigmanAsphericalRealization.cw.t2

/-- Lift a nontrivial loop in the finite order through edges of its realization. -/
theorem essential : ∃ x : HigmanAsphericalRealization.Space, ∃ a : Path x x,
    ¬a.Homotopic (Path.refl x) ∧ FinitePathOrbits
      (@PreservesSupport hopCode.Space (specializationOrder _) (Fintype.ofFinite _)) a := by
  let : PartialOrder hopCode.Space := specializationOrder hopCode.Space
  let : Fintype hopCode.Space := Fintype.ofFinite hopCode.Space
  let : Topology.IsUpperSet hopCode.Space :=
    FiniteT0.isUpperSet_specializationOrder hopCode.Space
  have h : ∃ x : WithUpperSet hopCode.Space, ∃ p : Path x x,
      ¬p.Homotopic (Path.refl x) := by
    by_contra! hn
    let e := (Topology.IsUpperSet.WithUpperSetHomeomorph (α := hopCode.Space)).toHomotopyEquiv
    have : SimplyConnectedSpace (WithUpperSet hopCode.Space) :=
      simply_connected_iff_loops_nullhomotopic.mpr ⟨pathConnectedSpace_of_homotopyEquiv e, hn⟩
    exact hop_nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp
      simplyConnected_abelianFundamentalGroup)
  exact essential_of_edges PreservesSupport finite_edge_orbits h

/-- Choose an essential loop on the four-block complex. -/
def higmanLoop : Path essential.choose essential.choose := essential.choose_spec.choose

/-- The pinched earring over an essential loop on the four-block complex. -/
abbrev Example := Space higmanLoop

namespace Example

/-- Act on the complex and time coordinate together, preserving the attachment. -/
theorem orbits : FinitelyManyOrbitsSpace Example :=
  orbits_of_finitePathOrbits higmanLoop essential.choose_spec.choose_spec.2
    (@finite_support_orbits hopCode.Space (specializationOrder _) (Fintype.ofFinite _))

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
  EarringTorus.not_weak higmanLoop essential.choose_spec.choose_spec.1

end Example

end TopologyByExample.EarringTorus
