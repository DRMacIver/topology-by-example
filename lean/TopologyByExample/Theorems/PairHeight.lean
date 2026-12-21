/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HilbertCubePairs
import Mathlib.Topology.Metrizable.Uniformity

/-!
# A height function on unordered Hilbert cube pairs

Use a compatible metric on the cube. The reciprocal distance between
the two entries is continuous and independent of their order. Each
sublevel comes from a closed subset of the compact square of the cube
that avoids the diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HilbertPairs

/-- The unordered pair space admits a continuous height with compact sublevels. -/
theorem exists_height : ∃ f : Space → ℝ, Continuous f ∧ ∀ r : ℝ, IsCompact {x | f x ≤ r} := by
  let := metrizableSpaceMetric Cube
  let d (x : Total) := 1 / dist x.val.1 x.val.2
  have hd : Continuous d :=
    continuous_const.div (continuous_subtypeVal.fst.dist continuous_subtypeVal.snd)
      (fun x ↦ (dist_pos.mpr x.property).ne')
  let f : Space → ℝ := Quotient.lift d (by
    intro x y h
    rcases project_eq_iff.mp (Quotient.sound h) with rfl | rfl
    · rfl
    · exact congrArg (fun t : ℝ ↦ 1 / t) (dist_comm _ _))
  refine ⟨f, quotient_covering.toIsQuotientMap.continuous_iff.mpr hd, fun r ↦ ?_⟩
  let K := {p : Cube × Cube | 1 ≤ r * dist p.1 p.2}
  have hK : IsCompact K :=
    (isClosed_le continuous_const
      (continuous_const.mul (continuous_fst.dist continuous_snd))).isCompact
  have hs : K ⊆ range (Subtype.val : Total → Cube × Cube) := by
    intro p hp
    refine ⟨⟨p, fun he ↦ ?_⟩, rfl⟩
    change 1 ≤ r * dist p.1 p.2 at hp
    rw [he, dist_self, mul_zero] at hp
    exact one_pos.not_ge hp
  have hc : IsCompact (project ⁻¹' {x | f x ≤ r}) := by
    have he : project ⁻¹' {x | f x ≤ r} = Subtype.val ⁻¹' K := by
      ext x
      exact div_le_iff₀ (dist_pos.mpr x.property)
    rw [he]
    have hi : IsInducing (Subtype.val : Total → Cube × Cube) := ⟨rfl⟩
    exact hi.isCompact_preimage' hK hs
  simpa only [image_preimage_eq _ quotient_covering.surjective] using
    hc.image quotient_covering.continuous

end TopologyByExample.HilbertPairs
