/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalGroupChart
public import TopologyByExample.Theorems.LocalGroupCosets
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Hilbert cubes in locally compact groups

A first-countable locally compact Hausdorff group without a Hilbert cube has
a finite-dimensional compact neighbourhood. We pass from the neighbourhood
to the whole space using an open σ-compact subgroup and its left cosets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.LocalGroup

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [LocallyCompactSpace G] [T2Space G]

/-- A compact identity neighbourhood bounds the covering dimension of the whole group,
with no countability assumption. -/
public theorem coveringDimLe_of_compact_neighbourhood {X : Set G} (hc : IsCompact X)
    (hx : X ∈ 𝓝 (1 : G)) {d : ℕ} (hd : CoveringDimLe X d) : CoveringDimLe G d := by
  obtain ⟨H, ho, hH⟩ := exists_sigmaCompact_open_subgroup (G := G)
  let Y := (Subtype.val : H → G) ⁻¹' X
  have hcY : IsCompact Y :=
    (H.isClosed_of_isOpen ho).isClosedEmbedding_subtypeVal.isCompact_preimage hc
  have : CompactSpace Y := isCompact_iff_compactSpace.mp hcY
  let f (x : Y) : X := ⟨x.val.val, x.property⟩
  have hf : Continuous f := continuous_subtypeVal.subtypeVal.subtype_mk fun x ↦ x.property
  have hi : Function.Injective f := fun _ _ h ↦
    Subtype.ext (Subtype.ext (congrArg (Subtype.val : X → G) h))
  exact coveringDimLe_of_open_subgroup H ho (coveringDimLe_of_neighbourhood hcY
    (continuous_subtypeVal.continuousAt hx)
    (PolishSpaces.coveringDimLe_of_isClosedEmbedding (hf.isClosedEmbedding hi) hd))

/-- A locally compact Hausdorff group with a neighbourhood trapping
only powers of the identity has finite covering dimension. -/
public theorem NoSmallPowers.finiteDimensional_group (h : NoSmallPowers G) :
    FiniteDimensionalSpace G := by
  obtain ⟨X, hc, hx⟩ := exists_compact_mem_nhds (1 : G)
  obtain ⟨d, hd⟩ := (h.finiteDimensional hc).out
  exact ⟨d, coveringDimLe_of_compact_neighbourhood hc hx hd⟩

/-- An infinite-dimensional first-countable locally compact Hausdorff group
contains a closed copy of the Hilbert cube. -/
public theorem exists_hilbertCube [FirstCountableTopology G] (hinf : ¬FiniteDimensionalSpace G) :
    ∃ f : C(ℕ → unitInterval, G), IsClosedEmbedding f := by
  by_contra h
  obtain ⟨X, hc, hx, hdim⟩ := exists_finiteDimensional_neighbourhood h
  obtain ⟨d, hd⟩ := hdim.out
  exact hinf ⟨d, coveringDimLe_of_compact_neighbourhood hc hx hd⟩

/-- Weak infinite dimensionality forces finite covering dimension in first-countable
locally compact Hausdorff spaces admitting a compatible group operation. -/
public theorem finiteDimensional_of_weaklyInfiniteDimensional
    {X : Type*} [TopologicalSpace X] [T2Space X] [LocallyCompactSpace X] [FirstCountableTopology X]
    [AdmitsTopologicalGroupStructure X] [WeaklyInfiniteDimensionalSpace X] :
    FiniteDimensionalSpace X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  by_contra h
  obtain ⟨_, he⟩ := exists_hilbertCube h
  exact PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
    (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding he)

end TopologyByExample.LocalGroup
