/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Detector
public import TopologyByExample.Theorems.Consolidated.LefschetzPart02

/-!
# A fixed point criterion in rational dimension two

The contribution of degree zero cannot be cancelled by the trace
detected by the commuting pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover.Criterion

variable {X : Type*} [TopologicalSpace X] [PathConnectedSpace X] {x : X}
  [CompactSpace X] [CWComplexSpace X]

open Lefschetz

/-- Two commuting pairs with the arithmetic trace property imply the
fixed-point property when positive rational homology is concentrated
in degree two and has rank at most two. -/
theorem fixedPoint (D : Criterion (Loops x))
    (rank : Module.finrank ℚ (SingularHomology ℚ X 2) ≤ 2)
    (first : Subsingleton (SingularHomology ℚ X 1))
    (higher : ∀ n, 2 < n → Subsingleton (SingularHomology ℚ X n)) : FixedPointProperty X := by
  refine ⟨fun g hg ↦ lefschetz ⟨g, hg⟩ ?_⟩
  let f : C(X, X) := ⟨g, hg⟩
  obtain ⟨d, h⟩ := cw_finite_homology X
  have zero := (h 0).1
  have two := (h 2).1
  have hz : (singularHomologyMap ℚ f 0).hom = LinearMap.id :=
    LinearMap.ext fun v ↦ (pathConnectedSingularHomologyZeroEquiv (X := X) ℚ).injective
      (singularHomologyZeroAug_naturality ℚ f v)
  have ho : (singularHomologyMap ℚ f 1).hom = 0 :=
    LinearMap.ext fun _ ↦ Subsingleton.elim _ _
  change number f ≠ 0
  rw [number_eq_sum f 2 higher, Finset.sum_range_succ, Finset.sum_range_succ,
    Finset.sum_range_succ, hz, LinearMap.trace_id, ho, map_zero,
    (pathConnectedSingularHomologyZeroEquiv (X := X) ℚ).finrank_eq, Module.finrank_self]
  have t := (D.rank_trace rank f).2
  norm_num
  exact fun e ↦ t (by linarith)

assert_standard_axioms fixedPoint

end TopologyByExample.PolygonCover.Criterion
