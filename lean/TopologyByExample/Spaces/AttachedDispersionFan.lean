/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KnasterKuratowskiFan
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.PointAttachment

/-!
# An open point attached to the Knaster–Kuratowski apex

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
@[expose] public section
open Set Filter Topology
namespace TopologyByExample

/-- The Knaster–Kuratowski fan with an open point specializing to its apex. -/
abbrev AttachedDispersionFan := PointAttachment KnasterKuratowski.apexPt

namespace AttachedDispersionFan

/-- The old apex remains a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint AttachedDispersionFan := by
  let : PreconnectedSpace KnasterKuratowskiFan := KnasterKuratowskiFan.preconnectedSpace
  exact PointAttachment.hasDispersionPoint _
    KnasterKuratowski.isTotallyDisconnected_compl_apexPt

/-- The attached point and old apex prevent T₁ separation. -/
theorem not_t1Space : ¬ T1Space AttachedDispersionFan :=
  PointAttachment.not_t1Space _

/-- The fan's nonconstant real functions extend through the retraction. -/
theorem not_stronglyConnectedSpace : ¬ StronglyConnectedSpace AttachedDispersionFan := by
  intro h
  let : StronglyConnectedSpace KnasterKuratowskiFan :=
    PointAttachment.stronglyConnectedSpace_base KnasterKuratowski.apexPt
  let : Subsingleton KnasterKuratowskiFan :=
    subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace
  exact KnasterKuratowskiFan.not_locallyConnectedSpace inferInstance

/-- The continuous retraction prevents path connectedness. -/
theorem not_pathPreconnectedSpace : ¬ PathPreconnectedSpace AttachedDispersionFan := by
  intro h
  let : PathPreconnectedSpace KnasterKuratowskiFan :=
    PointAttachment.pathPreconnectedSpace_base KnasterKuratowski.apexPt
  let : TotallyPathDisconnectedSpace KnasterKuratowskiFan :=
    KnasterKuratowskiFan.totallyPathDisconnectedSpace
  let : Subsingleton KnasterKuratowskiFan := TotallyPathDisconnectedSpace.subsingleton
  exact KnasterKuratowskiFan.not_locallyConnectedSpace inferInstance

/-- The attachment cannot be locally connected because its retract is not. -/
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace AttachedDispersionFan := by
  intro h
  exact KnasterKuratowskiFan.not_locallyConnectedSpace
    (PointAttachment.locallyConnectedSpace_base KnasterKuratowski.apexPt)

/-- The old fan prevents scatteredness. -/
theorem not_scatteredSpace : ¬ ScatteredSpace AttachedDispersionFan := by
  intro h
  let : ScatteredSpace KnasterKuratowskiFan := ScatteredSpace.of_injective
    (PointAttachment.isClosedEmbedding_base KnasterKuratowski.apexPt).injective
    (PointAttachment.continuous_base KnasterKuratowski.apexPt)
  let : PreconnectedSpace KnasterKuratowskiFan := KnasterKuratowskiFan.preconnectedSpace
  let : Subsingleton KnasterKuratowskiFan := subsingleton_of_preconnected_totallyDisconnected
  exact KnasterKuratowskiFan.not_locallyConnectedSpace inferInstance

/-- The attachment is T₀. -/
theorem t0Space : T0Space AttachedDispersionFan := inferInstance

/-- The attachment has a countable base. -/
theorem secondCountableTopology : SecondCountableTopology AttachedDispersionFan := inferInstance

/-- The attachment is paracompact. -/
theorem paracompactSpace : ParacompactSpace AttachedDispersionFan := inferInstance

/-- The attachment is completely normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace AttachedDispersionFan := inferInstance

/-- The added singleton is an isolated point. -/
theorem hasIsolatedPoint : HasIsolatedPoint AttachedDispersionFan :=
  ⟨PointAttachment.point _, PointAttachment.isOpen_point _⟩

/-- The closed old fan prevents σ-compactness. -/
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace AttachedDispersionFan := by
  intro h
  exact KnasterKuratowskiFan.not_sigmaCompactSpace
    (PointAttachment.isClosedEmbedding_base KnasterKuratowski.apexPt).sigmaCompactSpace

/-- Weak local compactness would restrict to the fan and make it σ-compact. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace AttachedDispersionFan := by
  intro h
  let : WeaklyLocallyCompactSpace KnasterKuratowskiFan :=
    (PointAttachment.isClosedEmbedding_base KnasterKuratowski.apexPt).weaklyLocallyCompactSpace
  exact KnasterKuratowskiFan.not_sigmaCompactSpace inferInstance

/-- Limit point compactness would make the old metrizable fan compact. -/
theorem not_limitPointCompact :
    ¬ (∀ s : Set AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  let : CountablyCompactSpace KnasterKuratowskiFan := countablyCompactSpace_of_limitPointCompact
    (PointAttachment.limitPointCompact_base KnasterKuratowski.apexPt h)
  let : CompactSpace KnasterKuratowskiFan := LindelofSpace.compactSpace
  exact KnasterKuratowskiFan.not_sigmaCompactSpace inferInstance

/-- The attachment has a base of regular open sets. -/
theorem semiregularSpace : SemiregularSpace AttachedDispersionFan := by
  apply PointAttachment.semiregularSpace
  intro hp
  let : PreconnectedSpace KnasterKuratowskiFan := KnasterKuratowskiFan.preconnectedSpace
  have he : ({KnasterKuratowski.apexPt} : Set KnasterKuratowskiFan) = univ :=
    IsClopen.eq_univ ⟨isClosed_singleton, hp⟩ (singleton_nonempty _)
  let : Subsingleton KnasterKuratowskiFan := ⟨fun x y ↦ by
    have hx : x ∈ ({KnasterKuratowski.apexPt} : Set KnasterKuratowskiFan) :=
      he.symm ▸ mem_univ x
    have hy : y ∈ ({KnasterKuratowski.apexPt} : Set KnasterKuratowskiFan) :=
      he.symm ▸ mem_univ y
    exact (show x = _ from hx).trans (show y = _ from hy).symm⟩
  exact KnasterKuratowskiFan.not_locallyConnectedSpace inferInstance

/-- The image of the original apex is a closed point of the attachment. -/
theorem hasClosedPoint : HasClosedPoint AttachedDispersionFan := by
  refine ⟨PointAttachment.base KnasterKuratowski.apexPt KnasterKuratowski.apexPt, ?_⟩
  simpa only [image_singleton] using
    (PointAttachment.isClosedEmbedding_base KnasterKuratowski.apexPt).isClosedMap
      _ isClosed_singleton

end AttachedDispersionFan
end TopologyByExample
