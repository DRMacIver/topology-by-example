/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinCone.Disk
public import Mathlib.Analysis.Calculus.FDeriv.Basic

/-!
# Plane motions acting on the split disk

The projection is acted on by a diffeomorphism. The directions of approach
are acted on by its derivative followed by normalization.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinCone

/-- A plane diffeomorphism preserving the split locus and fixing the centre. -/
structure Motion where
  /-- The underlying plane homeomorphism. -/
  f : ℂ ≃ₜ ℂ
  diff : Differentiable ℝ f
  invDiff : Differentiable ℝ f.symm
  zero : f 0 = 0
  disk : ∀ z, f z ∈ Metric.closedBall (0 : ℂ) 1 ↔ z ∈ Metric.closedBall (0 : ℂ) 1
  split : ∀ z, f z ∈ centres ↔ z ∈ centres

namespace Motion

open FilippovDiskConstructions

/-- The inverse motion. -/
def symm (m : Motion) : Motion where
  f := m.f.symm
  diff := m.invDiff
  invDiff := m.diff
  zero := m.f.symm_apply_eq.mpr m.zero.symm
  disk z := by rw [← m.disk, m.f.apply_symm_apply]
  split z := by rw [← m.split, m.f.apply_symm_apply]

open Classical in
/-- The transformed displacement per unit distance from a split point,
extended over its circle of directions by the derivative. -/
def vector (m : Motion) (p : centres) (x : Disk) : ℂ :=
  if (proj x).val = p.val then fderiv ℝ m.f p.val (x.val.2 p).val
  else (‖(proj x).val - p.val‖)⁻¹ • (m.f (proj x).val - m.f p.val)

end Motion

end TopologyByExample.TwinCone
