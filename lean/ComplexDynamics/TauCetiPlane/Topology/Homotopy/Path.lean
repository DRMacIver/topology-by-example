/-
Copyright (c) 2026 Lean FRO, LLC, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kim Morrison, David R. MacIver
-/
-- Adapted for Topology by Example. See the ComplexDynamics port notes.
module

public import TauCeti.Topology.All

/-!
# Paths under concatenation, subdivision and restriction

Extracted from `TauCeti.Topology.Homotopy.Path` for gluing fundamental groupoids.
The range of the second parameter determines which half of the concatenation
is evaluated, so the side conditions in the earlier path lemmas follow automatically.

This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open scoped unitInterval
open Set

namespace Path

variable {X : Type*} [TopologicalSpace X]

/-- The value on the first path when the doubled parameter is in the unit interval. -/
theorem trans_apply_of_eq_two_mul {x y z : X} (γ : Path x y) (δ : Path y z) {u : I}
    (v : I) (hv : (v : ℝ) = 2 * u) : γ.trans δ u = γ v :=
  trans_apply_of_le γ δ (by linarith [v.property.2]) v hv

/-- The value on the second path when the shifted parameter is in the unit interval. -/
theorem trans_apply_of_eq_two_mul_sub_one {x y z : X} (γ : Path x y) (δ : Path y z) {u : I}
    (v : I) (hv : (v : ℝ) = 2 * u - 1) : γ.trans δ u = δ v :=
  trans_apply_of_ge γ δ (by linarith [v.property.1]) v hv

/-- The function underlying a subpath is composition with the affine parameter map. -/
@[simp]
theorem coe_subpath {x y : X} (γ : Path x y) (s t : I) :
    ⇑(γ.subpath s t) = γ ∘ Icc.convexComb s t := (rfl)

/-- A subpath of a subpath of `γ` between parameters `r`, `s` of the inner interval `[lo, hi]` is
the subpath of `γ` between their images in `[lo, hi]`, evaluated at the combined parameter. -/
theorem subpath_subpath_apply {x y : X} (γ : Path x y) (lo hi r s t : I) :
    γ.subpath (Icc.convexComb lo hi r) (Icc.convexComb lo hi s) t =
      γ (Icc.convexComb lo hi (Icc.convexComb r s t)) := by
  refine congrArg γ (Subtype.ext ?_)
  simp only [Icc.coe_convexComb]
  ring

/-- Casting the subpath `r → s` of a path `p` in `S` that parametrises `γ` on `[lo, hi]` agrees with
the corestriction to `S` of the corresponding subpath of `γ`. -/
theorem cast_subpath_eq_codRestrict {x y : X} {S : Set X} (γ : Path x y) {lo hi : I}
    {u v : S} (p : Path u v) (hp : ∀ t, (p t : X) = γ (Icc.convexComb lo hi t)) (r s : I) :
    (p.subpath r s).cast
        (Subtype.ext (hp r).symm : (⟨_, hp r ▸ (p r).property⟩ : S) = p r)
        (Subtype.ext (hp s).symm : (⟨_, hp s ▸ (p s).property⟩ : S) = p s) =
      (γ.subpath (Icc.convexComb lo hi r) (Icc.convexComb lo hi s)).codRestrict
        fun t ↦ by
          rw [subpath_subpath_apply, ← hp]
          exact (p _).property := by
  apply Path.ext
  funext t
  apply Subtype.ext
  simp only [cast_coe, codRestrict_coe, coe_subpath, Function.comp_apply]
  rw [hp]
  exact (subpath_subpath_apply γ lo hi r s t).symm

end Path
