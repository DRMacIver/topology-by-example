/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.AbsMax
public import TauCetiPlane.Analysis.Normed.Module.FilledHull
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import TauCetiPlane.Topology.ConnectedComponents

/-!
# The filled hull and holomorphic inequalities

Inverse images of open or closed discs under entire functions contain every bounded
component of their complement. This property passes to arbitrary intersections. In
particular, simultaneous upper bounds on entire functions define a set with connected
complement whenever they define a bounded set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Bornology TauCeti

namespace TopologyByExample

/-- Each point added by filling an open or closed set lies in a bounded open
neighbourhood whose frontier is contained in the original set. -/
theorem exists_isOpen_of_mem_filledHull_sdiff {K : Set ℂ} (hK : IsClosed K ∨ IsOpen K)
    {x : ℂ} (hx : x ∈ filledHull K) (hn : x ∉ K) :
    ∃ U : Set ℂ, IsOpen U ∧ IsBounded U ∧ x ∈ U ∧ frontier U ⊆ K := by
  have hb := mem_filledHull_iff.mp hx
  rcases hK with h | h
  · have ho := h.isOpen_compl
    have hf := frontier_connectedComponentIn_subset_compl ho x
    rw [compl_compl] at hf
    exact ⟨_, ho.connectedComponentIn, hb, mem_connectedComponentIn hn, hf⟩
  · have hc := isCompact_of_isClosed_isBounded h.isClosed_compl.connectedComponentIn hb
    obtain ⟨V, hv, hsub, hvc, hd⟩ :=
      h.isClosed_compl.exists_isOpen_isCompact_closure_disjoint_frontier hc
    have hf : frontier V ⊆ K := fun y hy ↦ by
      by_contra hny
      exact disjoint_left.mp hd hy hny
    exact ⟨V, hv, hvc.isBounded.subset subset_closure, hsub (mem_connectedComponentIn hn), hf⟩

/-- On the filled hull the modulus of an entire function is bounded above by its
modulus at some point of the original open or closed set. -/
theorem exists_norm_le_of_mem_filledHull {K : Set ℂ} (hK : IsClosed K ∨ IsOpen K)
    {f : ℂ → ℂ} (hf : Differentiable ℂ f) {z : ℂ} (hz : z ∈ filledHull K) :
    ∃ w ∈ K, ‖f z‖ ≤ ‖f w‖ := by
  by_cases h : z ∈ K
  · exact ⟨z, h, le_rfl⟩
  obtain ⟨U, _, hb, hU, hfr⟩ := exists_isOpen_of_mem_filledHull_sdiff hK hz h
  obtain ⟨w, hw, hm⟩ := Complex.exists_mem_frontier_isMaxOn_norm hb ⟨z, hU⟩
    (show DiffContOnCl ℂ f U from ⟨hf.differentiableOn, hf.continuous.continuousOn⟩)
  exact ⟨w, hfr hw, hm (subset_closure hU)⟩

/-- Sublevel sets of entire functions have no bounded complementary components. -/
theorem filledHull_preimage_closedBall {f : ℂ → ℂ} (hf : Differentiable ℂ f) (R : ℝ) :
    filledHull (f ⁻¹' closedBall 0 R) = f ⁻¹' closedBall 0 R := by
  apply Subset.antisymm _ subset_filledHull
  intro z hz
  obtain ⟨w, hw, hle⟩ := exists_norm_le_of_mem_filledHull
    (.inl (isClosed_closedBall.preimage hf.continuous)) hf hz
  simp only [mem_preimage, mem_closedBall, dist_zero_right] at hw ⊢
  exact hle.trans hw

/-- The same assertion with a strict inequality. -/
theorem filledHull_preimage_ball {f : ℂ → ℂ} (hf : Differentiable ℂ f) (R : ℝ) :
    filledHull (f ⁻¹' ball 0 R) = f ⁻¹' ball 0 R := by
  apply Subset.antisymm _ subset_filledHull
  intro z hz
  obtain ⟨w, hw, hle⟩ := exists_norm_le_of_mem_filledHull
    (.inr (isOpen_ball.preimage hf.continuous)) hf hz
  simp only [mem_preimage, mem_ball, dist_zero_right] at hw ⊢
  exact hle.trans_lt hw

/-- Simultaneous bounds on an arbitrary family of entire functions. -/
theorem isConnected_compl_of_forall_norm_le {ι : Type*} {F : ι → ℂ → ℂ}
    {R : ι → ℝ} {K : Set ℂ} (hf : ∀ i, Differentiable ℂ (F i))
    (hK : ∀ z, z ∈ K ↔ ∀ i, ‖F i z‖ ≤ R i) (hb : IsBounded K) :
    IsConnected Kᶜ := by
  have h : filledHull K = K := by
    apply Subset.antisymm _ subset_filledHull
    intro z hz
    apply (hK z).mpr
    intro i
    have hsub : K ⊆ (F i) ⁻¹' closedBall 0 (R i) := by
      intro w hw
      rw [mem_preimage, mem_closedBall, dist_zero_right]
      exact (hK w).mp hw i
    have := filledHull_mono hsub hz
    rwa [filledHull_preimage_closedBall (hf i), mem_preimage, mem_closedBall,
      dist_zero_right] at this
  simpa only [h] using isConnected_compl_filledHull (E := ℂ) (by simp) hb

end TopologyByExample
