/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeasureInterval.Size
public import TopologyByExample.Theorems.MeasureInterval.Splitting
public import TopologyByExample.Theorems.MeasureInterval.Powers
public import TopologyByExample.Theorems.BooleanSierpinski.Powers

/-!
# Large closed discrete sets in every nonempty open set

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.MeasureInterval

open Cardinal hiding univ
open BooleanSierpinski Cardinals

variable {S : Set ℝ}

/-- Every nonempty open set contains a continuum-sized discrete set
that is closed even in the ambient space. -/
theorem large_open (hf : volume S ≠ ∞) (hm : NullMeasurableSet S volume)
    {U : Set (Space S)} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ D ⊆ U, IsClosed D ∧ IsDiscrete D ∧ #D = 𝔠 := by
  have hv := measurable_image hf hm ho.baireMeasurableSet
  obtain ⟨B, hs, hB, he⟩ := hv.exists_measurable_subset_ae_eq
  have hu : ¬ B.Countable :=
    fun hc ↦ positive_open hf ho hn ((measure_congr he).symm.trans (hc.measure_zero _))
  obtain ⟨N, hN, _, hz, hc⟩ := large_null volume hB hu
  let D := project (S := S) ⁻¹' N
  have hd : project '' D = N := image_preimage_eq_of_subset ((hN.trans hs).trans
    (image_subset_range _ _))
  obtain ⟨h, h'⟩ := closed_discrete_of_null (.id (X := Space S)) (D := D)
    (by rw [comp_id, hd, hz])
  refine ⟨D, ?_, h, h', by rw [← mk_image_eq project_injective, hd, hc]⟩
  exact fun x hx ↦ project_injective.mem_set_image.mp (hs (hN hx))

/-- No nonempty open subspace of a measurable refinement is normal. -/
theorem not_normal_open (hf : volume S ≠ ∞) (hm : NullMeasurableSet S volume)
    {U : Set (Space S)} (ho : IsOpen U) (hn : U.Nonempty) : ¬ NormalSpace U := by
  intro h
  have hU := measurable_image hf hm ho.baireMeasurableSet
  have hz := null_of_normal hf (IsEmbedding.subtypeVal (p := (· ∈ U)))
    (by rwa [range_comp, Subtype.range_val])
  rw [range_comp, Subtype.range_val] at hz
  exact positive_open hf ho hn hz

/-- There are continuum many pairwise disjoint dense sets. -/
theorem resolvable (hf : volume S ≠ ∞) (hm : NullMeasurableSet S volume)
    {I : Type} (hi : #I ≤ 𝔠) :
    ∃ D : I → Set (Space S), (∀ i, Dense (D i)) ∧ Pairwise (fun i j ↦ Disjoint (D i) (D j)) := by
  refine disjoint_dense aleph0_le_continuum
    ((piWeight_le_weight _).trans (weight_bound hf)) ?_ hi
  intro U ho hn
  obtain ⟨D, hs, _, _, hc⟩ := large_open hf hm ho hn
  exact hc.ge.trans (mk_le_mk_of_subset hs)

/-- The measure refinement has ccc powers of arbitrary cardinality,
even for nonmeasurable underlying sets. -/
theorem ccc_powers (hf : volume S ≠ ∞) (I : Type) : cellularity (I → Space S) = ℵ₀ :=
  le_antisymm (power_bound le_rfl
    (fun n ↦ (cellularity_eq_aleph0_iff.mpr (ccc_power hf n)).le) I) (aleph0_le_cellularity _)

/-- Nonempty open sets contain large closed discrete sets, and there are
continuum many pairwise disjoint dense sets. -/
theorem large_open_resolvable (hf : volume S ≠ ∞) (hm : NullMeasurableSet S volume) :
    (∀ U : Set (Space S), IsOpen U → U.Nonempty →
      ∃ D ⊆ U, IsClosed D ∧ IsDiscrete D ∧ #D = 𝔠) ∧
    ∃ D : ℝ → Set (Space S), (∀ i, Dense (D i)) ∧
      Pairwise (fun i j ↦ Disjoint (D i) (D j)) :=
  ⟨fun _ ho hn ↦ large_open hf hm ho hn, resolvable hf hm mk_real.le⟩

end TopologyByExample.MeasureInterval
