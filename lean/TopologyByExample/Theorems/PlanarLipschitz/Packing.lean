/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.MeasureTheory.Measure.Real
import Mathlib.Order.Zorn
import Mathlib.Tactic.Linarith

/-!
# Packing radii in a punctured interval

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped ENNReal

variable {a δ : ℝ} {E S : Set ℝ}

/-- A maximal separated subset of a relatively compact set gives a finite net. -/
theorem maximal_packing {X : Type*} [MetricSpace X] {S H : Set X}
    (hδ : 0 < δ) (hh : IsCompact H) (hs : S ⊆ H) :
    ∃ F : Finset X, (↑F : Set X) ⊆ S ∧
      (↑F : Set X).Pairwise (fun x y ↦ 2 * δ ≤ dist x y) ∧
      S ⊆ ⋃ x ∈ F, ball x (2 * δ) := by
  classical
  let P := {A : Set X | A ⊆ S ∧ A.Pairwise (fun x y ↦ 2 * δ ≤ dist x y)}
  obtain ⟨A, hA⟩ := zorn_subset P fun c hc hch ↦
    ⟨⋃₀ c, ⟨sUnion_subset fun _ h ↦ (hc h).1, (pairwise_sUnion hch.directedOn).mpr
      fun _ h ↦ (hc h).2⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
  have hf : A.Finite := by
    obtain ⟨D, _, hfin, hcov⟩ := hh.finite_cover_balls hδ
    have hsmall (x : X) : (A ∩ ball x δ).Subsingleton := by
      intro y hy z hz
      by_contra hn
      have hh := hA.prop.2 hy.1 hz.1 hn
      linarith [mem_ball.mp hy.2, mem_ball.mp hz.2, dist_triangle_right y z x]
    refine (hfin.biUnion (fun x _ ↦ (hsmall x).finite)).subset fun x hx ↦ ?_
    obtain ⟨y, hy, hm⟩ := mem_iUnion₂.mp (hcov (hs (hA.prop.1 hx)))
    exact mem_iUnion₂.mpr ⟨y, hy, hx, hm⟩
  refine ⟨hf.toFinset, by rw [hf.coe_toFinset]; exact hA.prop.1, ?_, ?_⟩
  · rw [hf.coe_toFinset]
    exact hA.prop.2
  intro x hx
  by_contra hn
  have h (y) (hy : y ∈ A) : 2 * δ ≤ dist x y :=
    le_of_not_gt fun h ↦ hn (mem_iUnion₂.mpr
      ⟨y, hf.mem_toFinset.mpr hy, mem_ball.mpr h⟩)
  have hi : insert x A ∈ P := ⟨insert_subset hx hA.prop.1, hA.prop.2.insert
    fun y hy _ ↦ ⟨h y hy, by rw [dist_comm]; exact h y hy⟩⟩
  have hm := hA.2 hi (subset_insert _ _) (mem_insert x A)
  exact (h _ hm).not_gt (by rw [dist_self]; linarith)

/-- An interval of length `a` with a set of length at most `a/2` removed
still supports at least `a/(8δ)` many radii separated by `2δ`. -/
theorem packing (ha : 0 < a) (hδ : 0 < δ) (he : volume E ≠ ∞)
    (hl : volume.real E ≤ a / 2) :
    ∃ F : Finset ℝ, (↑F : Set ℝ) ⊆ Icc (2 * a) (3 * a) \ E ∧
      (↑F : Set ℝ).Pairwise (fun x y ↦ 2 * δ ≤ dist x y) ∧ a ≤ 8 * F.card * δ := by
  obtain ⟨F, hf, hs, hcov⟩ := maximal_packing hδ isCompact_Icc
    (sdiff_subset (s := Icc (2 * a) (3 * a)) (t := E))
  refine ⟨F, hf, hs, ?_⟩
  let U := ⋃ x ∈ F, ball x (2 * δ)
  have hu : volume U ≠ ∞ :=
    measure_biUnion_ne_top F.finite_toSet (fun _ _ ↦ measure_ball_ne_top)
  have hc : Icc (2 * a) (3 * a) ⊆ E ∪ U :=
    fun _ hx ↦ or_iff_not_imp_left.mpr fun hn ↦ hcov ⟨hx, hn⟩
  have h₁ := (measureReal_mono hc (measure_union_lt_top he.lt_top hu.lt_top).ne).trans
    (measureReal_union_le E U)
  rw [Real.volume_real_Icc_of_le (by linarith)] at h₁
  have h₂ : volume.real U ≤ F.card * (2 * (2 * δ)) := by
    refine (measureReal_biUnion_finset_le (μ := volume) F (fun x ↦ ball x (2 * δ))).trans ?_
    simp only [Real.volume_real_ball (show 0 ≤ 2 * δ by linarith), Finset.sum_const,
      nsmul_eq_mul, le_refl]
  linarith

end TopologyByExample.PlanarLipschitz
