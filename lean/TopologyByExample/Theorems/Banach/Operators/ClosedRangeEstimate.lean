/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.Quotient
public import Mathlib.Analysis.Normed.Operator.Banach
public import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.Quotient

/-!
# Distance estimates for closed-range operators

The induced injection from the quotient by the kernel has closed
range exactly when it is bounded below. Expressing the quotient norm
as distance to the kernel gives the usual closed range estimate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Metric
open scoped NNReal

namespace TopologyByExample.Banach

variable {𝕜 E F : Type*} [NontriviallyNormedField 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup F] [NormedSpace 𝕜 F]

/-- Distance to a subspace is the norm of the corresponding coset. -/
theorem norm_mkQ_eq_infDist (S : Submodule 𝕜 E) (x : E) :
    ‖S.mkQ x‖ = infDist x (S : Set E) :=
  QuotientAddGroup.norm_mk (S := S.toAddSubgroup) x

variable {T : E →L[𝕜] F} [CompleteSpace E] [CompleteSpace F]

/-- The distance estimate characterizing closed range. -/
theorem isClosed_range_iff_infDist_ker_le :
    IsClosed (range T) ↔ ∃ C : ℝ≥0, ∀ x, infDist x (T.ker : Set E) ≤ C * ‖T x‖ := by
  have : IsClosed (T.ker : Set E) := T.isClosed_ker
  let u := T.ker.liftQL T le_rfl
  have hu : Injective u := LinearMap.ker_eq_bot.mp
    (T.ker.ker_liftQ_eq_bot T.toLinearMap le_rfl le_rfl)
  have hr : range u = range T :=
    congrArg SetLike.coe (T.ker.range_liftQ T.toLinearMap le_rfl)
  rw [← hr, u.isClosed_range_iff_antilipschitz_of_injective hu]
  refine exists_congr fun C ↦ ⟨fun ha x ↦ ?_, fun h ↦ u.antilipschitz_of_bound ?_⟩
  · rw [← norm_mkQ_eq_infDist]
    exact u.bound_of_antilipschitz ha (T.ker.mkQ x)
  intro y
  obtain ⟨x, rfl⟩ := T.ker.mkQ_surjective y
  rw [norm_mkQ_eq_infDist]
  exact h x

/-- Closed range is also equivalent to a uniform bound on lifts of points
in the image. -/
theorem isClosed_range_iff_exists_bounded_lifts :
    IsClosed (range T) ↔ ∃ C : ℝ, 0 < C ∧ ∀ y ∈ range T, ∃ x, T x = y ∧ ‖x‖ ≤ C * ‖y‖ := by
  constructor
  · intro hc
    have : CompleteSpace T.range := hc.completeSpace_coe
    obtain ⟨C, hC, h⟩ := T.rangeRestrict.exists_preimage_norm_le rangeFactorization_surjective
    refine ⟨C, hC, fun y hy ↦ ?_⟩
    obtain ⟨x, hx, hn⟩ := h ⟨y, hy⟩
    exact ⟨x, congrArg Subtype.val hx, hn⟩
  rintro ⟨C, hC, h⟩
  refine isClosed_range_iff_infDist_ker_le.mpr ⟨⟨C, hC.le⟩, fun x ↦ ?_⟩
  obtain ⟨z, hz, hn⟩ := h _ (mem_range_self x)
  have hm : x - z ∈ (T.ker : Set E) := by
    change T (x - z) = 0
    rw [map_sub, hz, sub_self]
  exact (infDist_le_dist_of_mem hm).trans (by rwa [dist_eq_norm, sub_sub_cancel])

end TopologyByExample.Banach
