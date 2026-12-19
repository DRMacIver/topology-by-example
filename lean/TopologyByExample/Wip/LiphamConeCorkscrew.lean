/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.LiphamConeSums
public import TopologyByExample.Spaces.MillerCorkscrewAttachments
public import TopologyByExample.Spaces.SeqCompactTychonoffCorkscrew
import Mathlib.Tactic.TypeStar

/-!
# Cone blow-ups with the deleted rational Bernstein–Niemytzki corkscrew as fibre

## Main results

* `LiphamConeCorkscrew.exists_continuous_of_completelyRegularSpace_nhd`: in a regular space, a
  point with a completely regular open neighbourhood is separated by continuous `[0, 1]`-valued
  functions from the complement of each of its open neighbourhoods.
* `DoubleJones.Data.DeletedSpace.not_completelyRegularSpace_of_mem`: the localised Jones argument.
  If the deleted double Jones space is regular and continuous functions on the full space agree at
  the two ends, then no open set containing the upper end is completely regular.
* `LiphamConeCorkscrew.corkscrew_not_metrizableSpace_of_mem`: the upper end of the deleted
  rational Bernstein–Niemytzki corkscrew has no metrizable open neighbourhood.
* `LiphamConeCorkscrew.CorkscrewCone` (row `110001100000?100000`) and
  `LiphamConeCorkscrew.CorkscrewNatPowerCone` (row `110000100000?100000`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

namespace LiphamConeCorkscrew

/-- In a regular space, a point with a completely regular open neighbourhood is separated by a
continuous `[0, 1]`-valued function from the complement of each of its open neighbourhoods:
separate it inside the completely regular neighbourhood from the complement of a closed
neighbourhood, and extend by `1`. -/
theorem exists_continuous_of_completelyRegularSpace_nhd {X : Type*} [TopologicalSpace X]
    [RegularSpace X] {p : X} {W : Set X} (hW : IsOpen W) (hpW : p ∈ W)
    [CompletelyRegularSpace W] {V : Set X} (hV : IsOpen V) (hpV : p ∈ V) :
    ∃ f : X → I, Continuous f ∧ f p = 0 ∧ EqOn f 1 Vᶜ := by
  classical
  obtain ⟨C, ⟨hCn, hCc⟩, hCWV⟩ :=
    (closed_nhds_basis p).mem_iff.1 (inter_mem (hW.mem_nhds hpW) (hV.mem_nhds hpV))
  obtain ⟨g, hg, hgp, hg1⟩ := CompletelyRegularSpace.completely_regular_isOpen (⟨p, hpW⟩ : W)
    (Subtype.val ⁻¹' interior C) (isOpen_interior.preimage continuous_subtypeVal)
    (mem_interior_iff_mem_nhds.2 hCn)
  let F : X → I := fun x ↦ if hx : x ∈ W then g ⟨x, hx⟩ else 1
  have hF1 : EqOn F 1 Cᶜ := fun x hx ↦ by
    by_cases hxW : x ∈ W
    · simp only [F, hxW, dite_true]
      exact hg1 fun h ↦ hx (interior_subset h)
    · simp [F, hxW]
  refine ⟨F, continuous_iff_continuousAt.2 fun x ↦ ?_, by simp [F, hpW, hgp],
    fun x hx ↦ hF1 fun hxC ↦ hx (hCWV hxC).2⟩
  by_cases hxW : x ∈ W
  · have : ContinuousOn F W := by
      rw [continuousOn_iff_continuous_domRestrict]
      convert hg using 1
      funext y
      simp [F, y.property]
    exact this.continuousAt (hW.mem_nhds hxW)
  · have hxC : x ∉ C := fun h ↦ hxW (hCWV h).1
    exact (continuousAt_const (y := (1 : I))).congr
      (Filter.eventuallyEq_of_mem (hCc.isOpen_compl.mem_nhds hxC) fun y hy ↦ (hF1 hy).symm)

end LiphamConeCorkscrew

namespace DoubleJones.Data.DeletedSpace

variable {Y : Type*} [TopologicalSpace Y]

/-- **The localised Jones argument.** If the deleted double Jones space is regular and continuous
`[0, 1]`-valued functions on the full space agree at the two ends, no open set containing the
upper end is completely regular. -/
theorem not_completelyRegularSpace_of_mem (d : Data Y) [T2Space (Space d)]
    [RegularSpace (DeletedSpace d)] (h_eq : ∀ f : C(Space d, unitInterval), f .neg = f .pos)
    {W : Set (DeletedSpace d)} (hW : IsOpen W) (hpW : pos d ∈ W) :
    ¬CompletelyRegularSpace W := by
  classical
  intro _
  obtain ⟨U, V, hu, hv, hU, hV, hd⟩ := t2_separation
    (show (Space.neg : Space d) ≠ .pos by intro h; cases h)
  obtain ⟨f, hf, hfp, hfo⟩ := LiphamConeCorkscrew.exists_continuous_of_completelyRegularSpace_nhd
    hW hpW (hv.preimage continuous_subtypeVal) (show (pos d).val ∈ V from hV)
  let F (x : Space d) : unitInterval :=
    if hx : x ≠ .neg then f ⟨x, hx⟩ else 1
  have hF (x : DeletedSpace d) : F x.val = f x := by
    simp only [ne_eq, dite_not, (show x.val ≠ .neg from x.property), ↓reduceDIte, F]
  have hFU : EqOn F 1 U := by
    intro x hx
    by_cases hn : x = .neg
    · simp only [ne_eq, dite_not, hn, ↓reduceDIte, Pi.one_apply, F]
    · exact (hF ⟨x, hn⟩).trans (hfo (show x ∉ V from disjoint_left.mp hd hx))
  have hFD : ContinuousOn F ({Space.neg}ᶜ : Set (Space d)) := by
    rw [continuousOn_iff_continuous_domRestrict]
    exact hf.congr (fun x ↦ (hF x).symm)
  have hFc : Continuous F := continuous_iff_continuousAt.mpr fun x ↦ by
    by_cases hx : x = .neg
    · exact ((continuousOn_congr hFU).mpr continuousOn_const).continuousAt (hu.mem_nhds (hx ▸ hU))
    · exact hFD.continuousAt (d.isClosed_singleton_neg.isOpen_compl.mem_nhds hx)
  have eq := h_eq ⟨F, hFc⟩
  rw [show (⟨F, hFc⟩ : C(Space d, unitInterval)) .neg = 1 by simp [F],
      show (⟨F, hFc⟩ : C(Space d, unitInterval)) .pos = 0 from (hF (pos d)).trans hfp] at eq
  exact one_ne_zero eq

end DoubleJones.Data.DeletedSpace

namespace LiphamConeCorkscrew

open MetricZFC LiphamDoubled LiphamCone LiphamConeSums S2MillerRefinements

/-- The deleted rational Bernstein–Niemytzki corkscrew, the fibre below. -/
abbrev Corkscrew := DeletedRatNiemytzkiCorkscrew

/-- The upper end of the deleted corkscrew. -/
def corkscrewTop : Corkscrew := DoubleJones.Data.DeletedSpace.pos ratNiemytzkiGluing

instance : Nonempty Corkscrew := ⟨corkscrewTop⟩

instance : TotallyDisconnectedSpace Corkscrew := inferInstance

/-- The upper end of the deleted corkscrew has no completely regular, hence no metrizable, open
neighbourhood. -/
theorem corkscrew_not_metrizableSpace_of_mem (V : Set Corkscrew) (hV : IsOpen V)
    (hV0 : corkscrewTop ∈ V) : ¬MetrizableSpace V := fun _ ↦ by
  let := metrizableSpaceMetric V
  exact DoubleJones.Data.DeletedSpace.not_completelyRegularSpace_of_mem ratNiemytzkiGluing
    RatNiemytzkiCorkscrew.ideal_values_eq_unitInterval hV hV0 inferInstance

theorem corkscrew_not_completelyRegularSpace : ¬CompletelyRegularSpace Corkscrew :=
  DeletedRatNiemytzkiCorkscrew.not_completelyRegularSpace

theorem not_completelyRegularSpace_sum_of_left {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (h : ¬CompletelyRegularSpace X) : ¬CompletelyRegularSpace (X ⊕ Y) :=
  fun _ ↦ h (IsEmbedding.inl : IsEmbedding (Sum.inl : X → X ⊕ Y)).isInducing.completelyRegularSpace

attribute [local instance] planar_infinite NaturalsContinuumPower.separableSpace

/-- The cone blow-up of the planar space with fibre the deleted rational Bernstein–Niemytzki
corkscrew. -/
abbrev CorkscrewCone := ConeBlowUp Planar planarPoint Corkscrew

namespace CorkscrewCone

theorem nontrivial : Nontrivial CorkscrewCone := inferInstance

theorem t1Space : T1Space CorkscrewCone := inferInstance

theorem biconnectedSpace : BiconnectedSpace CorkscrewCone := biconnectedSpace'

theorem not_hasDispersionPoint : ¬HasDispersionPoint CorkscrewCone :=
  ConeBlowUp.not_hasDispersionPoint planar_isPreconnected_compl_pair

theorem t2Space : T2Space CorkscrewCone := inferInstance

theorem regularSpace : RegularSpace CorkscrewCone := inferInstance

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace CorkscrewCone :=
  ConeBlowUp.not_completelyRegularSpace_of_not corkscrew_not_completelyRegularSpace

theorem not_normalSpace : ¬NormalSpace CorkscrewCone := fun _ ↦
  not_completelyRegularSpace inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace CorkscrewCone := fun _ ↦
  not_normalSpace inferInstance

theorem firstCountableTopology : FirstCountableTopology CorkscrewCone :=
  ConeBlowUp.firstCountableTopology

theorem separableSpace : SeparableSpace CorkscrewCone := ConeBlowUp.separableSpace

theorem not_metrizableSpace : ¬MetrizableSpace CorkscrewCone := fun _ ↦ by
  let := metrizableSpaceMetric CorkscrewCone
  exact not_completelyRegularSpace inferInstance

theorem not_secondCountableTopology : ¬SecondCountableTopology CorkscrewCone := fun _ ↦
  not_metrizableSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace CorkscrewCone :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace CorkscrewCone := fun _ ↦
  not_normalSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace CorkscrewCone := fun _ ↦
  not_paracompactSpace inferInstance

theorem hasCountableDispersionSet : HasCountableDispersionSet CorkscrewCone :=
  ConeBlowUp.hasCountableDispersionSet planarCore_countable planarPoint_notMem
    planar_coreIntersection

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace CorkscrewCone :=
  ConeBlowUp.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace CorkscrewCone := ConeBlowUp.not_compactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace CorkscrewCone :=
  have := biconnectedSpace
  ConeBlowUp.not_locallyConnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace CorkscrewCone :=
  ConeBlowUp.not_homogeneousSpace (d := corkscrewTop) corkscrew_not_metrizableSpace_of_mem

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace CorkscrewCone :=
  ConeBlowUp.not_countableDenseHomogeneousSpace (d := corkscrewTop)
    corkscrew_not_metrizableSpace_of_mem

end CorkscrewCone

/-- The cone blow-up of the planar space with fibre the deleted corkscrew plus `ℕ ^ 𝔠`. -/
abbrev CorkscrewNatPowerCone := ConeBlowUp Planar planarPoint (Corkscrew ⊕ NaturalsContinuumPower)

namespace CorkscrewNatPowerCone

theorem nontrivial : Nontrivial CorkscrewNatPowerCone := inferInstance

theorem t1Space : T1Space CorkscrewNatPowerCone := inferInstance

theorem biconnectedSpace : BiconnectedSpace CorkscrewNatPowerCone := biconnectedSpace'

theorem not_hasDispersionPoint : ¬HasDispersionPoint CorkscrewNatPowerCone :=
  ConeBlowUp.not_hasDispersionPoint planar_isPreconnected_compl_pair

theorem t2Space : T2Space CorkscrewNatPowerCone := inferInstance

theorem regularSpace : RegularSpace CorkscrewNatPowerCone := inferInstance

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace CorkscrewNatPowerCone :=
  ConeBlowUp.not_completelyRegularSpace_of_not
    (not_completelyRegularSpace_sum_of_left corkscrew_not_completelyRegularSpace)

theorem not_normalSpace : ¬NormalSpace CorkscrewNatPowerCone := fun _ ↦
  not_completelyRegularSpace inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace CorkscrewNatPowerCone := fun _ ↦
  not_normalSpace inferInstance

theorem not_firstCountableTopology : ¬FirstCountableTopology CorkscrewNatPowerCone :=
  ConeBlowUp.not_firstCountableTopology_of_not
    (not_firstCountableTopology_sum_of_right NaturalsContinuumPower.not_firstCountableTopology)

theorem separableSpace : SeparableSpace CorkscrewNatPowerCone := ConeBlowUp.separableSpace

theorem not_secondCountableTopology : ¬SecondCountableTopology CorkscrewNatPowerCone := fun _ ↦
  not_firstCountableTopology inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace CorkscrewNatPowerCone := fun _ ↦ by
  let := metrizableSpaceMetric CorkscrewNatPowerCone
  exact not_completelyRegularSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace CorkscrewNatPowerCone :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace CorkscrewNatPowerCone := fun _ ↦
  not_normalSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace CorkscrewNatPowerCone := fun _ ↦
  not_paracompactSpace inferInstance

theorem hasCountableDispersionSet : HasCountableDispersionSet CorkscrewNatPowerCone :=
  ConeBlowUp.hasCountableDispersionSet planarCore_countable planarPoint_notMem
    planar_coreIntersection

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace CorkscrewNatPowerCone :=
  ConeBlowUp.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace CorkscrewNatPowerCone := ConeBlowUp.not_compactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace CorkscrewNatPowerCone :=
  have := biconnectedSpace
  ConeBlowUp.not_locallyConnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace CorkscrewNatPowerCone :=
  ConeBlowUp.not_homogeneousSpace (d := Sum.inl corkscrewTop)
    (sum_inl_not_metrizableSpace corkscrew_not_metrizableSpace_of_mem)

theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace CorkscrewNatPowerCone :=
  ConeBlowUp.not_countableDenseHomogeneousSpace (d := Sum.inl corkscrewTop)
    (sum_inl_not_metrizableSpace corkscrew_not_metrizableSpace_of_mem)

end CorkscrewNatPowerCone

end LiphamConeCorkscrew

end TopologyByExample
