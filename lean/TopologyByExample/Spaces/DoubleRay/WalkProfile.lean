/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay.Walk
public import TopologyByExample.Spaces.DoubleRay.BandLocal
public import TopologyByExample.Spaces.DoubleRay.Coherent
public import TopologyByExample.Spaces.DoubleRay.Covers
public import TopologyByExample.Spaces.DoubleRay.Dimension
public import TopologyByExample.Spaces.DoubleRay.Group
public import TopologyByExample.Spaces.DoubleRay.Homology
public import TopologyByExample.Spaces.DoubleRay.PiOne
public import TopologyByExample.Spaces.DoubleRay.Second
public import TopologyByExample.Spaces.DoubleRay.Separation
public import TopologyByExample.Spaces.DoubleRay.Sober
import Mathlib.Analysis.Real.Cardinality
import TopologyByExample.Theorems.CollectionwisePairs
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.PolishSpacesDimDecomp
import TopologyByExample.Theorems.OrderedBound
import TopologyByExample.Theorems.Category

/-!
# Two open half-lines over a space traversed by a proper curve

Both wings are contractible, so the homology and the fundamental group
are preserved. The half-lines together are dense and have compact
neighbourhoods at all of their points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.DoubleRay

namespace Walk

variable (A : Walk)

local notation "R" => Ici (0 : ℝ)

local instance : LocallyCompactSpace R := isClosed_Ici.locallyCompactSpace

local instance : BaireSpace R := baireSpace_of_regularSpace_of_weaklyLocallyCompactSpace

local instance : ContractibleSpace R :=
  (convex_Ici (0 : ℝ)).contractibleSpace nonempty_Ici

local instance : LocallyPathConnectedSpace R := (convex_Ici (0 : ℝ)).locallyPathConnectedSpace

/-- Every space has poles. -/
theorem nonempty : ¬IsEmpty A.space := not_isEmpty_iff.mpr inferInstance

/-- Each of the three parts has cardinality at most that of the half-line. -/
theorem size : #A.space ≤ 𝔠 :=
  DoubleRay.size ((mk_le_of_surjective A.link.onto).trans_eq (mk_Ici_real 0)) (mk_Ici_real 0).le

/-- Countable bases on the three parts suffice. -/
theorem secondCountable : SecondCountableTopology A.space := DoubleRay.secondCountable

/-- Each part is countable-dimensional by metrizability and finite dimension. -/
theorem countableDimensional : CountableDimensionalSpace A.space := by
  have : GeneralizedOrderedSpace R := generalizedOrdered_of_orderable ⟨inferInstance, inferInstance⟩
  exact DoubleRay.countableDimensional
    PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional
    GeneralizedOrderedSpace.countableDimensional

/-- Adding caps raises the bound on the order of a shrinking by at most one. -/
theorem finiteDimensional : FiniteDimensionalSpace A.space :=
  DoubleRay.finiteDimensional A.dim

/-- Open connected neighbourhoods lift to bands. -/
theorem locallyConnected : LocallyConnectedSpace A.space := DoubleRay.locallyConnected

/-- Compact neighbourhoods lift to compact bands. -/
theorem locallyCompact : LocallyCompactSpace A.space := DoubleRay.locallyCompact

/-- The two wings carry the Baire property. -/
theorem baire : BaireSpace A.space := DoubleRay.baire

/-- Continuous real functions are constant. -/
theorem strong : StronglyConnectedSpace A.space := DoubleRay.strong _

/-- Every open set meeting the base or a pole meets an open half-line. -/
theorem noIsolated : ¬ HasIsolatedPoint A.space := DoubleRay.noIsolated _

/-- Regular open sets form a basis. -/
theorem semiregular : SemiregularSpace A.space := DoubleRay.semiregular _

/-- A compact saturated set has compact base trace. On each side it
contains the whole cap or has compact wing trace. -/
theorem coherent : CoherentSpace A.space := by
  have : CoherentSpace A.carrier := ⟨fun _ _ h _ k _ ↦ h.inter k⟩
  have : CoherentSpace R := ⟨fun _ _ h _ k _ ↦ h.inter k⟩
  exact DoubleRay.coherent

/-- Every irreducible closed set has a generic point. -/
theorem quasiSober : QuasiSober A.space := DoubleRay.quasiSober

/-- The group laws are continuous on each of the three parts. -/
theorem compactOpen : CompactOpenHomeoGroup A.space := by
  have : CompactOpenHomeoGroup A.carrier :=
    HomeoGroups.locallyCompact_locallyConnected_t2_compactOpenHomeoGroup
  have : CompactOpenHomeoGroup R :=
    HomeoGroups.locallyCompact_locallyConnected_t2_compactOpenHomeoGroup
  exact DoubleRay.compactOpen

/-- Closed discrete sets in the base are countable and have disjoint open expansions. -/
theorem collectionwiseHausdorff : CollectionwiseHausdorffSpace A.space := by
  have : PseudonormalSpace A.carrier := PseudonormalSpace.of_normal
  apply DoubleRay.collectionwiseHausdorff_of_base
  apply CollectionwiseHausdorffSpace.of_pseudonormal
  exact countableExtent_iff.mpr fun _ hc hd ↦ hc.isLindelof.countable_of_isDiscrete hd

/-- Point-finite refinements on the base lift to the whole space. -/
theorem metacompact : MetacompactSpace A.space := DoubleRay.metacompact

/-- Each point has a neighbourhood contracting in the whole space. -/
theorem semiContractible : LocalHomotopy.SemiContractible A.space :=
  DoubleRay.semiContractible _ A.semi

/-- Simply connected neighbourhoods lift to simply connected bands. -/
theorem weakLocalSimple : LocalHomotopy.WeakLocalSimple A.space :=
  DoubleRay.weakLocalSimple _ A.simple

/-- Paths to the poles join the whole space. -/
theorem pathConnected : PathConnectedSpace A.space := DoubleRay.pathConnected _

/-- The fundamental group of a simply connected base remains trivial. -/
theorem simplyConnected [SimplyConnectedSpace A.carrier] : SimplyConnectedSpace A.space :=
  DoubleRay.simplyConnected _

/-- The fundamental group of a base with torsion-free fundamental group
remains torsion-free. -/
theorem torsionFreePiOne [TorsionFreeFundamentalGroupSpace A.carrier] :
    TorsionFreeFundamentalGroupSpace A.space := DoubleRay.torsionFree_piOne _

/-- Failure of finite generation of the fundamental group is preserved. -/
theorem infinitePiOne (h : ¬ FinitelyGeneratedFundamentalGroupSpace A.carrier) :
    ¬ FinitelyGeneratedFundamentalGroupSpace A.space := DoubleRay.not_fg_piOne _ h

/-- Acyclicity passes from the closed base. -/
theorem acyclic [h : AcyclicSpace A.carrier] : AcyclicSpace A.space := by
  have := pathConnected A
  exact DoubleRay.acyclic _ h

/-- Vanishing Euler characteristic passes from the closed base. -/
theorem euler [h : EulerCharacteristicZeroSpace A.carrier] :
    EulerCharacteristicZeroSpace A.space := DoubleRay.euler _ h

/-- Torsion-free integral homology passes from the closed base. -/
theorem torsionFree [h : TorsionFreeHomologySpace A.carrier] :
    TorsionFreeHomologySpace A.space := DoubleRay.torsionFree _ h

/-- Failure of finite generation of homology is preserved. -/
theorem infiniteHomology (h : ¬ FinitelyGeneratedHomologySpace A.carrier) :
    ¬ FinitelyGeneratedHomologySpace A.space := DoubleRay.not_fg_homology _ h

end Walk

end TopologyByExample.DoubleRay
