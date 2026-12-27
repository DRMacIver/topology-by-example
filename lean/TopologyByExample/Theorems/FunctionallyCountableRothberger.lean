/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FunctionallyCountableScattered
public import TopologyByExample.Theorems.FunctionallyCountableGames
import TopologyByExample.Theorems.FunctionallyCountableMetric
import TopologyByExample.Theorems.ScatteredDyadic
import TopologyByExample.Operators.StrategicMenger

/-!
# Countability of σ-compact metrizable Rothberger spaces

Each compact subspace is closed and Rothberger, hence scattered by the
interval image theorem. Counting real images on the compact pieces suffices
in any Hausdorff space, and gives actual countability under submetrizability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

open CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- Compact Hausdorff Rothberger spaces are scattered. -/
theorem ScatteredSpace.of_compact_rothberger [CompactSpace X] [T2Space X]
    (h : Wins .point .one .sequence X) : ScatteredSpace X := by
  by_contra hn
  obtain ⟨f, hf, hs⟩ := exists_surjective_unitInterval_of_not_scattered hn
  refine not_rothberger_of_interval (f := fun x ↦ 5 * (f x : ℝ))
    (continuous_const.mul (continuous_subtypeVal.comp hf)) ?_ h
  rintro y ⟨h₁, h₂⟩
  obtain ⟨x, hx⟩ := hs ⟨y / 5, by constructor <;> linarith⟩
  exact ⟨x, by simp only [hx]; ring⟩

/-- A σ-compact Hausdorff Rothberger space is functionally countable. -/
theorem FunctionallyCountable.of_sigmaCompact_t2_rothberger [SigmaCompactSpace X] [T2Space X]
    (h : Wins .point .one .sequence X) : FunctionallyCountable X := by
  refine of_cover (compactCovering X) (fun n ↦ ?_) (fun x ↦ mem_iUnion.mp ?_)
  · have hc := isCompact_compactCovering X n
    have : CompactSpace (compactCovering X n) := isCompact_iff_compactSpace.mp hc
    have := ScatteredSpace.of_compact_rothberger
      (SumMenger.closed hc.isClosed.isClosedEmbedding_subtypeVal h)
    exact of_sigmaCompact_scattered
  · rw [iUnion_compactCovering]
    exact mem_univ x

/-- In metrizable spaces, σ-compactness and Rothberger selection imply countability. -/
theorem CoverGames.Wins.countable_of_sigmaCompact_metrizable [SigmaCompactSpace X]
    [MetrizableSpace X] (h : Wins .point .one .sequence X) : Countable X :=
  (FunctionallyCountable.of_sigmaCompact_t2_rothberger h).countable_of_metrizable

/-- The Hausdorff condition can be dispensed with by passing to the real image. -/
theorem FunctionallyCountable.of_sigmaCompact_rothberger [SigmaCompactSpace X]
    (h : Wins .point .one .sequence X) : FunctionallyCountable X := by
  intro f hf
  have : SigmaCompactSpace (range f) := isSigmaCompact_iff_sigmaCompactSpace.mp
    (isSigmaCompact_range hf)
  have hr := h.point_image hf.rangeFactorization rangeFactorization_surjective
  exact countable_coe_iff.mp hr.countable_of_sigmaCompact_metrizable

end TopologyByExample
