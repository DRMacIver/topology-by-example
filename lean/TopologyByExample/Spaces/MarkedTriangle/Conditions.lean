/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Cover
public import TopologyByExample.Spaces.MarkedTriangle.Homology
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.LeafBundle024

/-!
# The marked manifold and its integral homology

The global coordinates on the universal cover supply four-dimensional
charts on the quotient. The character computation and the product
resolution give torsion-free integral homology with infinite first
group, ruling out the fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Marked

open LocalModels Topology Signature

theorem nonempty : Nonempty Space := pathConnected.nonempty

theorem preconnected : PreconnectedSpace Space := connected.toPreconnectedSpace

theorem compact : CompactSpace Space := finite.1

theorem cw : CWComplexSpace Space := finite.2

theorem charts : Charts Space (Fin 4 → ℝ) := by
  constructor
  intro x
  obtain ⟨y, rfl⟩ := covering.surjective x
  obtain ⟨d, hd, he⟩ := covering.isCoveringMap.isLocalHomeomorph y
  apply At.change (M := PairedPlanes.Cover) _ PairedPlanes.coordinates
  rw [he]
  exact ⟨d.symm, d.map_source hd⟩

theorem manifold : Manifold false Space := by
  have := t2
  have : SecondCountableTopology Space := ContinuousConstSMul.secondCountableTopology
  exact LocalModels.manifold ⟨4, charts.out⟩

theorem homogeneous : HomogeneousSpace Space := by
  have := t2
  have := connected
  exact LocalModels.homogeneous (dimension manifold)

attribute [local instance] pathConnected aspherical compact cw

theorem torsionFree : TorsionFreeHomologySpace Space := by
  obtain ⟨x⟩ := nonempty
  exact torsion_free first.infinite second.infinite x (fundamentalGroup x)

theorem infinite_first_homology : Infinite (SingularHomology ℤ Space 1) := by
  obtain ⟨x⟩ := nonempty
  exact infinite_first x (fundamentalGroup x)

theorem not_trivial_first : ¬TrivialFirstHomologySpace Space := by
  intro h
  have := infinite_first_homology
  exact not_subsingleton _ h.out

theorem not_fpp : ¬FixedPointProperty Space := by
  obtain ⟨x⟩ := nonempty
  exact not_fixed x (fundamentalGroup x)

assert_standard_axioms homogeneous
assert_standard_axioms torsionFree
assert_standard_axioms infinite_first_homology
assert_standard_axioms not_fpp

end TopologyByExample.TriangleGroups.Marked
