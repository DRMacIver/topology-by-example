/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.RuleInverse
public import TopologyByExample.Theorems.FixedPointSweep.Extension

/-!
# Finitely many affine formulas for angular compression

The relation between primal and dual coordinates has dimension at
most the dimension of the cube. The input and output of compression
are two linear projections of this relation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Module

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Tiling

variable {m : ℕ} {P : Tiling m} {A B C : Panel m} {x : V m}

theorem incidence_flats (P : Tiling m) : OnFlats m P.incidence := by
  refine OnFlats.biUnion P.finite fun A _ ↦ ?_
  apply (flats_prod A.flats (P.dual_flats A)).mono_dim
  have := A.dim_le
  omega

/-- Linear projection using the two weights. -/
def combine (m : ℕ) (t : ℝ) : V m × V m →ₗ[ℝ] V m :=
  t • LinearMap.fst ℝ (V m) (V m) + (1 - t) • LinearMap.snd ℝ (V m) (V m)

theorem extend_rules (P : Tiling m) (t : Weight) :
    Rules {x | ‖x‖ < 1 / 4} (P.extend t) := by
  have hd : finrank ℝ (V m) = m := by simp [V]
  have hf : OnFlats (finrank ℝ (V m)) P.incidence := hd.symm ▸ P.incidence_flats
  refine Rules.of_projected (continuous_extend continuous_const continuous_id)
    (isOpen_lt continuous_norm continuous_const) hf (combine m (1 - t.val))
    (combine m t.val) ?_
  intro x hx
  have hx' : x ∈ cube m := (show ‖x‖ < 1 / 4 from hx).le
  obtain ⟨u, v, h, he, he'⟩ := P.compress_pair t ⟨x, hx'⟩
  exact ⟨(u, v), h, he.symm, he'.symm.trans (extend_cube P t hx').symm⟩

end Tiling

end TopologyByExample.FixedPointIndex.Sweep
