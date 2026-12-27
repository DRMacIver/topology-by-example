/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Operators.Factorization
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Weak-star closure of the image of a transpose

A functional annihilating the kernel agrees on any prescribed finite
set with an element of the image of the transpose. In particular this
annihilator is exactly the weak-star closure of the image. Neither
space needs to be complete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.Banach

variable {𝕜 E F : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup F] [NormedSpace 𝕜 F] {T : E →L[𝕜] F}

/-- Exact interpolation by the transpose on an arbitrary finite-dimensional
subspace, subject only to vanishing on the kernel. -/
theorem exists_transpose_eqOn_submodule {f : StrongDual 𝕜 E} (h : T.ker ≤ f.ker)
    (V : Submodule 𝕜 E) [FiniteDimensional 𝕜 V] :
    ∃ g : StrongDual 𝕜 F, EqOn (transpose T g) f V := by
  let S := T.comp V.subtypeL
  have : FiniteDimensional 𝕜 S.range := LinearMap.finiteDimensional_range S.toLinearMap
  have : CompleteSpace S.range := FiniteDimensional.completeSpace 𝕜 S.range
  have : CompleteSpace V := FiniteDimensional.completeSpace 𝕜 V
  have hm : f.comp V.subtypeL ∈ range (transpose S) := by
    rw [range_transpose_of_complete_range]
    exact fun x hx ↦ h (show T x.val = 0 from hx)
  obtain ⟨g, hg⟩ := hm
  exact ⟨g, fun x hx ↦ DFunLike.congr_fun hg ⟨x, hx⟩⟩

/-- Exact interpolation on a finite set. -/
theorem exists_transpose_eqOn_finset {f : StrongDual 𝕜 E} (h : T.ker ≤ f.ker) (s : Finset E) :
    ∃ g : StrongDual 𝕜 F, EqOn (transpose T g) f s := by
  let V := Submodule.span 𝕜 (s : Set E)
  have : FiniteDimensional 𝕜 V := FiniteDimensional.span_of_finite 𝕜 s.finite_toSet
  obtain ⟨g, hg⟩ := exists_transpose_eqOn_submodule h V
  exact ⟨g, hg.mono Submodule.subset_span⟩

/-- The weak-star closure of the range of the transpose is the annihilator
of the kernel. -/
theorem closure_range_transpose_weakDual :
    closure (WeakDual.toStrongDual ⁻¹' range (transpose T)) =
      {f : WeakDual 𝕜 E | T.ker ≤ f.toStrongDual.ker} := by
  classical
  refine Subset.antisymm (closure_minimal ?_ (isClosed_weakDual_annihilator T.ker)) ?_
  · rintro f ⟨g, hg⟩ x hx
    change f.toStrongDual x = 0
    rw [← hg, transpose_apply, show T x = 0 from hx, map_zero]
  intro f hf
  choose g hg using exists_transpose_eqOn_finset (T := T) (f := f.toStrongDual) hf
  have ht : Tendsto (fun s ↦ (transpose T (g s)).toWeakDual) atTop (𝓝 f) := by
    refine WeakDual.tendsto_iff_forall_eval_tendsto.mpr fun x ↦
      tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop ({x} : Finset E)] with s hs
    exact (hg s (hs (Finset.mem_singleton_self x))).symm
  exact mem_closure_of_tendsto ht (Eventually.of_forall fun s ↦ ⟨g s, rfl⟩)

end TopologyByExample.Banach
