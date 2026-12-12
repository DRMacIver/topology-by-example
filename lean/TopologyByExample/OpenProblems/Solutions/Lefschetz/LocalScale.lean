/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Local

/-!
# Uniform scales for local contractions

Choose a common radius by applying the Lebesgue number lemma to
neighbourhoods which contract in balls of a prescribed radius.
Iterating backwards gives a finite sequence of contraction scales.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open Set Topology Metric

namespace TopologyByExample.Lefschetz

private theorem shrink {X : Type*} [MetricSpace X] [CompactSpace X]
    (lc : LocallyContractibleSpace X)
    {ε : ℝ} (he : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ δ ≤ ε ∧ ∀ x : X, ∃ h : ball x (2 * δ) ⊆ ball x (ε / 2),
      (ContinuousMap.inclusion h).Nullhomotopic := by
  choose V hs hv hn using fun x : X ↦ lc x (ball x (ε / 4))
    (ball_mem_nhds x (by positivity))
  have hcov : univ ⊆ ⋃ x, interior (V x) :=
    fun x _ ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hv x)⟩
  obtain ⟨d, hd, hc⟩ := lebesgue_number_lemma_of_metric isCompact_univ
    (fun _ ↦ isOpen_interior) hcov
  refine ⟨min (d / 2) ε, by positivity, min_le_right _ _, fun x ↦ ?_⟩
  obtain ⟨y, hy⟩ := hc x trivial
  have h₁ : ball x (2 * min (d / 2) ε) ⊆ V y :=
    (ball_subset_ball (by linarith [min_le_left (d / 2) ε] :
      2 * min (d / 2) ε ≤ d)).trans (hy.trans interior_subset)
  have hxy : dist y x < ε / 4 := by
    rw [dist_comm]
    exact hs y (interior_subset (hy (mem_ball_self hd)))
  have h₂ : ball y (ε / 4) ⊆ ball x (ε / 2) := by
    intro z hz
    rw [mem_ball] at hz ⊢
    linarith [dist_triangle z y x]
  exact ⟨h₁.trans ((hs y).trans h₂), ((hn y).comp_left (.inclusion h₁)).comp_right (.inclusion h₂)⟩

/-- Inclusions of nested balls that contract over a finite number of stages. -/
public theorem scales {X : Type*} [MetricSpace X] [CompactSpace X] (lc : LocallyContractibleSpace X)
    (D : ℕ) {ε : ℝ} (he : 0 < ε) :
    ∃ r : ℕ → ℝ, (∀ n, 0 < r n) ∧ Monotone r ∧ r D ≤ ε ∧ ∀ n < D, ∀ x : X,
      ∃ h : ball x (2 * r n) ⊆ ball x (r (n + 1) / 2),
        (⟨Set.inclusion h, continuous_inclusion h⟩ :
          C(↥(ball x (2 * r n)), ↥(ball x (r (n + 1) / 2)))).Nullhomotopic := by
  induction D with
  | zero => exact ⟨fun _ ↦ ε, fun _ ↦ he, monotone_const, le_rfl, by simp⟩
  | succ D ih =>
    obtain ⟨s, hs, hm, hD, hc⟩ := ih
    obtain ⟨δ, hd, hle, hδ⟩ := shrink lc (hs 0)
    let r : ℕ → ℝ := fun n ↦ Nat.casesOn n δ s
    refine ⟨r, ?_, monotone_nat_of_le_succ ?_, hD, ?_⟩
    · rintro (_ | n)
      · exact hd
      · exact hs n
    · rintro (_ | n)
      · exact hle
      · exact hm (Nat.le_succ n)
    · rintro (_ | n) h
      · exact hδ
      · exact hc n (Nat.lt_of_succ_lt_succ h)

end TopologyByExample.Lefschetz
