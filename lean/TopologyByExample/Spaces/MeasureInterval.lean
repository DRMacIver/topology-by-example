/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteWinning
public import TopologyByExample.Theorems.MeasureInterval.Open
public import TopologyByExample.Theorems.MeasureInterval.Lindelof
public import TopologyByExample.Theorems.MeasureInterval.Ideals
public import TopologyByExample.Theorems.MeasureInterval.Closure
public import TopologyByExample.Theorems.OmegaResolvable

/-!
# The clopen measure refinement of the open unit interval

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.MeasureInterval

open BooleanSierpinski Cardinals
open Cardinal hiding univ

/-- The underlying open unit interval. -/
def interval : Set ℝ := Ioo 0 1

/-- All points of the interval, with clopen neighbourhoods given by
measure tests. -/
abbrev Example := Space interval

theorem measurable : NullMeasurableSet interval volume := measurableSet_Ioo.nullMeasurableSet

theorem finite : volume interval ≠ ∞ := by
  rw [interval, Real.volume_Ioo]
  exact ENNReal.ofReal_ne_top

theorem positive : volume interval ≠ 0 := by
  simp [interval, Real.volume_Ioo]

/-- All points are retained because the interval is open. -/
theorem range_project : range (project (S := interval)) = interval := by
  refine Subset.antisymm (range_subset_iff.mpr mem_base) fun t ht ↦ ?_
  have h : interval ∈ point t := converges _ (isOpen_Ioo.mem_nhds ht)
  exact ⟨⟨⟨t, ht, mem_of_superset h (subset_hull _)⟩⟩, rfl⟩

instance : Nontrivial Example := by
  have := uncountable positive
  infer_instance

theorem cardinality : #Example = 𝔠 := (fullSize finite measurable positive).1.1

theorem weightAtMostContinuum : WeightAtMostContinuum Example :=
  weight_le_continuum_iff.mp (weight_bound finite)

theorem example_submetrizable : SubmetrizableSpace Example := submetrizable _

theorem example_extremallyDisconnected : ExtremallyDisconnected Example :=
  extremallyDisconnected finite

theorem example_countableSetsClosed : CountableSetsClosed Example := countableSetsClosed _

theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint Example := no_isolated finite

theorem example_nodec : NodecSpace Example := nodec finite

theorem example_not_projectivelyRothberger : ¬ ProjectivelyRothberger Example :=
  not_projectivelyRothberger positive

theorem example_not_separable : ¬ SeparableSpace Example := not_separable positive

theorem example_stronglyChoquet : StronglyChoquetSpace Example := by
  apply stronglyChoquet_of_measurable (IsEmbedding.id (X := Example))
  rw [comp_id, range_project]
  exact measurable

theorem example_completelyBaire : CompletelyBaire Example := completelyBaire finite .id

theorem example_not_normal : ¬ NormalSpace Example := by
  intro h
  exact positive (inner_null finite (.id (X := Example))
    (by rw [comp_id, range_project]) measurableSet_Ioo)

theorem closed_discrete_continuum :
    ∃ D : Set Example, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  obtain ⟨D, _, hc, hd, hk⟩ := large_open finite measurable isOpen_univ univ_nonempty
  exact ⟨D, hc, hd, hk.ge⟩

theorem example_ccc (A : Set (Set Example)) (ho : ∀ U ∈ A, IsOpen U ∧ U.Nonempty)
    (hd : A.PairwiseDisjoint id) : A.Countable := ccc finite A ho hd

theorem example_omegaResolvable : OmegaResolvableSpace Example :=
  resolvable finite measurable (mk_nat.le.trans aleph0_le_continuum)

/-- A uniform open-set version of failure of normality. -/
theorem example_no_normal_open {U : Set Example} (ho : IsOpen U) (hn : U.Nonempty) :
    ¬ NormalSpace U := not_normal_open finite measurable ho hn

/-- Category and measure give precisely the same notions of smallness. -/
theorem example_meagre_iff {D : Set Example} :
    IsMeagre D ↔ volume (project '' D) = 0 := meagre_iff finite

/-- Density is equivalent to full outer measure. -/
theorem example_dense_iff {D : Set Example} :
    Dense D ↔ volume (project '' D) = 1 := by
  rw [dense_iff D finite, show volume interval = 1 by simp [interval, Real.volume_Ioo]]

/-- Meagre, nowhere dense and null sets agree, and are closed and discrete. -/
theorem example_null_sets (A : Set Example) :
    List.TFAE [IsMeagre A, IsNowhereDense A, volume (project '' A) = 0] ∧
      (volume (project '' A) = 0 → IsClosed A ∧ IsDiscrete A) := by
  refine ⟨?_, fun hz ↦ closed_discrete_of_null (.id (X := Example)) (D := A) hz⟩
  tfae_have 1 ↔ 3 := meagre_iff finite
  tfae_have 2 ↔ 3 := nowhereDense_iff finite
  tfae_finish

/-- A Borel subspace is normal exactly when it is null, or discrete. -/
theorem example_normal_borel {A : Set Example} (hA : @MeasurableSet _ (borel Example) A) :
    List.TFAE [NormalSpace A, volume (project '' A) = 0, DiscreteTopology A] := by
  have hs : StronglyChoquetSpace A := ((measurable_subspaces finite measurable A).out 2 4).mp hA
  have h := normal_strong finite (IsEmbedding.subtypeVal (p := (· ∈ A)))
  rw [range_comp, Subtype.range_val] at h
  have h₁₂ := h.out 1 2
  have h₂₃ := h.out 2 3
  tfae_have 1 → 2 := fun hn ↦ h₁₂.mp ⟨hn, hs⟩
  tfae_have 2 → 3 := h₂₃.mp
  tfae_have 3 → 1 := fun hd ↦ (h₁₂.mpr (h₂₃.mpr hd)).1
  tfae_finish

/-- Every power is ccc and strongly Choquet. -/
theorem example_powers (I : Type) :
    cellularity (I → Example) = ℵ₀ ∧ StronglyChoquetSpace (I → Example) :=
  ⟨ccc_powers finite I, WideDiscrete.Turns.strong fun _ ↦ example_stronglyChoquet⟩

/-- Density and the category invariants are those of the null ideal. -/
theorem example_category_numbers :
    density Example = CardinalCharacteristics.nullUniformityNumber ∧
    CardinalCharacteristics.meagreUniformityNumberOf Example =
      CardinalCharacteristics.nullUniformityNumber ∧
    CardinalCharacteristics.meagreCoveringNumberOf Example =
      CardinalCharacteristics.nullCoveringNumber :=
  ⟨density_eq finite measurable positive, uniformity_eq finite measurable positive,
    covering_eq finite measurable positive⟩

end TopologyByExample.MeasureInterval
