/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Lucas Wiman,
  Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Lucas Wiman, Evgenii Pavlov
-/
module

import Mathlib.Topology.Separation.Connected
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.OpenProblemTheorems
public import TopologyByExample.Theorems.TinyBundle024
public import TopologyByExample.Theorems.TinyBundle055
import TopologyByExample.Operators.SparseTwin002
import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
import TopologyByExample.Theorems.PolishSpacesSmallStrata
import TopologyByExample.Theorems.RightOrderSourceRepresentatives
import TopologyByExample.Theorems.TinyBundle032
import TopologyByExample.Theorems.TinyBundle046
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedABC
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedDEF
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedJKLM
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedNOPQ
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedRS
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer013
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer003
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer015`

DAG-level domain-clustered bundle of 14 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: BouquetTail.lean
section _Consolidated_001

/-!
# The right-order tail of the countable bouquet

Collapsing the integers in the real line gives a separable locally path connected space
failing first countability. Its right-order tail extension retains these properties and
is countably compact but not Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.BouquetTail

open TopologicalSpace RightOrderOmegaOneTail FrontierMined

/-- TBE-OP-5333. The countable bouquet is an open subspace of the tail extension. -/
theorem op5333 :
    OtherPropertiesRowMUA7x219T0AndCompletelyNormalAndLocallyPathConnectedAndHCF5FEB := by
  have := CountableBouquet.locallyInjectivelyPathConnectedSpace
  have hs : SeparableSpace CountableBouquet :=
    Collapse.surjective_mk.denseRange.separableSpace Collapse.continuous_mk
  refine ⟨RightOrderOmegaOneTail CountableBouquet, inferInstance, inferInstance, inferInstance,
    fun _ ↦ CountableBouquet.not_firstCountableTopology ?_, not_lindelofSpace,
    locallyPathConnectedSpace_iff.2 inferInstance, TailSweep.separable_iff.2 hs, inferInstance⟩
  exact isOpenEmbedding_inl.isEmbedding.firstCountableTopology

end TopologyByExample.OpenProblems.Solutions.BouquetTail

end

end _Consolidated_001

-- Source: HedgehogSweep.lean
section _Consolidated_002

/-!
# The countable metric hedgehog as a Polish witness

The fixed-point obstruction for locally compact, locally connected, noncompact Polish spaces
rules out local compactness. This also rules out homogeneity, since the hedgehog is Baire and
σ-compact, and rules out a real-line embedding by local connectedness. Exchanging two spines
gives a nonidentity homeomorphism, as in the coordinate swap for complete Erdős space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.HedgehogSweep

open TopologyByExample.Spaces.CountableMetricHedgehog
open PolishSpaces FrontierMined

/-- A noncompact locally connected Polish space with the fixed-point property cannot be
locally compact. -/
theorem not_locallyCompact : ¬ LocallyCompactSpace Hedgehog := by
  intro h
  let := isCompletelyMetrizableSpace
  let := separable
  let := locallyConnected
  exact not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact not_compact fpp

/-- TBE-OP-5583. Each of the countably many spines is compact. -/
theorem op5583 : PartialMatchCountableMetricHedgehogHasSigmaCompact :=
  sigmaCompactSpace

/-- TBE-OP-5582. Homogeneity would imply local compactness by the Baire theorem. -/
theorem op5582 : ¬ PartialMatchCountableMetricHedgehogHasHomogeneous := by
  intro h
  let : HomogeneousSpace Hedgehog := h
  let := sigmaCompactSpace
  let := isCompletelyMetrizableSpace
  exact not_locallyCompact homogeneous_sigmaCompact_t2_baire_locallyCompact

/-- TBE-OP-5578. Bihomogeneity would imply homogeneity. -/
theorem op5578 : ¬ PartialMatchCountableMetricHedgehogHasBihomogeneous := by
  intro h
  let : BihomogeneousSpace Hedgehog := h
  exact op5582 bihomogeneous_homogeneous

/-- TBE-OP-5376. The hedgehog is locally connected and has a countable dispersion set. -/
theorem op5376 :
    PolishSpacesRowMUA3x021LocallyConnectedAndHasCountableDispersionSetAndNotHA047A4 :=
  ⟨Hedgehog, inferInstance, isCompletelyMetrizableSpace, TbeOp5581.proved, not_locallyCompact,
    locallyConnected, separable⟩

/-- TBE-OP-5387. The contraction also gives path connectedness. -/
theorem op5387 :
    PolishSpacesRowMUA3x034PathConnectedAndHasCountableDispersionSetAndNotLocHC7D2E9 := by
  let : ContractibleSpace Hedgehog := TbeOp5579.proved
  exact ⟨Hedgehog, inferInstance, isCompletelyMetrizableSpace, TbeOp5581.proved,
    not_locallyCompact, contractible_pathPreconnected, separable⟩

/-- TBE-OP-5437. The hedgehog is contractible, noncompact and has the fixed-point property. -/
theorem op5437 :
    PolishSpacesRowMUA3x085ContractibleAndFixedPointPropertyAndNotCompact :=
  ⟨Hedgehog, inferInstance, not_compact, isCompletelyMetrizableSpace, TbeOp5579.proved,
    fpp, separable⟩

private noncomputable def flipSpines (x : E) : E :=
  x + lp.single 1 0 (x 1 - x 0) + lp.single 1 1 (x 0 - x 1)

private theorem flipSpines_apply (x : E) (n : ℕ) :
    flipSpines x n = x (Equiv.swap 0 1 n) := by
  unfold flipSpines
  rw [lp.coeFn_add, lp.coeFn_add, Pi.add_apply, Pi.add_apply, lp.coeFn_single, lp.coeFn_single]
  rcases n with _ | _ | k
  · simp only [Pi.single_eq_same, add_sub_cancel, ne_eq, zero_ne_one, not_false_eq_true,
      Pi.single_eq_of_ne, add_zero, Equiv.swap_apply_left]
  · simp only [Nat.reduceAdd, zero_add, ne_eq, one_ne_zero, not_false_eq_true, Pi.single_eq_of_ne,
      add_zero, Pi.single_eq_same, add_sub_cancel, Equiv.swap_apply_right]
  · simp only [ne_eq, Nat.add_eq_zero_iff, one_ne_zero, and_false, and_self, not_false_eq_true,
      Pi.single_eq_of_ne, add_zero, Nat.add_eq_right,
      Equiv.swap_apply_of_ne_of_ne (by omega : k + 2 ≠ 0) (by omega : k + 2 ≠ 1)]

private theorem not_rigid : ¬ RigidSpace Hedgehog := by
  intro hr
  have hc (n : ℕ) : Continuous (fun x : E ↦ x n) :=
    (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 1 n).continuous
  have hflip : Continuous flipSpines :=
    (continuous_id.add ((lp.isometry_single (p := 1) 0).continuous.comp
      ((hc 1).sub (hc 0)))).add
      ((lp.isometry_single (p := 1) 1).continuous.comp ((hc 0).sub (hc 1)))
  have hmem (x : Hedgehog) : flipSpines x.val ∈ carrier := by
    constructor
    · intro i
      rw [flipSpines_apply]
      exact x.property.1 _
    · intro i j hij
      rw [flipSpines_apply, flipSpines_apply]
      exact x.property.2 _ _ ((Equiv.swap 0 1).injective.ne hij)
  let f : Hedgehog → Hedgehog := fun x ↦ ⟨flipSpines x.val, hmem x⟩
  have hf : Continuous f := (hflip.comp continuous_subtypeVal).subtype_mk _
  have hi : Function.Involutive f := by
    intro x
    apply Subtype.ext
    apply lp.ext
    funext n
    change flipSpines (flipSpines x.val) n = x.val n
    rw [flipSpines_apply, flipSpines_apply, Equiv.swap_apply_self]
  let e : Hedgehog ≃ₜ Hedgehog := ⟨hi.toPerm f, hf, hf⟩
  let p : Hedgehog := ⟨lp.single 1 0 1, fun i ↦ by
    by_cases h : i = 0
    · subst i; simp only [lp.single_apply, Pi.single_eq_same, Set.mem_Icc, zero_le_one,
        Std.le_refl, and_self]
    · rw [lp.single_apply_ne 1 0 _ h]; exact ⟨le_rfl, zero_le_one⟩, fun i j hij ↦ by
    by_cases h : i = 0
    · exact Or.inr (lp.single_apply_ne _ _ _ (hij.symm.trans_eq h))
    · exact Or.inl (lp.single_apply_ne _ _ _ h)⟩
  have h := congrArg (fun g : Hedgehog ≃ₜ Hedgehog ↦ (g p).val 0) (RigidSpace.out e)
  change flipSpines p.val 0 = p.val 0 at h
  rw [flipSpines_apply] at h
  simp only [lp.single_apply, Equiv.swap_apply_left, ne_eq, one_ne_zero, not_false_eq_true,
      Pi.single_eq_of_ne, Pi.single_eq_same, zero_ne_one, p] at h

private theorem not_embeddable : ¬ EmbeddableInRealLine Hedgehog := by
  intro h
  let := locallyConnected
  exact not_locallyCompact locallyConnected_embeddableInRealLine_locallyCompact

/-- TBE-OP-5466. An order topology would give a real-line embedding. -/
theorem op5466 :
    PolishSpacesRowMUA5x115LocallyConnectedAndHasCountableDispersionSetAndConH784A5C := by
  let := separable
  let : FixedPointProperty Hedgehog := fpp
  let : PreconnectedSpace Hedgehog := fixedPointProperty_preconnected
  exact ⟨Hedgehog, inferInstance, isCompletelyMetrizableSpace, TbeOp5579.proved, TbeOp5581.proved,
    fun h ↦ not_embeddable (connected_linearlyOrderable_separable_embeddableInRealLine h),
    locallyConnected, not_rigid, separable⟩

/-- TBE-OP-5474. The hedgehog has dimension at most one but cannot embed in the line. -/
theorem op5474 :
    PolishSpacesRowMUA5x123LocallyConnectedAndContractibleAndNotRigidAndNotEmH59C79F :=
  ⟨Hedgehog, inferInstance, isCompletelyMetrizableSpace, TbeOp5579.proved, TbeOp5580.proved,
    not_embeddable, locallyConnected, not_rigid, separable⟩

end TopologyByExample.OpenProblems.Solutions.HedgehogSweep

end

end _Consolidated_002

-- Source: OtherReuse.lean
section _Consolidated_003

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

end

end _Consolidated_003

-- Source: PseudoArcSwaps.lean
section _Consolidated_004

/-!
# Three consequences of interchanging points in a composant of the pseudo-arc

Bing's chain construction already interchanges pairs in distinct composants. The
remaining swaps in a single composant would yield bihomogeneity of both the pseudo-arc
and its countable power, and exhibit a totally path disconnected bihomogeneous Polish
space that fails countable dense homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcSwaps

open FrontierMined PolishSpaces PseudoArcConstruction TopologicalSpace

/-- The swaps needed for the pseudo-arc are precisely the ones inside a composant. -/
theorem bihomogeneous_iff_swaps_in_composants :
    PartialMatchPseudoArcHasBihomogeneous ↔
      ∀ x y : Space, y ∈ composant x → ∃ h : Space ≃ₜ Space, h x = y ∧ h y = x := by
  constructor
  · exact fun h x y _ => h.out x y
  · intro h
    refine ⟨fun x y => ?_⟩
    by_cases hxy : y ∈ composant x
    · exact h x y hxy
    · exact pseudoArc_homeomorph_of_not_mem_composant hxy (fun hyx => hxy (mem_composant_symm hyx))

/-- Bihomogeneity of the pseudo-arc passes to its countable power. -/
theorem countablePower_bihomogeneous (h : PartialMatchPseudoArcHasBihomogeneous) :
    PartialMatchCountablePowerPseudoArcHasBihomogeneous := by
  have : BihomogeneousSpace Space := h
  exact piNat_bihomogeneous

/-- A bihomogeneous pseudo-arc would witness the Polish existence question. -/
theorem polish_witness (h : PartialMatchPseudoArcHasBihomogeneous) :
    PolishSpacesRowMUA3x029TotallyPathDisconnectedAndBihomogeneousAndNotCountH2ABE74 := by
  have : IsCompletelyMetrizableSpace Space :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  exact ⟨Space, inferInstance, h, inferInstance,
    fun _ => not_locallyConnectedSpace connected_locallyCompact_polish_cdh_locallyConnected,
    inferInstance, totallyPathDisconnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.PseudoArcSwaps

end

end _Consolidated_004

-- Source: TbeOp0855.lean
section _Consolidated_005

/-!
# Dense sequential subspaces of countably compact groups

Arhangel'skii and Tkachenko, Open Problem 4.2.5, ask whether every countably compact
Hausdorff group contains a dense sequential subspace. The negative answer follows from the
Boolean group of Hrušák, van Mill, Ramos-García and Shelah (*Trans. Amer. Math. Soc.* 374,
2021, Theorem 4.1). Here the same deduction uses the Fraga–Rodrigues free Abelian group
(arXiv:2608.17317, Theorem 1.1), as formalized in the Wallace modules.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0855

open Set Filter Topology ArhangelskiiTkachenkoGroups1

/-- If convergent sequences in an infinite countably compact Hausdorff group stabilize,
then no dense subspace can be sequential. -/
theorem not_sequential_of_dense {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] [CountablyCompactSpace G] [Infinite G]
    (h : ∀ (s : ℕ → G) (x : G), Tendsto s atTop (𝓝 x) → ∀ᶠ n in atTop, s n = x)
    {D : Set G} (hd : Dense D) : ¬ SequentialSpace D := by
  intro hseq
  have hdis : IsDiscrete D := by
    refine isDiscrete_iff_discreteTopology.mpr (discreteTopology_iff_forall_isOpen.mpr ?_)
    intro U
    refine isClosed_compl_iff.mp (IsSeqClosed.isClosed ?_)
    intro s x hs hx
    obtain ⟨n, hn⟩ := (h _ _ ((continuous_subtypeVal.tendsto x).comp hx)).exists
    exact (Subtype.ext hn : s n = x) ▸ hs n
  obtain ⟨d, hd'⟩ := hd.nonempty
  obtain ⟨U, hU, he⟩ := isOpen_inter_eq_singleton_of_mem_discrete hdis hd'
  have hsub := hd.open_subset_closure_inter hU
  rw [he, closure_singleton] at hsub
  have hsingle : IsOpen ({d} : Set G) := by
    rw [← Set.Subset.antisymm hsub (he ▸ inter_subset_left)]
    exact hU
  obtain ⟨x, hx⟩ := (isCountablyCompact_univ_iff.mpr ‹CountablyCompactSpace G›)
    |>.exists_accPt_of_infinite (subset_univ univ) infinite_univ
  have ho : IsOpen ({x} : Set G) := by
    simpa only [Homeomorph.coe_mulLeft, image_singleton,
        inv_mul_cancel_right] using (Homeomorph.mulLeft (x * d⁻¹)).isOpenMap _ hsingle
  obtain ⟨y, hy, hne⟩ := accPt_iff_nhds.mp hx.2 _ (ho.mem_nhds rfl)
  exact hne hy.1

open Wallace Wallace.TriangularPreprocess in
/-- **TBE-OP-0855.** The Fraga–Rodrigues group has no dense sequential subspace. -/
theorem disproved : ¬ At425CountablyCompactGroupDenseSequentialSubspace := by
  obtain ⟨t, _, _, _, htg, ht2, hcc, _, hconv⟩ := continuumFreeAbelianGroup_mainTheorem_explicit
  let : TopologicalSpace (Multiplicative ContinuumFreeGroup) := t
  have := TbeOp0667.isTopologicalGroup_multiplicative t htg
  have : T2Space (Multiplicative ContinuumFreeGroup) := ht2
  have : CountablyCompactSpace (Multiplicative ContinuumFreeGroup) := hcc
  have : Infinite (Multiplicative ContinuumFreeGroup) :=
    Infinite.of_injective
      (fun z : ℤ ↦ Multiplicative.ofAdd (Finsupp.single continuumIndex_infinite.nonempty.some z))
      (Multiplicative.ofAdd.injective.comp <| Finsupp.single_injective _)
  intro hall
  obtain ⟨D, hd, hs⟩ := hall (Multiplicative ContinuumFreeGroup) ‹_› ‹_› ‹_›
  exact not_sequential_of_dense (G := Multiplicative ContinuumFreeGroup) hconv hd hs

end TopologyByExample.OpenProblems.Solutions.TbeOp0855

end

end _Consolidated_005

-- Source: TbeOp5016.lean
section _Consolidated_006

/-!
# TBE-OP-5016: a countably infinite, non-abelian homeomorphism group

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA3x003NotFiniteHomeomorphismGroupAndCountableHomeHF6FACD`.
The witness is the library's sharp layered space `Spaces.SharpLayeredSpace.X`: it is $T_0$,
uniquely homogeneous, and its homeomorphism group is not abelian (library facts) and countable
(`TbeOp5750.proved`). The group is not finite: a space with finite homeomorphism group and finitely
many orbits (here one, by homogeneity) is finite, a finite homogeneous $T_0$ space is discrete,
and a discrete uniquely homogeneous space has abelian homeomorphism group (library theorems).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5016

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5016 holds, witnessed by the sharp layered space. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x003NotFiniteHomeomorphismGroupAndCountableHomeHF6FACD := by
  have : UniquelyHomogeneousSpace Spaces.SharpLayeredSpace.X := Spaces.SharpLayeredSpace.unique
  have : T0Space Spaces.SharpLayeredSpace.X := Spaces.SharpLayeredSpace.t0Space
  have : HomogeneousSpace Spaces.SharpLayeredSpace.X := HomeoGroups.uniquelyHomogeneous_homogeneous
  have : FinitelyManyOrbitsSpace Spaces.SharpLayeredSpace.X :=
    HomeoGroups.homogeneous_finitelyManyOrbits
  refine ⟨Spaces.SharpLayeredSpace.X, inferInstance, Spaces.SharpLayeredSpace.noncomm,
    TbeOp5750.proved, fun _ ↦ ?_, inferInstance⟩
  have : Finite Spaces.SharpLayeredSpace.X := HomeoGroups.finiteHomeo_finitelyManyOrbits_finite
  have : DiscreteTopology Spaces.SharpLayeredSpace.X := HomeoGroups.finite_t0_homogeneous_discrete
  exact Spaces.SharpLayeredSpace.noncomm HomeoGroups.discrete_uniquelyHomogeneous_abelian

end TopologyByExample.OpenProblems.Solutions.TbeOp5016

end

end _Consolidated_006

-- Source: TbeOp5020.lean
section _Consolidated_007

/-!
# TBE-OP-5020: a CDH, not strongly locally homogeneous space, non-abelian homeomorphisms

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA3x007NotAbelianHomeomorphismGroupAndNotStronglyLH54D9A8`.
The witness is the either-or space, represented as the sum of the open extension of the discrete
reals and a two-point discrete space. Its homeomorphism group is not abelian
(`TbeOp5597.disproved`). It is countable dense homogeneous because both summands are: the open
extension of an uncountable discrete space is not separable (so countable dense homogeneity holds
vacuously) and a discrete space is countable dense homogeneous. It is not strongly locally
homogeneous, since strong local homogeneity implies open orbits, which pass to summands, while the
open extension has exactly one non-isolated point and so does not have open orbits (library
theorems). It is $T_0$.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5020

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- The open extension of the discrete reals is countable dense homogeneous (it is not
separable). -/
theorem cdh_openExtension :
    CountableDenseHomogeneousSpace (OpenExtension (WithDiscreteTopology ℝ)) := by
  refine not_separable_countableDenseHomogeneous fun h ↦ ?_
  have : TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ) :=
    OpenExtension.separableSpace_iff.1 h
  have : Countable (WithDiscreteTopology ℝ) :=
    TopologicalSpace.separableSpace_iff_countable.1 this
  exact DiscreteReals.not_countable this

/-- The either-or space is countable dense homogeneous. -/
theorem cdh_eitherOr :
    CountableDenseHomogeneousSpace (OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have := cdh_openExtension
  have : CountableDenseHomogeneousSpace Bool := PolishSpaces.countableDenseHomogeneous_of_discrete
  exact PolishSpaces.sum_countableDenseHomogeneous

/-- The either-or space is not strongly locally homogeneous. -/
theorem not_slh_eitherOr :
    ¬ StronglyLocallyHomogeneousSpace (OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  intro _
  have h : OpenOrbitsSpace (OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
    HomeoGroups.slh_openOrbits
  exact almostDiscrete_not_openOrbits (OpenProblemTheorems.openOrbitsSpace_sum_iff.1 h).1

/-- TBE-OP-5020 holds, witnessed by the either-or space. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x007NotAbelianHomeomorphismGroupAndNotStronglyLH54D9A8 :=
  ⟨_, inferInstance, TbeOp5597.disproved, cdh_eitherOr, not_slh_eitherOr, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5020

end

end _Consolidated_007

-- Source: TbeOp5060.lean
section _Consolidated_008

/-!
# TBE-OP-5060: a disconnected non-metrizable space with uncountable compact-open homeomorphism group

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA4x047NotCountableHomeomorphismGroupAndCompactOpeH268821`.
The witness is the Fort space `FortTwoToC.Space`, the one-point compactification of a discrete
space of cardinality $2^{\mathfrak c}$. It is compact Hausdorff, so its homeomorphism group is a
topological group in the compact-open topology (a library theorem); its homeomorphism group is
uncountable (`TbeOp5608.disproved`); it is not connected, since a point of the discrete part is
clopen; and it is not metrizable, since a compact metrizable space is second countable, hence of
weight at most $\mathfrak c$, which fails here (library facts).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5060

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5060 holds, witnessed by the Fort space on a set of cardinality `2 ^ 𝔠`. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x047NotCountableHomeomorphismGroupAndCompactOpeH268821 := by
  refine ⟨FortTwoToC.Space, inferInstance, HomeoGroups.compact_t2_compactOpenHomeoGroup,
    fun h ↦ ?_, TbeOp5608.disproved, fun h ↦ ?_, inferInstance⟩
  · let y : WithDiscreteTopology (Set ℝ) := (WithTopology.equiv (Set ℝ) ⊥).symm ∅
    have hopen : IsOpen ({OnePoint.some y} : Set FortTwoToC.Space) := by
      have := (OnePoint.isOpen_image_coe (s := {y})).2 (isOpen_discrete _)
      simpa only [Set.image_singleton] using this
    rcases isClopen_iff.1 ⟨isClosed_singleton, hopen⟩ with h0 | h1
    · exact (Set.singleton_nonempty _).ne_empty h0
    · have : (OnePoint.infty : FortTwoToC.Space) ∈ ({OnePoint.some y} : Set FortTwoToC.Space) :=
        h1 ▸ Set.mem_univ _
      exact OnePoint.infty_ne_coe y this
  · let := TopologicalSpace.metrizableSpaceMetric FortTwoToC.Space
    exact FortTwoToC.not_weightAtMostContinuum
      CompactHausdorff.secondCountable_weightAtMostContinuum

end TopologyByExample.OpenProblems.Solutions.TbeOp5060

end

end _Consolidated_008

-- Source: TbeOp5095.lean
section _Consolidated_009

/-!
# TBE-OP-5095: a homogeneous space that is neither bihomogeneous nor strongly locally homogeneous

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA4x082NotAbelianHomeomorphismGroupAndHomogeneousAHF9BA82`.
The witness is the library's sharp layered space `Spaces.SharpLayeredSpace.X`: it is $T_0$ and
uniquely homogeneous (hence homogeneous), its homeomorphism group is not abelian (library facts),
and it is not bihomogeneous (`TbeOp5749.disproved`). It is not strongly locally homogeneous: a
strongly locally homogeneous, uniquely homogeneous $T_0$ space is discrete, and a discrete uniquely
homogeneous space has abelian homeomorphism group (library theorems).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5095

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5095 holds, witnessed by the sharp layered space. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x082NotAbelianHomeomorphismGroupAndHomogeneousAHF9BA82 := by
  have : UniquelyHomogeneousSpace Spaces.SharpLayeredSpace.X := Spaces.SharpLayeredSpace.unique
  have : T0Space Spaces.SharpLayeredSpace.X := Spaces.SharpLayeredSpace.t0Space
  refine ⟨Spaces.SharpLayeredSpace.X, inferInstance, Spaces.SharpLayeredSpace.noncomm,
    TbeOp5749.disproved, HomeoGroups.uniquelyHomogeneous_homogeneous, fun _ ↦ ?_, inferInstance⟩
  have : DiscreteTopology Spaces.SharpLayeredSpace.X :=
    HomeoGroups.slh_uniquelyHomogeneous_t0_discrete
  exact Spaces.SharpLayeredSpace.noncomm HomeoGroups.discrete_uniquelyHomogeneous_abelian

end TopologyByExample.OpenProblems.Solutions.TbeOp5095

end

end _Consolidated_009

-- Source: TbeOp5096.lean
section _Consolidated_010

/-!
# TBE-OP-5096: a non-metrizable Hausdorff space with non-abelian homeomorphism group

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA4x083NotAbelianHomeomorphismGroupAndNotOpenOrbitHD222CE`,
witnessed by the K-topology `KTopology` (the real line with the topology generated by the usual
open sets and the complement of `K = {1/n}`). It is Hausdorff and not regular (library facts),
hence not metrizable.
Its homeomorphism group is not abelian (`TbeOp5644.disproved`). Its orbits are not all open: a
connected space with open orbits is homogeneous, and a homogeneous σ-compact Hausdorff Baire space
is locally compact (library theorems), while the K-topology is σ-compact, Baire and not locally
compact (a locally compact Hausdorff space is regular).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5096

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5096 holds, witnessed by the K-topology. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x083NotAbelianHomeomorphismGroupAndNotOpenOrbitHD222CE := by
  have : PreconnectedSpace KTopology := KTopology.preconnectedSpace
  have : BaireSpace KTopology := KTopology.baireSpace
  refine ⟨KTopology, inferInstance, TbeOp5644.disproved,
    fun _ ↦ KTopology.not_regularSpace inferInstance, fun _ ↦ ?_, inferInstance, inferInstance⟩
  have : HomogeneousSpace KTopology := HomeoGroups.openOrbits_connected_homogeneous
  have : LocallyCompactSpace KTopology :=
    PolishSpaces.homogeneous_sigmaCompact_t2_baire_locallyCompact
  exact KTopology.not_regularSpace inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5096

end

end _Consolidated_010

-- Source: TbeOp5097.lean
section _Consolidated_011

/-!
# TBE-OP-5097: a disconnected T₀, non-T₁ space without open orbits, non-abelian homeomorphisms

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA4x084NotAbelianHomeomorphismGroupAndNotOpenOrbitHBC8751`.
The witness is the library's `FortissimoSierpinski` space. Its homeomorphism group is not abelian
(`TbeOp5609.disproved`). By library facts it is not connected and not $R_0$ (so not $T_1$), and it
is almost discrete (exactly one non-isolated point), hence scattered and $T_0$, and an almost
discrete space does not have open orbits (a library theorem).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5097

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5097 holds, witnessed by the fortissimo–Sierpiński space. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x084NotAbelianHomeomorphismGroupAndNotOpenOrbitHBC8751 := by
  have : AlmostDiscreteSpace FortissimoSierpinski := FortissimoSierpinski.almostDiscreteSpace
  have : ScatteredSpace FortissimoSierpinski := AlmostDiscreteSpace.scatteredSpace
  exact ⟨FortissimoSierpinski, inferInstance, TbeOp5609.disproved,
    FortissimoSierpinski.not_preconnectedSpace, almostDiscrete_not_openOrbits, inferInstance,
    fun _ ↦ FortissimoSierpinski.not_r0Space inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5097

end

end _Consolidated_011

-- Source: TbeOp5514.lean
section _Consolidated_012

/-!
# Rational translations of the oscillatory graph and Polish frontier witnesses

Rational horizontal translations lift to self-homeomorphisms of the graph. At a rational pole
the translated singular term is a scalar multiple of the original one. Removing the two
singular terms leaves remainders that are continuous at the corresponding poles. In particular,
translation by one has no fixed point.

Now take the square of the graph. Its compact connected subsets project to
singletons in both coordinates. Every countable subset misses some entire horizontal
copy of the graph, which stays connected and nontrivial in the complement. The square
also inherits countable-dimensionality from the graph.

This file was written by Codex (OpenAI's AI model) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions

open OscillatoryGraph PolishSpaces FrontierMined

namespace OscillatoryTranslations

private theorem continuous_translated_height (a : ℚ) :
    Continuous (fun z : Space ↦ oscillation (projection z + a)) := by
  apply continuous_iff_continuousAt.mpr
  intro p
  have hshift : Continuous (fun z : Space ↦ projection z + a) :=
    continuous_projection.add continuous_const
  by_cases hx : ∃ i, projection p = rational i
  · obtain ⟨i, hi⟩ := hx
    obtain ⟨j, hj⟩ := rational_surjective ((Denumerable.eqv ℚ).symm i + a)
    have hij : rational j = rational i + a := by simpa only [rational, Rat.cast_add] using hj
    have hi' : ContinuousAt (remainder i) (projection p) := hi ▸ continuousAt_remainder i
    have hj' : ContinuousAt (remainder j) (projection p + a) := by
      rw [hi, ← hij]
      exact continuousAt_remainder j
    have he (z : Space) : oscillation (projection z + a) =
        (weight j / weight i) * (z.val.2 - remainder i (projection z)) +
          remainder j (projection z + a) := by
      have hy : oscillation (projection z) = z.val.2 := (Set.mem_graphOn.mp z.property).2
      rw [← hy, oscillation_eq_term_add_remainder i (projection z),
        oscillation_eq_term_add_remainder j (projection z + a), add_sub_cancel_right]
      rw [term, term, hij, add_sub_add_right_eq_sub]
      field_simp [(weight_pos i).ne']
    have hrem : ContinuousAt (fun z : Space ↦ remainder i (projection z)) p :=
      hi'.comp continuous_projection.continuousAt
    have hlast : ContinuousAt (fun z : Space ↦ remainder j (projection z + a)) p :=
      hj'.comp (f := fun z : Space ↦ projection z + a) hshift.continuousAt
    have hy : ContinuousAt (fun z : Space ↦ z.val.2) p :=
      (continuous_snd.comp continuous_subtypeVal).continuousAt
    simp_rw [he]
    fun_prop
  · have havoids (j : ℕ) : projection p + a ≠ rational j := by
      intro hj
      obtain ⟨i, hi⟩ := rational_surjective ((Denumerable.eqv ℚ).symm j - a)
      apply hx
      refine ⟨i, ?_⟩
      rw [hi, Rat.cast_sub]
      change projection p = rational j - a
      linarith
    exact (continuousAt_oscillation havoids).comp (f := fun z : Space ↦ projection z + a)
      hshift.continuousAt

private theorem continuous_translate (a : ℚ) :
    Continuous (fun z : Space ↦ point (projection z + a)) := by
  exact ((continuous_projection.add continuous_const).prodMk
    (continuous_translated_height a)).subtype_mk _

/-- Translating the horizontal coordinate by a rational lifts to a homeomorphism of the graph. -/
public noncomputable def translate (a : ℚ) : Space ≃ₜ Space where
  toFun z := point (projection z + a)
  invFun z := point (projection z + (-a : ℚ))
  left_inv z := by simp only [projection_point, Rat.cast_neg, add_neg_cancel_right,
      point_projection]
  right_inv z := by simp only [Rat.cast_neg, projection_point, neg_add_cancel_right,
      point_projection]
  continuous_toFun := continuous_translate a
  continuous_invFun := continuous_translate (-a)

/-- Any two rational poles belong to the same homeomorphism orbit. -/
public theorem poles_same_orbit (i j : ℕ) :
    ∃ e : Space ≃ₜ Space, e (point (rational i)) = point (rational j) := by
  refine ⟨translate ((Denumerable.eqv ℚ).symm j - (Denumerable.eqv ℚ).symm i), ?_⟩
  apply projection_injective
  change rational i + ((_ : ℚ) : ℝ) = rational j
  simp only [rational, Rat.cast_sub, add_sub_cancel]

/-- Translation by one is fixed-point free. -/
public theorem not_fixedPointProperty : ¬FixedPointProperty Space := by
  intro h
  obtain ⟨p, hp⟩ := h.out (translate 1) (translate 1).continuous
  have he := congrArg projection hp
  change projection p + ((1 : ℚ) : ℝ) = projection p at he
  norm_num at he

end OscillatoryTranslations

/-- The graph is a connected, totally path-disconnected Polish space admitting a
fixed-point-free self-homeomorphism. -/
public theorem TbeOp5398.proved :
    PolishSpacesRowMUA4x046ConnectedAndNotPathConnectedAndTotallyPathDisconneH35F2D0 := by
  have hnp : ¬PathPreconnectedSpace Space := fun h ↦ OscillatoryGraph.not_subsingleton
    ⟨fun a b ↦ TotallyPathDisconnectedSpace.eq_of_joined a b (h.joined a b)⟩
  exact ⟨Space, inferInstance, inferInstance, inferInstance,
    OscillatoryTranslations.not_fixedPointProperty, hnp, inferInstance, inferInstance⟩

private theorem square_punctiform : PunctiformSpace (Space × Space) := by
  let : PunctiformSpace Space := TbeOp5694.proved
  exact prod_punctiform

private theorem square_no_dispersion : ¬HasCountableDispersionSet (Space × Space) := by
  have hnoiso : ¬HasIsolatedPoint Space :=
    fun _ ↦ OscillatoryGraph.not_subsingleton connected_t1_hasIsolatedPoint_subsingleton
  have hntd : ¬TotallyDisconnectedSpace Space :=
    fun _ ↦ OscillatoryGraph.not_subsingleton subsingleton_of_preconnected_totallyDisconnected
  exact prod_not_hasCountableDispersionSet_of_baire_noIsolatedPoint_not_td hnoiso hntd

private theorem square_countable_dimensional : CountableDimensionalSpace (Space × Space) := by
  let : CountableDimensionalSpace Space := TbeOp5690.proved
  exact prod_countableDimensional

/-- Each compact connected subset of the square lies in one point, while the complement of
any countable set contains a whole nontrivial connected slice. -/
public theorem TbeOp5514.proved :
    PolishSpacesRowMUA3x163ConnectedAndPunctiformAndNotHasCountableDispersionSet :=
  ⟨Space × Space, inferInstance, inferInstance, inferInstance, square_no_dispersion,
    square_punctiform, inferInstance⟩

/-- The countable-dimensional square realizes the corresponding Polish-space row. -/
public theorem TbeOp5478.proved :
    PolishSpacesRowMUA3x127PunctiformAndNotHasCountableDispersionSetAndCountaH580848 :=
  ⟨Space × Space, inferInstance, inferInstance, square_countable_dimensional,
    square_no_dispersion, square_punctiform, inferInstance⟩

/-- Countable-dimensionality of a separable metric space gives weak infinite-dimensionality. -/
public theorem TbeOp5435.proved :
    PolishSpacesRowMUA3x083PunctiformAndNotHasCountableDispersionSetAndWeaklyH2686FE := by
  let := square_countable_dimensional
  exact ⟨Space × Space, inferInstance, inferInstance, square_no_dispersion, square_punctiform,
    inferInstance, countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional⟩

/-- The original graph is connected and punctiform and contains two disjoint nondegenerate
connected subspaces above disjoint open intervals. -/
public theorem TbeOp5459.proved :
    PolishSpacesRowMUA3x108ConnectedAndNotBiconnectedAndPunctiform :=
  ⟨Space, inferInstance, not_biconnectedSpace, inferInstance, inferInstance, TbeOp5694.proved,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions

end _Consolidated_012

-- Source: TbeOp5633.lean
section _Consolidated_013

/-!
# Discontinuous compact - open inversion on the infinite cage

In the band between heights `2` and `3`, every cage point lies on one of the vertical teeth
or on the axis. A tooth at `1 / (n + 1)` is locally isolated from all other vertical lines.
Take an increasing homeomorphism which changes height only on this tooth, between a lower
endpoint tending up to `5 / 2` and the fixed upper endpoint `11 / 4`. Send the point of height
`21 / 8` down to `5 / 2` and fix the other teeth.

Suppose a sequence of moved points, one on each of a subsequence of teeth, converges in the
cage. Its limit lies on the axis, between `5 / 2` and `11 / 4`. The only such cage point is the
upper endpoint of the first axis segment, at height `5 / 2`. Eventually the input heights are
below `21 / 8`. Their images are then squeezed between the moving lower endpoints and `5 / 2`, so
they have the same limit. Compactness now gives compact - open convergence of the maps to the
identity. The inverses take points of the convergent sequence at height `5 / 2` back up to
`21 / 8` and hence fail one fixed compact - open test.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5633

open _root_.TopologyByExample.InfiniteCage

private abbrev X := InfiniteCage
private abbrev R3 := ℝ × ℝ × ℝ
private noncomputable def a (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)
private abbrev topY : ℝ := 5 / 2
private abbrev farY : ℝ := 21 / 8
private abbrev hi : ℝ := 11 / 4
private noncomputable def lo (n : ℕ) := topY - a n / 4
private theorem a_pos (n : ℕ) : 0 < a n := by dsimp [a]; positivity
private theorem a_small (n : ℕ) : a n ≤ 1 := by
  dsimp only [a]
  apply (div_le_iff₀ n.cast_add_one_pos).2
  linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
private theorem lim_a : Tendsto a atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
private theorem lim_lo : Tendsto lo atTop (𝓝 topY) := by
  change Tendsto (fun n ↦ topY - a n / 4) atTop _
  simpa only [zero_div, sub_zero] using ((tendsto_const_nhds (x := topY)).sub (lim_a.div_const 4))
private theorem lo_between (n : ℕ) : 2 < lo n ∧ lo n < topY := by
  dsimp [lo, topY]; constructor <;> linarith [a_small n, a_pos n]
private noncomputable def up (n : ℕ) : ℝ ≃o ℝ :=
  (TbeOp5645.exists_supported_interval_move (L := lo n) (y := topY) (x := farY) (R := hi)
    (lo_between n).2 (by norm_num) (by norm_num)).choose
private theorem up_spec (n : ℕ) : up n topY = farY ∧ (∀ t ≤ lo n, up n t = t) ∧
    (∀ t ≥ hi, up n t = t) := (TbeOp5645.exists_supported_interval_move (L := lo n) (y := topY)
    (x := farY) (R := hi) (lo_between n).2 (by norm_num) (by norm_num)).choose_spec
private theorem down_spec (n : ℕ) : (up n).symm farY = topY ∧
    (∀ t ≤ lo n, (up n).symm t = t) ∧ (∀ t ≥ hi, (up n).symm t = t) :=
  ⟨(up n).symm_apply_eq.2 (up_spec n).1.symm, fun t ht ↦ (up n).symm_apply_eq.2
    ((up_spec n).2.1 t ht).symm, fun t ht ↦ (up n).symm_apply_eq.2 ((up_spec n).2.2 t ht).symm⟩
private abbrev coord (p : X) : ℝ := p.val.1
private abbrev height (p : X) : ℝ := p.val.2.1
private abbrev last (p : X) : ℝ := p.val.2.2
private theorem cont_coord : Continuous coord := continuous_fst.comp continuous_subtypeVal
private theorem cont_y : Continuous height :=
  (continuous_fst.comp continuous_snd).comp continuous_subtypeVal
private theorem cont_z : Continuous last :=
  (continuous_snd.comp continuous_snd).comp continuous_subtypeVal

private theorem vertical {p : X} (hl : 2 < height p) (hr : height p < 3) :
    (coord p = 0 ∨ coord p ∈ KTopology.kSet) ∧ last p = 0 := by
  obtain ⟨k, h⟩ := mem_iUnion.1 p.property
  rcases h with (h | h) | h
  · obtain ⟨e, _, _, ez⟩ := mem_segA.1 h
    exact ⟨Or.inr ⟨k, by simpa [one_div] using e.symm⟩, ez⟩
  · obtain ⟨e, _, _, ez⟩ := mem_segB.1 h
    exact ⟨Or.inl e, ez⟩
  · have he := (mem_arcC.1 h).2.2.1
    change height p = _ at he
    cases k with
    | zero => norm_num at he; linarith
    | succ k => push_cast at he; linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]

private theorem locally_same {p : X} (n : ℕ) (he : coord p = a n) (hl : 2 < height p)
    (hr : height p < 3) : ∀ᶠ q in 𝓝 p, coord q = a n := by
  have ht : Tendsto coord (𝓝 p) (𝓝 (a n)) := he ▸ cont_coord.continuousAt (x := p)
  have hm : a n ∈ KTopology.kSet := ⟨n, by simp [a, one_div]⟩
  filter_upwards [ht (Ioi_mem_nhds (a_pos n)), ht (KTopology.eventually_mem_kSet_imp_eq hm),
    cont_y.continuousAt (x := p) (Ioo_mem_nhds hl hr)] with q hp hq hy
  rcases (vertical hy.1 hy.2).1 with hx | hx
  · exact (hp.ne' hx).elim
  · exact hq hx

private noncomputable def yMap (n : ℕ) (e : ℝ ≃o ℝ) (p : X) :=
  if coord p = a n then e (height p) else height p
private theorem y_cont (n : ℕ) (e : ℝ ≃o ℝ) (hL : ∀ t ≤ lo n, e t = t) (hR : ∀ t ≥ hi, e t = t) :
    Continuous (yMap n e) := by
  apply continuous_iff_continuousAt.2
  intro p
  by_cases he : coord p = a n
  · by_cases hs : height p ∈ Ioo (2 : ℝ) 3
    · apply (e.toHomeomorph.continuous.comp cont_y).continuousAt.congr
      filter_upwards [locally_same n he hs.1 hs.2] with q hq
      simp only [Homeomorph.coe_ofClass, comp_apply, yMap, hq, ↓reduceIte]
    · have hh : height p ∉ Icc (lo n) hi := fun h ↦
        hs ⟨(lo_between n).1.trans_le h.1, h.2.trans_lt (by norm_num)⟩
      apply cont_y.continuousAt.congr
      filter_upwards [cont_y.continuousAt (x := p) (isClosed_Icc.isOpen_compl.mem_nhds hh)]
        with q hq
      have e' : e (height q) = height q := by
        rcases not_and_or.1 hq with h | h
        · exact hL _ (le_of_not_ge h)
        · exact hR _ (le_of_not_ge h)
      simp only [yMap, e', ite_self]
  · apply cont_y.continuousAt.congr
    filter_upwards [cont_coord.continuousAt (x := p) (isOpen_compl_singleton.mem_nhds he)] with q hq
    simp only [yMap, show coord q ≠ a n from hq, ↓reduceIte]

private theorem lift_mem (n : ℕ) (e : ℝ ≃o ℝ) (hL : ∀ t ≤ lo n, e t = t) (hR : ∀ t ≥ hi, e t = t)
    (p : X) : (coord p, yMap n e p, last p) ∈ cage := by
  by_cases hf : yMap n e p = height p
  · rw [hf]; exact p.property
  have hxy : coord p = a n ∧ lo n < height p ∧ height p < hi := by
    by_cases he : coord p = a n
    · refine ⟨he, lt_of_not_ge (fun h ↦ hf ?_), lt_of_not_ge (fun h ↦ hf ?_)⟩
      · simp only [yMap, he, ↓reduceIte, hL _ h]
      · simp only [yMap, he, ↓reduceIte, hR _ h]
    · exact (hf (by simp [yMap, he])).elim
  have hml : lo n < e (height p) := by simpa only [hL _ le_rfl] using e.strictMono hxy.2.1
  have hmr : e (height p) < hi := by simpa only [hR _ le_rfl] using e.strictMono hxy.2.2
  refine mem_iUnion.2 ⟨n, Or.inl (Or.inl (mem_segA.2 ?_))⟩
  rw [show yMap n e p = e (height p) by simp [yMap, hxy.1]]
  exact ⟨hxy.1, by linarith [(lo_between n).1], by
    dsimp only [hi] at hmr
    linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)],
    (vertical ((lo_between n).1.trans hxy.2.1) (hxy.2.2.trans (by norm_num))).2⟩

private noncomputable def lift (n : ℕ) : X ≃ₜ X where
  toFun p := ⟨_, lift_mem n (up n).symm (down_spec n).2.1 (down_spec n).2.2 p⟩
  invFun p := ⟨_, lift_mem n (up n) (up_spec n).2.1 (up_spec n).2.2 p⟩
  left_inv p := by
    apply Subtype.ext
    refine Prod.ext rfl (Prod.ext ?_ rfl)
    by_cases h : coord p = a n <;> simp [yMap, h, height]
  right_inv p := by
    apply Subtype.ext
    refine Prod.ext rfl (Prod.ext ?_ rfl)
    by_cases h : coord p = a n <;> simp [yMap, h, height]
  continuous_toFun :=
    (cont_coord.prodMk
      ((y_cont n _ (down_spec n).2.1 (down_spec n).2.2).prodMk cont_z)).subtype_mk _
  continuous_invFun :=
    (cont_coord.prodMk ((y_cont n _ (up_spec n).2.1 (up_spec n).2.2).prodMk cont_z)).subtype_mk _

private theorem moved {p : X} {n : ℕ} (hne : lift n p ≠ p) :
    coord p = a n ∧ lo n < height p ∧ height p < hi ∧ last p = 0 := by
  have hf : yMap n (up n).symm p ≠ height p := fun he ↦
    hne (Subtype.ext (Prod.ext rfl (Prod.ext he rfl)))
  by_cases he : coord p = a n
  · have hl : lo n < height p := lt_of_not_ge fun h ↦ hf (by simp [yMap, he,(down_spec n).2.1 _ h])
    have hr : height p < hi := lt_of_not_ge fun h ↦ hf (by simp [yMap, he,(down_spec n).2.2 _ h])
    exact ⟨he, hl, hr,(vertical ((lo_between n).1.trans hl) (hr.trans (by norm_num))).2⟩
  · exact (hf (by simp [yMap, he])).elim

private theorem moved_converges {p : X} {k : ℕ → ℕ} {z : ℕ → X} (hk : Tendsto k atTop atTop)
    (hz : Tendsto z atTop (𝓝 p)) (hne : ∀ i, lift (k i) (z i) ≠ z i) :
    Tendsto (fun i ↦ lift (k i) (z i)) atTop (𝓝 p) := by
  have spec (i : ℕ) := moved (hne i)
  have hcx : Tendsto (coord ∘ z) atTop (𝓝 0) := (lim_a.comp hk).congr fun i ↦ (spec i).1.symm
  have hcz : Tendsto (last ∘ z) atTop (𝓝 0) := tendsto_const_nhds.congr fun i ↦ (spec i).2.2.2.symm
  have hp₁ := tendsto_nhds_unique (cont_coord.continuousAt.tendsto.comp hz) hcx
  have hp₃ := tendsto_nhds_unique (cont_z.continuousAt.tendsto.comp hz) hcz
  have hy := cont_y.continuousAt.tendsto.comp hz
  have hlo : topY ≤ height p := le_of_tendsto_of_tendsto (lim_lo.comp hk) hy
    (Eventually.of_forall fun i ↦ (spec i).2.1.le)
  have hhi : height p ≤ hi := le_of_tendsto hy (Eventually.of_forall fun i ↦ (spec i).2.2.1.le)
  have haxis : ((0, height p, 0) : R3) ∈ cage := by
    have heq : (p : R3) = (0, height p, 0) := Prod.ext hp₁ (Prod.ext rfl hp₃)
    exact heq ▸ p.property
  have hp₂ : height p = topY := le_antisymm (le_of_not_gt fun h ↦
    (not_mem_cage h (hhi.trans_lt (by norm_num))) haxis) hlo
  have he (i : ℕ) : height (lift (k i) (z i)) = (up (k i)).symm (height (z i)) := by
    change yMap _ _ _ = _
    simp only [yMap, (spec i).1, ↓reduceIte]
  have low (i : ℕ) : lo (k i) ≤ height (lift (k i) (z i)) := by
    rw [he]
    simpa only [(down_spec (k i)).2.1 _ le_rfl] using (up (k i)).symm.monotone (spec i).2.1.le
  have high : ∀ᶠ i in atTop, height (lift (k i) (z i)) ≤ topY := by
    filter_upwards [hy (Iio_mem_nhds (by rw [hp₂]; norm_num : height p < farY))] with i hi'
    rw [he]
    exact ((up (k i)).symm.monotone (show height (z i) ≤ farY from le_of_lt hi')).trans_eq
      (down_spec (k i)).1
  have lim : Tendsto (fun i ↦ height (lift (k i) (z i))) atTop (𝓝 topY) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le' (lim_lo.comp hk) tendsto_const_nhds
      (Eventually.of_forall low) high
  apply tendsto_subtype_rng.2
  change Tendsto (fun i ↦ (coord (z i), height (lift (k i) (z i)), last (z i))) atTop
    (𝓝 (coord p, height p, last p))
  rw [hp₁, hp₂, hp₃]
  exact hcx.prodMk_nhds (lim.prodMk_nhds hcz)

private theorem forward {K U : Set X} (hK : IsCompact K) (hU : IsOpen U) (sub : K ⊆ U) :
    ∀ᶠ n in atTop, MapsTo (lift n) K U := by
  by_contra hf
  have freq : ∃ᶠ n in atTop, ¬ MapsTo (lift n) K U := not_eventually.1 hf
  obtain ⟨k, hk, fail⟩ := exists_seq_forall_of_frequently freq
  have bad (i) : ∃ x ∈ K, lift (k i) x ∉ U := by
    by_contra! h
    exact fail i (fun _ hx ↦ h _ hx)
  choose z hz hbad using bad
  obtain ⟨p, hp, φ, hφ, ht⟩ := hK.tendsto_subseq hz
  have he := moved_converges (hk.comp hφ.tendsto_atTop) ht
    (fun i h ↦ hbad (φ i) (h ▸ sub (hz (φ i))))
  have ev : ∀ᶠ i in atTop, lift (k (φ i)) (z (φ i)) ∈ U := he (hU.mem_nhds (sub hp))
  obtain ⟨i, he'⟩ := ev.exists
  exact hbad (φ i) he'

private noncomputable def point (n : ℕ) : X := by
  refine ⟨(a n, topY, 0), mem_iUnion.2 ⟨n, Or.inl (Or.inl (mem_segA.2 ⟨rfl, ?_, ?_, rfl⟩))⟩⟩
  · norm_num
  · dsimp only [topY]
    linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
private theorem tends_point : Tendsto point atTop (𝓝 corner) :=
  tendsto_subtype_rng.2 (lim_a.prodMk_nhds tendsto_const_nhds)

/-- Equip the homeomorphisms of the infinite cage with the compact - open topology. -/
local instance compactOpenTopology : TopologicalSpace (InfiniteCage ≃ₜ InfiniteCage) :=
  compactOpenHomeoTopology InfiniteCage

/-- Compact - open inversion on the infinite cage is discontinuous at the identity. -/
theorem not_continuousAt_symm :
    ¬ ContinuousAt (fun f : InfiniteCage ≃ₜ InfiniteCage ↦ f.symm)
      (Homeomorph.refl InfiniteCage) := by
  intro hinv
  have hind : IsInducing (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) := ⟨rfl⟩
  have hl : Tendsto lift atTop (𝓝 (Homeomorph.refl X)) := by
    apply hind.tendsto_nhds_iff.2
    exact ContinuousMap.tendsto_nhds_compactOpen.2 fun _ hK _ hU hKU ↦ forward hK hU hKU
  have hsymm := hinv.tendsto.comp hl
  have htests := ContinuousMap.tendsto_nhds_compactOpen.1 (hind.tendsto_nhds_iff.1 hsymm)
  let U := height ⁻¹' Iio farY
  have he := htests _ tends_point.isCompact_insert_range U (isOpen_Iio.preimage cont_y)
    (fun x hx ↦ by
    rcases hx with rfl | ⟨n, rfl⟩ <;> exact (by norm_num : topY < farY))
  obtain ⟨n, hn⟩ := he.exists
  have bad := hn (x := point n) (mem_insert_of_mem _ (mem_range_self n))
  change yMap n (up n) (point n) < farY at bad
  simp only [yMap, point, ↓reduceIte, (up_spec n).1, lt_self_iff_false] at bad

/-- The infinite cage does not have a compact - open topological homeomorphism group. -/
theorem disproved : ¬ FrontierMined.PartialMatchInfiniteCageHasCompactOpenHomeoGroup :=
  fun h ↦ not_continuousAt_symm (CompactOpenHomeoGroup.continuous_symm (self := h)).continuousAt

end TopologyByExample.OpenProblems.Solutions.TbeOp5633

end

end _Consolidated_013

-- Source: TbeOp5689.lean
section _Consolidated_014

/-!
# TBE-OP-5689: the open long ray is strongly locally homogeneous

We prove `FrontierMined.PartialMatchOpenLongRayHasStronglyLocallyHomogeneous`. Every point `x` of
an open set `W` of the open long ray lies in an open interval `(l, u) ⊆ W`. The closed interval
`[l, u]` has a countable order-dense subset, so it is order-isomorphic to `[0, 1]`. Given two
points `a, b ∈ (l, u)`, transport to `[0, 1]` the order automorphism `t ↦ t ^ c` with
`c > 0` chosen so that it sends the image of `a` to that of `b`; it fixes the endpoints. Extended
by the identity outside `[l, u]` this gives an order automorphism of the open long ray, hence a
homeomorphism, which sends `a` to `b` and is the identity outside `(l, u)`. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5689

open Set TopologyByExample TopologyByExample.OpenProblems

section Extend

variable {X : Type*} [LinearOrder X] {l u : X}

/-- An order automorphism of `[l, u]` fixes `l`. -/
theorem orderIso_left (ψ : Icc l u ≃o Icc l u) (hl : l ∈ Icc l u) : ψ ⟨l, hl⟩ = ⟨l, hl⟩ := by
  refine le_antisymm ?_ (ψ ⟨l, hl⟩).property.1
  calc ψ ⟨l, hl⟩ ≤ ψ (ψ.symm ⟨l, hl⟩) := ψ.monotone (ψ.symm ⟨l, hl⟩).property.1
    _ = ⟨l, hl⟩ := ψ.apply_symm_apply _

/-- An order automorphism of `[l, u]` fixes `u`. -/
theorem orderIso_right (ψ : Icc l u ≃o Icc l u) (hu : u ∈ Icc l u) : ψ ⟨u, hu⟩ = ⟨u, hu⟩ := by
  refine le_antisymm (ψ ⟨u, hu⟩).property.2 ?_
  calc (⟨u, hu⟩ : Icc l u) = ψ (ψ.symm ⟨u, hu⟩) := (ψ.apply_symm_apply _).symm
    _ ≤ ψ ⟨u, hu⟩ := ψ.monotone (ψ.symm ⟨u, hu⟩).property.2

open scoped Classical in
/-- Extend an order automorphism of `[l, u]` by the identity. -/
def extendFun (ψ : Icc l u ≃o Icc l u) (z : X) : X :=
  if hz : z ∈ Icc l u then (ψ ⟨z, hz⟩).val else z

theorem extendFun_of_mem (ψ : Icc l u ≃o Icc l u) {z : X} (hz : z ∈ Icc l u) :
    extendFun ψ z = (ψ ⟨z, hz⟩).val := by simp only [extendFun, hz, ↓reduceDIte]

theorem extendFun_of_notMem (ψ : Icc l u ≃o Icc l u) {z : X} (hz : z ∉ Icc l u) :
    extendFun ψ z = z := by simp only [extendFun, hz, ↓reduceDIte]

theorem strictMono_extendFun (ψ : Icc l u ≃o Icc l u) : StrictMono (extendFun ψ) := by
  intro z₁ z₂ h
  by_cases h₁ : z₁ ∈ Icc l u <;> by_cases h₂ : z₂ ∈ Icc l u
  · rw [extendFun_of_mem ψ h₁, extendFun_of_mem ψ h₂]
    exact ψ.strictMono (show (⟨z₁, h₁⟩ : Icc l u) < ⟨z₂, h₂⟩ from h)
  · rw [extendFun_of_mem ψ h₁, extendFun_of_notMem ψ h₂]
    have hu : u < z₂ := by
      by_contra hc
      exact h₂ ⟨h₁.1.trans h.le, not_lt.1 hc⟩
    exact (ψ ⟨z₁, h₁⟩).property.2.trans_lt hu
  · rw [extendFun_of_notMem ψ h₁, extendFun_of_mem ψ h₂]
    have hl : z₁ < l := by
      by_contra hc
      exact h₁ ⟨not_lt.1 hc, h.le.trans h₂.2⟩
    exact hl.trans_le (ψ ⟨z₂, h₂⟩).property.1
  · rw [extendFun_of_notMem ψ h₁, extendFun_of_notMem ψ h₂]
    exact h

theorem surjective_extendFun (ψ : Icc l u ≃o Icc l u) : Function.Surjective (extendFun ψ) := by
  intro y
  by_cases hy : y ∈ Icc l u
  · refine ⟨(ψ.symm ⟨y, hy⟩).val, ?_⟩
    rw [extendFun_of_mem ψ (ψ.symm ⟨y, hy⟩).property]
    simp only [Subtype.coe_eta, OrderIso.apply_symm_apply]
  · exact ⟨y, extendFun_of_notMem ψ hy⟩

/-- The order automorphism of `X` extending one of `[l, u]` by the identity. -/
def extend (ψ : Icc l u ≃o Icc l u) : X ≃o X :=
  (strictMono_extendFun ψ).orderIsoOfSurjective _ (surjective_extendFun ψ)

theorem extend_apply (ψ : Icc l u ≃o Icc l u) (z : X) : extend ψ z = extendFun ψ z := rfl

/-- The extension is the identity outside `(l, u)`. -/
theorem extend_of_notMem_Ioo (ψ : Icc l u ≃o Icc l u) {z : X} (hz : z ∉ Ioo l u) :
    extend ψ z = z := by
  rw [extend_apply]
  by_cases hz' : z ∈ Icc l u
  · rw [extendFun_of_mem ψ hz']
    rcases eq_or_lt_of_le hz'.1 with rfl | hl
    · rw [orderIso_left ψ hz']
    · rcases eq_or_lt_of_le hz'.2 with rfl | hu
      · rw [orderIso_right ψ hz']
      · exact absurd ⟨hl, hu⟩ hz
  · exact extendFun_of_notMem ψ hz'

end Extend

/-- For `0 < s, t < 1` the automorphism `x ↦ x ^ c`, `c = log t / log s`, of `[0, 1]` sends
`s` to `t`. -/
theorem exists_orderIso_unitInterval {s t : unitInterval} (hs0 : 0 < (s : ℝ)) (hs1 : (s : ℝ) < 1)
    (ht0 : 0 < (t : ℝ)) (ht1 : (t : ℝ) < 1) : ∃ g : unitInterval ≃o unitInterval, g s = t := by
  have hls : Real.log s < 0 := Real.log_neg hs0 hs1
  have hlt : Real.log t < 0 := Real.log_neg ht0 ht1
  have hc : 0 < Real.log t / Real.log s := div_pos_of_neg_of_neg hlt hls
  refine ⟨TbeOp5594.iccPow _ hc, Subtype.ext ?_⟩
  change (s : ℝ) ^ (Real.log t / Real.log s) = t
  rw [Real.rpow_def_of_pos hs0, mul_div_cancel₀ _ hls.ne, Real.exp_log ht0]

/-- Every nontrivial closed interval of the open long ray is order-isomorphic to `[0, 1]`. -/
theorem nonempty_orderIso_Icc {l u : OpenLongRay} (h : l < u) :
    Nonempty (Icc l u ≃o unitInterval) := by
  obtain ⟨D, hD, hd⟩ := LongRay.exists_countable_dense l.val u.val
  refine nonempty_orderIso_Icc_of_countable_dense h (D := Subtype.val ⁻¹' D)
    (hD.preimage Subtype.val_injective) fun x y hx hxy hy ↦ ?_
  obtain ⟨d, hdD, hxd, hdy⟩ := hd x.val y.val hx hxy hy
  exact ⟨⟨d, x.property.trans hxd⟩, hdD, hxd, hdy⟩

/-- TBE-OP-5689 holds: the open long ray is strongly locally homogeneous. -/
theorem proved : FrontierMined.PartialMatchOpenLongRayHasStronglyLocallyHomogeneous := by
  refine ⟨fun x W hW hxW ↦ ?_⟩
  obtain ⟨l, u, hxlu, hluW⟩ := mem_nhds_iff_exists_Ioo_subset.1 (hW.mem_nhds hxW)
  refine ⟨Ioo l u, isOpen_Ioo, hxlu, hluW, fun a ha b hb ↦ ?_⟩
  obtain ⟨e⟩ := nonempty_orderIso_Icc (hxlu.1.trans hxlu.2)
  have hl : l ∈ Icc l u := ⟨le_rfl, (hxlu.1.trans hxlu.2).le⟩
  have hu : u ∈ Icc l u := ⟨(hxlu.1.trans hxlu.2).le, le_rfl⟩
  have he0 : e ⟨l, hl⟩ = 0 :=
    le_antisymm ((e.monotone (e.symm 0).property.1).trans_eq (e.apply_symm_apply 0))
      unitInterval.nonneg'
  have he1 : e ⟨u, hu⟩ = 1 :=
    le_antisymm unitInterval.le_one'
      ((e.apply_symm_apply 1).symm.trans_le (e.monotone (e.symm 1).property.2))
  have hmem {z : OpenLongRay} (hz : z ∈ Ioo l u) : z ∈ Icc l u := Ioo_subset_Icc_self hz
  have hpos {z : OpenLongRay} (hz : z ∈ Ioo l u) : 0 < (e ⟨z, hmem hz⟩ : ℝ) := by
    have := e.strictMono (show (⟨l, hl⟩ : Icc l u) < ⟨z, hmem hz⟩ from hz.1)
    rw [he0] at this
    exact this
  have hlt {z : OpenLongRay} (hz : z ∈ Ioo l u) : (e ⟨z, hmem hz⟩ : ℝ) < 1 := by
    have := e.strictMono (show (⟨z, hmem hz⟩ : Icc l u) < ⟨u, hu⟩ from hz.2)
    rw [he1] at this
    exact this
  obtain ⟨g, hg⟩ := exists_orderIso_unitInterval (hpos ha) (hlt ha) (hpos hb) (hlt hb)
  let ψ : Icc l u ≃o Icc l u := e.trans (g.trans e.symm)
  refine ⟨(extend ψ).toHomeomorph, ?_, fun z hz ↦ extend_of_notMem_Ioo ψ hz⟩
  change extendFun ψ a = b
  rw [extendFun_of_mem ψ (hmem ha)]
  simp only [OrderIso.trans_apply, hg, OrderIso.symm_apply_apply, ψ]

end TopologyByExample.OpenProblems.Solutions.TbeOp5689

end
end

end _Consolidated_014
