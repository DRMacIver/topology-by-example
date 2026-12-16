/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Bases
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.CountableExtent
public import TopologyByExample.Cardinals.CountableSpread
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Cardinals.StandardNovakDouble
public import TopologyByExample.Cardinals.StandardStoneDiscrete
public import TopologyByExample.Cardinals.StandardStoneHyper
public import TopologyByExample.Cardinals.StandardTightNovak
public import TopologyByExample.ForbiddenTriples.Separation
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Prelude
public import TopologyByExample.Spaces.CWKlein
public import TopologyByExample.Spaces.CWKleinCells
public import TopologyByExample.Spaces.CWKleinCover
public import TopologyByExample.Spaces.CWKleinHomology
public import TopologyByExample.Spaces.CWKleinMotion
public import TopologyByExample.Spaces.CWSuspendedPlane
public import TopologyByExample.Spaces.OnePointCompactificationL2CocountableHedgehog
public import TopologyByExample.Spaces.SequenceLinePreimageInBetaD
public import TopologyByExample.Spaces.TightNovak
public import TopologyByExample.Spaces.TightNovakSeparation
public import TopologyByExample.Spaces.UltrafilterDiscreteExtension
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.BaloghCantorBouquetMainClosures
public import TopologyByExample.Theorems.BiconnectedWellFiltered
public import TopologyByExample.Theorems.CWAspherical
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWLefschetz
public import TopologyByExample.Theorems.CWTorus
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactScatteredAndT1Biconnected
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CoreCompactNormal
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryLandmarks
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HarvestedImplications
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.LocallyRelativelyCompactStronglyParacompact
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricSigmaBasis
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SizeThreeGapResolutions
public import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Query-engine ZFC resolutions of seventeen frontier open problems

This module formalizes seventeen ZFC resolutions (twelve witness constructions and five theorem
refutations) discovered automatically by the topological space query engine across the unresolved
open-problem catalogue: TBE-OP-7686, 8074, 8685, 8697, 8912, 10085, 10177, 10533, 10682, 10727,
10738, 10766, 10824, 10870, 10925, 11019, and 11020.

Each proof combines existing spaces and theorems already formalized in the library.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.QueryEngineFrontierZfc

open Set Filter Topology Cardinal TopologyByExample

/-- ZFC witness for TBE-OP-7686 (Space: locally path connected, unique sequential limits, not
Hausdorff), discovered by the topological space query engine. -/
theorem op7686 : OpenProblems.FrontierMined.Curated100Frontier7686 := by
  unfold OpenProblems.FrontierMined.Curated100Frontier7686
  refine ⟨SatW2CocountableHedgehog.Space, inferInstance, ?_⟩
  constructor
  · classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X],
        (LocallyArcConnectedSpace (X)) → (LocallyPathConnectedSpace (X)) := by
      intro X _ h1
      let := h1
      exact (inferInstance : LocallyPathConnectedSpace (X))
    have _imp0 := @_imp_gen0 (SatW2CocountableHedgehog.Space) inferInstance
    clear _imp_gen0
    have _fact1 : LocallyArcConnectedSpace
        (SatW2CocountableHedgehog.Space) := inferInstance
    grind
  constructor
  · classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X],
        (CompactTests.KTwoHausdorff (X)) →
        (UniqueSequentialLimitsSpace (X)) := by
      intro X _ h1
      let := h1
      exact (CompactTests.k2h_us :
          UniqueSequentialLimitsSpace (X))
    have _imp0 := @_imp_gen0 (SatW2CocountableHedgehog.Space) inferInstance
    clear _imp_gen0
    have _fact1 : CompactTests.KTwoHausdorff
        (SatW2CocountableHedgehog.Space) := inferInstance
    grind
  · exact SatW2CocountableHedgehog.not_t2Space

/-- ZFC refutation of TBE-OP-8074 (Space: KC, σ-locally compact, not paracompact), discovered
by the topological space query engine. -/
theorem op8074 : ¬ OpenProblems.FrontierMined.Curated100Frontier8074 := by
  rintro ⟨x, _tx, hkc, ⟨hsc, hwlc⟩, hnp⟩
  let := _tx
  have : LindelofSpace x := inferInstance
  have : LocallyRelativelyCompactSpace x :=
    SizeThreeGapResolutions.locallyRelativelyCompactSpace_of_weaklyLocallyCompact_kc
  have : StronglyParacompactSpace x :=
    SatJ.stronglyParacompact_of_lindelof_lrc
  exact hnp paracompact_of_strong

/-- ZFC witness for TBE-OP-8685 (Space: locally arc connected, unique sequential limits, not
KC), discovered by the topological space query engine. -/
theorem op8685 : OpenProblems.FrontierMined.Curated100Frontier8685 := by
  unfold OpenProblems.FrontierMined.Curated100Frontier8685
  refine ⟨SatW2CocountableHedgehog.Space, inferInstance, ?_⟩
  constructor
  · exact inferInstance
  constructor
  · classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X],
        (CompactTests.KTwoHausdorff (X)) →
        (UniqueSequentialLimitsSpace (X)) := by
      intro X _ h1
      let := h1
      exact (CompactTests.k2h_us :
          UniqueSequentialLimitsSpace (X))
    have _imp0 := @_imp_gen0 (SatW2CocountableHedgehog.Space) inferInstance
    clear _imp_gen0
    have _fact1 : CompactTests.KTwoHausdorff
        (SatW2CocountableHedgehog.Space) := inferInstance
    grind
  · exact SatW2CocountableHedgehog.not_kcSpace

/-- ZFC witness for TBE-OP-8697 (Space: locally arc connected, unique sequential limits, not KC
square), discovered by the topological space query engine. -/
theorem op8697 : OpenProblems.FrontierMined.Curated100Frontier8697 := by
  unfold OpenProblems.FrontierMined.Curated100Frontier8697
  refine ⟨SatW2CocountableHedgehog.Space, inferInstance, ?_⟩
  constructor
  · exact inferInstance
  constructor
  · classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X],
        (CompactTests.KTwoHausdorff (X)) →
        (UniqueSequentialLimitsSpace (X)) := by
      intro X _ h1
      let := h1
      exact (CompactTests.k2h_us :
          UniqueSequentialLimitsSpace (X))
    have _imp0 := @_imp_gen0 (SatW2CocountableHedgehog.Space) inferInstance
    clear _imp_gen0
    have _fact1 : CompactTests.KTwoHausdorff
        (SatW2CocountableHedgehog.Space) := inferInstance
    grind
  · classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X],
        (CompactTests.KOneHausdorff (X)) → (KCSpace (X)) := by
      intro X _ h1
      let := h1
      exact (CompactTests.k1h_kc : KCSpace (X))
    have _imp0 := @_imp_gen0 (SatW2CocountableHedgehog.Space) inferInstance
    clear _imp_gen0
    have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (KCSquare (X)) →
        (CompactTests.KOneHausdorff (X)) := by
      intro X _ h1
      let := h1
      exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.r7_2 _ _
          inferInstance hn) : CompactTests.KOneHausdorff (X))
    have _imp1 := @_imp_gen1 (SatW2CocountableHedgehog.Space) inferInstance
    clear _imp_gen1
    have _fact2 : ¬(KCSpace
        (SatW2CocountableHedgehog.Space)) :=
        SatW2CocountableHedgehog.not_kcSpace
    grind

/-- ZFC witness for TBE-OP-8912 (Space: countable dense homogeneous, separable, not countably
paracompact), discovered by the topological space query engine. -/
theorem op8912 : OpenProblems.FrontierMined.Curated100Frontier8912 := by
  unfold OpenProblems.FrontierMined.Curated100Frontier8912
  refine ⟨UltrafilterDiscreteExtension, inferInstance, ?_⟩
  constructor
  · exact UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
  constructor
  · exact UltrafilterDiscreteExtension.separableSpace
  · classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CountablyCompactSpace (X)) →
        (∀ s : Set (X), s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
      intro X _ h1
      let := h1
      exact (limitPointCompact_of_countablyCompactSpace : ∀ s : Set (X),
          s.Infinite → ∃ x, AccPt x (𝓟 s))
    have _imp0 := @_imp_gen0 (UltrafilterDiscreteExtension) inferInstance
    clear _imp_gen0
    have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (∀ s : Set (X), s.Infinite →
        ∃ x, AccPt x (𝓟 s)) → (∀ s : Set (X), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
      intro X _ h1
      exact (countableExtent_of_limitPointCompact h1 : ∀ s : Set (X), ¬
          s.Countable → ∃ x, AccPt x (𝓟 s))
    have _imp1 := @_imp_gen1 (UltrafilterDiscreteExtension) inferInstance
    clear _imp_gen1
    have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X],
        (CountablyParacompactSpace (X)) → (PreirreducibleSpace (X)) →
        (CountablyCompactSpace (X)) := by
      intro X _ h1 h2
      let := h1
      let := h2
      exact (countablyCompactSpace_of_countablyParacompactSpace_of_preirreducibleSpace :
        CountablyCompactSpace (X))
    have _imp2 := @_imp_gen2 (UltrafilterDiscreteExtension) inferInstance
    clear _imp_gen2
    have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (T1Space (X)) →
        (LocallyConnectedSpace (X)) → (BiconnectedSpace (X)) →
        (PreirreducibleSpace (X)) := by
      intro X _ h1 h2 h3
      let := h1
      let := h2
      let := h3
      exact (preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace :
        PreirreducibleSpace (X))
    have _imp3 := @_imp_gen3 (UltrafilterDiscreteExtension) inferInstance
    clear _imp_gen3
    have _fact4 : BiconnectedSpace
        (UltrafilterDiscreteExtension) :=
        UltrafilterDiscreteExtension.biconnectedSpace
    have _fact5 : LocallyConnectedSpace (UltrafilterDiscreteExtension) :=
        UltrafilterDiscreteExtension.locallyConnectedSpace
    have _fact6 : T1Space (UltrafilterDiscreteExtension) :=
        UltrafilterDiscreteExtension.t1Space
    have _fact7 : ¬(∀ s : Set (UltrafilterDiscreteExtension), ¬ s.Countable →
        ∃ x, AccPt x (𝓟 s)) :=
        mt Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le
        (Cardinal.aleph0_lt_aleph_one) Cardinals.Standard.ultraDiscrete_extent))
    grind

/-- ZFC witness for TBE-OP-10085 (Space: countable dense homogeneous, separable, not
hereditarily separable), discovered by the topological space query engine. -/
theorem op10085 : OpenProblems.FrontierMined.Curated100Frontier10085 := by
  unfold OpenProblems.FrontierMined.Curated100Frontier10085
  refine ⟨UltrafilterDiscreteExtension, inferInstance, ?_⟩
  constructor
  · exact UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
  constructor
  · exact UltrafilterDiscreteExtension.separableSpace
  · classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X],
        (HereditarilySeparableSpace (X)) → (∀ s : Set (X), ¬ s.Countable →
        ∃ x, AccPt x (𝓟 s)) := by
      intro X _ h1
      let := h1
      exact (SizeTwoGapResolutions.countableExtent_of_hereditarilySeparable :
          ∀ s : Set (X), ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
    have _imp0 := @_imp_gen0 (UltrafilterDiscreteExtension) inferInstance
    clear _imp_gen0
    have _fact1 : ¬(∀ s : Set (UltrafilterDiscreteExtension), ¬ s.Countable →
        ∃ x, AccPt x (𝓟 s)) :=
        mt Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le
        (Cardinal.aleph0_lt_aleph_one) Cardinals.Standard.ultraDiscrete_extent))
    grind

/-- ZFC witness for TBE-OP-10177 (Space: locally relatively compact, sequentially discrete, not
countably paracompact), discovered by the topological space query engine. -/
theorem op10177 : OpenProblems.FrontierMined.Curated100Frontier10177 := by
  unfold OpenProblems.FrontierMined.Curated100Frontier10177
  refine ⟨SequenceLinePreimageInBetaD, inferInstance, ?_⟩
  constructor
  · classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (LocallyCompactSpace (X)) →
        (WeaklyLocallyCompactSpace (X)) := by
      intro X _ h1
      let := h1
      exact (weaklyLocallyCompactSpace_of_locallyCompactSpace :
          WeaklyLocallyCompactSpace (X))
    have _imp0 := @_imp_gen0 (SequenceLinePreimageInBetaD) inferInstance
    clear _imp_gen0
    have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (RegularSpace (X)) →
        (WeaklyLocallyCompactSpace (X)) →
        (LocallyRelativelyCompactSpace (X)) := by
      intro X _ h1 h2
      let := h1
      let := h2
      exact (LocallyRelativelyCompactSpace.of_weaklyLocallyCompactSpace_of_regularSpace :
        LocallyRelativelyCompactSpace (X))
    have _imp1 := @_imp_gen1 (SequenceLinePreimageInBetaD) inferInstance
    clear _imp_gen1
    have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
        (WeaklyLocallyCompactSpace (X)) → (RegularSpace (X)) := by
      intro X _ h1 h2
      let := h1
      let := h2
      exact (inferInstance : RegularSpace (X))
    have _imp2 := @_imp_gen2 (SequenceLinePreimageInBetaD) inferInstance
    clear _imp_gen2
    have _fact3 : LocallyCompactSpace (SequenceLinePreimageInBetaD) :=
        SequenceLinePreimageInBetaD.locallyCompactSpace
    have _fact4 : T2Space (SequenceLinePreimageInBetaD) :=
        SequenceLinePreimageInBetaD.t2Space
    grind
  constructor
  · classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ExtremallyDisconnected (X)) →
        (T2Space (X)) → (SequentiallyDiscreteSpace (X)) := by
      intro X _ h1 h2
      let := h1
      let := h2
      exact (SequentiallyDiscreteSpace.of_extremallyDisconnected :
          SequentiallyDiscreteSpace (X))
    have _imp0 := @_imp_gen0 (SequenceLinePreimageInBetaD) inferInstance
    clear _imp_gen0
    have _fact1 : ExtremallyDisconnected (SequenceLinePreimageInBetaD) :=
        SequenceLinePreimageInBetaD.extremallyDisconnected
    have _fact2 : T2Space (SequenceLinePreimageInBetaD) :=
        SequenceLinePreimageInBetaD.t2Space
    grind
  · classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X],
        (CountablyParacompactSpace (X)) →
        (CountablyMetacompactSpace (X)) := by
      intro X _ h1
      let := h1
      exact (inferInstance : CountablyMetacompactSpace (X))
    have _imp0 := @_imp_gen0 (SequenceLinePreimageInBetaD) inferInstance
    clear _imp_gen0
    have _fact1 : ¬(CountablyMetacompactSpace
        (SequenceLinePreimageInBetaD)) :=
        SequenceLinePreimageInBetaD.not_countablyMetacompactSpace
    grind

/-- ZFC witness for TBE-OP-10533 (Space: extremally disconnected, locally relatively compact,
not countably paracompact), discovered by the topological space query engine. -/
theorem op10533 : OpenProblems.FrontierMined.Curated100Frontier10533 := by
  unfold OpenProblems.FrontierMined.Curated100Frontier10533
  refine ⟨SequenceLinePreimageInBetaD, inferInstance, ?_⟩
  constructor
  · exact SequenceLinePreimageInBetaD.extremallyDisconnected
  constructor
  · classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (LocallyCompactSpace (X)) →
        (WeaklyLocallyCompactSpace (X)) := by
      intro X _ h1
      let := h1
      exact (weaklyLocallyCompactSpace_of_locallyCompactSpace :
          WeaklyLocallyCompactSpace (X))
    have _imp0 := @_imp_gen0 (SequenceLinePreimageInBetaD) inferInstance
    clear _imp_gen0
    have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (RegularSpace (X)) →
        (WeaklyLocallyCompactSpace (X)) →
        (LocallyRelativelyCompactSpace (X)) := by
      intro X _ h1 h2
      let := h1
      let := h2
      exact (LocallyRelativelyCompactSpace.of_weaklyLocallyCompactSpace_of_regularSpace :
        LocallyRelativelyCompactSpace (X))
    have _imp1 := @_imp_gen1 (SequenceLinePreimageInBetaD) inferInstance
    clear _imp_gen1
    have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
        (WeaklyLocallyCompactSpace (X)) → (RegularSpace (X)) := by
      intro X _ h1 h2
      let := h1
      let := h2
      exact (inferInstance : RegularSpace (X))
    have _imp2 := @_imp_gen2 (SequenceLinePreimageInBetaD) inferInstance
    clear _imp_gen2
    have _fact3 : LocallyCompactSpace (SequenceLinePreimageInBetaD) :=
        SequenceLinePreimageInBetaD.locallyCompactSpace
    have _fact4 : T2Space (SequenceLinePreimageInBetaD) :=
        SequenceLinePreimageInBetaD.t2Space
    grind
  · classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X],
        (CountablyParacompactSpace (X)) →
        (CountablyMetacompactSpace (X)) := by
      intro X _ h1
      let := h1
      exact (inferInstance : CountablyMetacompactSpace (X))
    have _imp0 := @_imp_gen0 (SequenceLinePreimageInBetaD) inferInstance
    clear _imp_gen0
    have _fact1 : ¬(CountablyMetacompactSpace
        (SequenceLinePreimageInBetaD)) :=
        SequenceLinePreimageInBetaD.not_countablyMetacompactSpace
    grind

/-- ZFC refutation for TBE-OP-10682 (Space: biconnected, core-compact, not Baire), discovered
by the topological space query engine. -/
theorem op10682 : ¬ OpenProblems.FrontierMined.Curated100Frontier10682 := by
  unfold OpenProblems.FrontierMined.Curated100Frontier10682
  classical
  rw [not_exists]; intro x
  rw [not_exists]; intro _t_x; let := _t_x
  classical
  by_contra h_neg
  have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (BiconnectedSpace
      (X)) → (WellFilteredSpace (X)) := by
    intro X _ h1
    let := h1
    exact (BiconnectedSpace.wellFilteredSpace :
        WellFilteredSpace (X))
  have _imp0 := @_imp_gen0 (x) inferInstance
  clear _imp_gen0
  have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (LocallyCompactSpace (X)) →
      (WellFilteredSpace (X)) → (BaireSpace (X)) := by
    intro X _ h1 h2
    let := h1
    let := h2
    exact (baireSpace_of_locallyCompact_of_wellFiltered : BaireSpace (X))
  have _imp1 := @_imp_gen1 (x) inferInstance
  clear _imp_gen1
  have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (WellFilteredSpace
      (X)) → (CoreCompactSpace (X)) → (LocallyCompactSpace (X)) := by
    intro X _ h1 h2
    let := h1
    let := h2
    exact (locallyCompactSpace_of_wellFiltered_of_coreCompact :
        LocallyCompactSpace (X))
  have _imp2 := @_imp_gen2 (x) inferInstance
  clear _imp_gen2
  grind

/-- ZFC refutation for TBE-OP-10727 (Space: biconnected, core-compact, not weakly locally
compact), discovered by the topological space query engine. -/
theorem op10727 : ¬ OpenProblems.FrontierMined.Curated100Frontier10727 := by
  unfold OpenProblems.FrontierMined.Curated100Frontier10727
  classical
  rw [not_exists]; intro x
  rw [not_exists]; intro _t_x; let := _t_x
  classical
  by_contra h_neg
  have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (BiconnectedSpace
      (X)) → (WellFilteredSpace (X)) := by
    intro X _ h1
    let := h1
    exact (BiconnectedSpace.wellFilteredSpace :
        WellFilteredSpace (X))
  have _imp0 := @_imp_gen0 (x) inferInstance
  clear _imp_gen0
  have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (LocallyCompactSpace (X)) →
      (WeaklyLocallyCompactSpace (X)) := by
    intro X _ h1
    let := h1
    exact (weaklyLocallyCompactSpace_of_locallyCompactSpace :
        WeaklyLocallyCompactSpace (X))
  have _imp1 := @_imp_gen1 (x) inferInstance
  clear _imp_gen1
  have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (WellFilteredSpace
      (X)) → (CoreCompactSpace (X)) → (LocallyCompactSpace (X)) := by
    intro X _ h1 h2
    let := h1
    let := h2
    exact (locallyCompactSpace_of_wellFiltered_of_coreCompact :
        LocallyCompactSpace (X))
  have _imp2 := @_imp_gen2 (x) inferInstance
  clear _imp_gen2
  grind

/-- ZFC refutation for TBE-OP-10738 (Space: completely normal, core-compact, not weakly locally
compact), discovered by the topological space query engine. -/
theorem op10738 : ¬ OpenProblems.FrontierMined.Curated100Frontier10738 := by
  unfold OpenProblems.FrontierMined.Curated100Frontier10738
  classical
  rw [not_exists]; intro x
  rw [not_exists]; intro _t_x; let := _t_x
  classical
  by_contra h_neg
  have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyNormalSpace (X)) →
      (CoreCompactSpace (X)) → (WeaklyLocallyCompactSpace (X)) := by
    intro X _ h1 h2
    let := h1
    let := h2
    exact (SatQ.weaklyLocallyCompact_of_completelyNormal :
        WeaklyLocallyCompactSpace (X))
  have _imp0 := @_imp_gen0 (x) inferInstance
  clear _imp_gen0
  grind

/-- ZFC witness for TBE-OP-10766 (Space: countable dense homogeneous, second countable, not
abelian fundamental group), discovered by the topological space query engine. -/
theorem op10766 : OpenProblems.FrontierMined.Curated100Frontier10766 := by
  unfold OpenProblems.FrontierMined.Curated100Frontier10766
  refine ⟨CWKleinBottle, inferInstance, ?_⟩
  constructor
  · classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
        (WeaklyLocallyCompactSpace (X)) := by
      intro X _ h1
      let := h1
      exact (inferInstance : WeaklyLocallyCompactSpace (X))
    have _imp0 := @_imp_gen0 (CWKleinBottle) inferInstance
    clear _imp_gen0
    have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X],
        (TopologicalSpace.IsCompletelyMetrizableSpace (X)) →
        (StronglyLocallyHomogeneousSpace (X)) →
        (CountableDenseHomogeneousSpace (X)) := by
      intro X _ h1 h2
      let := h1
      let := h2
      exact (HarvestedImplications.cdh_of_completelyMetrizable_stronglyLocallyHomogeneous :
        CountableDenseHomogeneousSpace (X))
    have _imp1 := @_imp_gen1 (CWKleinBottle) inferInstance
    clear _imp_gen1
    have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (CWComplexSpace
        (X)) → (CompactSpace (X)) → (FiniteDimensionalSpace (X)) := by
      intro X _ h1 h2
      let := h1
      let := h2
      exact (CWComplexes.cw_compact_finiteDimensional :
          FiniteDimensionalSpace (X))
    have _imp2 := @_imp_gen2 (CWKleinBottle) inferInstance
    clear _imp_gen2
    have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (CWComplexSpace
        (X)) → (CompactSpace (X)) → (TopologicalSpace.MetrizableSpace (X)) := by
      intro X _ h1 h2
      let := h1
      let := h2
      exact (CWComplexes.cw_compact_metrizable :
          TopologicalSpace.MetrizableSpace (X))
    have _imp3 := @_imp_gen3 (CWKleinBottle) inferInstance
    clear _imp_gen3
    have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (TopologicalSpace.MetrizableSpace
        (X)) → (WeaklyLocallyCompactSpace (X)) →
        (TopologicalSpace.IsCompletelyMetrizableSpace (X)) := by
      intro X _ h1 h2
      let := h1
      let := h2
      exact (isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace :
        TopologicalSpace.IsCompletelyMetrizableSpace (X))
    have _imp4 := @_imp_gen4 (CWKleinBottle) inferInstance
    clear _imp_gen4
    have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (CWComplexSpace
        (X)) → (FiniteDimensionalSpace (X)) →
        (HomogeneousSpace (X)) →
        (StronglyLocallyHomogeneousSpace (X)) := by
      intro X _ h1 h2 h3
      let := h1
      let := h2
      let := h3
      exact (CWComplexes.cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous :
        StronglyLocallyHomogeneousSpace (X))
    have _imp5 := @_imp_gen5 (CWKleinBottle) inferInstance
    clear _imp_gen5
    have _fact6 : CompactSpace (CWKleinBottle) :=
        CWKleinBottle.compact
    have _fact7 : CWComplexSpace (CWKleinBottle) :=
        CWKleinBottle.cwComplexSpace
    have _fact8 : HomogeneousSpace (CWKleinBottle) :=
        CWKleinBottle.homogeneous
    grind
  constructor
  · classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
        (CountablyCompactSpace (X)) := by
      intro X _ h1
      let := h1
      exact (inferInstance : CountablyCompactSpace (X))
    have _imp0 := @_imp_gen0 (CWKleinBottle) inferInstance
    clear _imp_gen0
    have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (TopologicalSpace.MetrizableSpace
        (X)) → (SigmaLocallyFiniteBase (X)) := by
      intro X _ h1
      let := h1
      exact (sigmaLocallyFiniteBase_of_metrizableSpace :
          SigmaLocallyFiniteBase (X))
    have _imp1 := @_imp_gen1 (CWKleinBottle) inferInstance
    clear _imp_gen1
    have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (CountablyCompactSpace (X)) →
        (SigmaLocallyFiniteBase (X)) → (SecondCountableTopology (X)) := by
      intro X _ h1 h2
      let := h1
      let := h2
      exact (secondCountableTopology_of_sigmaLocallyFiniteBase_of_countablyCompactSpace :
        SecondCountableTopology (X))
    have _imp2 := @_imp_gen2 (CWKleinBottle) inferInstance
    clear _imp_gen2
    have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (CWComplexSpace
        (X)) → (CompactSpace (X)) → (TopologicalSpace.MetrizableSpace (X)) := by
      intro X _ h1 h2
      let := h1
      let := h2
      exact (CWComplexes.cw_compact_metrizable :
          TopologicalSpace.MetrizableSpace (X))
    have _imp3 := @_imp_gen3 (CWKleinBottle) inferInstance
    clear _imp_gen3
    have _fact4 : CompactSpace (CWKleinBottle) :=
        CWKleinBottle.compact
    have _fact5 : CWComplexSpace (CWKleinBottle) :=
        CWKleinBottle.cwComplexSpace
    grind
  · classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CWComplexSpace
        (X)) → (CompactSpace (X)) → (PreconnectedSpace (X)) →
        (AsphericalSpace (X)) →
        (AbelianFundamentalGroupSpace (X)) →
        (TorsionFreeHomologySpace (X)) := by
      intro X _ h1 h2 h3 h4 h5
      let := h1
      let := h2
      let := h3
      let := h4
      let := h5
      exact (CWComplexes.cw_abelian_aspherical_torsionFreeHomology :
          TorsionFreeHomologySpace (X))
    have _imp0 := @_imp_gen0 (CWKleinBottle) inferInstance
    clear _imp_gen0
    have _fact1 : AsphericalSpace (CWKleinBottle) :=
        CWKleinBottle.aspherical
    have _fact2 : CompactSpace (CWKleinBottle) :=
        CWKleinBottle.compact
    have _fact3 : PreconnectedSpace (CWKleinBottle) :=
        CWKleinBottle.connected
    have _fact4 : CWComplexSpace (CWKleinBottle) :=
        CWKleinBottle.cwComplexSpace
    have _fact5 : ¬(TorsionFreeHomologySpace
        (CWKleinBottle)) :=
        CWKleinBottle.not_torsionFreeHomology
    grind

/-- ZFC refutation for TBE-OP-10824 (Space: biconnected, core-compact, not locally compact),
discovered by the topological space query engine. -/
theorem op10824 : ¬ OpenProblems.FrontierMined.Curated100Frontier10824 := by
  unfold OpenProblems.FrontierMined.Curated100Frontier10824
  classical
  rw [not_exists]; intro x
  rw [not_exists]; intro _t_x; let := _t_x
  classical
  by_contra h_neg
  have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (BiconnectedSpace
      (X)) → (WellFilteredSpace (X)) := by
    intro X _ h1
    let := h1
    exact (BiconnectedSpace.wellFilteredSpace :
        WellFilteredSpace (X))
  have _imp0 := @_imp_gen0 (x) inferInstance
  clear _imp_gen0
  have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (WellFilteredSpace
      (X)) → (CoreCompactSpace (X)) → (LocallyCompactSpace (X)) := by
    intro X _ h1 h2
    let := h1
    let := h2
    exact (locallyCompactSpace_of_wellFiltered_of_coreCompact :
        LocallyCompactSpace (X))
  have _imp1 := @_imp_gen1 (x) inferInstance
  clear _imp_gen1
  grind

/-- ZFC witness for TBE-OP-10870 (Space: countable dense homogeneous, hereditarily separable,
not abelian fundamental group), discovered by the topological space query engine. -/
theorem op10870 : OpenProblems.FrontierMined.Curated100Frontier10870 := by
  unfold OpenProblems.FrontierMined.Curated100Frontier10870
  refine ⟨CWKleinBottle, inferInstance, ?_⟩
  constructor
  · classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
        (WeaklyLocallyCompactSpace (X)) := by
      intro X _ h1
      let := h1
      exact (inferInstance : WeaklyLocallyCompactSpace (X))
    have _imp0 := @_imp_gen0 (CWKleinBottle) inferInstance
    clear _imp_gen0
    have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X],
        (TopologicalSpace.IsCompletelyMetrizableSpace (X)) →
        (StronglyLocallyHomogeneousSpace (X)) →
        (CountableDenseHomogeneousSpace (X)) := by
      intro X _ h1 h2
      let := h1
      let := h2
      exact (HarvestedImplications.cdh_of_completelyMetrizable_stronglyLocallyHomogeneous :
        CountableDenseHomogeneousSpace (X))
    have _imp1 := @_imp_gen1 (CWKleinBottle) inferInstance
    clear _imp_gen1
    have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (CWComplexSpace
        (X)) → (CompactSpace (X)) → (FiniteDimensionalSpace (X)) := by
      intro X _ h1 h2
      let := h1
      let := h2
      exact (CWComplexes.cw_compact_finiteDimensional :
          FiniteDimensionalSpace (X))
    have _imp2 := @_imp_gen2 (CWKleinBottle) inferInstance
    clear _imp_gen2
    have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (CWComplexSpace
        (X)) → (CompactSpace (X)) → (TopologicalSpace.MetrizableSpace (X)) := by
      intro X _ h1 h2
      let := h1
      let := h2
      exact (CWComplexes.cw_compact_metrizable :
          TopologicalSpace.MetrizableSpace (X))
    have _imp3 := @_imp_gen3 (CWKleinBottle) inferInstance
    clear _imp_gen3
    have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (TopologicalSpace.MetrizableSpace
        (X)) → (WeaklyLocallyCompactSpace (X)) →
        (TopologicalSpace.IsCompletelyMetrizableSpace (X)) := by
      intro X _ h1 h2
      let := h1
      let := h2
      exact (isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace :
        TopologicalSpace.IsCompletelyMetrizableSpace (X))
    have _imp4 := @_imp_gen4 (CWKleinBottle) inferInstance
    clear _imp_gen4
    have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (CWComplexSpace
        (X)) → (FiniteDimensionalSpace (X)) →
        (HomogeneousSpace (X)) →
        (StronglyLocallyHomogeneousSpace (X)) := by
      intro X _ h1 h2 h3
      let := h1
      let := h2
      let := h3
      exact (CWComplexes.cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous :
        StronglyLocallyHomogeneousSpace (X))
    have _imp5 := @_imp_gen5 (CWKleinBottle) inferInstance
    clear _imp_gen5
    have _fact6 : CompactSpace (CWKleinBottle) :=
        CWKleinBottle.compact
    have _fact7 : CWComplexSpace (CWKleinBottle) :=
        CWKleinBottle.cwComplexSpace
    have _fact8 : HomogeneousSpace (CWKleinBottle) :=
        CWKleinBottle.homogeneous
    grind
  constructor
  · classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
        (CountablyCompactSpace (X)) := by
      intro X _ h1
      let := h1
      exact (inferInstance : CountablyCompactSpace (X))
    have _imp0 := @_imp_gen0 (CWKleinBottle) inferInstance
    clear _imp_gen0
    have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (TopologicalSpace.MetrizableSpace
        (X)) → (SigmaLocallyFiniteBase (X)) := by
      intro X _ h1
      let := h1
      exact (sigmaLocallyFiniteBase_of_metrizableSpace :
          SigmaLocallyFiniteBase (X))
    have _imp1 := @_imp_gen1 (CWKleinBottle) inferInstance
    clear _imp_gen1
    have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (SecondCountableTopology (X)) →
        (HereditarilySeparableSpace (X)) := by
      intro X _ h1
      let := h1
      exact (CompactHausdorff.secondCountable_hereditarilySeparable :
          HereditarilySeparableSpace (X))
    have _imp2 := @_imp_gen2 (CWKleinBottle) inferInstance
    clear _imp_gen2
    have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (CountablyCompactSpace (X)) →
        (SigmaLocallyFiniteBase (X)) → (SecondCountableTopology (X)) := by
      intro X _ h1 h2
      let := h1
      let := h2
      exact (secondCountableTopology_of_sigmaLocallyFiniteBase_of_countablyCompactSpace :
        SecondCountableTopology (X))
    have _imp3 := @_imp_gen3 (CWKleinBottle) inferInstance
    clear _imp_gen3
    have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (CWComplexSpace
        (X)) → (CompactSpace (X)) → (TopologicalSpace.MetrizableSpace (X)) := by
      intro X _ h1 h2
      let := h1
      let := h2
      exact (CWComplexes.cw_compact_metrizable :
          TopologicalSpace.MetrizableSpace (X))
    have _imp4 := @_imp_gen4 (CWKleinBottle) inferInstance
    clear _imp_gen4
    have _fact5 : CompactSpace (CWKleinBottle) :=
        CWKleinBottle.compact
    have _fact6 : CWComplexSpace (CWKleinBottle) :=
        CWKleinBottle.cwComplexSpace
    grind
  · classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CWComplexSpace
        (X)) → (CompactSpace (X)) → (PreconnectedSpace (X)) →
        (AsphericalSpace (X)) →
        (AbelianFundamentalGroupSpace (X)) →
        (TorsionFreeHomologySpace (X)) := by
      intro X _ h1 h2 h3 h4 h5
      let := h1
      let := h2
      let := h3
      let := h4
      let := h5
      exact (CWComplexes.cw_abelian_aspherical_torsionFreeHomology :
          TorsionFreeHomologySpace (X))
    have _imp0 := @_imp_gen0 (CWKleinBottle) inferInstance
    clear _imp_gen0
    have _fact1 : AsphericalSpace (CWKleinBottle) :=
        CWKleinBottle.aspherical
    have _fact2 : CompactSpace (CWKleinBottle) :=
        CWKleinBottle.compact
    have _fact3 : PreconnectedSpace (CWKleinBottle) :=
        CWKleinBottle.connected
    have _fact4 : CWComplexSpace (CWKleinBottle) :=
        CWKleinBottle.cwComplexSpace
    have _fact5 : ¬(TorsionFreeHomologySpace
        (CWKleinBottle)) :=
        CWKleinBottle.not_torsionFreeHomology
    grind

/-- ZFC witness for TBE-OP-10925 (Space: anticompact, countably compact, not weight at most
$\mathfrak{c}$), discovered by the topological space query engine. -/
theorem op10925 : OpenProblems.FrontierMined.Curated100Frontier10925 := by
  unfold OpenProblems.FrontierMined.Curated100Frontier10925
  refine ⟨TightNovak.Space, inferInstance, ?_⟩
  constructor
  · exact TightNovak.anticompactSpace
  constructor
  · exact TightNovak.countablyCompactSpace
  · exact mt Cardinals.weight_le_continuum_iff.mpr (not_le_of_gt
      ((Cardinal.cantor _).trans_le
      (Cardinals.Standard.tightNovak_lindelofDegree.trans
      (Cardinals.lindelofDegree_le_weight _))))

/-- ZFC witness for TBE-OP-11019 (Space: fixed-point property, simply connected, not
aspherical), discovered by the topological space query engine. -/
theorem op11019 : OpenProblems.FrontierMined.Curated100Frontier11019 := by
  unfold OpenProblems.FrontierMined.Curated100Frontier11019
  refine ⟨SuspendedPlane, inferInstance, ?_⟩
  constructor
  · classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CWComplexSpace
        (X)) → (CompactSpace (X)) → (RationallyAcyclicSpace (X)) →
        (FixedPointProperty (X)) := by
      intro X _ h1 h2 h3
      let := h1
      let := h2
      let := h3
      exact (CWComplexes.cw_compact_rationallyAcyclic_fixedPointProperty :
          FixedPointProperty (X))
    have _imp0 := @_imp_gen0 (SuspendedPlane) inferInstance
    clear _imp_gen0
    have _fact1 : CompactSpace (SuspendedPlane) :=
        SuspendedPlane.compact
    have _fact2 : CWComplexSpace (SuspendedPlane) :=
        SuspendedPlane.cwComplexSpace
    have _fact3 : RationallyAcyclicSpace (SuspendedPlane)
        := SuspendedPlane.rational
    grind
  constructor
  · exact SuspendedPlane.simply
  · classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (AcyclicSpace (X))
        → (TorsionFreeHomologySpace (X)) := by
      intro X _ h1
      let := h1
      exact (CWComplexes.acyclic_torsionFreeHomology :
          TorsionFreeHomologySpace (X))
    have _imp0 := @_imp_gen0 (SuspendedPlane) inferInstance
    clear _imp_gen0
    have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (ContractibleSpace (X)) →
        (AcyclicSpace (X)) := by
      intro X _ h1
      let := h1
      exact (CWComplexes.contractible_acyclic :
          AcyclicSpace (X))
    have _imp1 := @_imp_gen1 (SuspendedPlane) inferInstance
    clear _imp_gen1
    have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (CWComplexSpace
        (X)) → (SimplyConnectedSpace (X)) → (AsphericalSpace (X)) →
        (ContractibleSpace (X)) := by
      intro X _ h1 h2 h3
      let := h1
      let := h2
      let := h3
      exact (CWComplexes.cw_simplyConnected_aspherical_contractible :
          ContractibleSpace (X))
    have _imp2 := @_imp_gen2 (SuspendedPlane) inferInstance
    clear _imp_gen2
    have _fact3 : CWComplexSpace (SuspendedPlane) :=
        SuspendedPlane.cwComplexSpace
    have _fact4 : SimplyConnectedSpace (SuspendedPlane) :=
        SuspendedPlane.simply
    have _fact5 : ¬(TorsionFreeHomologySpace
        (SuspendedPlane)) := SuspendedPlane.torsion
    grind

/-- ZFC witness for TBE-OP-11020 (Space: fixed-point property, torsion-free fundamental group,
not aspherical), discovered by the topological space query engine. -/
theorem op11020 : OpenProblems.FrontierMined.Curated100Frontier11020 := by
  unfold OpenProblems.FrontierMined.Curated100Frontier11020
  refine ⟨SuspendedPlane, inferInstance, ?_⟩
  constructor
  · classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CWComplexSpace
        (X)) → (CompactSpace (X)) → (RationallyAcyclicSpace (X)) →
        (FixedPointProperty (X)) := by
      intro X _ h1 h2 h3
      let := h1
      let := h2
      let := h3
      exact (CWComplexes.cw_compact_rationallyAcyclic_fixedPointProperty :
          FixedPointProperty (X))
    have _imp0 := @_imp_gen0 (SuspendedPlane) inferInstance
    clear _imp_gen0
    have _fact1 : CompactSpace (SuspendedPlane) :=
        SuspendedPlane.compact
    have _fact2 : CWComplexSpace (SuspendedPlane) :=
        SuspendedPlane.cwComplexSpace
    have _fact3 : RationallyAcyclicSpace (SuspendedPlane)
        := SuspendedPlane.rational
    grind
  constructor
  · classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (SimplyConnectedSpace (X)) →
        (TorsionFreeFundamentalGroupSpace (X)) := by
      intro X _ h1
      let := h1
      exact (CWComplexes.simplyConnected_torsionFreeFundamentalGroup :
          TorsionFreeFundamentalGroupSpace (X))
    have _imp0 := @_imp_gen0 (SuspendedPlane) inferInstance
    clear _imp_gen0
    have _fact1 : SimplyConnectedSpace (SuspendedPlane) :=
        SuspendedPlane.simply
    grind
  · classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (AcyclicSpace (X))
        → (TorsionFreeHomologySpace (X)) := by
      intro X _ h1
      let := h1
      exact (CWComplexes.acyclic_torsionFreeHomology :
          TorsionFreeHomologySpace (X))
    have _imp0 := @_imp_gen0 (SuspendedPlane) inferInstance
    clear _imp_gen0
    have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (ContractibleSpace (X)) →
        (AcyclicSpace (X)) := by
      intro X _ h1
      let := h1
      exact (CWComplexes.contractible_acyclic :
          AcyclicSpace (X))
    have _imp1 := @_imp_gen1 (SuspendedPlane) inferInstance
    clear _imp_gen1
    have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (CWComplexSpace
        (X)) → (SimplyConnectedSpace (X)) → (AsphericalSpace (X)) →
        (ContractibleSpace (X)) := by
      intro X _ h1 h2 h3
      let := h1
      let := h2
      let := h3
      exact (CWComplexes.cw_simplyConnected_aspherical_contractible :
          ContractibleSpace (X))
    have _imp2 := @_imp_gen2 (SuspendedPlane) inferInstance
    clear _imp_gen2
    have _fact3 : CWComplexSpace (SuspendedPlane) :=
        SuspendedPlane.cwComplexSpace
    have _fact4 : SimplyConnectedSpace (SuspendedPlane) :=
        SuspendedPlane.simply
    have _fact5 : ¬(TorsionFreeHomologySpace
        (SuspendedPlane)) := SuspendedPlane.torsion
    grind

end TopologyByExample.OpenProblems.Solutions.QueryEngineFrontierZfc
