/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionGame

/-!
# Pointwise function spaces over compact scattered spaces are W

For one point and threshold take a finite history of minimal height
on which that point is bad. The tests ensure that it cannot be bad
again once that history has passed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Game

/-- With compact scattered domain and metrizable target, the pointwise
function space is a W-space. -/
theorem scattered_game {K Y : Type*} [TopologicalSpace K] [CompactSpace K] [ScatteredSpace K]
    [TopologicalSpace Y] [MetrizableSpace Y] : WSpace (PointwiseFunctionSpace K Y) := by
  classical
  let := metrizableSpaceMetric Y
  obtain ⟨r, P, hp, hdrop⟩ := finite_tests K
  constructor
  intro f
  refine ⟨move P f, move_mem hp f, fun s hs ↦ ?_⟩
  apply PointwiseFunctionSpace.isEmbedding_toFun.tendsto_nhds_iff.mpr
  apply tendsto_pi_nhds.mpr
  intro x
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  obtain ⟨j, hj⟩ := exists_nat_one_div_lt hε
  let C (L : Finset ℕ) := bad f j (s '' (L : Set ℕ))
  have hc (L) : IsClosed (C L) := bad_closed _ _ _
  have hne : {L : Finset ℕ | x ∈ C L}.Nonempty := by
    exact ⟨∅, by simp [C, bad]⟩
  obtain ⟨L, hL, hmin⟩ :=
    (wellFounded_lt.onFun (f := fun L ↦ r (C L))).has_min _ hne
  filter_upwards [eventually_ge_atTop j, eventually_gt_atTop (L.sup id)] with n hn hn'
  refine lt_of_lt_of_le ?_ hj.le
  by_contra! hbad
  obtain ⟨T, he⟩ := history s L hn'
  have ht := mem_iInter.mp (mem_iInter.mp (hs n) (⟨j, by omega⟩ : Fin (n + 1))) T
  rw [he] at ht
  have hx : x ∈ C (insert n L) := by
    apply mem_iInter₂.mpr
    rintro _ ⟨i, hi, rfl⟩
    rcases Finset.mem_insert.mp hi with rfl | hi
    · exact hbad
    exact mem_iInter₂.mp (show x ∈ C L from hL) _ (mem_image_of_mem s hi)
  refine hmin _ hx (hdrop _ _ (hc L) (hc _) ⟨x, hx⟩ ?_ ?_)
  · intro y hy
    refine mem_iInter₂.mpr fun g hg ↦ mem_iInter₂.mp hy g ?_
    exact image_mono (show (L : Set ℕ) ⊆ ↑(insert n L : Finset ℕ)
      from fun i hi ↦ Finset.mem_insert_of_mem hi) hg
  refine disjoint_left.mpr fun y hy hpy ↦ ?_
  have hdist : 1 / (j + 1 : ℝ) ≤ dist ((s n).toFun y) (f.toFun y) :=
    mem_iInter₂.mp hy (s n) (mem_image_of_mem s (Finset.mem_insert_self _ _))
  exact hdist.not_gt (mem_iInter₂.mp ht y hpy)

end TopologyByExample.OrdinalFunction
