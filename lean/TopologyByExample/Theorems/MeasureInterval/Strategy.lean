/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeasureInterval.Compact
public import TopologyByExample.Theorems.BooleanSierpinski.Extent
public import TopologyByExample.Theorems.PointGames

/-!
# A strong Choquet strategy from compact images

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.MeasureInterval

section

variable {Y : Type*} [TopologicalSpace Y]

/-- A neighbourhood basis of sets with compact image under an
injection to a Hausdorff space gives a strong Choquet tactic.
The injection need not be continuous. -/
theorem compact_strategy {A : Type*} [TopologicalSpace A] [T2Space A]
    {g : Y → A} (hg : Injective g)
    (h : ∀ y : Y, ∀ U ∈ 𝓝 y, ∃ V ∈ 𝓝 y, V ⊆ U ∧ IsCompact (g '' V)) :
    StronglyChoquetSpace Y := by
  refine StronglyChoquetSpace.tactic (fun _ _ _ V ↦ IsCompact (g '' V))
    (fun _ ↦ h) ?_
  intro y U _ _ hw
  choose V hv hs hc hn using hw
  obtain ⟨a, ha⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ g '' V n) (fun n ↦ image_mono ((hs _).trans (hn n)))
    (fun n ↦ ⟨_, mem_image_of_mem g (mem_of_mem_nhds (hv n))⟩) (hc 0)
    (fun n ↦ (hc n).isClosed)
  obtain ⟨x, _, rfl⟩ := mem_iInter.mp ha 0
  exact ⟨x, fun n ↦ hs n (hg.mem_set_image.mp (mem_iInter.mp ha n))⟩

end

open BooleanSierpinski

/-- Acceptance of a fixed Borel test agrees with ordinary membership
up to a null set. -/
theorem ae_accept {V : Set ℝ} (hv : MeasurableSet V) :
    {x | V ∈ point x} =ᵐ[volume] V := by
  rw [eventuallyEqSet_iff]
  filter_upwards [ae_mem hv, ae_mem hv.compl] with x h k
  exact ⟨fun hh ↦ not_not.mp fun hn ↦ Ultrafilter.compl_mem_iff_notMem.mp (k hn) hh, h⟩

variable {Y : Type} [TopologicalSpace Y] {S : Set ℝ} {e : Y → Space S}

/-- A point rejecting the measurable hull of the range is isolated
in the subspace. -/
theorem isolated_of_rejection (he : IsEmbedding e) (y : Y)
    (h : hull (range (project ∘ e)) ∉ point (project (e y))) : IsOpen ({y} : Set Y) := by
  let A := range (project ∘ e)
  let D := e ⁻¹' ((model S).trace (hull A)ᶜ)
  have hz : volume ((project ∘ e) '' D) = 0 := by
    refine measure_eq_zero_iff_ae_notMem.mpr ?_
    filter_upwards [ae_mem (measurable_hull A)] with x hx
    rintro ⟨z, hz, rfl⟩
    exact Ultrafilter.compl_mem_iff_notMem.mp hz (hx (subset_hull A (mem_range_self z)))
  have hd := (closed_discrete_of_null he hz).2
  obtain ⟨U, hu, heq⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd y
    (Ultrafilter.compl_mem_iff_notMem.mpr h)
  rw [← heq]
  exact hu.inter (((model S).isOpen_trace (measurable_hull A).compl).preimage he.continuous)

/-- If a subspace projects to a Lebesgue measurable set, it has
a neighbourhood basis of sets with compact real projections. -/
theorem compact_basis (he : IsEmbedding e)
    (ha : NullMeasurableSet (range (project ∘ e)) volume) (y : Y) (U : Set Y) (hu : U ∈ 𝓝 y) :
    ∃ V ∈ 𝓝 y, V ⊆ U ∧ IsCompact ((project ∘ e) '' V) := by
  let g := project ∘ e
  have hg : Injective g := project_injective.comp he.injective
  by_cases hp : hull (range g) ∈ point (g y)
  · have hA : range g ∈ point (g y) := mem_of_ae hp ha.toMeasurable_ae_eq.subset
    obtain ⟨O, ho, heq⟩ := he.isInducing.isOpen_iff.mp (isOpen_interior (s := U))
    have hy := mem_interior_iff_mem_nhds.mpr hu
    rw [← heq] at hy
    obtain ⟨V, hv, hh, hs⟩ := (model S).isOpen_iff.mp ho _ hy
    change MeasurableSet V at hv
    let W := {t | V ∈ point t}
    have heV : W =ᵐ[volume] V := ae_accept hv
    have hm : NullMeasurableSet W volume := MeasurableSet.nullMeasurableSet hv |>.congr heV.symm
    have hpV : W ∈ point (g y) := mem_of_ae hh heV.symm.subset
    obtain ⟨K, hk, hc, hpK⟩ := compact_mem (ha.inter hm)
      (show g y ∈ range g ∩ W from ⟨mem_range_self y, hh⟩) (inter_mem hA hpV)
    have hn : g ⁻¹' K ∈ 𝓝 y := by
      have ho' := ((model S).isOpen_trace hc.measurableSet).preimage he.continuous
      apply mem_of_superset (ho'.mem_nhds (x := y) hpK)
      exact fun z hz ↦ hc.isClosed.closure_subset (BooleanSierpinski.mem_closure hz)
    refine ⟨_, hn, fun z hz ↦ ?_, ?_⟩
    · apply interior_subset
      rw [← heq]
      exact hs (hk hz).2
    exact (image_preimage_eq_of_subset (hk.trans inter_subset_left)).symm ▸ hc
  · exact ⟨{y}, (isolated_of_rejection he y hp).mem_nhds rfl,
      singleton_subset_iff.mpr (mem_of_mem_nhds hu), isCompact_singleton.image_of_continuousOn
        ((continuous_project.comp he.continuous).continuousOn)⟩

/-- Every Lebesgue measurable subspace is strongly Choquet. -/
theorem stronglyChoquet_of_measurable (he : IsEmbedding e)
    (ha : NullMeasurableSet (range (project ∘ e)) volume) : StronglyChoquetSpace Y :=
  compact_strategy (project_injective.comp he.injective) (compact_basis he ha)

/-- A Lebesgue measurable subspace has neighbourhood bases with compact real
projections, and is strongly Choquet. -/
theorem measurable_subspace (he : IsEmbedding e)
    (ha : NullMeasurableSet (range (project ∘ e)) volume) :
    (∀ y : Y, ∀ U ∈ 𝓝 y, ∃ V ∈ 𝓝 y, V ⊆ U ∧ IsCompact ((project ∘ e) '' V)) ∧
      StronglyChoquetSpace Y :=
  ⟨compact_basis he ha, stronglyChoquet_of_measurable he ha⟩

end TopologyByExample.MeasureInterval
