/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55

/-!
# From continuous linear equivalences to the catalogue's `AreBanachIsomorphicCK`

The catalogue states Banach isomorphism of `C(K)` and `C(L)` through two mutually inverse
bounded linear maps given as bare functions. This file shows that a continuous linear equivalence
`C(K, ℝ) ≃L[ℝ] C(L, ℝ)` of compact spaces yields such a pair.

## Main declarations

* `OpenProblems.Solutions.BanachCK.isBoundedLinearCK_of_clm`: a continuous linear map satisfies
  `IsBoundedLinearCK`.
* `OpenProblems.Solutions.BanachCK.areBanachIsomorphicCK_of_clE`: the bridge.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.BanachCK

open scoped Topology
open TopologyByExample.OpenProblems.Opit2Ch38To55

/-- A continuous linear map `C(K) →L C(L)` of compact spaces is a bounded linear operator in the
sense of the catalogue. -/
theorem isBoundedLinearCK_of_clm {K : Type*} [TopologicalSpace K] [CompactSpace K]
    {L : Type*} [TopologicalSpace L] [CompactSpace L] (T : C(K, ℝ) →L[ℝ] C(L, ℝ)) :
    IsBoundedLinearCK (fun f => T f) := by
  refine ⟨fun f g y => ?_, fun c f y => ?_, ‖T‖, T.opNorm_nonneg, fun f r hr hf y => ?_⟩
  · have : (⟨fun x => f x + g x, f.continuous.add g.continuous⟩ : C(K, ℝ)) = f + g := rfl
    simp only [this, map_add]; rfl
  · have : (⟨fun x => c * f x, (continuous_const : Continuous fun _ : K => c).mul f.continuous⟩ :
        C(K, ℝ)) = c • f := rfl
    simp only [this, map_smul]; rfl
  · have hn : ‖f‖ ≤ r := (ContinuousMap.norm_le _ hr).2 fun x => by simpa using hf x
    calc |T f y| = ‖T f y‖ := (Real.norm_eq_abs _).symm
      _ ≤ ‖T f‖ := (T f).norm_coe_le_norm y
      _ ≤ ‖T‖ * ‖f‖ := T.le_opNorm f
      _ ≤ ‖T‖ * r := mul_le_mul_of_nonneg_left hn T.opNorm_nonneg

/-- A continuous linear equivalence `C(K) ≃L C(L)` of compact spaces gives the catalogue's
`AreBanachIsomorphicCK K L`. -/
theorem areBanachIsomorphicCK_of_clE {K : Type} [TopologicalSpace K] [CompactSpace K]
    {L : Type} [TopologicalSpace L] [CompactSpace L] (e : C(K, ℝ) ≃L[ℝ] C(L, ℝ)) :
    AreBanachIsomorphicCK K L :=
  ⟨fun f => e f, fun g => e.symm g,
    isBoundedLinearCK_of_clm (e : C(K, ℝ) →L[ℝ] C(L, ℝ)),
    isBoundedLinearCK_of_clm (e.symm : C(L, ℝ) →L[ℝ] C(K, ℝ)),
    fun f => e.symm_apply_apply f, fun g => e.apply_symm_apply g⟩

end TopologyByExample.OpenProblems.Solutions.BanachCK
