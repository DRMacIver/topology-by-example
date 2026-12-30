/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Convergence
public import TopologyByExample.Theorems.CoreCube.SiteBase
public import TopologyByExample.Theorems.CoreCube.SiteObstructions
public import TopologyByExample.Theorems.CoreCube.SiteSeparation
public import TopologyByExample.Theorems.CoreCube.SiteSymmetry
public import TopologyByExample.Theorems.ArcConnectedness

/-!
# Joint restrictions on spaces built from a marked grid

The same set of restrictions applies regardless of the attached spaces or
the number of attachment sites. The row pattern gives the obstructions to
convergence and to moving all leaves. Category, cuts and injective paths
require additional information from the base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

/-- Restrictions on the profile of a marked grid, without a separation assumption. -/
structure GridRestrictions (X : Type) [TopologicalSpace X] : Prop where
  /-- Points can be joined through their sites. -/
  path : PathPreconnectedSpace X
  /-- The base is separable and dense. -/
  separable : SeparableSpace X
  /-- Some leaf must be fixed. -/
  homeomorphisms : HomeomorphismFixedPointProperty X
  /-- Time gives a nonconstant real-valued function. -/
  not_strong : ¬StronglyConnectedSpace X
  /-- The specialization grid has a directed obstruction. -/
  not_d : ¬DSpace X
  /-- Its grid retract also obstructs well-filteredness without assuming T₀. -/
  not_filtered : ¬WellFilteredSpace X
  /-- A site has a strict specialization. -/
  not_r0 : ¬R0Space X
  /-- The early open part fails the Baire property. -/
  not_baire : ¬BaireSpace X
  /-- A countable set cannot disperse the grid. -/
  not_dispersion : ¬HasCountableDispersionSet X
  /-- The terminal points obstruct countable metacompactness. -/
  not_metacompact : ¬CountablyMetacompactSpace X
  /-- A closed discrete pair cannot be separated. -/
  not_collectionwise : ¬CollectionwiseHausdorffSpace X
  /-- Rows obstruct all finite dimension bounds. -/
  not_finite_dimensional : ¬FiniteDimensionalSpace X
  /-- An infinite set of leaves has no limit point. -/
  not_limit_compact : ¬∀ D : Set X, D.Infinite → ∃ x, AccPt x (𝓟 D)
  /-- Regular open sets cannot separate a site from its leaves. -/
  not_semiregular : ¬SemiregularSpace X
  /-- Some nonempty closed set has no closed point. -/
  not_van_douwen : ¬VanDouwenDSpace X
  /-- There is no compact neighbourhood at an active site. -/
  not_weakly_local_compact : ¬WeaklyLocallyCompactSpace X
  /-- Windows on the rows defeat finite choices. -/
  not_k_menger : ¬CoverGames.Wins .compact .fin .sequence X
  /-- The entire space has no way-below neighbourhood at an active site. -/
  not_core_compact : ¬CoreCompactSpace X
  /-- The singleton of an active site is not locally closed. -/
  not_td : ¬TDSpace X
  /-- A continuous map can shift along a spine. -/
  not_fixed : ¬FixedPointProperty X
  /-- A leaf orbit misses its live predecessors. -/
  not_open_orbits : ¬OpenOrbitsSpace X
  /-- Distinct labels separate leaf orbits. -/
  not_finite_orbits : ¬FinitelyManyOrbitsSpace X
  /-- The two closed points above a site cannot be separated. -/
  not_pseudonormal : ¬PseudonormalSpace X
  /-- No singleton is open. -/
  not_isolated : ¬HasIsolatedPoint X
  /-- Each convergence test forces the uniform cutoff rule. -/
  convergence : Alpha.Space .four X ∨ FanTightness .fin X ∨ RadialSpace X →
    CountablePiCharacter X
  /-- A cut requires the final interval. -/
  category_of_cut : HasCutPoint X → ¬IsMeagre (univ : Set X)
  /-- For Lindelöf spaces some point of the final interval is a cut. -/
  cut_of_lindelof : LindelofSpace X → ¬IsMeagre (univ : Set X) → HasCutPoint X
  /-- Neither injective path property permits the final interval. -/
  meagre : InjectivelyPathConnectedSpace X ∨ LocallyInjectivelyPathConnectedSpace X →
    IsMeagre (univ : Set X)
  /-- In the locally path connected case both path properties follow from the end tests. -/
  paths : LocallyPathConnectedSpace X → CozeroComplementedSpace X → IsMeagre (univ : Set X) →
    InjectivelyPathConnectedSpace X ∧ LocallyInjectivelyPathConnectedSpace X

/-- If the tag is absent or the time-zero fibre is unchanged, the global path
test needs no local path connectedness assumption. -/
structure RootRestrictions (X : Type) [TopologicalSpace X] : Prop extends GridRestrictions X where
  /-- The ordinary full grid supplies injective paths. -/
  global_path : CozeroComplementedSpace X → IsMeagre (univ : Set X) →
    InjectivelyPathConnectedSpace X

namespace SiteExtension

variable {A : Design} {X : Type} [TopologicalSpace X] (L : SiteExtension A X)

include L

/-- Assemble the restrictions using the two end tests and the row pattern. -/
theorem restrictions [SecondCountableTopology A.B] [PathConnectedSpace X]
    (pat : RowPattern A) (off : ∀ b ∉ A.D, (∀ y, b ⤳ y → b = y) ∨ CoreBase.Rich b)
    (hd : ¬DSpace (Bare A)) (hw : ¬WellFilteredSpace X)
    (hdisp : ¬HasCountableDispersionSet (Bare A))
    (hi : ¬HasIsolatedPoint (Bare A)) (hb : ¬BaireSpace X)
    {Q : Bool} (hc : ¬IsMeagre (univ : Set X) ↔ Q = true) (hf : HasCutPoint X → Q = true)
    (hcut : (L.sites univ).Countable → (HasCutPoint X ↔ Q = true))
    (hq : InjectivelyPathConnectedSpace X ∨ LocallyInjectivelyPathConnectedSpace X →
      Q = false)
    (hp : LocallyPathConnectedSpace X → CozeroComplementedSpace X → Q = false →
      InjectivelyPathConnectedSpace X ∧ LocallyInjectivelyPathConnectedSpace X) :
    GridRestrictions X where
  path := inferInstance
  separable := L.separableSpace
  homeomorphisms := L.homeomorphismFixedPointProperty off pat
  not_strong := L.not_stronglyConnected pat
  not_d := L.not_dSpace hd
  not_filtered := hw
  not_r0 := L.not_r0
  not_baire := hb
  not_dispersion := L.not_hasCountableDispersionSet hdisp
  not_metacompact := L.not_countablyMetacompact
  not_collectionwise := L.not_collectionwiseHausdorff
  not_finite_dimensional := L.not_finiteDimensional
  not_limit_compact := L.not_limitPointCompact pat.infinite
  not_semiregular := L.not_semiregularSpace
  not_van_douwen := L.not_vanDouwenDSpace
  not_weakly_local_compact := L.not_weaklyLocallyCompactSpace pat.active_nonempty
  not_k_menger := L.not_kMenger pat.active_nonempty
  not_core_compact := L.not_coreCompactSpace pat.active_nonempty
  not_td := L.not_tdSpace pat.active_nonempty
  not_fixed := L.not_fixedPointProperty
  not_open_orbits := L.not_openOrbitsSpace
  not_finite_orbits := L.not_finitelyManyOrbitsSpace
  not_pseudonormal := L.not_pseudonormal
  not_isolated := L.not_hasIsolatedPoint hi
  convergence := L.pi_character_of_convergence pat
  category_of_cut h := hc.mpr (hf h)
  cut_of_lindelof _ h := (hcut (L.countable_sites isLindelof_univ)).mpr (hc.mp h)
  meagre h := not_not.mp (fun c ↦ Bool.noConfusion ((hq h).symm.trans (hc.mp c)))
  paths hl h n := hp hl h (Bool.eq_false_iff.mpr fun hq ↦ hc.mpr hq n)

end SiteExtension

end TopologyByExample.CoreCube
