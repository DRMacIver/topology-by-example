/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.MiddleRestriction
public import TopologyByExample.Theorems.LuzinResolution.MiddleChoquet
public import TopologyByExample.Theorems.LuzinResolution.MiddleSharp
public import TopologyByExample.Theorems.LuzinResolution.MiddleLocal
public import TopologyByExample.Spaces.LuzinResolution.InfiniteRank
public import TopologyByExample.Theorems.LuzinResolution.Hereditary
public import TopologyByExample.Theorems.LuzinResolution.Group
public import TopologyByExample.Theorems.LuzinResolution.Stabilizers
public import TopologyByExample.Theorems.LuzinResolution.Cuts
public import TopologyByExample.Theorems.LuzinResolution.OuterBases
public import TopologyByExample.Theorems.LuzinResolution.MiddleEscape
public import TopologyByExample.Spaces.LuzinResolution.MiddleFixed
public import TopologyByExample.Theorems.LuzinResolution.MiddlePointed
import TopologyByExample.Theorems.FactorTransfers

/-!
# The midpoint section of the chosen Luzin resolution

The same choice of sites gives a nonmetrizable contractible space
with a basis of contractible open sets and a continuous bijection
to the ordinary prism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Midpoint

variable (h : SetTheory.ExistsLuzinSet)

/-- The midpoint section of the same resolved prism as the compact example. -/
abbrev Example := Section (sitesOf h)

theorem nontrivial : Nontrivial (Example h) := by
  obtain ⟨p, hp, -⟩ := (model (sitesOf h)).top 0 (by simp)
  obtain ⟨q, hq, -⟩ := (model (sitesOf h)).top 1 (by simp)
  exact ⟨p, q, fun he ↦ zero_ne_one (hp.symm.trans (he.symm ▸ hq))⟩

theorem hereditarilySeparable : HereditarilySeparableSpace (Example h) := by
  have := (thin h).hereditarilySeparable
  exact Factors.hereditarilySeparable IsEmbedding.subtypeVal

theorem perfect : PerfectlyNormalSpace (Example h) := by
  have := (thin h).perfect
  infer_instance

theorem hereditarilyLindelof : HereditarilyLindelofSpace (Example h) := by
  have := (thin h).perfect
  have : HereditarilyLindelofSpace (Space (sitesOf h)) :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  exact Factors.hereditarilyLindelof IsEmbedding.subtypeVal

theorem countableType : CountableTypeSpace (Example h) := by
  have := (thin h).perfect
  exact subspace_countable_type IsEmbedding.subtypeVal

theorem noNetwork : ¬CountableNetwork (Example h) := by
  intro hn
  have hs := ((thin h).sites_iff _).mpr (((thin h).network_iff _).mp hn)
  rw [meets (bounded h)] at hs
  apply uncountable h
  simpa only [image_univ, Subtype.range_val] using hs.image Subtype.val

theorem pointed (p : Example h) : (ContinuousMap.id _).HomotopicRel
    (ContinuousMap.const _ p) {p} := Pointed.contracts p

theorem fixedPointFree : ¬FixedPointProperty (Example h) := by
  obtain ⟨x, hx⟩ := Set.ne_empty_iff_nonempty.mp (show sitesOf h ≠ ∅ from
    fun he ↦ uncountable h (he.symm ▸ countable_empty))
  exact no_fixed ⟨x, hx⟩ (bounded h x hx)

theorem submetrizable : SubmetrizableSpace (Example h) := submetric _

theorem stronglyChoquet : StronglyChoquetSpace (Example h) := choquet _

theorem contractsGlobally : ContractibleSpace (Example h) := contractible _

theorem contractsLocally : LocalHomotopy.LocalContractible (Example h) := local_contractible _

theorem not_locallySecondCountable : ¬LocallySecondCountableSpace (Example h) := by
  intro hc
  obtain ⟨U, hu⟩ := placed h
  obtain ⟨x, hx⟩ := Set.ne_empty_iff_nonempty.mp (show sitesOf h ≠ ∅ from
    fun he ↦ uncountable h (he.symm ▸ countable_empty))
  let p : Example h := ⟨onAxis _ x (bounded h x hx), canon _ _ _⟩
  have hp := (axis_locus (thin h) hu p).mpr ⟨subset_closure (hu.sub hx), rfl⟩
  obtain ⟨V, hv, hs⟩ := hc.out p
  exact hp V hv hs

theorem notSemiMetric : ¬Develop.Semi (Example h) :=
  (thin h).not_semiMetric (bounded h) (uncountable h) IsEmbedding.subtypeVal (axis _)

theorem notSigma : ¬SigmaCompactSpace (Example h) :=
  not_sigma (thin h) (bounded h) (uncountable h)

theorem notPseudo : ¬PseudocompactSpace (Example h) :=
  not_pseudocompact (thin h) (bounded h) (uncountable h)

theorem countableDim : CountableDimensionalSpace (Example h) := by
  have := ZeroLayers.countable (sitesOf h)
  exact PolishSpaces.countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal

theorem finiteDim : FiniteDimensionalSpace (Example h) :=
  ⟨3, (thin h).subdimension IsEmbedding.subtypeVal⟩

theorem notDimOne : ¬DimAtMostOneSpace (Example h) := fun hd ↦
  (show ¬3 ≤ 1 by decide) (((model (sitesOf h)).dimension (thin h) 1).mp hd.out)

theorem noCut : ¬HasCutPoint (Example h) := (model (sitesOf h)).no_cut

theorem noDispersion : ¬HasCountableDispersionSet (Example h) :=
  (model (sitesOf h)).no_dispersion

theorem uncountableMotion : ¬CountableHomeomorphismGroup (Example h) :=
  (model (sitesOf h)).uncountable_motion

theorem notAbelian : ¬AbelianHomeomorphismGroup (Example h) :=
  (model (sitesOf h)).not_abelian

theorem notTorsion : ¬TorsionHomeomorphismGroup (Example h) :=
  (model (sitesOf h)).not_torsion

theorem stabilizers (p : Example h) :
    ∃ e : Example h ≃ₜ Example h, e p = p ∧ e ≠ Homeomorph.refl _ :=
  (model (sitesOf h)).stabilizers p

theorem infiniteOrbits : ¬FinitelyManyOrbitsSpace (Example h) := by
  intro hf
  obtain ⟨U, hu⟩ := placed h
  exact distinguished h ((Homeomorph.finitelyManyOrbitsSpace_iff
    (restriction (thin h) hu)).mp (Components.orbits hf))

end Midpoint

end TopologyByExample.LuzinResolution
