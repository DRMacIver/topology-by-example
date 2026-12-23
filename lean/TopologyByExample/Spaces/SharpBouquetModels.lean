/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SharpBouquetLaws
public import TopologyByExample.Theorems.SharpBouquetBases
public import TopologyByExample.Spaces.MetricAmalgamSize

/-!
# Product-collar bouquets of the metric bridge trees and of the complete metric amalgam

The laws for product-collar bouquets, applied to the plain metric bridge trees and to the complete
metric amalgam.

## Main results

* `TopologyByExample.MetricBridge.plain_functionallyHausdorffSpace_iff`,
  `TopologyByExample.MetricBridge.plain_semiregularSpace`,
  `TopologyByExample.MetricBridge.plain_sigmaLocallyFiniteBase_iff`,
  `TopologyByExample.MetricBridge.plain_not_stronglyConnectedSpace`.
* `TopologyByExample.LiphamAmalgam.metacompactSpace_iff` and its companions for the amalgam.
* `TopologyByExample.LiphamAmalgam.cardinality`: the bouquet over `B` has `max #B 𝔠` points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

/-- A Tychonoff space with more than one point has a nonconstant real function. -/
theorem not_stronglyConnectedSpace_of_functionallyHausdorffSpace {X : Type*} [TopologicalSpace X]
    [FunctionallyHausdorffSpace X] [Nontrivial X] : ¬StronglyConnectedSpace X := fun h ↦ by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp ‹_› x y hxy
  exact hf (h.apply_eq_apply f x y)

/-- A connected T₁ space with more than one point has no isolated point. -/
theorem neBot_of_preconnected {X : Type*} [TopologicalSpace X] [T1Space X]
    [PreconnectedSpace X] [Nontrivial X] (x : X) : (𝓝[≠] x).NeBot := by
  refine ⟨fun h ↦ ?_⟩
  have ho : IsOpen ({x} : Set X) := isOpen_singleton_iff_punctured_nhds x |>.mpr h
  exact not_isOpen_singleton_of_preconnectedSpace x ho

namespace MetricBridge

open FanBridgeTree BiconnectedBridge FanTests PrunedFan LiphamBouquet SharpBouquet

variable {A : Type} [FanTests.System A] [Infinite A] (B : Type*) [TopologicalSpace B]

private theorem nontrivial_model : Nontrivial (MetricBridge.Space A) :=
  ⟨⟨_, _, fun h ↦ (secondPort (ports (A := A))).ne (Subtype.ext h)⟩⟩

/-- A plain bridge bouquet is functionally Hausdorff exactly when its base is. -/
theorem plain_functionallyHausdorffSpace_iff :
    FunctionallyHausdorffSpace (PlainOver (A := A) false B) ↔ FunctionallyHausdorffSpace B :=
  SharpBouquet.functionallyHausdorffSpace_iff B _ _ (ports (A := A)).closed

/-- A plain bridge bouquet over a base that is not a Urysohn space is not one either. -/
theorem plain_not_t25Space (h : ¬T25Space B) : ¬T25Space (PlainOver (A := A) false B) :=
  SharpBouquet.not_t25Space B _ _ (ports (A := A)).closed false h

/-- Every plain bridge bouquet is semiregular. -/
theorem plain_semiregularSpace [Scale A] : SemiregularSpace (PlainOver (A := A) false B) :=
  have := nontrivial_model (A := A)
  SharpBouquet.semiregularSpace B _ _ (ports (A := A)).closed (neBot_of_preconnected _)

/-- A plain bridge bouquet has a σ-locally finite base exactly when its base space has one. -/
theorem plain_sigmaLocallyFiniteBase_iff :
    SigmaLocallyFiniteBase (PlainOver (A := A) false B) ↔ SigmaLocallyFiniteBase B :=
  SharpBouquet.sigmaLocallyFiniteBase_iff B _ _ (ports (A := A)).closed

/-- No plain bridge bouquet over a nonempty base is strongly connected. -/
theorem plain_not_stronglyConnectedSpace [Nonempty B] :
    ¬StronglyConnectedSpace (PlainOver (A := A) false B) :=
  have := nontrivial_model (A := A)
  SharpBouquet.not_stronglyConnectedSpace B _ _ false
    not_stronglyConnectedSpace_of_functionallyHausdorffSpace

/-- Every plain bridge bouquet over a nonempty base is meagre. -/
theorem plain_isMeagre [Scale A] [Nonempty B] :
    IsMeagre (univ : Set (PlainOver (A := A) false B)) :=
  SharpBouquet.meagre B _ _ false MetricBridge.meagre

omit [TopologicalSpace B] in
/-- The bouquet of the countable metric bridge tree over a base of cardinality at most `𝔠` has
cardinality `𝔠`. -/
theorem countable_cardinality [Nonempty B] (h : #B ≤ 𝔠) : #(SharpCountablePlain B) = 𝔠 := by
  rw [SharpBouquet.size B _ _ false size_nat, max_eq_right h]

omit [TopologicalSpace B] in
/-- The bouquet of the uniform metric bridge tree over a base of cardinality at most `𝔠` has
cardinality at most `2 ^ 𝔠`. -/
theorem uniform_cardinality_le [Nonempty B] (h : #B ≤ 𝔠) :
    #(SharpUniformPlain B) ≤ 2 ^ 𝔠 :=
  (SharpBouquet.size_le_two_pow_c B _ _ false size_uniform).2.1 (h.trans (cantor 𝔠).le)

end MetricBridge

namespace LiphamAmalgam

variable (B : Type*) [TopologicalSpace B]

private theorem not_ccc_model : ¬∀ S : Set (Set Model), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := fun h ↦
  LiphamDoubled.amalgam_not_lindelofSpace (lindelofSpace_of_paracompactSpace_of_ccc h)

private theorem not_pseudocompact_model : ¬PseudocompactSpace Model := fun _ ↦ by
  have := compactSpace_of_pseudocompact_metacompact (X := Model)
  exact LiphamDoubled.amalgam_not_lindelofSpace inferInstance

/-- The bouquet over `B` is metacompact exactly when `B` is. -/
theorem metacompactSpace_iff : MetacompactSpace (Over B) ↔ MetacompactSpace B :=
  SharpBouquet.metacompactSpace_iff B _ _ false ports_closed

/-- The bouquet over `B` is countably metacompact exactly when `B` is. -/
theorem countablyMetacompactSpace_iff :
    CountablyMetacompactSpace (Over B) ↔ CountablyMetacompactSpace B :=
  SharpBouquet.countablyMetacompactSpace_iff B _ _ false ports_closed

/-- The bouquet over `B` is countably paracompact exactly when `B` is. -/
theorem countablyParacompactSpace_iff :
    CountablyParacompactSpace (Over B) ↔ CountablyParacompactSpace B :=
  SharpBouquet.countablyParacompactSpace_iff B _ _ false ports_closed

/-- The bouquet over `B` is functionally Hausdorff exactly when `B` is. -/
theorem functionallyHausdorffSpace_iff :
    FunctionallyHausdorffSpace (Over B) ↔ FunctionallyHausdorffSpace B :=
  SharpBouquet.functionallyHausdorffSpace_iff B _ _ ports_closed

/-- The bouquet over a base that is not a Urysohn space is not one either. -/
theorem not_t25Space (h : ¬T25Space B) : ¬T25Space (Over B) :=
  SharpBouquet.not_t25Space B _ _ ports_closed false h

/-- Every bouquet of copies of the amalgam is semiregular. -/
theorem semiregularSpace : SemiregularSpace (Over B) :=
  SharpBouquet.semiregularSpace B _ _ ports_closed (neBot_of_preconnected _)

/-- The bouquet over `B` has a σ-locally finite base exactly when `B` has one. -/
theorem sigmaLocallyFiniteBase_iff :
    SigmaLocallyFiniteBase (Over B) ↔ SigmaLocallyFiniteBase B :=
  SharpBouquet.sigmaLocallyFiniteBase_iff B _ _ ports_closed

/-- No bouquet over a nonempty base is strongly connected. -/
theorem not_stronglyConnectedSpace [Nonempty B] : ¬StronglyConnectedSpace (Over B) :=
  SharpBouquet.not_stronglyConnectedSpace B _ _ false
    not_stronglyConnectedSpace_of_functionallyHausdorffSpace

/-- No bouquet over a nonempty base is pseudocompact. -/
theorem not_pseudocompactSpace [Nonempty B] : ¬PseudocompactSpace (Over B) :=
  SharpBouquet.not_pseudocompactSpace B _ _ false not_pseudocompact_model

/-- No bouquet over a nonempty base satisfies the countable chain condition. -/
theorem not_countableChainCondition [Nonempty B] :
    ¬∀ S : Set (Set (Over B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  SharpBouquet.not_countableChainCondition B _ _ false not_ccc_model

omit [TopologicalSpace B] in
/-- The bouquet over a nonempty base `B` has `max #B 𝔠` points. -/
theorem cardinality [Nonempty B] : #(Over B) = max #B 𝔠 :=
  SharpBouquet.size B _ _ false MetricZFC.cardinality_amalgam

omit [TopologicalSpace B] in
/-- The bouquet over a base of cardinality at most `𝔠` has cardinality `𝔠`. -/
theorem cardinality_eq [Nonempty B] (h : #B ≤ 𝔠) : #(Over B) = 𝔠 := by
  rw [cardinality, max_eq_right h]

end LiphamAmalgam

end TopologyByExample
