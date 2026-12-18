/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.LiphamConeBlowUp
public import TopologyByExample.Wip.LiphamGluedWitnesses
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.TinyBundle024
public import TopologyByExample.Theorems.TinyBundle043
public import TopologyByExample.Theorems.SparseTwin007
import Mathlib.Tactic.TypeStar

/-!
# Cone blow-ups of the planar Lipham space

The cone blow-up `ConeBlowUp Planar planarPoint D` of the planar Lipham space at a point outside
its countable core, for separable totally disconnected fibres `D`. The base satisfies the
hypotheses of the generic file: removing `planarPoint` and any other point leaves a preconnected
set, because the planar space is widely connected.

## Main results

* `LiphamCone.planar_isPreconnected_compl_pair`, `LiphamCone.planar_infinite`: the hypotheses on the
  base.
* `LiphamCone.SorgenfreyCone`: the blow-up with fibre the Sorgenfrey line, row
  `111111100011?100000`.
* `LiphamCone.SorgenfreyPlaneCone`: the blow-up with fibre the Sorgenfrey plane, row
  `111001100000?100000`.
* `LiphamCone.AmalgamRatCone`: the blow-up of the complete metric amalgam at a non-core point with
  fibre the rationals, row `1111110010011100001`.
* `LiphamCone.not_isCountablyGenerated_nhds_pi`: an uncountable power of `ℕ` is first countable at
  no point.
* `LiphamCone.NatPowerCone`: the blow-up of the planar space with fibre `ℕ ^ 𝔠`, realised as
  `(ℕ → Bool) → ℕ`, row `111000100000?100000`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace LiphamCone

open MetricZFC LiphamDoubled SorgenfreyLine

/-! ### The base -/

theorem planar_isPreconnected_compl_singleton :
    IsPreconnected ({planarPoint}ᶜ : Set Planar) :=
  WidelyConnectedSpace.isPreconnected_puncture planarPoint

/-- Removing `planarPoint` and any other point from the planar Lipham space leaves a preconnected
set. -/
theorem planar_isPreconnected_compl_pair (q : Planar) :
    IsPreconnected ({planarPoint, q}ᶜ : Set Planar) := by
  by_cases hq : q = planarPoint
  · subst hq
    simpa using planar_isPreconnected_compl_singleton
  · have := MillerBiconnectedSet.widelyConnectedSpace_compl_singleton (planarPoint : Planar)
    have h := (WidelyConnectedSpace.isPreconnected_puncture
      (⟨q, hq⟩ : ({planarPoint}ᶜ : Set Planar))).image _ continuous_subtypeVal.continuousOn
    convert h using 1
    ext x
    constructor
    · intro hx
      simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or] at hx
      exact ⟨⟨x, hx.1⟩, fun h ↦ hx.2 (congrArg Subtype.val h), rfl⟩
    · rintro ⟨y, hy, rfl⟩
      simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or]
      exact ⟨y.property, fun h ↦ hy (Subtype.ext h)⟩

theorem planar_infinite : Infinite Planar := by
  by_contra h
  rw [not_infinite_iff_finite] at h
  exact not_subsingleton Planar
    ⟨fun a b ↦ isPreconnected_univ.subsingleton (mem_univ a) (mem_univ b)⟩

attribute [local instance] planar_infinite

/-! ### Fibres -/

theorem sorgenfreyLine_regularSpace : RegularSpace ℝₗ := inferInstance

theorem sorgenfreyLine_perfectlyNormalSpace : PerfectlyNormalSpace ℝₗ :=
  perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

theorem sorgenfreyLine_not_metrizableSpace : ¬MetrizableSpace ℝₗ := fun _ ↦
  SorgenfreyLine.not_secondCountableTopology inferInstance

/-- No open neighbourhood of a point of the Sorgenfrey plane is metrizable: its horizontal slice
would be a metrizable open neighbourhood in the Sorgenfrey line. -/
theorem sorgenfreyPlane_not_metrizableSpace_of_mem {b : ℝₗ × ℝₗ} {V : Set (ℝₗ × ℝₗ)}
    (hV : IsOpen V) (hb : b ∈ V) : ¬MetrizableSpace V := by
  intro _
  let W : Set ℝₗ := (fun s ↦ (s, b.2)) ⁻¹' V
  have hW : IsOpen W := hV.preimage (continuous_id.prodMk continuous_const)
  refine LiphamSharp.sorgenfreyLine_not_metrizableSpace_of_mem hW (b := b.1) hb ?_
  let φ : W → V := fun s ↦ ⟨(s.val, b.2), s.property⟩
  have hφ : IsEmbedding φ :=
    (IsEmbedding.of_comp_iff IsEmbedding.subtypeVal).mp
      ((isEmbedding_prodMkLeft b.2).comp IsEmbedding.subtypeVal)
  exact hφ.metrizableSpace

theorem sorgenfreyPlane_not_lindelofSpace : ¬LindelofSpace (ℝₗ × ℝₗ) := fun _ ↦
  SorgenfreyLine.not_normalSpace_prod inferInstance

theorem sorgenfreyPlane_not_paracompactSpace : ¬ParacompactSpace (ℝₗ × ℝₗ) := fun _ ↦
  SorgenfreyLine.not_normalSpace_prod inferInstance

theorem sorgenfreyPlane_not_secondCountableTopology : ¬SecondCountableTopology (ℝₗ × ℝₗ) :=
  fun _ ↦ sorgenfreyPlane_not_lindelofSpace inferInstance

/-! ### The complete metric amalgam with the rationals as fibre -/

theorem amalgam_isPreconnected_compl_singleton :
    IsPreconnected ({amalgamPoint}ᶜ : Set MetricZFC.Amalgam) :=
  (MetricZFC.Complete.isConnected_compl_finite _ _ (finite_singleton _)).isPreconnected

theorem amalgam_isPreconnected_compl_pair (q : MetricZFC.Amalgam) :
    IsPreconnected ({amalgamPoint, q}ᶜ : Set MetricZFC.Amalgam) :=
  (MetricZFC.Complete.isConnected_compl_finite _ _ ((finite_singleton q).insert _)).isPreconnected

theorem amalgam_infinite : Infinite MetricZFC.Amalgam := by
  by_contra h
  rw [not_infinite_iff_finite] at h
  exact not_subsingleton MetricZFC.Amalgam
    ⟨fun a b ↦ isPreconnected_univ.subsingleton (mem_univ a) (mem_univ b)⟩

attribute [local instance] amalgam_infinite

instance amalgam_nhdsNE_neBot : (𝓝[≠] (amalgamPoint : MetricZFC.Amalgam)).NeBot :=
  neBot_of_not_isOpen (not_isOpen_singleton_of_preconnectedSpace _)

/-- No open set of the rationals containing a given point is completely metrizable. -/
theorem rat_not_isCompletelyMetrizableSpace_of_isOpen {V : Set ℚ} (hV : IsOpen V) {q : ℚ}
    (hq : q ∈ V) : ¬IsCompletelyMetrizableSpace V := by
  intro _
  have : Nonempty V := ⟨⟨q, hq⟩⟩
  obtain ⟨x, hx⟩ := nonempty_interior_of_iUnion_of_closed (f := fun x : V ↦ ({x} : Set V))
    (fun _ ↦ isClosed_singleton) (iUnion_of_singleton V)
  have hxo : IsOpen ({x} : Set V) := hx.subset_singleton_iff.1 interior_subset ▸ isOpen_interior
  have hxo' : IsOpen ({(x : ℚ)} : Set ℚ) := by simpa using hV.isOpenMap_subtypeVal _ hxo
  have : (𝓝[≠] (x : ℚ)).NeBot :=
    (inferInstance : (𝓝[>] (x : ℚ)).NeBot).mono
      (nhdsWithin_mono _ fun z (hz : (x : ℚ) < z) ↦ hz.ne')
  exact not_isOpen_singleton (x : ℚ) hxo'

theorem rat_not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace ℚ := fun _ ↦
  rat_not_isCompletelyMetrizableSpace_of_isOpen isOpen_univ (mem_univ 0)
    isClosed_univ.isClosedEmbedding_subtypeVal.IsCompletelyMetrizableSpace

/-- The cone blow-up of the complete metric amalgam at `amalgamPoint` with fibre the
rationals. -/
abbrev AmalgamRatCone := ConeBlowUp MetricZFC.Amalgam amalgamPoint ℚ

namespace AmalgamRatCone

theorem nontrivial : Nontrivial AmalgamRatCone := inferInstance

theorem t1Space : T1Space AmalgamRatCone := inferInstance

theorem biconnectedSpace : BiconnectedSpace AmalgamRatCone :=
  ConeBlowUp.biconnectedSpace amalgam_isPreconnected_compl_singleton amalgamPoint_notMem
    amalgam_coreIntersection

theorem not_hasDispersionPoint : ¬HasDispersionPoint AmalgamRatCone :=
  ConeBlowUp.not_hasDispersionPoint amalgam_isPreconnected_compl_pair

theorem metrizableSpace : MetrizableSpace AmalgamRatCone := ConeBlowUp.metrizableSpace

theorem t2Space : T2Space AmalgamRatCone := inferInstance

theorem regularSpace : RegularSpace AmalgamRatCone :=
  have := metrizableSpace
  inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace AmalgamRatCone :=
  have := metrizableSpace
  inferInstance

theorem normalSpace : NormalSpace AmalgamRatCone :=
  have := metrizableSpace
  inferInstance

theorem perfectlyNormalSpace : PerfectlyNormalSpace AmalgamRatCone :=
  have := metrizableSpace
  inferInstance

theorem firstCountableTopology : FirstCountableTopology AmalgamRatCone :=
  ConeBlowUp.firstCountableTopology

theorem not_separableSpace : ¬SeparableSpace AmalgamRatCone :=
  ConeBlowUp.not_separableSpace_of_not_base MetricZFC.amalgam_not_separable

theorem not_secondCountableTopology : ¬SecondCountableTopology AmalgamRatCone := fun _ ↦
  not_separableSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace AmalgamRatCone :=
  ConeBlowUp.not_isCompletelyMetrizableSpace_of_not rat_not_isCompletelyMetrizableSpace

theorem not_lindelofSpace : ¬LindelofSpace AmalgamRatCone :=
  ConeBlowUp.not_lindelofSpace_of_not_base amalgam_not_lindelofSpace

theorem paracompactSpace : ParacompactSpace AmalgamRatCone := by
  have := metrizableSpace
  let := metrizableSpaceMetric AmalgamRatCone
  infer_instance

theorem baireSpace : BaireSpace AmalgamRatCone := ConeBlowUp.baireSpace

theorem hasCountableDispersionSet : HasCountableDispersionSet AmalgamRatCone :=
  ConeBlowUp.hasCountableDispersionSet amalgamCore_countable amalgamPoint_notMem
    amalgam_coreIntersection

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace AmalgamRatCone :=
  ConeBlowUp.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace AmalgamRatCone := ConeBlowUp.not_compactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace AmalgamRatCone :=
  have := biconnectedSpace
  ConeBlowUp.not_locallyConnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace AmalgamRatCone :=
  ConeBlowUp.not_homogeneousSpace_of_isCompletelyMetrizableSpace (d := (0 : ℚ)) fun _ hV h0 ↦
    rat_not_isCompletelyMetrizableSpace_of_isOpen hV h0

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace AmalgamRatCone :=
  not_separable_countableDenseHomogeneous not_separableSpace

end AmalgamRatCone

/-! ### An uncountable power of the naturals as fibre -/

theorem not_countable_nat_bool : ¬Countable (ℕ → Bool) := fun h ↦ by
  classical
  obtain ⟨f, hf⟩ := h.exists_injective_nat
  refine Function.cantor_injective (fun s : Set ℕ ↦ f fun n ↦ decide (n ∈ s)) fun s t hst ↦ ?_
  ext n
  simpa using congrFun (hf hst) n

/-- An uncountable power of `ℕ` is first countable at no point: countably many basic cylinders
restrict only countably many coordinates. -/
theorem not_isCountablyGenerated_nhds_pi {ι : Type*} (hι : ¬Countable ι) (x : ι → ℕ) :
    ¬(𝓝 x).IsCountablyGenerated := by
  classical
  intro _
  obtain ⟨B, hB⟩ := (𝓝 x).exists_antitone_basis
  have hmem : ∀ n, ∃ I : Set ι, I.Finite ∧ ∃ U : ι → Set ℕ, (∀ i, U i ∈ 𝓝 (x i)) ∧
      I.pi U ⊆ B n := fun n ↦ by
    have := hB.mem n
    rwa [nhds_pi, Filter.mem_pi] at this
  choose I hI U hU hIU using hmem
  obtain ⟨j, hj⟩ : ∃ j, j ∉ ⋃ n, I n := by
    by_contra! h
    exact hι (countable_univ_iff.mp
      ((countable_iUnion fun n ↦ (hI n).countable).mono fun j _ ↦ h j))
  have hS : (fun y : ι → ℕ ↦ y j) ⁻¹' {x j} ∈ 𝓝 x :=
    ((isOpen_discrete _).preimage (continuous_apply j)).mem_nhds rfl
  obtain ⟨n, hn⟩ := hB.mem_iff.1 hS
  have hy : Function.update x j (x j + 1) ∈ (I n).pi (U n) := fun i hi ↦ by
    have hij : i ≠ j := fun h ↦ hj (mem_iUnion.2 ⟨n, h ▸ hi⟩)
    rw [Function.update_of_ne hij]
    exact mem_of_mem_nhds (hU n i)
  have := hn (hIU n hy)
  simp at this

theorem natPower_not_metrizableSpace_of_mem {ι : Type*} (hι : ¬Countable ι) {V : Set (ι → ℕ)}
    (hV : IsOpen V) {x : ι → ℕ} (hx : x ∈ V) : ¬MetrizableSpace V := fun _ ↦ by
  let := metrizableSpaceMetric V
  apply not_isCountablyGenerated_nhds_pi hι x
  rw [← hV.isOpenEmbedding_subtypeVal.map_nhds_eq ⟨x, hx⟩]
  infer_instance

theorem natPower_not_firstCountableTopology {ι : Type*} (hι : ¬Countable ι) :
    ¬FirstCountableTopology (ι → ℕ) := fun _ ↦
  not_isCountablyGenerated_nhds_pi hι (fun _ ↦ 0) inferInstance

instance natPower_separableSpace : SeparableSpace ((ℕ → Bool) → ℕ) :=
  OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective id Function.injective_id

/-- The cone blow-up of the planar Lipham space at `planarPoint` with fibre `ℕ ^ 𝔠`. -/
abbrev NatPowerCone := ConeBlowUp Planar planarPoint ((ℕ → Bool) → ℕ)

namespace NatPowerCone

theorem nontrivial : Nontrivial NatPowerCone := inferInstance

theorem t1Space : T1Space NatPowerCone := inferInstance

theorem biconnectedSpace : BiconnectedSpace NatPowerCone :=
  ConeBlowUp.biconnectedSpace planar_isPreconnected_compl_singleton planarPoint_notMem
    planar_coreIntersection

theorem not_hasDispersionPoint : ¬HasDispersionPoint NatPowerCone :=
  ConeBlowUp.not_hasDispersionPoint planar_isPreconnected_compl_pair

theorem t2Space : T2Space NatPowerCone := inferInstance

theorem regularSpace : RegularSpace NatPowerCone := inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace NatPowerCone := inferInstance

theorem not_normalSpace : ¬NormalSpace NatPowerCone :=
  ConeBlowUp.not_normalSpace_of_not (StoneProduct.not_normalSpace not_countable_nat_bool)

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace NatPowerCone := fun _ ↦
  not_normalSpace inferInstance

theorem not_firstCountableTopology : ¬FirstCountableTopology NatPowerCone :=
  ConeBlowUp.not_firstCountableTopology_of_not
    (natPower_not_firstCountableTopology not_countable_nat_bool)

theorem separableSpace : SeparableSpace NatPowerCone := ConeBlowUp.separableSpace

theorem not_secondCountableTopology : ¬SecondCountableTopology NatPowerCone := fun _ ↦
  not_firstCountableTopology inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace NatPowerCone := fun _ ↦
  not_normalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace NatPowerCone :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace NatPowerCone := fun _ ↦
  not_normalSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace NatPowerCone := fun _ ↦
  not_normalSpace inferInstance

theorem hasCountableDispersionSet : HasCountableDispersionSet NatPowerCone :=
  ConeBlowUp.hasCountableDispersionSet planarCore_countable planarPoint_notMem
    planar_coreIntersection

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace NatPowerCone :=
  ConeBlowUp.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace NatPowerCone := ConeBlowUp.not_compactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace NatPowerCone :=
  have := biconnectedSpace
  ConeBlowUp.not_locallyConnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace NatPowerCone :=
  ConeBlowUp.not_homogeneousSpace (d := fun _ ↦ 0) fun _ hV h0 ↦
    natPower_not_metrizableSpace_of_mem not_countable_nat_bool hV h0

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace NatPowerCone :=
  ConeBlowUp.not_countableDenseHomogeneousSpace (d := fun _ ↦ 0) fun _ hV h0 ↦
    natPower_not_metrizableSpace_of_mem not_countable_nat_bool hV h0

end NatPowerCone

end LiphamCone

open LiphamCone MetricZFC LiphamDoubled SorgenfreyLine

attribute [local instance] planar_infinite

/-! ### The Sorgenfrey line as fibre -/

/-- The cone blow-up of the planar Lipham space at `planarPoint` with fibre the Sorgenfrey
line. -/
abbrev SorgenfreyCone := ConeBlowUp Planar planarPoint ℝₗ

namespace SorgenfreyCone

attribute [local instance] sorgenfreyLine_perfectlyNormalSpace

instance : Nontrivial ℝₗ := toReal.injective.nontrivial

theorem nontrivial : Nontrivial SorgenfreyCone := inferInstance

theorem t1Space : T1Space SorgenfreyCone := inferInstance

theorem biconnectedSpace : BiconnectedSpace SorgenfreyCone :=
  ConeBlowUp.biconnectedSpace planar_isPreconnected_compl_singleton planarPoint_notMem
    planar_coreIntersection

theorem not_hasDispersionPoint : ¬HasDispersionPoint SorgenfreyCone :=
  ConeBlowUp.not_hasDispersionPoint planar_isPreconnected_compl_pair

theorem t2Space : T2Space SorgenfreyCone := inferInstance

theorem regularSpace : RegularSpace SorgenfreyCone := inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace SorgenfreyCone := inferInstance

theorem normalSpace : NormalSpace SorgenfreyCone := inferInstance

theorem perfectlyNormalSpace : PerfectlyNormalSpace SorgenfreyCone := inferInstance

theorem firstCountableTopology : FirstCountableTopology SorgenfreyCone :=
  ConeBlowUp.firstCountableTopology

theorem separableSpace : SeparableSpace SorgenfreyCone := ConeBlowUp.separableSpace

theorem not_secondCountableTopology : ¬SecondCountableTopology SorgenfreyCone :=
  ConeBlowUp.not_secondCountableTopology_of_not SorgenfreyLine.not_secondCountableTopology

theorem not_metrizableSpace : ¬MetrizableSpace SorgenfreyCone :=
  ConeBlowUp.not_metrizableSpace_of_not sorgenfreyLine_not_metrizableSpace

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace SorgenfreyCone :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem lindelofSpace : LindelofSpace SorgenfreyCone := ConeBlowUp.lindelofSpace

theorem paracompactSpace : ParacompactSpace SorgenfreyCone :=
  have := lindelofSpace
  inferInstance

theorem hasCountableDispersionSet : HasCountableDispersionSet SorgenfreyCone :=
  ConeBlowUp.hasCountableDispersionSet planarCore_countable planarPoint_notMem
    planar_coreIntersection

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace SorgenfreyCone :=
  ConeBlowUp.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace SorgenfreyCone := ConeBlowUp.not_compactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace SorgenfreyCone :=
  have := biconnectedSpace
  ConeBlowUp.not_locallyConnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace SorgenfreyCone :=
  ConeBlowUp.not_homogeneousSpace (d := (0 : ℝₗ)) fun _ hV h0 ↦
    LiphamSharp.sorgenfreyLine_not_metrizableSpace_of_mem hV h0

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace SorgenfreyCone :=
  ConeBlowUp.not_countableDenseHomogeneousSpace (d := (0 : ℝₗ)) fun _ hV h0 ↦
    LiphamSharp.sorgenfreyLine_not_metrizableSpace_of_mem hV h0

end SorgenfreyCone

/-! ### The Sorgenfrey plane as fibre -/

/-- The cone blow-up of the planar Lipham space at `planarPoint` with fibre the Sorgenfrey
plane. -/
abbrev SorgenfreyPlaneCone := ConeBlowUp Planar planarPoint (ℝₗ × ℝₗ)

namespace SorgenfreyPlaneCone

instance : Nontrivial ℝₗ := toReal.injective.nontrivial

theorem nontrivial : Nontrivial SorgenfreyPlaneCone := inferInstance

theorem t1Space : T1Space SorgenfreyPlaneCone := inferInstance

theorem biconnectedSpace : BiconnectedSpace SorgenfreyPlaneCone :=
  ConeBlowUp.biconnectedSpace planar_isPreconnected_compl_singleton planarPoint_notMem
    planar_coreIntersection

theorem not_hasDispersionPoint : ¬HasDispersionPoint SorgenfreyPlaneCone :=
  ConeBlowUp.not_hasDispersionPoint planar_isPreconnected_compl_pair

theorem t2Space : T2Space SorgenfreyPlaneCone := inferInstance

theorem regularSpace : RegularSpace SorgenfreyPlaneCone := inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace SorgenfreyPlaneCone := inferInstance

theorem not_normalSpace : ¬NormalSpace SorgenfreyPlaneCone :=
  ConeBlowUp.not_normalSpace_of_not SorgenfreyLine.not_normalSpace_prod

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace SorgenfreyPlaneCone := fun _ ↦
  not_normalSpace inferInstance

theorem firstCountableTopology : FirstCountableTopology SorgenfreyPlaneCone :=
  ConeBlowUp.firstCountableTopology

theorem separableSpace : SeparableSpace SorgenfreyPlaneCone := ConeBlowUp.separableSpace

theorem not_secondCountableTopology : ¬SecondCountableTopology SorgenfreyPlaneCone :=
  ConeBlowUp.not_secondCountableTopology_of_not sorgenfreyPlane_not_secondCountableTopology

theorem not_metrizableSpace : ¬MetrizableSpace SorgenfreyPlaneCone := fun _ ↦
  not_normalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace SorgenfreyPlaneCone :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace SorgenfreyPlaneCone :=
  ConeBlowUp.not_lindelofSpace_of_not sorgenfreyPlane_not_lindelofSpace

theorem not_paracompactSpace : ¬ParacompactSpace SorgenfreyPlaneCone :=
  ConeBlowUp.not_paracompactSpace_of_not sorgenfreyPlane_not_paracompactSpace

theorem hasCountableDispersionSet : HasCountableDispersionSet SorgenfreyPlaneCone :=
  ConeBlowUp.hasCountableDispersionSet planarCore_countable planarPoint_notMem
    planar_coreIntersection

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace SorgenfreyPlaneCone :=
  ConeBlowUp.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace SorgenfreyPlaneCone := ConeBlowUp.not_compactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace SorgenfreyPlaneCone :=
  have := biconnectedSpace
  ConeBlowUp.not_locallyConnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace SorgenfreyPlaneCone :=
  ConeBlowUp.not_homogeneousSpace (d := ((0 : ℝₗ), (0 : ℝₗ))) fun _ hV h0 ↦
    sorgenfreyPlane_not_metrizableSpace_of_mem hV h0

theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace SorgenfreyPlaneCone :=
  ConeBlowUp.not_countableDenseHomogeneousSpace (d := ((0 : ℝₗ), (0 : ℝₗ))) fun _ hV h0 ↦
    sorgenfreyPlane_not_metrizableSpace_of_mem hV h0

end SorgenfreyPlaneCone

end TopologyByExample
