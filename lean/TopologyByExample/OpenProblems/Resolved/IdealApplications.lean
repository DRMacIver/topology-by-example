/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.Theorems.IdealForcing.NonselectivePPoint
import TopologyByExample.Theorems.IdealForcing.SelectiveBorelTest
import TopologyByExample.Theorems.IdealForcing.CountableSectionJoin

/-!
# Applications to TBE-OP-1320, TBE-OP-1764 and TBE-OP-2613

Apply the category test to the ultrafilter question and the representation
of the meagre-by-countable ideal as a join to the two closure questions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.OpenProblems.Resolved.IdealApplications

open PorterWoodsMonkSetTheory UltrafilterProperties

/-- The metric formulation of Polishness in the catalogue. -/
private theorem polish (Y : Type) [TopologicalSpace Y] [PolishSpace Y] : IsPolishSpace Y := by
  let := completelyMetrizableMetric Y
  have := complete_completelyMetrizableMetric Y
  refine ⟨inferInstance, dist, fun _ _ ↦ dist_nonneg, fun _ _ ↦ dist_eq_zero,
    dist_comm, dist_triangle, ?_, ?_⟩
  · intro U
    rw [Metric.isOpen_iff]
    refine forall₂_congr fun x _ ↦ ?_
    constructor
    · rintro ⟨r, hr, h⟩
      exact ⟨r, hr, fun y hy ↦ h (by rwa [Metric.mem_ball, dist_comm])⟩
    · rintro ⟨r, hr, h⟩
      exact ⟨r, hr, fun {y} hy ↦ h y (by rwa [Metric.mem_ball, dist_comm] at hy)⟩
  · intro u hu
    obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete (Metric.cauchySeq_iff.mpr hu)
    exact ⟨x, Metric.tendsto_atTop.mp hx⟩

/-- A P-point which is a Q-point has the constant-or-injective property. -/
private theorem selective {U : Ultrafilter ℕ} (hu : IsSelectiveUltrafilter U) : IsSelective U := by
  classical
  intro f
  let w (n : ℕ) := f ⁻¹' {n}
  have hw : SetTheory.IsIndexedPartition w := by
    constructor
    · exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨f x, rfl⟩
    · exact fun i j hij ↦ eq_empty_of_forall_notMem fun x hx ↦
        hij ((show f x = i from hx.1).symm.trans hx.2)
  rcases hu.1.2 w hw with ⟨n, hn, _⟩ | ⟨A, ha, hA⟩
  · exact ⟨w n, hn, .inl ⟨n, fun _ hx ↦ hx⟩⟩
  let g (x : ℕ) := if x ∈ A then f x else x
  have hg (k : ℕ) : (g ⁻¹' {k}).Finite := by
    apply ((hA k).union (finite_singleton k)).subset
    intro x hx
    change g x = k at hx
    by_cases hx' : x ∈ A
    · exact .inl ⟨hx', (ite_eq_left hx' : g x = f x).symm.trans hx⟩
    exact .inr ((ite_eq_right hx' : g x = x).symm.trans hx)
  obtain ⟨B, hb, hB⟩ := hu.2.2 g hg
  refine ⟨A ∩ B, inter_mem ha hb, .inr ?_⟩
  intro x hx y hy hxy
  exact hB (f y) ⟨hx.2, (ite_eq_left hx.1 : g x = f x).trans hxy⟩ ⟨hy.2, ite_eq_left hy.1⟩

open IdealForcing (categoryIdeal category_ideal category_proper categoryTest_iff_selective
  exists_nonselective_p_point fails_of_not_selective borel_iff countable_section_join_of_ch)

/-- TBE-OP-1320 as formulated. The map takes values in the ultrafilter on
the whole starting condition. The stronger preservation question allows
arbitrary Borel maps into the power set of the naturals. -/
theorem preservation : CHDefinableProperIdealPreservesRamseyNotAllPPoints := by
  intro hc
  refine ⟨categoryIdeal, category_ideal, category_proper, ?_, ?_⟩
  · exact fun _ hu ↦ (categoryTest_iff_selective hu.1.1).mpr (selective hu)
  obtain ⟨U, hp, hn⟩ := exists_nonselective_p_point hc
  obtain ⟨f, hf, hu, hh⟩ := fails_of_not_selective hn
  refine ⟨U, hp, univ, borel_iff.mpr MeasurableSet.univ, category_ideal.1.2.1,
    f, hf, fun x _ ↦ hu x, fun A ha ↦ ?_⟩
  exact category_ideal.1.2.2.1 _ _ (hh A ha) fun _ hx ↦ hx.2

/-- TBE-OP-1764 has a negative answer under CH, even with all singletons small. -/
theorem not_bounding_of_ch (hc : CHProp) :
    ¬UnionOfTwoBoundingIdealsGeneratesBoundingForcing := by
  intro h
  obtain ⟨_, _, _, _, _, hi, hj, _, _, hI, hJ, _, hp, hb, _⟩ := countable_section_join_of_ch hc
  have : PolishSpace (ℕ → Bool) := {}
  exact hb (h _ _ _ (polish _) hi hj hI.1 hJ.1 hI.2.1 hJ.2.1 hp)

/-- TBE-OP-2613 has a negative answer under CH, with the same two factors. -/
theorem not_nonsplitting_of_ch (hc : CHProp) :
    ¬UnionOfTwoNonSplittingBoundingIdealsAddsNoSplittingReal := by
  intro h
  obtain ⟨_, _, _, _, _, hi, hj, _, _, hI, hJ, _, hp, _, hs⟩ := countable_section_join_of_ch hc
  have : PolishSpace (ℕ → Bool) := {}
  exact hs (h _ _ _ (polish _) hi hj hI.1 hJ.1 hI.2.1 hJ.2.1 hI.2.2 hJ.2.2 hp)

end TopologyByExample.OpenProblems.Resolved.IdealApplications
