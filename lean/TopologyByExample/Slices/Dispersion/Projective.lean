/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Summand
public import TopologyByExample.Spaces.RealProjectivePlane
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Theorems.PolishSpacesSphereRP2
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Slices.Dispersion.TailCover

/-!
# The real projective plane as a disjoint summand

The order-two fundamental group and nonzero first homology give two
simultaneous negative signs. A translated affine chart supplies a
contractible neighbourhood of each point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Pilot

open CWManifolds LocalHomotopy

private theorem projective_semiContractible : SemiContractible RealProjectivePlane := by
  apply semi_of_weak
  intro x
  let p := rp2OpenUHomeomorph.symm 0
  obtain ⟨e, he⟩ := realProjectivePlane_homogeneous.out p.val x
  have hc : ContractibleSpace rp2OpenU := rp2OpenUHomeomorph.toHomotopyEquiv.contractibleSpace
  exact ⟨_, (e.isOpenMap _ isOpen_rp2OpenU).mem_nhds ⟨_, p.property, he⟩,
    (e.image rp2OpenU).contractibleSpace_iff.mp hc⟩

/-- The projective plane gives finite generation and fails the countable
dispersion, torsion-free fundamental group and trivial first homology conditions. -/
theorem projectiveSummand : Summand RealProjectivePlane True False False False := by
  have := RealProjectivePlane.compactSpace
  have := RealProjectivePlane.metrizableSpace
  let _ := metrizableSpaceMetric RealProjectivePlane
  exact ⟨RealProjectivePlane.nonempty, Alpha.firstCountable, inferInstance,
    PolishSpaces.realProjectivePlane_countableDimensional, CountablePiWeight.of_second,
    iff_true_intro realProjectivePlane_finitelyGeneratedHomology,
    iff_false_intro PolishSpaces.realProjectivePlane_not_hasCountableDispersionSet,
    projective_semiContractible, strong_of_paracompact, subparacompact_compact,
    iff_false_intro realProjectivePlane_not_torsionFreeFundamentalGroup,
    iff_false_intro realProjectivePlane_not_trivialFirstHomology,
    ⟨_, isBasis_countableBasis _, (le_aleph0_iff_set_countable.mpr
      (countable_countableBasis _)).trans aleph0_le_continuum⟩⟩

end TopologyByExample.Pilot
