/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Instances.Rat

/-!
# Two topological steps for the necessity direction of TBE-OP-1003

* `exists_open_superset_regular`: a Lebesgue null set of reals lies in an open set `G` whose
  complement `F` is nonempty and meets every rational open interval that it meets in a set of
  positive measure (enlarge an open superset of measure `< 1` by the rational intervals that it
  covers up to a null set).
* `exists_rat_Ioo_subset_of_closed_cover`: if a nonempty closed set `F` is covered by countably
  many closed sets `C m`, then some rational open interval meets `F` and meets it inside one
  `C m` (the Baire category theorem in the complete space `F`).

These are the measure-theoretic and category steps of the argument of S. Shelah, *Every
null-additive set is meager-additive* (arXiv:math/9406228), Lemmas 7–9, in the form adapted to
the reals; the proofs here are routine and our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set MeasureTheory

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003

/-- A null set of reals lies in an open set `G` with nonempty complement such that every rational
open interval meeting `Gᶜ` meets it in positive measure. -/
theorem exists_open_superset_regular {Z : Set ℝ} (hZ : volume Z = 0) :
    ∃ G : Set ℝ, IsOpen G ∧ Z ⊆ G ∧ (Gᶜ).Nonempty ∧
      ∀ q₁ q₂ : ℚ, (Ioo (q₁ : ℝ) q₂ ∩ Gᶜ).Nonempty → 0 < volume (Ioo (q₁ : ℝ) q₂ ∩ Gᶜ) := by
  obtain ⟨G₀, hZG₀, hG₀o, hG₀⟩ := Set.exists_isOpen_lt_of_lt Z 1 (by rw [hZ]; exact zero_lt_one)
  set G : Set ℝ := G₀ ∪ ⋃ (q : ℚ × ℚ) (_ : volume (Ioo (q.1 : ℝ) q.2 \ G₀) = 0),
    Ioo (q.1 : ℝ) q.2 with hG
  have hdiff : volume (G \ G₀) = 0 := by
    refine measure_mono_null (t := ⋃ (q : ℚ × ℚ) (_ : volume (Ioo (q.1 : ℝ) q.2 \ G₀) = 0),
      Ioo (q.1 : ℝ) q.2 \ G₀) ?_ ?_
    · rintro x ⟨hx | hx, hx₀⟩
      · exact absurd hx hx₀
      · obtain ⟨q, hq⟩ := mem_iUnion.1 hx
        obtain ⟨hq0, hxq⟩ := mem_iUnion.1 hq
        exact mem_iUnion.2 ⟨q, mem_iUnion.2 ⟨hq0, hxq, hx₀⟩⟩
    · refine (measure_iUnion_null fun q => ?_)
      by_cases hq : volume (Ioo (q.1 : ℝ) q.2 \ G₀) = 0
      · simp [hq]
      · simp [hq]
  have hGo : IsOpen G :=
    hG₀o.union (isOpen_iUnion fun q => isOpen_iUnion fun _ => isOpen_Ioo)
  have hGlt : volume G < ⊤ := by
    calc volume G ≤ volume G₀ + volume (G \ G₀) := by
          calc volume G ≤ volume (G₀ ∪ G \ G₀) := by
                rw [union_sdiff_self]; exact measure_mono (μ := volume) subset_union_right
            _ ≤ _ := measure_union_le _ _
      _ < ⊤ := by rw [hdiff, add_zero]; exact hG₀.trans ENNReal.one_lt_top
  refine ⟨G, hGo, hZG₀.trans subset_union_left, ?_, fun q₁ q₂ hne => ?_⟩
  · by_contra h
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at h
    rw [h, Real.volume_univ] at hGlt
    exact lt_irrefl _ hGlt
  · refine pos_iff_ne_zero.2 fun h0 => ?_
    have hnull : volume (Ioo (q₁ : ℝ) q₂ \ G₀) = 0 := by
      refine measure_mono_null (t := (Ioo (q₁ : ℝ) q₂ ∩ Gᶜ) ∪ (G \ G₀)) ?_
        (measure_union_null h0 hdiff)
      rintro x ⟨hx, hx₀⟩
      by_cases hxG : x ∈ G
      · exact Or.inr ⟨hxG, hx₀⟩
      · exact Or.inl ⟨hx, hxG⟩
    obtain ⟨x, hx, hxG⟩ := hne
    exact hxG (Or.inr (mem_iUnion.2 ⟨(q₁, q₂), mem_iUnion.2 ⟨hnull, hx⟩⟩))

/-- If a nonempty closed set of reals is covered by countably many closed sets, some rational open
interval meets it, and meets it inside one of the closed sets. -/
theorem exists_rat_Ioo_subset_of_closed_cover {F : Set ℝ} (hF : IsClosed F) (hne : F.Nonempty)
    {C : ℕ → Set ℝ} (hC : ∀ m, IsClosed (C m)) (hcov : F ⊆ ⋃ m, C m) :
    ∃ q₁ q₂ : ℚ, ∃ m, (Ioo (q₁ : ℝ) q₂ ∩ F).Nonempty ∧ Ioo (q₁ : ℝ) q₂ ∩ F ⊆ C m := by
  have : CompleteSpace F := hF.completeSpace_coe
  have : Nonempty F := hne.to_subtype
  have hcl : ∀ m, IsClosed (((↑) : F → ℝ) ⁻¹' C m) := fun m =>
    (hC m).preimage continuous_subtypeVal
  have hU : ⋃ m, ((↑) : F → ℝ) ⁻¹' C m = univ := by
    refine eq_univ_of_forall fun y => ?_
    obtain ⟨m, hm⟩ := mem_iUnion.1 (hcov y.property)
    exact mem_iUnion.2 ⟨m, hm⟩
  obtain ⟨m, y, hy⟩ := nonempty_interior_of_iUnion_of_closed hcl hU
  obtain ⟨O, hOo, hOy⟩ : ∃ O : Set ℝ, IsOpen O ∧ (y : ℝ) ∈ O ∧ O ∩ F ⊆ C m := by
    have hint := isOpen_interior (s := ((↑) : F → ℝ) ⁻¹' C m)
    obtain ⟨O, hOo, hOeq⟩ := isOpen_induced_iff.1 hint
    refine ⟨O, hOo, ?_, fun z ⟨hzO, hzF⟩ => ?_⟩
    · have : y ∈ ((↑) : F → ℝ) ⁻¹' O := by rw [hOeq]; exact hy
      exact this
    · have hz : (⟨z, hzF⟩ : F) ∈ ((↑) : F → ℝ) ⁻¹' O := hzO
      rw [hOeq] at hz
      exact (interior_subset hz : (⟨z, hzF⟩ : F) ∈ ((↑) : F → ℝ) ⁻¹' C m)
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hOo _ hOy.1
  obtain ⟨q₁, hq₁⟩ := exists_rat_btwn (show (y : ℝ) - ε < y by linarith)
  obtain ⟨q₂, hq₂⟩ := exists_rat_btwn (show (y : ℝ) < y + ε by linarith)
  have hsub : Ioo (q₁ : ℝ) q₂ ⊆ O := by
    intro z hz
    refine hball ?_
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith [hz.1, hz.2, hq₁.1, hq₁.2, hq₂.1, hq₂.2]
  exact ⟨q₁, q₂, m, ⟨y, ⟨hq₁.2, hq₂.1⟩, y.property⟩, fun z hz => hOy.2 ⟨hsub hz.1, hz.2⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1003
