/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfacePatch
public import TopologyByExample.Theorems.SurfaceJet

/-!
# Affine perturbation on a patch in a surface

The triples giving a regular level on the patch are dense. The
argument only uses a differentiable image of a real planar set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

namespace Atlas.Patch

variable {X : Type*} [TopologicalSpace X] {A : Atlas X} (P : Patch A)

/-- Perturb a function using a patch, with three coefficients. -/
def vary (f : X → ℝ) (p : Parameters) (x : X) :=
  f x + p.1 * P.u x + p.2.1 * P.v x + p.2.2 * P.w x

variable {f : X → ℝ}

theorem vary_zero (f : X → ℝ) : P.vary f 0 = f := by
  ext x
  simp [vary]

theorem smooth (hf : A.Smooth f) (p : Parameters) : A.Smooth (P.vary f p) :=
  ((hf.add (P.hu.scale p.1)).add (P.hv.scale p.2.1)).add (P.hw.scale p.2.2)

theorem continuous (hf : A.Smooth f) : Continuous (uncurry (P.vary f)) := by
  have hc := hf.continuous
  have hu := P.hu.continuous
  have hv := P.hv.continuous
  have hw := P.hw.continuous
  unfold vary uncurry
  fun_prop

theorem dense (hf : A.Smooth f) :
    Dense {p : Parameters | ∀ x ∈ P.core, A.Good (P.vary f p) x} := by
  refine (dense_tilt (hf.chart P.chart P.mem)).mono ?_
  intro p hp x hx
  refine or_iff_not_imp_left.mpr fun h ↦ ⟨P.chart, P.mem, P.source hx, ?_⟩
  have he : P.vary f p ∘ P.chart.symm =ᶠ[𝓝 (P.chart x)]
      tilt (f ∘ P.chart.symm) p := by
    have hxm := P.source hx
    filter_upwards [(P.chart.tendsto_symm hxm).eventually (P.germs x hx),
      P.chart.eventually_right_inverse' hxm] with z hz hz'
    simp only [comp_apply, vary, tilt, hz.1, hz.2.1, hz.2.2, hz', mul_one]
  rw [he.fderiv_eq]
  refine hp _ (P.chart.map_source (P.source hx)) ?_
  rw [← he.eq_of_nhds, comp_apply, P.chart.left_inv (P.source hx)]
  exact not_ne_iff.mp h

end Atlas.Patch

end TopologyByExample.FixedPointIndex.Surface
