/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanSierpinski.Basic
public import TopologyByExample.Theorems.ProjectiveProperties
import all TopologyByExample.Theorems.CoverGames
import Mathlib.MeasureTheory.Measure.Regular

/-!
# Rothberger images and outer measure

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.BooleanSierpinski

open CoverGames

/-- Every continuous image of a Rothberger space has outer measure
zero for every outer regular measure vanishing on singletons. -/
theorem null_image {X A : Type*} [TopologicalSpace X] [TopologicalSpace A] [MeasurableSpace A]
    (μ : Measure A) [μ.OuterRegular] [NullSingletonClass μ] {f : X → A}
    (hc : Continuous f) (h : Wins .point .one .sequence X) : μ (range f) = 0 := by
  classical
  by_contra hn
  obtain ⟨ε, hε, he⟩ := ENNReal.exists_pos_sum_of_countable' hn ℕ
  let V := fun n ↦ {O : Set A | IsOpen O ∧ μ O < ε n}
  let U := fun n ↦ Set.preimage f '' V n
  have hu (n) : Legal .point (U n) := by
    refine ⟨⟨_, mem_image_of_mem _ (show ∅ ∈ V n from
      ⟨isOpen_empty, by simpa using hε n⟩)⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro _ ⟨O, hO, rfl⟩
      exact hO.1.preimage hc
    rintro _ ⟨x, rfl⟩
    obtain ⟨W, hw, ho, hm⟩ := ({f x} : Set A).exists_isOpen_lt_of_lt (μ := μ) (ε n)
      (by simpa using hε n)
    exact ⟨_, ⟨W, ⟨ho, hm⟩, rfl⟩, singleton_subset_iff.mpr (hw rfl)⟩
  obtain ⟨F, _, hw⟩ := h.out
  obtain ⟨hs, hcov⟩ := hw U hu
  have aux (n) : ∃ O ∈ V n, F U n = {f ⁻¹' O} := by
    obtain ⟨W, hW⟩ := (hs n).2
    obtain ⟨O, hO, rfl⟩ := (hs n).1 (hW.symm ▸ mem_singleton W)
    exact ⟨O, hO, hW⟩
  choose O hO hf using aux
  have hsub : range f ⊆ ⋃ n, O n := by
    rintro _ ⟨x, rfl⟩
    obtain ⟨W, hW, hx⟩ := hcov {x} ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hW
    rw [hf n, mem_singleton_iff] at hn
    subst W
    exact mem_iUnion.mpr ⟨n, hx rfl⟩
  exact he.not_ge ((measure_mono hsub).trans
    ((measure_iUnion_le _).trans (tsum_le_tsum fun n ↦ (hO n).2.le)))

/-- The real projection witnesses failure of projective Rothberger selection. -/
theorem not_projectivelyRothberger {S : Set ℝ} (h : volume S ≠ 0) :
    ¬ ProjectivelyRothberger (Space S) := by
  intro hr
  let e := project (S := S)
  have hx := hr (range e) (rangeFactorization e) continuous_project.rangeFactorization
    rangeFactorization_surjective
  have hn := null_image (volume : Measure ℝ) continuous_subtypeVal hx
  rw [Subtype.range_coe] at hn
  exact project_nonnull h hn

end TopologyByExample.BooleanSierpinski
