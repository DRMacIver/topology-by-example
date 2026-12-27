/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.OpenProblems.Definitions
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.OpenProblems.Resolved.Helpers.DimensionGap
import TopologyByExample.Theorems.CoveringDimCountableSum
import TopologyByExample.Theorems.PolishSpacesAtlasBase
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.SmallInd
import Mathlib.Topology.Metrizable.CompletelyMetrizable
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Neighbourhoods with one-dimensional boundary

In a compact metrizable space of small inductive dimension at most two, every closed subset of an
open set `O` has a neighbourhood with closure in `O` and boundary of covering dimension at most one.
This applies to the square and to its product with a convergent sequence.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.Frames

open Solutions.TbeOp1242

variable {X : Type} [TopologicalSpace X]

/-- A closed set covered by finitely many closed sets of covering dimension at most `n`. -/
theorem coveringDimLe_of_subset_iUnion [NormalSpace X] {n : ℕ} {ι : Type} [Countable ι]
    {S : Set X} (hS : IsClosed S) (F : ι → Set X) (hF : ∀ i, IsClosed (F i)) (hSF : S ⊆ ⋃ i, F i)
    (hd : ∀ i, TopologyByExample.CoveringDimLe (F i) n) : TopologyByExample.CoveringDimLe S n := by
  have := hS.isClosedEmbedding_subtypeVal.normalSpace
  obtain ⟨e, he⟩ := exists_surjective_nat (Option ι)
  let G : Option ι → Set S := fun o ↦ o.elim ∅ fun i ↦ (↑) ⁻¹' F i
  refine PolishSpaces.coveringDimLe_of_iUnion_isClosed (fun k ↦ G (e k)) (fun k ↦ ?_) ?_ fun k ↦ ?_
  · rcases e k with _ | i
    exacts [isClosed_empty, (hF i).preimage continuous_subtypeVal]
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hSF x.property)
    obtain ⟨k, hk⟩ := he (some i)
    exact mem_iUnion.2 ⟨k, by rw [hk]; exact hi⟩
  · rcases e k with _ | i
    · have : IsEmpty (G none) := isEmpty_coe_sort.2 rfl
      exact DimBasic.coveringDimLe_iff.1 (DimensionGap.coveringDimLe_of_largeInductiveDimLe
        (largeInductiveDimLe_of_isEmpty n _))
    · let f : G (some i) → F i := fun x ↦ ⟨x.val.val, x.property⟩
      have hf : IsClosedEmbedding f := by
        refine (IsClosedEmbedding.of_comp_iff (hF i).isClosedEmbedding_subtypeVal).1 ?_
        exact hS.isClosedEmbedding_subtypeVal.comp
          ((hF i).preimage continuous_subtypeVal).isClosedEmbedding_subtypeVal
      exact PolishSpaces.coveringDimLe_of_isClosedEmbedding hf (hd i)

/-- Covering dimension of the image of a set under an embedding. -/
theorem coveringDimLe_image {Y : Type} [TopologicalSpace Y] {e : Y → X} (he : IsEmbedding e)
    {n : ℕ} {S : Set Y} (hS : TopologyByExample.CoveringDimLe S n) :
    TopologyByExample.CoveringDimLe (e '' S) n := by
  rw [image_eq_range]
  exact PolishSpaces.coveringDimLe_range (he.comp IsEmbedding.subtypeVal) hS

/-- For compact metrizable spaces small inductive dimension at most one implies covering dimension
at most one. -/
theorem coveringDimLe_one_of_small [CompactSpace X] [TopologicalSpace.MetrizableSpace X]
    (h : SmallInductiveDimLe 1 X) : TopologyByExample.CoveringDimLe X 1 := by
  let _ : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  have h1 : HasSmallInductiveDimensionLE X 1 := by
    refine .succ 1 {V | IsOpen V ∧ SmallInductiveDimLe 0 (frontier V)}
      (TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun V hV ↦ hV.1) fun x U hx hU ↦ ?_)
      fun V hV ↦ ?_
    · obtain ⟨V, hV, hxV, hVU, hf⟩ := h x U hU hx
      exact ⟨V, ⟨hV, hf⟩, hxV, hVU⟩
    · exact zeroDimensionalSpace_def'.1 (smallInductiveDimLe_zero_iff.1 hV.2)
  exact (PolishSpaces.dimAtMostOne_of_smallInductiveDimensionLE_one (X := X)).out

/-- Closed subsets of open sets have neighbourhoods with boundary of dimension at most one. -/
theorem exists_frame [CompactSpace X] [TopologicalSpace.MetrizableSpace X]
    (h : SmallInductiveDimLe 2 X)
    {A O : Set X} (hA : IsClosed A) (hO : IsOpen O) (hAO : A ⊆ O) :
    ∃ W : Set X, IsOpen W ∧ A ⊆ W ∧ closure W ⊆ O ∧
      TopologyByExample.CoveringDimLe (frontier W) 1 := by
  obtain ⟨W, hW, hAW, hWO, t, C, hC, hfr, hd⟩ := SmallInd.exists_separation h hA hO.isClosed_compl
    (disjoint_compl_right.mono_left hAO)
  refine ⟨W, hW, hAW, disjoint_compl_right_iff_subset.1 hWO,
    coveringDimLe_of_subset_iUnion isClosed_frontier (fun x : t ↦ C x) (fun x ↦ hC x) ?_ fun x ↦ ?_⟩
  · intro x hx
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (hfr hx)
    exact mem_iUnion.2 ⟨⟨y, hy⟩, hxy⟩
  · have := isCompact_iff_compactSpace.1 (hC x).isCompact
    exact coveringDimLe_one_of_small (hd x x.property)

theorem metrizableSpace_sequence : TopologicalSpace.MetrizableSpace (OnePoint ℕ) := by
  let e : OnePoint ℕ → ℝ := fun z ↦ z.elim 0 fun n ↦ 1 / ((n : ℝ) + 1)
  have he : Continuous e := by
    rw [OnePoint.continuous_iff_from_nat]
    exact tendsto_one_div_add_atTop_nhds_zero_nat
  have hpos : ∀ n : ℕ, 0 < 1 / ((n : ℝ) + 1) := fun n ↦ by positivity
  refine (he.isClosedEmbedding fun x y hxy ↦ ?_).isEmbedding.metrizableSpace
  induction x using OnePoint.rec with
  | infty =>
    induction y using OnePoint.rec with
    | infty => rfl
    | coe n => exact ((hpos n).ne hxy).elim
  | coe m =>
    induction y using OnePoint.rec with
    | infty => exact ((hpos m).ne' hxy).elim
    | coe n =>
      have h : 1 / ((m : ℝ) + 1) = 1 / ((n : ℝ) + 1) := hxy
      rw [one_div, one_div, inv_inj, add_left_inj, Nat.cast_inj] at h
      rw [h]

theorem small_interval : SmallInductiveDimLe 1 unitInterval := by
  intro x U hU hx
  obtain ⟨ε, hε, h⟩ := Metric.isOpen_iff.1 hU x hx
  refine ⟨Metric.ball x ε, Metric.isOpen_ball, Metric.mem_ball_self hε, h, ?_⟩
  have hfin : (Metric.sphere x ε).Finite := by
    refine Finite.of_finite_image (f := Subtype.val)
      (((finite_singleton ((x : ℝ) + ε)).insert ((x : ℝ) - ε)).subset ?_)
      Subtype.val_injective.injOn
    rintro _ ⟨y, hy, rfl⟩
    have hy' : |(y : ℝ) - x| = ε := hy
    rcases (abs_eq hε.le).1 hy' with h | h
    · exact Or.inr (show (y : ℝ) = x + ε by linarith)
    · exact Or.inl (show (y : ℝ) = x - ε by linarith)
  have hfr : (frontier (Metric.ball x ε)).Finite := hfin.subset Metric.frontier_ball_subset_sphere
  have := hfr.to_subtype
  exact smallInductiveDimLe_zero

theorem small_square : SmallInductiveDimLe 2 (unitInterval × unitInterval) :=
  SmallInd.prod_le_two small_interval small_interval

theorem small_sequence_square :
    SmallInductiveDimLe 2 (OnePoint ℕ × (unitInterval × unitInterval)) := by
  refine SmallInd.prod_of_zero ?_ small_square
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  refine (smallInductiveDimLe_congr (Homeomorph.Set.univ _)).1
    (SmallInd.zero_of_subset_iUnion isClosed_univ (fun x : OnePoint ℕ ↦ {x})
      (fun x ↦ isClosed_singleton) (fun x _ ↦ mem_iUnion.2 ⟨x, rfl⟩) fun x ↦ ?_)
  exact smallInductiveDimLe_zero

end TopologyByExample.OpenProblems.Resolved.Frames
