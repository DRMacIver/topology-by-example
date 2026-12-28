/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveImplications
public import TopologyByExample.Theorems.DimensionPairs
import TopologyByExample.Theorems.ScatteredDyadic
import TopologyByExample.Theorems.CpCompactScattered
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Analysis.Real.Cardinality

/-!
# Real images of projectively Rothberger and projectively σ-compact spaces

The first class omits intervals in its real images. Below the continuum
each compact piece of a real image of a space in the second class must be
scattered, and hence countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function TopologicalSpace Cardinal

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The projective Rothberger property suffices for clopen separation of zero sets. -/
theorem ProjectivelyRothberger.stronglyZeroDimensional (h : ProjectivelyRothberger X) :
    StronglyZeroDimensionalSpace X := by
  apply StronglyZeroDimensionalSpace.of_interval_omission
  intro f hf hr
  apply CoverGames.not_rothberger_of_interval (f := (Subtype.val : range f → ℝ))
    continuous_subtypeVal _ (h.range_image hf)
  rwa [Subtype.range_val]

/-- Below the continuum, every σ-compact Hausdorff space is functionally countable. -/
theorem FunctionallyCountable.of_sigmaCompact_small [SigmaCompactSpace X] [T2Space X]
    (h : #X < 𝔠) : FunctionallyCountable X := by
  refine of_cover (compactCovering X) (fun n ↦ ?_) (fun x ↦ mem_iUnion.mp ?_)
  · have : CompactSpace (compactCovering X n) :=
      isCompact_iff_compactSpace.mp (isCompact_compactCovering X n)
    have : ScatteredSpace (compactCovering X n) := by
      by_contra hn
      obtain ⟨f, _, hs⟩ := exists_surjective_unitInterval_of_not_scattered hn
      have he := lift_mk_le_lift_mk_of_surjective hs
      rw [mk_unitInterval, lift_continuum, lift_uzero] at he
      exact h.not_ge (he.trans (mk_set_le _))
    exact of_sigmaCompact_scattered
  · rw [iUnion_compactCovering]
    exact mem_univ x

/-- Below the continuum, projective σ-compactness implies functional countability. -/
theorem ProjectivelySigmaCompact.functionallyCountable_of_small
    (h : ProjectivelySigmaCompact X) (hs : #X < 𝔠) : FunctionallyCountable X := by
  intro f hf
  have := h.range_image hf
  have he : #(range f) < 𝔠 := by
    apply lift_lt.{0, u}.mp
    rw [lift_continuum]
    have hm := mk_range_le_lift (f := f)
    rw [lift_uzero] at hm
    exact hm.trans_lt hs
  exact countable_coe_iff.mp
    (FunctionallyCountable.of_sigmaCompact_small he).countable_of_metrizable

end TopologyByExample
