/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianInvariantPiece
public import TopologyByExample.Theorems.ArtinianCountableFixed
public import TopologyByExample.Theorems.ArtinianHomotopy
public import TopologyByExample.Theorems.AveragedCones
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.DistinguishedPoints
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.LeafBundle026
import TopologyByExample.Theorems.TriageBatch4Theorems
import all TopologyByExample.Theorems.PathComponentTorsion
import Mathlib.Topology.Constructions.SumProd

/-!
# Fixed points in invariant components of Artinian spaces

In an extremally disconnected space a homeomorphism of a component
fixes its unique generic point. In a compact normal space it fixes
its unique closed point. For a countably compact coherent space
an aspherical component with finite fundamental group is rationally
acyclic, so the fixed point theorem for countably compact spaces applies.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.AbelianHomeomorphismGroup

variable {X : Type*} [TopologicalSpace X] [ArtinianSpace X] [T0Space X]
    [AbelianHomeomorphismGroup X]

/-- In an extremally disconnected Artinian T₀ space an infinite abelian
homeomorphism group fixes a common generic point of one component. -/
theorem fixed_extremal [ExtremallyDisconnected X] (hi : ¬ FiniteHomeomorphismGroup X) :
    HomeomorphismFixedPointProperty X := by
  have := ArtinianSpace.alexandrov (X := X)
  have := ArtinianSpace.quasiSober (X := X)
  obtain ⟨p, hp⟩ := invariant_piece hi
  obtain ⟨q, hq⟩ :=
    genericPoint_connectedComponent_of_quasiSober LocalHomotopy.components_of_local p
  rw [← pathComponent_eq_connectedComponent] at hq
  have hm (f : X ≃ₜ X) : f q ∈ pathComponent p := by
    rw [← pathComponent_congr (hp f), ← f.image_pathComponent]
    exact mem_image_of_mem f hq.mem
  refine ⟨fun f ↦ ⟨q, (Specializes.antisymm ?_ (hq.specializes (hm f))).eq⟩⟩
  simpa using (hq.specializes (hm f.symm)).map f.continuous

/-- In a compact normal Artinian T₀ space, an infinite abelian
homeomorphism group preserves a component with a unique closed point. -/
theorem fixed_compact_normal [CompactSpace X] [NormalSpace X]
    (hi : ¬ FiniteHomeomorphismGroup X) : HomeomorphismFixedPointProperty X := by
  have := ArtinianSpace.alexandrov (X := X)
  apply fixed_of_pieces hi
  intro p
  rw [pathComponent_eq_connectedComponent]
  have : PSpace X := alexandrov_pSpace
  have := PSpace.ultraconnected_connectedComponent p
  have : Nonempty (connectedComponent p) := ⟨⟨p, mem_connectedComponent⟩⟩
  have : CompactSpace (connectedComponent p) :=
    isCompact_iff_compactSpace.mp isClosed_connectedComponent.isCompact
  have : HasClosedPoint (connectedComponent p) := hasClosedPoint_of_compactSpace_t0Space
  exact HasClosedPoint.fixedPoint_of_ultraconnected

/-- A homeomorphism fixes a point if the space is countably compact,
coherent and aspherical with finite fundamental groups, and the
homeomorphism group is infinite abelian. -/
theorem fixed_aspherical [CountablyCompactSpace X] [CoherentSpace X] [AsphericalSpace X]
    [hf : FiniteFundamentalGroupSpace X] (hi : ¬ FiniteHomeomorphismGroup X) :
    HomeomorphismFixedPointProperty X := by
  classical
  have := ArtinianSpace.alexandrov (X := X)
  apply fixed_of_pieces hi
  intro p
  let U := pathComponent p
  have hU := IsClopen.pathComponent p
  let split : ↥U ⊕ ↥(Uᶜ) ≃ₜ X := (Equiv.Set.sumCompl U).toHomeomorphOfContinuousOpen
    (continuous_subtypeVal.sumElim continuous_subtypeVal)
    (hU.isOpen.isOpenMap_subtypeVal.sumElim hU.compl.isOpen.isOpenMap_subtypeVal)
  have := (coherentSpace_sum_iff.mp
    ((Homeomorph.coherentSpace_iff split).mpr inferInstance)).1
  have := (countablyCompactSpace_sum_iff.mp
    ((Homeomorph.countablyCompactSpace_iff split).mpr inferInstance)).1
  have : ArtinianSpace ↥U := ArtinianSpace.of_isInducing IsInducing.subtypeVal
  have : PathConnectedSpace ↥U :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := p))
  have := asphericalSpace_pathComponent p
  have hp : FiniteFundamentalGroupSpace ↥U := by
    have := hf.out p
    exact ⟨fun y ↦ Finite.of_injective _ (pathComponentEquiv p y).injective⟩
  have := AveragedCones.rationallyAcyclic (X := ↥U)
  exact ArtinianSpace.homeomorphism_fixed

end TopologyByExample.AbelianHomeomorphismGroup
