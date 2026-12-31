/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointChartChange
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import Mathlib.Topology.UrysohnsLemma

/-!
# Cutoffs for a finite family of chart cores

A compact subset of an open set admits finitely many continuous
cutoffs attaining one on a cover. Each is supported strictly inside a
chart core, with a uniform margin measured in the ambient metric.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X]
local notation "V" => (Fin m → ℝ)

/-- Shrink a pointed chart into an arbitrary neighbourhood. -/
theorem shrink_pointed_chart {e : V → X} (he : IsOpenEmbedding e)
    {O : Set X} (ho : IsOpen O) (hx : e 0 ∈ O) :
    ∃ d : V → X, IsOpenEmbedding d ∧ d 0 = e 0 ∧ range d ⊆ O := by
  obtain ⟨r, hr, hsub⟩ := isOpen_iff.mp (ho.preimage he.continuous) 0 hx
  let f := OpenPartialHomeomorph.univBall (0 : V) r
  have hf : IsOpenEmbedding f := f.isOpenEmbedding (by simp [f])
  refine ⟨e ∘ f, he.comp hf, by simp [f], range_subset_iff.mpr fun x ↦ ?_⟩
  apply hsub
  have h : f x ∈ f.target := f.map_source (by simp [f])
  rwa [show f.target = ball 0 r from OpenPartialHomeomorph.univBall_target _ hr] at h

private theorem chart_cutoff {e : V → X} (he : IsOpenEmbedding e) :
    ∃ (β : X → I) (r : ℝ), Continuous β ∧ 0 < r ∧
      (∀ x ∈ e '' ball 0 (1 / 256), β x = 1) ∧
      ∀ x, β x ≠ 0 → ∀ y, dist y x < r → y ∈ e '' closedBall 0 (1 / 64) := by
  obtain ⟨r, hr, hg⟩ := chart_gap he (by norm_num : (1 : ℝ) / 128 < 1 / 64)
  have hsub : e '' closedBall 0 (1 / 256) ⊆ e '' ball 0 (1 / 128) :=
    image_mono (closedBall_subset_ball (by norm_num))
  obtain ⟨β, h₀, h₁, hb⟩ := exists_continuous_zero_one_of_isClosed
    (he.isOpenMap _ isOpen_ball).isClosed_compl
    ((isCompact_closedBall _ _).image he.continuous).isClosed
    (disjoint_left.mpr fun _ h h' ↦ h (hsub h'))
  refine ⟨fun x ↦ ⟨β x, hb x⟩, r, β.continuous.subtype_mk _, hr,
    fun x hx ↦ Subtype.ext (h₁ (image_mono ball_subset_closedBall hx)), fun x hx ↦ ?_⟩
  have hy : x ∈ e '' ball 0 (1 / 128) := by
    by_contra h
    exact hx (Subtype.ext (h₀ h))
  exact hg x (image_mono ball_subset_closedBall hy)

/-- A finite family of cutoffs supported inside chart cores, with
one common tolerance for changes in the ambient metric. -/
theorem chart_cutoffs (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {O K : Set X} (ho : IsOpen O) (hk : IsCompact K) (hs : K ⊆ O) :
    ∃ (S : Finset K) (e : K → V → X) (β : K → X → I) (δ : ℝ), 0 < δ ∧
      (∀ i, IsOpenEmbedding (e i) ∧ range (e i) ⊆ O ∧ Continuous (β i)) ∧
      (∀ x ∈ K, ∃ i ∈ S, β i x = 1) ∧
      ∀ i ∈ S, ∀ x, β i x ≠ 0 → ∀ y, dist y x < δ → y ∈ e i '' closedBall 0 (1 / 64) := by
  classical
  have h (x : K) : ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x ∧ range e ⊆ O := by
    obtain ⟨a, ha, ha'⟩ := hc x
    obtain ⟨e, he, he', hsub⟩ := shrink_pointed_chart ha ho (ha'.symm ▸ hs x.property)
    exact ⟨e, he, he'.trans ha', hsub⟩
  choose e he he' hsub using h
  choose β r hb hr h₁ h₀ using fun x ↦ chart_cutoff (he x)
  obtain ⟨S, hS⟩ := hk.elim_finite_subcover (fun x ↦ e x '' ball 0 (1 / 256))
    (fun x ↦ (he x).isOpenMap _ isOpen_ball) (fun x hx ↦
      mem_iUnion.mpr ⟨⟨x, hx⟩, 0, mem_ball_self (by norm_num), he' _⟩)
  have hmin (s : Finset K) : ∃ δ : ℝ, 0 < δ ∧ ∀ i ∈ s, δ ≤ r i := by
    induction s using Finset.induction_on with
    | empty => exact ⟨1, one_pos, by simp⟩
    | @insert i s _ ih =>
      obtain ⟨δ, hδ, hd⟩ := ih
      refine ⟨min (r i) δ, lt_min (hr i) hδ, fun j hj ↦ ?_⟩
      rcases Finset.mem_insert.mp hj with rfl | h
      · exact min_le_left _ _
      exact (min_le_right _ _).trans (hd j h)
  obtain ⟨δ, hδ, hd⟩ := hmin S
  refine ⟨S, e, β, δ, hδ, fun i ↦ ⟨he i, hsub i, hb i⟩, fun x hx ↦ ?_,
    fun i hi x hx y hy ↦ h₀ i x hx y (hy.trans_le (hd _ hi))⟩
  obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (hS hx)
  exact ⟨i, hi, h₁ i x hx⟩

end TopologyByExample.FixedPointIndex
