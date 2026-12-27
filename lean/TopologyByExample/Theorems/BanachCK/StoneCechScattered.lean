/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.BoundedQuotient
public import TopologyByExample.Theorems.BanachCK.SchurApplications
public import TopologyByExample.Theorems.BanachCK.DenseCube

/-!
# The scattered Stone–Čech compactification criterion

If the Stone–Čech compactification of X is scattered, every continuous
map from X to a complete metric space has relatively compact range.
Hence the restriction isometry onto bounded continuous functions is
surjective even with arbitrary Banach coefficients.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Set
open scoped BoundedContinuousFunction lp

namespace TopologyByExample.BanachCK

variable {X M : Type*} [TopologicalSpace X] [MetricSpace M]

/-- If the Stone–Čech compactification is scattered then every continuous
metric image is totally bounded. -/
theorem totallyBounded_of_scattered_stoneCech [ScatteredSpace (StoneCech X)]
    {f : X → M} (hf : Continuous f) : TotallyBounded (range f) := by
  by_contra hn
  obtain ⟨p, hp, hd⟩ := exists_dense_cube_of_not_totallyBounded hf hn
  obtain ⟨q, hq⟩ := exists_l2_quotient_of_dense_cube ℝ hp hd
  let e := stoneCechEquiv (𝕜 := ℝ) (E := ℝ) (X := X)
  exact scatteredSpace_iff_no_l2_quotient.mp (inferInstance : ScatteredSpace (StoneCech X))
    (q.comp e.toLinearIsometry.toContinuousLinearMap) (hq.comp e.surjective)

/-- Every continuous image in a complete metric space has compact closure. -/
theorem isCompact_closure_range_of_scattered_stoneCech [ScatteredSpace (StoneCech X)]
    [CompleteSpace M] {f : X → M} (hf : Continuous f) : IsCompact (closure (range f)) :=
  (totallyBounded_of_scattered_stoneCech hf).closure.isCompact_of_isClosed isClosed_closure

variable {𝕜 E : Type*} [NontriviallyNormedField 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [CompleteSpace E] [ScatteredSpace (StoneCech X)]

/-- Stone–Čech representation of all bounded functions with Banach coefficients
when the compactification is scattered. -/
def stoneCechEquivOfScattered : C(StoneCech X, E) ≃ₗᵢ[𝕜] (X →ᵇ E) :=
  LinearIsometryEquiv.ofSurjective stoneCechRestriction fun f ↦
    (mem_range_stoneCechRestriction_iff f).mpr
      (isCompact_closure_range_of_scattered_stoneCech f.continuous)

/-- Evaluation of the representing extension. -/
@[simp]
theorem stoneCechEquivOfScattered_symm_apply (f : X →ᵇ E) (x : X) :
    (stoneCechEquivOfScattered (𝕜 := 𝕜)).symm f (stoneCechUnit x) = f x :=
  DFunLike.congr_fun ((stoneCechEquivOfScattered (𝕜 := 𝕜)).apply_symm_apply f) x

end TopologyByExample.BanachCK
