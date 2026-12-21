/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairedFanClosed
public import TopologyByExample.Spaces.PairedFanCompact
public import TopologyByExample.Spaces.PairedFanCover
public import TopologyByExample.Spaces.PairedFanGroup
public import TopologyByExample.Spaces.PairedFanMaps
public import TopologyByExample.Spaces.PairedFanRegular

/-!
# Two open wings over the fan with paired tips

The endpoints still form an uncountable closed discrete set. The two
open wings have dense union and two members of any open cover suffice
to cover both of them. Permuting the arms on all three copies together
gives finitely many homeomorphism orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Topology

namespace TopologyByExample.PairedFan.Wings

attribute [local instance] PairedFan.contractible PairedFan.coherent PairedFan.quasiSober
  PairedFan.orbits PairedFan.semiregular PairedFan.metacompact PairedFan.baire

theorem size : #Wings ≤ 𝔠 := DoubleRay.size PairedFan.size PairedFan.size

theorem orbits : FinitelyManyOrbitsSpace Wings := DoubleRay.finitelyManyOrbits_refl

theorem contractible : ContractibleSpace Wings := DoubleRay.contractible _

theorem noIsolated : ¬HasIsolatedPoint Wings :=
  DoubleRay.noIsolated_of_wing _ PairedFan.noIsolated

theorem semiregular : SemiregularSpace Wings := DoubleRay.semiregular_refl _ not_focal

theorem coherent : CoherentSpace Wings := DoubleRay.coherent

theorem quasiSober : QuasiSober Wings := DoubleRay.quasiSober

theorem strong : StronglyConnectedSpace Wings := DoubleRay.strong _

theorem baire : BaireSpace Wings := DoubleRay.baire

theorem not_countableExtent : ¬ (∀ s : Set Wings, ¬s.Countable → ∃ z, AccPt z (𝓟 s)) :=
  fun h ↦ PairedFan.not_countableExtent (DoubleRay.extent_iff.mp h)

theorem collectionwiseHausdorff : CollectionwiseHausdorffSpace Wings :=
  DoubleRay.collectionwiseHausdorff_of_base _ PairedFan.collectionwiseHausdorff

theorem metacompact : MetacompactSpace Wings := DoubleRay.metacompact

theorem weaklyLindelof : WeaklyLindelofSpace Wings := DoubleRay.weaklyLindelof

theorem finiteDimensional : FiniteDimensionalSpace Wings :=
  DoubleRay.finiteDimensional ⟨1, dimAtMostOne.out⟩

theorem countableDimensional : CountableDimensionalSpace Wings :=
  DoubleRay.countableDimensional PairedFan.countableDimensional PairedFan.countableDimensional

end TopologyByExample.PairedFan.Wings
