/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay.Walk
public import TopologyByExample.Spaces.AttachedRay.Peano
public import TopologyByExample.Spaces.DyadicTelescope.Peano
public import TopologyByExample.Spaces.DyadicTelescope.Euler
public import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Theorems.FiniteDimensionTorsion

/-!
# Walks on the dyadic telescope and the Higman ray

The telescope supplies its own simply connected neighbourhood at each
point. On the Higman ray we use contractible CW neighbourhoods. The ray
is also aspherical and finite-dimensional, so its fundamental group is
torsion-free.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.DoubleRay.Walk

/-- Traverse the cylinders of the dyadic telescope in succession. -/
def telescope : Walk where
  carrier := DyadicTelescope.Space
  nontrivial := DyadicTelescope.nontrivial
  hausdorff := inferInstance
  second := inferInstance
  compact := DyadicTelescope.locallyCompact
  connected := by
    have := DyadicTelescope.locallyPathConnected
    infer_instance
  dim := DyadicTelescope.finiteDimensional
  semi := DyadicTelescope.semi
  simple := by
    have := DyadicTelescope.simplyConnected
    exact LocalHomotopy.weak_of_simple
  link := ⟨DyadicTelescope.proper_ray.choose, DyadicTelescope.proper_ray.choose_spec.1,
    DyadicTelescope.proper_ray.choose_spec.2⟩

/-- Traverse the Higman complexes and the intervening spine intervals. -/
def higman : Walk := by
  have : CWComplexSpace (AttachedRay.ray AttachedRay.higman) :=
    AttachedRay.cw AttachedRay.higman.carrier
  have := CWComplexes.cw_locallyPathConnected (X := AttachedRay.ray AttachedRay.higman)
  have hw : LocalHomotopy.WeakLocalContractible (AttachedRay.ray AttachedRay.higman) :=
    LocalHomotopy.weak_of_local CWComplexes.Local.localContractible
  exact {
    carrier := AttachedRay.ray AttachedRay.higman
    nontrivial := AttachedRay.nontrivial AttachedRay.higman
    hausdorff := inferInstance
    second := AttachedRay.secondCountable (AttachedRay.vertex AttachedRay.higman)
    compact := AttachedRay.locallyCompact (AttachedRay.vertex AttachedRay.higman)
    connected := inferInstance
    dim := AttachedRay.finiteDimensional (AttachedRay.vertex AttachedRay.higman)
    semi := LocalHomotopy.semi_of_weak hw
    simple := LocalHomotopy.simple_of_weak hw
    link := ⟨AttachedRay.higman_proper_ray.choose, AttachedRay.higman_proper_ray.choose_spec.1,
      AttachedRay.higman_proper_ray.choose_spec.2⟩ }

/-- The aspherical finite-dimensional Higman ray has torsion-free fundamental group. -/
theorem higman_torsionFree : TorsionFreeFundamentalGroupSpace higman.carrier := by
  have : CWComplexSpace higman.carrier := AttachedRay.cw AttachedRay.higman.carrier
  have := CWComplexes.cw_locallyPathConnected (X := higman.carrier)
  have : AsphericalSpace higman.carrier := AttachedRay.higman_aspherical
  exact CWComplexes.CyclicChains.torsionFree_r1 (LocalHomotopy.semiSimple_of_weak higman.simple)

end TopologyByExample.DoubleRay.Walk
