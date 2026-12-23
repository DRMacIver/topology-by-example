/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PortBouquetLaws
public import TopologyByExample.Spaces.ConeBlowUpValues
public import TopologyByExample.Theorems.BingSupport
public import TopologyByExample.Theorems.TinyBundle067
public import TopologyByExample.Theorems.CountablyParacompactFirstCountable
public import TopologyByExample.Spaces.LiphamPolWitnesses
public import TopologyByExample.Spaces.LiphamUniformPortWitnesses

/-!
# Bouquets of the complete metric amalgam over particular bases

The laws for port bouquets are applied to the complete metric amalgam, and then to the bases for
which the profile of the bouquet can be completed.

## Main results

* `TopologyByExample.LiphamPort.metacompactSpace_iff`,
  `TopologyByExample.LiphamPort.countablyMetacompactSpace_iff`,
  `TopologyByExample.LiphamPort.semiregularSpace`, `TopologyByExample.LiphamPort.cardinality`:
  laws for the port bouquet of the amalgam over a nonempty base.
* `TopologyByExample.AmalgamBouquetValues`: facts about the bases, and values that need more
  than one law.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample

/-- A first countable space in which some point is not isolated is not sequentially discrete. -/
theorem not_sequentiallyDiscreteSpace_of_neBot {X : Type*} [TopologicalSpace X]
    [FirstCountableTopology X] (x : X) [(𝓝[≠] x).NeBot] : ¬SequentiallyDiscreteSpace X := by
  intro h
  obtain ⟨u, hu⟩ := exists_seq_tendsto (𝓝[≠] x)
  have h₁ := h.eventually_eq_of_tendsto u x (hu.mono_right nhdsWithin_le_nhds)
  obtain ⟨n, hn, hn'⟩ := (h₁.and (hu.eventually_mem self_mem_nhdsWithin)).exists
  exact hn' hn

namespace PortBouquet

variable {Y : Type} {P : Set Y} (B : Type*) (p : P) [TopologicalSpace Y] [TopologicalSpace B]

/-- If the model space has an uncountable disjoint family of nonempty open sets, so has every
bouquet over a nonempty base. -/
theorem not_countableChainCondition [Nonempty B]
    (h : ¬∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ¬∀ S : Set (Set (Space B p)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := fun hX ↦ h fun S hS hd ↦ by
  have hs := surjective_project B p
  have hc := hX ((project B p ⁻¹' ·) '' S)
    (by
      rintro _ ⟨s, hsS, rfl⟩
      exact ⟨(hS s hsS).1.preimage (continuous_project B p), (hS s hsS).2.preimage hs⟩)
    (by
      rintro _ ⟨s, hsS, rfl⟩ _ ⟨t, htS, rfl⟩ hst
      exact (hd hsS htS fun h ↦ hst (congrArg _ h)).preimage _)
  exact countable_of_injective_of_countable_image hs.preimage_injective.injOn hc

/-- If the model space is not pseudocompact, no bouquet over a nonempty base is. -/
theorem not_pseudocompactSpace [Nonempty B] (h : ¬PseudocompactSpace Y) :
    ¬PseudocompactSpace (Space B p) := fun _ ↦
  h (PseudocompactSpace.of_surjective (continuous_project B p) (surjective_project B p))

end PortBouquet

namespace LiphamPort

open PortBouquet LiphamAmalgam

private theorem neBot (x : Model) : (𝓝[≠] x).NeBot := neBot_of_preconnected x

variable (B : Type) [TopologicalSpace B]

/-- The bouquet over a nonempty base `B` is metacompact exactly when `B` is. -/
theorem metacompactSpace_iff [Nonempty B] : MetacompactSpace (Over B) ↔ MetacompactSpace B :=
  PortBouquet.metacompactSpace_iff B _ ports_closed

/-- The bouquet over `B` is countably metacompact exactly when `B` is. -/
theorem countablyMetacompactSpace_iff :
    CountablyMetacompactSpace (Over B) ↔ CountablyMetacompactSpace B :=
  PortBouquet.countablyMetacompactSpace_iff B _ ports_closed

/-- The bouquet over a base that is not countably paracompact is not countably paracompact. -/
theorem not_countablyParacompactSpace (h : ¬CountablyParacompactSpace B) :
    ¬CountablyParacompactSpace (Over B) :=
  PortBouquet.not_countablyParacompactSpace B _ ports_closed h

/-- The bouquet over a base that is not countably tight is not countably tight. -/
theorem not_countablyTightSpace (h : ¬CountablyTightSpace B) : ¬CountablyTightSpace (Over B) :=
  PortBouquet.not_countablyTightSpace B _ ports_closed h

/-- The bouquet over a base that is not functionally Hausdorff is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace (h : ¬FunctionallyHausdorffSpace B) :
    ¬FunctionallyHausdorffSpace (Over B) :=
  PortBouquet.not_functionallyHausdorffSpace B _ ports_closed h

/-- The bouquet over a base that is not a Urysohn space is not a Urysohn space. -/
theorem not_t25Space (h : ¬T25Space B) : ¬T25Space (Over B) :=
  PortBouquet.not_t25Space B _ ports_closed h

/-- The bouquet over a sequential base is sequential. -/
theorem sequentialSpace [SequentialSpace B] : SequentialSpace (Over B) :=
  PortBouquet.sequentialSpace B _

/-- A nontrivial convergent sequence in the base destroys the Fréchet–Urysohn property. -/
theorem not_frechetUrysohnSpace [T1Space B] [FirstCountableTopology B] (b : B)
    [(𝓝[≠] b).NeBot] : ¬FrechetUrysohnSpace (Over B) := by
  obtain ⟨u, hu⟩ := exists_seq_tendsto (𝓝[≠] b)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hu.eventually_mem self_mem_nhdsWithin)
  exact PortBouquet.not_frechetUrysohnSpace B _ ports_closed (neBot _)
    (((tendsto_add_atTop_iff_nat N).mpr hu).mono_right nhdsWithin_le_nhds)
    fun n ↦ hN (n + N) (Nat.le_add_left N n)

/-- Every bouquet over a nonempty base is semiregular. -/
theorem semiregularSpace [Nonempty B] : SemiregularSpace (Over B) :=
  PortBouquet.semiregularSpace B _ ports_closed fun _ ↦ neBot _

/-- The bouquet over a completely normal base is completely normal. -/
theorem completelyNormalSpace [CompletelyNormalSpace B] : CompletelyNormalSpace (Over B) :=
  have : CompletelyNormalSpace (B ⊕ Other port) := inferInstance
  PortAdjunction.completelyNormalSpace ports_closed

/-- No bouquet over a nonempty base satisfies the countable chain condition. -/
theorem not_countableChainCondition [Nonempty B] :
    ¬∀ S : Set (Set (Over B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  PortBouquet.not_countableChainCondition B _ fun h ↦
    LiphamDoubled.amalgam_not_lindelofSpace (lindelofSpace_of_paracompactSpace_of_ccc h)

/-- No bouquet over a nonempty base is pseudocompact. -/
theorem not_pseudocompactSpace [Nonempty B] : ¬PseudocompactSpace (Over B) :=
  PortBouquet.not_pseudocompactSpace B _ fun _ ↦ by
    have := compactSpace_of_pseudocompact_metacompact (X := Model)
    exact LiphamDoubled.amalgam_not_lindelofSpace inferInstance

/-- No bouquet over a nonempty base is strongly connected. -/
theorem not_stronglyConnectedSpace [Nonempty B] : ¬StronglyConnectedSpace (Over B) :=
  PortBouquet.not_stronglyConnectedSpace B _
    not_stronglyConnectedSpace_of_functionallyHausdorffSpace

/-- No bouquet over a nonempty base is sequentially discrete. -/
theorem not_sequentiallyDiscreteSpace [Nonempty B] : ¬SequentiallyDiscreteSpace (Over B) :=
  have := neBot port.val
  PortBouquet.notSD B _ (not_sequentiallyDiscreteSpace_of_neBot port.val)

omit [TopologicalSpace B] in
/-- The bouquet over a nonempty base `B` has `max #B 𝔠` points. -/
theorem cardinality [Nonempty B] : #(Over B) = max #B 𝔠 :=
  PortBouquet.size B _ MetricZFC.cardinality_amalgam

omit [TopologicalSpace B] in
/-- The bouquet over a nonempty base of cardinality at most `𝔠` has cardinality `𝔠`. -/
theorem cardinality_eq [Nonempty B] (h : #B ≤ 𝔠) : #(Over B) = 𝔠 := by
  rw [cardinality, max_eq_right h]

end LiphamPort

namespace LiphamUniformPort

open PortBouquet MetricBridge LiphamBouquet

variable (B : Type) [TopologicalSpace B]

/-- The bouquet over a base that is not metacompact is not metacompact. -/
theorem not_metacompactSpace (h : ¬MetacompactSpace B) : ¬MetacompactSpace (Over B) := fun _ ↦
  h (isClosedEmbedding_base B (port uFrame) uFrame.closed).metacompactSpace

/-- The bouquet over a base that is not countably tight is not countably tight. -/
theorem not_countablyTightSpace (h : ¬CountablyTightSpace B) : ¬CountablyTightSpace (Over B) :=
  PortBouquet.not_countablyTightSpace B _ uFrame.closed h

/-- No bouquet over a nonempty base is sequentially discrete. -/
theorem not_sequentiallyDiscreteSpace [Nonempty B] : ¬SequentiallyDiscreteSpace (Over B) :=
  PortBouquet.notSD B _ not_sequentiallyDiscrete_model

/-- No bouquet over a nonempty base satisfies the countable chain condition. -/
theorem not_countableChainCondition [Nonempty B] :
    ¬∀ S : Set (Set (Over B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  PortBouquet.not_countableChainCondition B _ fun h ↦
    MetricBridge.notLindelof (A := SequentialBridge.I) (lindelofSpace_of_paracompactSpace_of_ccc h)

/-- Every bouquet over a nonempty base is meagre. -/
theorem isMeagre [Nonempty B] : IsMeagre (univ : Set (Over B)) :=
  PortBouquet.meagre B _ MetricBridge.meagre

omit [TopologicalSpace B] in
/-- The base is contained in the bouquet, so a large base gives a large bouquet. -/
theorem not_cardinality_le {κ : Cardinal} (h : ¬#B ≤ κ) : ¬#(Over B) ≤ κ := fun hX ↦
  h ((mk_le_of_injective (PortBouquet.injective_base B (port uFrame))).trans hX)

end LiphamUniformPort

namespace AmalgamBouquetValues

instance : Nonempty OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew := by
  rw [← mk_ne_zero_iff, OpenProblemSpacesMainClosures.deletedRatNiemytzkiCorkscrew_cardinality_c]
  exact continuum_ne_zero

instance : Nonempty Pol.Space := LiphamPol.nonempty

instance : Nonempty ArensSquare := by
  by_contra h
  rw [not_nonempty_iff] at h
  exact ArensSquare.not_t25Space inferInstance

/-- Arens's square is metacompact, being countable and T₁. -/
theorem arens_metacompactSpace : MetacompactSpace ArensSquare :=
  metacompactSpace_of_countable_of_t1Space

/-- The deleted rational corkscrew is not metacompact: it is separable, regular and has a closed
discrete subset of size `𝔠`. -/
theorem ratCorkscrew_not_metacompactSpace :
    ¬MetacompactSpace OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew := fun _ ↦
  have : LindelofSpace OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew :=
    lindelofSpace_of_separableSpace_of_metacompactSpace
  not_normalSpace_of_exists_closed_discrete_continuum_le
    OpenProblemSpacesMainClosures.deletedRatNiemytzkiCorkscrew_closedDiscreteContinuum inferInstance

/-- Pol's space is not metacompact. -/
theorem pol_not_metacompactSpace : ¬MetacompactSpace Pol.Space := fun _ ↦
  Pol.not_meta meta_of_metacompact

/-- The space of countable ordinals is not metacompact. -/
theorem omegaOne_not_metacompactSpace : ¬MetacompactSpace OmegaOne := fun _ ↦
  OmegaOne.not_compactSpace compactSpace_of_metacompactSpace_of_countablyCompactSpace

/-- The Mrówka space of a maximal almost disjoint family is not metacompact. -/
theorem psi_not_metacompactSpace : ¬MetacompactSpace MADPsiSpace := fun _ ↦
  have : CompactSpace MADPsiSpace := compactSpace_of_pseudocompact_metacompact
  MADPsiSpace.not_countablyCompactSpace inferInstance

/-- Arens's square is not functionally Hausdorff. -/
theorem arens_not_functionallyHausdorffSpace : ¬FunctionallyHausdorffSpace ArensSquare := fun _ ↦
  ArensSquare.not_t25Space inferInstance

/-- Arens's square is not countably paracompact. -/
theorem arens_not_countablyParacompactSpace : ¬CountablyParacompactSpace ArensSquare := fun _ ↦
  have : RegularSpace ArensSquare :=
    regularSpace_of_r1Space_of_firstCountableTopology_of_countablyParacompactSpace
  ArensSquare.not_t25Space inferInstance

/-- Arens's square has a point which is not isolated. -/
theorem arens_exists_neBot : ∃ x : ArensSquare, (𝓝[≠] x).NeBot := by
  by_contra! h
  have : DiscreteTopology ArensSquare := discreteTopology_iff_isOpen_singleton.mpr fun x ↦
    isOpen_singleton_iff_punctured_nhds x |>.mpr (h x)
  exact ArensSquare.not_t25Space inferInstance

/-- The space of countable ordinals has a point which is not isolated. -/
theorem omegaOne_exists_neBot : ∃ x : OmegaOne, (𝓝[≠] x).NeBot := by
  by_contra! h
  have : DiscreteTopology OmegaOne := discreteTopology_iff_isOpen_singleton.mpr fun x ↦
    isOpen_singleton_iff_punctured_nhds x |>.mpr (h x)
  let := metrizableSpaceMetric OmegaOne
  exact omegaOne_not_metacompactSpace inferInstance

/-- The port bouquet of the amalgam over the countable ordinals is not Fréchet–Urysohn. -/
theorem portOmegaOne_not_frechetUrysohnSpace :
    ¬FrechetUrysohnSpace LiphamPort.PortOmegaOne := by
  obtain ⟨x, _⟩ := omegaOne_exists_neBot
  exact LiphamPort.not_frechetUrysohnSpace _ x

/-- The port bouquet of the amalgam over Arens's square is not Fréchet–Urysohn. -/
theorem portArens_not_frechetUrysohnSpace : ¬FrechetUrysohnSpace LiphamPort.PortArens := by
  obtain ⟨x, _⟩ := arens_exists_neBot
  exact LiphamPort.not_frechetUrysohnSpace _ x

/-- The port bouquet of the amalgam over the countable ordinals is countably paracompact. -/
theorem portOmegaOne_countablyParacompactSpace :
    CountablyParacompactSpace LiphamPort.PortOmegaOne :=
  have : CountablyMetacompactSpace LiphamPort.PortOmegaOne :=
    (LiphamPort.countablyMetacompactSpace_iff _).mpr inferInstance
  have := LiphamPort.PortOmegaOne.normalSpace
  countablyParacompactSpace_of_normal_countablyMetacompact

/-- The deleted Tychonoff plank contains the one-point compactification of the countable
ordinals, so it is not countably tight. -/
theorem plank_not_countablyTightSpace : ¬CountablyTightSpace DeletedTychonoffPlank := by
  let f : OnePoint OmegaOne → DeletedTychonoffPlank := fun x ↦ DeletedTychonoffPlank.mkNat x 0
  have hf : IsInducing f := by
    refine IsInducing.of_comp (g := fun x ↦ x.val.1) ?_ (by fun_prop) ?_
    · exact Continuous.subtype_mk (by fun_prop) _
    · exact IsInducing.id
  exact TailCleanupMainClosures.not_countablyTightSpace_of_isInducing hf
    TailCleanupMainClosures.not_countablyTightSpace_onePoint_omegaOne

end AmalgamBouquetValues

end TopologyByExample
