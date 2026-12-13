/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.Solutions.ScatteredIntervalProperties
import TopologyByExample.OpenProblems.Solutions.Sweep29CHelly
import TopologyByExample.OpenProblems.Solutions.Sweep29E1Witnesses
import TopologyByExample.OpenProblems.Solutions.TailSweep
import TopologyByExample.OpenProblems.Solutions.TbeOp5722
import TopologyByExample.OpenProblems.Solutions.TbeOp5723
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Spaces.TwoLimitLattice
import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
import TopologyByExample.Theorems.CompactParacompactProfiles
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.Katetov
import TopologyByExample.Theorems.RightOrderSourceRepresentatives
import TopologyByExample.Theorems.ScatteredObstructions
import TopologyByExample.Theorems.TriageBatch3Theorems

/-!
# Reusing witnesses for domain theory and covering properties

The right-order rational interval, the extension of the Bernstein set, the modified Helly
space and the scattered ordinal interval each realise several combinations. Products of the
Alexandroff duplicate of the Cantor set with the Cantor set and with the two-limit lattice
give further totally disconnected examples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.OtherReuse

open TopologicalSpace FrontierMined

/-- TBE-OP-5130. The Scott topology of the rational interval lacks a compact open basis. -/
theorem op5130 :
    NonHausdorffDomainTheoryRowMUA4x012ScottAndNotCompactOpenBasisAndCountablHEE2630 := by
  refine ⟨Topology.WithUpper (Set.Icc (0 : ℚ) 1), inferInstance,
    rightOrderRationalUnitInterval_not_prespectralSpace,
    RightOrderSourceRepresentatives.rational_interval_countable, ?_, TbeOp5723.proved,
    inferInstance⟩
  exact RightOrderTopologies.firstCountableTopology fun x ↦
    ⟨Set.Iio x, Set.Subset.rfl, Set.to_countable _, fun y hy ↦ ⟨y, hy, le_rfl⟩⟩

/-- TBE-OP-5149. This Baire C-space is not a B-space. -/
theorem op5149 :
    NonHausdorffDomainTheoryRowMUA4x032NotBSpaceAndCSpaceAndCountableAndBaire :=
  ⟨Topology.WithUpper (Set.Icc (0 : ℚ) 1), inferInstance,
    fun _ ↦ rightOrderRationalUnitInterval_not_prespectralSpace prespectralSpace_of_bSpace,
    TbeOp5722.proved, rightOrderRationalUnitInterval_cSpace,
    RightOrderSourceRepresentatives.rational_interval_countable, inferInstance⟩

/-- TBE-OP-5161. The Bernstein extension is connected but not locally path connected. -/
theorem op5161 :
    OtherPropertiesRowMUA5x014CompletelyNormalAndConnectedAndNotLocallyPathCoH5F00C1 :=
  ⟨OmegaOneTailBernstein, inferInstance, inferInstance, inferInstance,
    RightOrderOmegaOneTail.not_lindelofSpace, OmegaOneTailBernstein.not_locallyPathConnectedSpace,
    TailSweep.op5683⟩

/-- TBE-OP-5258. The Bernstein extension is even path connected. -/
theorem op5258 :
    OtherPropertiesRowMUA5x130CompletelyNormalAndPathConnectedAndNotLocallyPaH4047DC :=
  ⟨OmegaOneTailBernstein, inferInstance, inferInstance, RightOrderOmegaOneTail.not_lindelofSpace,
    OmegaOneTailBernstein.not_locallyPathConnectedSpace, inferInstance, TailSweep.op5683⟩

section Helly
open HellyModDoubleArrow

private theorem helly_seqCompact : SeqCompactSpace Space := by
  have := compactSpace
  have := t2Space
  have := frechetUrysohnSpace
  exact CompactHausdorff.seqCompactSpace_of_compactSpace_t2_sequentialSpace

/-- TBE-OP-5191. The modified Helly space is locally path connected and sequentially compact. -/
theorem op5191 :
    OtherPropertiesRowMUA5x053RegularAndNotCompletelyNormalAndLocallyPathConnHBD5457 := by
  have := compactSpace
  have := t2Space
  exact ⟨Space, inferInstance, not_completelyNormalSpace, not_firstCountableTopology,
    Sweep29CHelly.locallyPathConnectedSpace, inferInstance, helly_seqCompact⟩

/-- TBE-OP-5292. This separable compact Hausdorff space fails first countability. -/
theorem op5292 :
    OtherPropertiesRowMUA5x170CompletelyRegularAndLocallyConnectedAndNotFirstH473236 := by
  have := compactSpace
  have := t2Space
  have := Sweep29CHelly.locallyPathConnectedSpace
  exact ⟨Space, inferInstance, inferInstance, not_firstCountableTopology, inferInstance,
    separableSpace, helly_seqCompact⟩

end Helly

section Scattered
open ScatteredOmegaOneInterval ScatteredIntervalProperties

private theorem not_path : ¬ PathPreconnectedSpace ScatteredOmegaOneInterval := by
  intro h
  have := scatteredSpace
  exact not_stronglyConnectedSpace stronglyConnectedSpace_of_pathPreconnectedSpace_scatteredSpace

private theorem not_regular : ¬ RegularSpace ScatteredOmegaOneInterval := by
  intro h
  have := scatteredSpace
  have := preconnectedSpace
  have : Subsingleton ScatteredOmegaOneInterval := subsingleton_of_preconnected_totallyDisconnected
  exact not_separable (inferInstance : SeparableSpace ScatteredOmegaOneInterval)

/-- TBE-OP-5195. The scattered ordinal interval lacks compact neighbourhoods at some points. -/
theorem op5195 :
    OtherPropertiesRowMUA6x058NotRegularAndNormalAndConnectedAndNotPathConnecHFB69D6 :=
  ⟨ScatteredOmegaOneInterval, inferInstance, preconnectedSpace, countablyCompactSpace,
    normalSpace, not_path, not_regular, not_weakly_locally_compact⟩

/-- TBE-OP-5236. Countable compactness and noncompactness rule out the Lindelöf property. -/
theorem op5236 :
    OtherPropertiesRowMUA7x108NotRegularAndNormalAndConnectedAndNotPathConnecH9069A3 := by
  have := countablyCompactSpace
  exact ⟨ScatteredOmegaOneInterval, inferInstance, preconnectedSpace, countablyCompactSpace,
    fun _ ↦ CompactParacompactProfiles.scatteredOmegaOneInterval_not_compactSpace
      LindelofSpace.compactSpace, normalSpace, not_path, not_regular, not_separable⟩

/-- TBE-OP-5253. The scattered ordinal interval is sequentially compact and nonseparable. -/
theorem op5253 :
    OtherPropertiesRowMUA7x125NotRegularAndNormalAndConnectedAndNotPathConnecH1897A8 :=
  ⟨ScatteredOmegaOneInterval, inferInstance,
    CompactParacompactProfiles.scatteredOmegaOneInterval_not_compactSpace, preconnectedSpace,
    normalSpace, not_path, not_regular, not_separable, sequentially_compact⟩

end Scattered

open Sweep29E1

/-- TBE-OP-5267. Katětov's theorem rules out complete normality of this compact product. -/
theorem op5267 :
    OtherPropertiesRowMUA5x145RegularAndNotCompletelyNormalAndTotallyDisconneHE79DA9 := by
  have := AlexandroffDuplicateCantor.zeroDimensionalSpace
  exact ⟨AlexandroffDuplicateCantor.Space × (ℕ → Bool), inferInstance,
    not_completelyNormalSpace_prod alexandroffDuplicateCantor_not_perfectlyNormalSpace
      tendsto_indicator_singleton indicator_singleton_ne,
    inferInstance, inferInstance, inferInstance, inferInstance⟩

private theorem not_hausdorff : ¬ T2Space (AlexandroffDuplicateCantor.Space × TwoLimitLattice) := by
  intro h
  have := AlexandroffDuplicateCantor.nonempty
  have : T2Space TwoLimitLattice := (t2Space_prod_iff.mp h).2
  exact TwoLimitLattice.not_normalSpace inferInstance

/-- TBE-OP-5309. The two-limit factor destroys Hausdorffness while retaining compactness. -/
theorem op5309 :
    OtherPropertiesRowMUA5x195NotT2AndTotallyDisconnectedAndFirstCountableAndH6EA5B9 := by
  have := AlexandroffDuplicateCantor.zeroDimensionalSpace
  have := TwoLimitLattice.scatteredSpace
  exact ⟨AlexandroffDuplicateCantor.Space × TwoLimitLattice, inferInstance, inferInstance,
    inferInstance, fun _ ↦ alexandroffDuplicateCantor_not_separableSpace
      (separableSpace_of_prod_left (Y := TwoLimitLattice)), not_hausdorff, inferInstance⟩

/-- TBE-OP-5335. The same product is σ-compact and fails the Urysohn axiom. -/
theorem op5335 :
    OtherPropertiesRowMUA5x221NotUrysohnAndTotallyDisconnectedAndFirstCountabHD63D43 := by
  have := AlexandroffDuplicateCantor.zeroDimensionalSpace
  have := TwoLimitLattice.scatteredSpace
  exact ⟨AlexandroffDuplicateCantor.Space × TwoLimitLattice, inferInstance, inferInstance,
    fun _ ↦ alexandroffDuplicateCantor_not_separableSpace
      (separableSpace_of_prod_left (Y := TwoLimitLattice)), inferInstance, inferInstance,
    fun _ ↦ not_hausdorff inferInstance⟩

/-- TBE-OP-5751. Apply coherence of upper Vietoris hyperspaces over Hausdorff bases. -/
theorem op5751 : PartialMatchSmythPowerdomainRationalsHasCoherent :=
  SmythPowerdomain.coherentSpace

/-- TBE-OP-5752. Subsequences with their limit give uncountably many compact sets. -/
theorem op5752 : ¬ PartialMatchSmythPowerdomainRationalsHasCountable :=
  SmythPowerdomain.not_countable

end TopologyByExample.OpenProblems.Solutions.OtherReuse
